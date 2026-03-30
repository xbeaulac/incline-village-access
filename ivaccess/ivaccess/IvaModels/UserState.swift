//
//  UserState.swift
//
//  Created by Chad Beaulac on 12/9/19.
//  Copyright © 2019 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
import Firebase
import FirebaseUI
import Combine

final class UserState: ObservableObject {
    @Published var loggedIn: Bool = false
    @Published var newPasswordRequired: Bool = false
    @Published var currentPage: Pages = .welcome
    @Published var settings = AppSettings()
    @Published var isEmployee = false
    @Published var profileData: ProfileData!
    @Published var parcel: Parcel?
    @Published var isShowingTabs: Bool = false
    @Published var headerHeight: CGFloat = 50
    @Published var activityData = ActivityData()
    var handle: AuthStateDidChangeListenerHandle?
    
    let idsFilename: String = "myids.json"
    var password: String = ""
    // Used to store Combine.Future subscriptions so the sinks don't get
    // deleted as soon as they go out of scope.
    var subscriptions = Set<AnyCancellable>()
    
    init() {
        profileData = ProfileData(userState: self)
        listen()
    }
    
    func listen () {
        // monitor authentication changes using firebase
        handle = Auth.auth().addStateDidChangeListener { (auth, user) in
            if let user = user {
                // if we have a user, create a new user model
                print("Got user: \(user) uid: \(user.uid) name: \(String(describing: user.displayName)) email: \(String(describing: user.email))")
                
                self.profileData.profile.name = user.displayName ?? ""
                self.profileData.profile.email = user.email
                self.profileData.profile.id = user.uid
                self.getProfile()
                
            } else {
                // if we don't have a user, set our session to nil
                //self.session = nil
            }
        }
    }
    
    /**
     Get the user profile. Perform automatic data model upgrade if necessary
     */
    func getProfile() {
        self.profileData.getProfile()
            .flatMap { profile -> Future<Bool, IvgidApiError> in
                // If version is set in the profile
                if let ver = self.profileData.profile.version {
                    if Bundle.main.longVersionNumber.isVersion(equalTo: ver) {
                        // The version in profile is < app version
                        // Do upgrade
                        return self.getParcel()
                    }
                }
                // Versions match, just return the fullfilled promise
                return Future { promise in
                    return promise(.success(false))
                }
                
        }
            //        .flatMap { versionUpdated -> Future<Bool, IvgidApiError> in
            //            return self.getParcel()
            //        }
            .sink(receiveCompletion: { error in
                switch error {
                case .failure(let error):
                    print("Get Profile Failed: \(String(describing: error))")
                    DispatchQueue.main.async {
                        self.currentPage = .welcome
                        self.loggedIn = true
                    }
                case .finished:
                    print("get profile SINK finished")
                }
            }, receiveValue: { result in
                print("Got Profile final result as value: \(result)")
                // If version is empty and the user is a resident,
                // goto version upgrade page
                if self.profileData.profile.version == nil && ( (self.profileData.profile.userType ?? UserEnum.guest) == UserEnum.allAccessId || (self.profileData.profile.userType ?? UserEnum.guest) == UserEnum.restrictedAccessId){
                    print("Navigate to 1.1.10 upgrade page")
                    DispatchQueue.main.async {
                        self.currentPage = .do_1_1_10_upgrade
                        self.loggedIn = true
                    }
                }
                else {
                    self.loadMyIds()
                    DispatchQueue.main.async {
                        print("Navigate to myids page")
//                        self.loadMyIds()
                        self.currentPage = .myidQR
                        self.isShowingTabs = true
                        self.loggedIn = true
                    }
                }
                //self.subscriptions.removeAll()
            })
            .store(in: &self.subscriptions)
    }

    
    /**
     Create a unique parcel
     */
    func createUniqueParcel(parcelId: String) -> Future<Parcel, IvgidApiError> {
        print("UserState.createUniqueParcel")
        return Future { promise in
            self.isParcelIdUnique(parcelId: parcelId)
                .flatMap { uniqueParcel -> Future<Parcel, IvgidApiError> in
                    if uniqueParcel {
                        return
                            self.createParcel(parcelId: parcelId)
                    }
                    else {
                        return Future { promise in
                            promise(.failure(IvgidApiError.parcelIdAlreadyExists))
                        }
                    }
            }
            .sink(receiveCompletion: { error in
                switch error {
                case .failure(let error):
                    print("createUniqueParcel failed: \(String(describing: error))")
                    return promise(.failure(error))
                    
                case .finished:
                    print("createUniqueParcel SINK finished")
                   
                }
            }, receiveValue: { result in
                print("createUniqueParcel Got result")
                 return promise(.success(result))
            }).store(in: &self.subscriptions)
        }
    }

    
    
