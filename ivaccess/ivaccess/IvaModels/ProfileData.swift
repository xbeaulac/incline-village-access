//
//  ProfileData.swift
//  nike-athlete-ios
//
//  Created by Chad Beaulac on 11/29/19.
//  Copyright © 2019 Incline Village Tech LLC. All rights reserved.
//

import Combine
import SwiftUI
import Firebase
import FirebaseFirestore

final class ProfileData: ObservableObject {
    @ObservedObject var userState: UserState
    @Published var profilePage: ProfilePages = .view
    // Profile is a generated model file
    //    @Published var profile = Profile(id: "", firstname: "", lastname: "", addressID: "", groupName: "")
    @Published var profile = Profile(id: "", firstname: "", lastname: "")
    @Published var profilePic: UIImage?
    @Published var idPic: UIImage?
    var email = ""
    var shouldRefresh = false
    var profilePicKey: String? {
        get {
            return "profiles/\(profile.id).jpg"
        }
    }
    
    var profileFound: Bool = false
    //var cognitoId: String = ""
    private var subscriptions = Set<AnyCancellable>()
    var identityData = IdentityData.default
    
    
    
    init(userState: UserState) {
        self.userState = userState
    }
    
    func getProfile() -> Future<Profile, IvgidApiError> {
        print("loading profile for \(String(describing: self.profile.id))")
        getLocalProfilePic()
        return Future { promise in
            let db = Firestore.firestore()
            let docRef = db.collection("users").document(self.profile.id)
            
            docRef.getDocument { (document, error) in
                if let document = document, document.exists {
                    let dataDescription = document.data().map(String.init(describing:)) ?? "nil"
                    print("Profile found. Document data: \(dataDescription)")
                    do {
                        let newProfile = try document.data(as: Profile.self)
                        if let p = newProfile {
                            self.profile = p
                        }
                    } catch let err {
                        print("Converting profile to Profile failed with \(err)")
                    }
                    
                    self.profileFound = true
                    return promise(.success(self.profile))
                } else {
                    print("Profile not found")
                    return promise(.failure(IvgidApiError.documentNotFound))
                }
            }
        }
    }
    
    func setNewProfilePic(pic: UIImage, completion: (() -> Void)? = nil) {
        print("setNewProfilePic setting pic")
        self.profilePic = pic
        guard let picKey = self.profilePicKey else {
            print("Can't set new profile pic. profile.id not set")
            return
        }
        ImageHelper.store(image: pic, forKey: picKey, withStorageType: .cloudAndFileSystem, completion: completion)
    }
    
    func getLocalProfilePic() {
        guard let picKey = self.profilePicKey else {
            print("Can't get profile pic. profile.id not set")
            return
        }
        ImageHelper.retrieveImage(forKey: picKey,
                                  inStorageType: .cloudAndFileSystem)
            .sink(receiveCompletion: { error in
                switch error {
                case .failure(let error):
                    print("Get profile pic failed: \(String(describing: error))")
                    
                case .finished:
                    print("SINK finished")
                }
            }, receiveValue: { result in
                print("Got image result for key: \(String(describing: self.profilePicKey))")
                DispatchQueue.main.async {
                    self.profilePic = result
                }
                //self.subscriptions.removeAll()
            })
            .store(in: &self.subscriptions)
    }
    
    // Save all contents of the profile to AWS and locally
    func saveProfile(id: IdentityDataItem?) {
        if let pic = profilePic {
            print("Setting new profile pic")
            self.setNewProfilePic(pic: pic)
        }
        doCreateProfile()
    }
    
    func updateProfile(pic: UIImage?) {
        if let pic = pic {
            print("Setting new profile pic")
            self.setNewProfilePic(pic: pic)
        }
        else {
            print("no profile pic passed in")
        }
        if self.profileFound {
            //self.doUpdateProfile(pic: pic)
            print("updateProfile stub")
        }
    }
    
    /**
     Create initial user profile.
     
     Details
     Use the Swift Combine Framework to coordinate asynchronous calls to AppSync in order to do the following.
     1. Create Address
     2. Create User Group
     3. Create Profile
     4. Create CardOwner for the users ID card
     */
    func doCreateProfile() -> Future<Profile, IvgidApiError> {
        return Future { promise in
            return self.createProfileFuture()
                .sink(receiveCompletion: { error in
                    switch error {
                    case .failure(let error):
                        print("Create Profile Failed: \(String(describing: error))")
                        return promise(.failure(IvgidApiError.documentWriteError))
                    //self.subscriptions.removeAll()
                    case .finished:
                        print("SINK finished")
                    }
                }, receiveValue: { result in
                    print("Stored profile with ID: \(self.profile.id)")
                    print("Got Profile create result as value: \(result)")
                    self.profileFound = true
                    return promise(.success(self.profile))
                    //self.subscriptions.removeAll()
                })
                .store(in: &self.subscriptions)
            
            print("Finished doCreateProfile")
        }
    }
    
    func addIdEntry() -> Future<Bool, IvgidApiError> {
        if profile.idcode != nil && !profile.idcode!.isEmpty {
            let ivgidIdsBD = IvgidIdsBD()
            return ivgidIdsBD.addIdEntry(idCode: profile.idcode!, idOwner: profile.id)
        }
        return Future { promise in
            print("ProfileData.addIdEntry failed")
            promise(.failure(IvgidApiError.documentWriteError))
        }
    }
    
    
    func createUserGroupFuture() -> Future<UserGroup, ProfileError> {
        let groupName = "\(self.profile.firstname)-\(self.profile.lastname)-group"
        let ugroup = UserGroup(id: groupName, groupType: GroupTypeEnum.residence)
        return Future { promise in
            return promise(.failure(ProfileError.createUserGroupFailed))
            
        }
    }
    
    struct ProfileIds {
        let addrId: String
        let userGroupId: String
    }
    
    enum ProfileError: LocalizedError {
        case appSyncClientNil
        case appSyncClientError
        case appSyncClientServerError
        case noIdFound
        case createUserGroupFailed
    }
    
    func createAddressFuture() -> Future<Address, ProfileError> {
        return Future { promise in
            return promise(.failure(ProfileError.createUserGroupFailed))
        }
    }
    
    func createProfileFuture() -> Future<Profile, IvgidApiError> {
        return Future { promise in
            
            do {
                let db = Firestore.firestore()
                
                let _ = try db.collection("users").document(self.profile.id).setData(from: self.profile) { err in
                    if let err = err {
                        print("Error writing document: \(err)")
                        return promise(.failure(IvgidApiError.documentWriteError))
                        
                    } else {
                        print("Document successfully written!")
                        return promise(.success(self.profile))
                    }
                }
            }
            catch {
                print("There was an error while trying to save a task \(error.localizedDescription).")
                return promise(.failure(IvgidApiError.unknownError))
            }
        }
    }
}

enum UserType {
    case allaccess
    case restrictedaccess
    case guest
}

struct UserAddress {
    var street1: String = ""
    var street2: String = ""
    var city: String = ""
    var state: String = ""
    var zipcode: String = ""
}