    /**
     Perform data model upgrades
     */
    func performUpgrade(parcelId: String) -> Future<Parcel, IvgidApiError> {
        print("UserState.performUpgrade")
        return Future { promise in
            guard let cards = self.profileData.profile.idList else {
                print("User has no cards. Nothing to upgrade")
                return promise(.failure(IvgidApiError.documentNotFound))
            }
            
            self.createUniqueParcel(parcelId: parcelId)
            .flatMap { aparcel -> Future<Parcel, IvgidApiError> in
             
                    // Delete the ID cards from users profile and wait for it to finish
                return self.deleteIdCardsFromProfile(aparcel: aparcel)
            }
            .sink(receiveCompletion: { error in
                switch error {
                case .failure(let error):
                    print("performUpgrade failed: \(String(describing: error))")
                    return promise(.failure(error))
                    
                case .finished:
                    print("performUpgrade SINK finished")
                }
            }, receiveValue: { result in
                print("performUpgrade Got result")
                return promise(.success(result))
            }).store(in: &self.subscriptions)
        }
    }
    
    func isParcelIdUnique(parcelId: String) -> Future<Bool, IvgidApiError> {
        return Future { promise in
            let db = Firestore.firestore()
            let docRef = db.collection("parcels").document(parcelId)
            
            docRef.getDocument { (document, error) in
                if let document = document, document.exists {
                    print("parcelId already exists")
                    return promise(.success(false))
                } else {
                    print("parcelId does not exist")
                    return promise(.success(true))
                }
            }
        }
    }
    
    func saveParcel() -> Future<Bool, IvgidApiError> {
        return Future { promise in
            do {
                guard let pid = self.parcel?.id else {
                    return promise(.failure(IvgidApiError.documentConversionError))
                }
                let db = Firestore.firestore()
                // Set the Parcel document in the DB
                let _ = try db.collection("parcels").document(pid).setData(from: self.parcel) { err in
                    if let err = err {
                        print("Error writing document: \(err)")
                        return promise(.failure(IvgidApiError.documentWriteError))
                        
                    } else {
                        print("Parcel Document successfully written!")
                        return promise(.success(true))
                    }
                }
            }
            catch {
                print("There was an error while trying to save a task \(error.localizedDescription).")
                return promise(.failure(IvgidApiError.unknownError))
            }
        }
    }
    
    
    
    func createParcel(parcelId: String) -> Future<Parcel, IvgidApiError> {
        return Future { promise in
            do {
                let db = Firestore.firestore()
                var newIdList: [IdentityDataItem] = []
                var newPunchcardList: [IdentityDataItem] = []
                // Create the default Parcel object
                var parcel = self.createDefaultParcel(parcelId: parcelId)
                // Copy the IDs from the Profile to the Parcel
                if let idlist = self.profileData.profile.idList {
                    for id in idlist {
                        switch id.idType {
                        case .allAccessPictureId, .restrictedAccessPictureId:
                            newIdList.append(id)
                        case .allAccessPunchCard, .restrictedAccessPunchCard:
                            newPunchcardList.append(id)
                        case .dayUsePass:
                            print("Creating parcel. Found dayUsePass. This shouldn't happen")
                        }
                    }
                }
                if newIdList.count > 0 {
                    parcel.photoIds = newIdList
                }
                if newPunchcardList.count > 0 {
                    parcel.punchcards = newPunchcardList
                }
                // Set the Parcel document in the DB
                let _ = try db.collection("parcels").document(parcelId).setData(from: parcel) { err in
                    if let err = err {
                        print("Error writing document: \(err)")
                        return promise(.failure(IvgidApiError.documentWriteError))
                        
                    } else {
                        print("Parcel Document successfully written!")
                        return promise(.success(parcel))
                    }
                }
            }
            catch {
                print("There was an error while trying to save a task \(error.localizedDescription).")
                return promise(.failure(IvgidApiError.unknownError))
            }
        }
    }
    
    fileprivate func createDefaultParcel(parcelId: String) -> Parcel{
        let parcel = Parcel(parcelNumber: parcelId, physicalLocation: nil)
        return parcel
    }
    
    /**
     Delete idList from the Profile and update the current version
     */
    func deleteIdCardsFromProfile(aparcel: Parcel) -> Future<Parcel, IvgidApiError> {
        return Future { promise in
            let db = Firestore.firestore()
            let parcelId = self.parcel?.id ?? ""
            db.collection("users").document(self.profileData.profile.id).updateData([
                "idList": FieldValue.delete(),
                "version": Bundle.main.longVersionNumber,
                "parcelNum": parcelId,
            ]) { err in
                if let err = err {
                    print("Error deleting idList from profile: \(err)")
                    return promise(.failure(IvgidApiError.documentWriteError))
                } else {
                    print("Delete idList from Profile successfully updated")
                    return promise(.success(aparcel))
                }
            }
        }
    }
    
    
    /**
     Perform data model upgrades
     */
    func getParcel() -> Future<Bool, IvgidApiError> {
        print("loading parcel for \(String(describing: self.profileData.profile.parcelNum))")
        
        return Future { promise in
            guard let parcelId = self.profileData.profile.parcelNum else {
                  print("UserState.getParel() error. profile.parcelNum not set" )
                  return promise(.failure(IvgidApiError.documentNotFound))
              }

            let db = Firestore.firestore()
            let docRef = db.collection("parcels").document(parcelId)
            
            docRef.getDocument { (document, error) in
                if let document = document, document.exists {
                    let dataDescription = document.data().map(String.init(describing:)) ?? "nil"
                    print("Parcel found. Document data: \(dataDescription)")
                    do {
                        let newParcel = try document.data(as: Parcel.self)
                        if let p = newParcel {
                            self.parcel = p
                            return promise(.success(true))
                        }
                    } catch let err {
                        print("Converting parcel to Parcel failed with \(err)")
                        return promise(.failure(IvgidApiError.unknownError))
                    }
                } else {
                    print("Parcel not found")
                    return promise(.failure(IvgidApiError.documentNotFound))
                }
            }
        }
    }

    
    func cardAlreadyOwned(cardCode: String) -> Bool {
        return true
    }
    
    func addNewId(id: IdentityDataItem, completion: (() -> Void)? = nil) {
        print("addNewId to IDList")
        var newId = id
        if newId.idType == .dayUsePass {
            newId.setDefaultValidDates()
        }
        // Append to our list of IDs
        self.parcel?.photoIds?.append(newId)
        self.updateIdList()
        // Add id-owner entry in DB
        let ivgidIdsBD = IvgidIdsBD()
        ivgidIdsBD.addIdEntry(idCode: id.barcodeText, idOwner: self.profileData.profile.id)
        // First we store the image. Using the encoded text as the filename
        ImageHelper.store(image: id.idPic!, forKey: getIvgidIdPicKey(userId: self.profileData.profile.id, code: newId.barcodeText), withStorageType: .cloudAndFileSystem)
        {
            if let handler = completion {
                handler()
            }
        }
    }
    
    func getIvgidIdPicKey(userId: String, code: String) -> String {
        return "\(userId)/idpics/\(code).jpg"
    }
    
    /**
     Update the ID list in the profile
     */
    func updateIdList() {
        print("UserState.updateIdList")
        saveParcel()
    }
    
    func setDefaultId(id: IdentityDataItem) {
        self.profileData.profile.idList?.insert(id, at: 0)
    }
    
    func removeIdCard(forIndex theIndex: Int) {
        guard var idlist = parcel?.photoIds else {
            print("UserState.removeIdCard error. parcel.photoIds is nil")
            return
        }
        let item: IdentityDataItem = idlist.remove(at: theIndex)
        // Remove the ID photo from the disc
        DataHelper.removeFile(forkey: getIvgidIdPicKey(userId: profileData.profile.id, code: item.barcodeText))
        // Update ID list in the cloud
        self.updateIdList()
        // Remove the ivgidIds owner entry in the cloud
        let ivgidIdsBD = IvgidIdsBD()
        ivgidIdsBD.removeIdEntry(idCode: item.barcodeText)
    }
    
    func hasId(idtext: String) -> Bool {
        // If this ID is already in the ID list, set some published var like isImportingExistingId
        guard let idlist = parcel?.photoIds else {
            print("UserState.removeIdCard error. parcel.photoIds is nil")
            return false
        }
        if idlist.firstIndex(where: {$0.barcodeText == idtext}) != nil {
            // The ID is already in the list, replace it
            return true
        }
        return false
    }
    
    func loadMyIds() {
        print("Loading IDs")
        if parcel == nil || parcel?.photoIds == nil {
            print("UserState.loadMyIds error. parcel.photoIds is nil")
            return
        }
        for (index, id) in parcel!.photoIds!.enumerated() {
            print("name: \(id.name)")
            print("barcodeText: \(id.barcodeText)")
            let imageKey = self.getIvgidIdPicKey(userId: profileData.profile.id, code: id.barcodeText)
            ImageHelper.retrieveImage(forKey: imageKey, inStorageType: .cloudAndFileSystem)
                .flatMap { result -> Future<UIImage, ImageError> in
                    return Future { promise in
                        return promise(.success(result))
                    }
            }
            .sink(receiveCompletion: { error in
                switch error {
                case .failure(let error):
                    print("Get id pic failed: \(String(describing: error))")
                    
                case .finished:
                    print("loadMyIds.retrieveImage SINK finished")
                }
            }, receiveValue: { result in
                print("loadMyIds. Got image result for key: \(imageKey)")
                DispatchQueue.main.async {
                    self.parcel?.photoIds![index].idPic = result
                }
                //self.subscriptions.removeAll()
            })
                .store(in: &self.subscriptions)
        }
        print("Done loading IDs")
    }
    
    
    func signOut () -> Bool {
        do {
            try Auth.auth().signOut()
            self.loggedIn = false
            return true
        } catch {
            return false
        }
    }
    
    /**
     Saves the initial profile after a user goes through the welcome workflow
     */
    func saveProfile(welcomeData: WelcomeData) {
        self.profileData.profile.firstname = welcomeData.licenseData.firstName
        self.profileData.profile.lastname = welcomeData.licenseData.lastName
        self.profileData.profilePic = welcomeData.profilePhoto
        self.profileData.idPic = welcomeData.idPhoto
        self.profileData.profile.userType = welcomeData.userType
        self.profileData.profile.hair = welcomeData.licenseData.hair
        self.profileData.profile.eye = welcomeData.licenseData.eye
        self.profileData.profile.height = welcomeData.licenseData.height
        self.profileData.profile.addressObj = Address(id: profileData.email, addrLine1: welcomeData.licenseData.street1, addrLine2: welcomeData.licenseData.street2,  zipcode: welcomeData.licenseData.zipcode, city: welcomeData.licenseData.city, state: welcomeData.licenseData.state)
        self.profileData.profile.idcode = welcomeData.idCodeText
        self.profileData.identityData = welcomeData.identityData
        self.profileData.profile.version = Bundle.main.longVersionNumber
        
        // If the user is a resident with an ID card, add the card to the local list
        if !welcomeData.idCodeText.isEmpty && welcomeData.idPhoto != nil {
            let newId = IdentityDataItem(barcodeText: welcomeData.idCodeText, name: "\(profileData.profile.firstname) \(profileData.profile.lastname)", idType: welcomeData.identityData.convertToIdType(), primary: true, idPic: welcomeData.idPhoto)
            self.addNewId(id: newId)
            self.profileData.saveProfile(id: newId)
        }
        else {
            self.profileData.saveProfile(id: nil)
        }
        
    }
    
}

