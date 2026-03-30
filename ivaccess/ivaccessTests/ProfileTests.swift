//
//  ProfileTests.swift
//  ivaccessTests
//
//  Created by Chad Beaulac on 7/22/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import XCTest
@testable import ivaccess

import Firebase
import Combine
import FirebaseFirestore
import FirebaseFirestoreSwift

class ProfileTests : XCTestCase {
    
    private var subscriptions = Set<AnyCancellable>()
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }
    
    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        //self.clearFirestore()
    }
    
    func testAddIdEntry() throws {
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        let exp = self.expectation(description: "Waiting for async operation")
        
        let ivgidIdBD = IvgidIdsBD()
        ivgidIdBD.addIdEntry(idCode: "ID-code", idOwner: "user-login-id")
            .sink(receiveCompletion: { error in
                switch error {
                case .failure(let error):
                    print("Add ID failed: \(String(describing: error))")
                    XCTFail()
                case .finished:
                    print("SINK finished")
                    exp.fulfill()
                }
            }, receiveValue: { result in
                print("Got result")
            })
            .store(in: &self.subscriptions)
        
        self.waitForExpectations(timeout: 3, handler: nil)
        
    }
    
    
    func testUpgradeProfile() throws {
        // Setup for upgrade
        // Create a legacy profile
        let exp = self.expectation(description: "Waiting for async operation")
        let userId = "legacy-user-id"
        let idEncodedText = "id-encoded-text"
        let ivgidIdBD = IvgidIdsBD()
        ivgidIdBD.addIdEntry(idCode: idEncodedText, idOwner: userId)
        
        self.createLegacyProfile(userId: userId)
            .flatMap { _ in
                return ivgidIdBD.addIdEntry(idCode: idEncodedText, idOwner: userId)
        }
        .flatMap { _ in
            return Future<Bool, IvgidApiError> { promise in
                return promise(.success(true))
            }
        }
        .sink(receiveCompletion: { error in
            switch error {
            case .failure(let error):
                print("Create legacy profile failed: \(String(describing: error))")
                XCTFail()
            case .finished:
                print("SINK finished")
                exp.fulfill()
            }
        }, receiveValue: { result in
            print("Got result")
        })
            .store(in: &self.subscriptions)
        // Wait for legacy profile to get created
        self.waitForExpectations(timeout: 7, handler: nil)
        //
        // Setup is complete. We have a legacy profile with IdOwner entrn also.
        // Now let's do the automatic version upgrade and assert the new
        // model is as we expect.
        //
        let ustate = UserState()
        let parcelId = "parcel1234"
        // profile.id must be set to do getProfile()
        ustate.profileData.profile.id = userId
        // Get the profile from the DB
        self.getProfile(profileData: ustate.profileData)
        
        let exp2 = self.expectation(description: "Waiting for async operation")

        ustate.performUpgrade(parcelId: parcelId)
            .sink(receiveCompletion: { error in
                switch error {
                case .failure(let error):
                    print("test performUpgrade profile failed: \(String(describing: error))")
                    exp2.fulfill()
                case .finished:
                    print("test performUpgrade SINK finished")
                    exp2.fulfill()
                }
            }, receiveValue: { result in
                print("test performUpgrade Got result")
            })
            .store(in: &ustate.subscriptions)
        self.waitForExpectations(timeout: 7, handler: nil)
        
    }
    
    fileprivate func getProfile(profileData: ProfileData) {
        let exp = self.expectation(description: "Waiting for getProfile")
        
        profileData.getProfile()
            .flatMap { profile -> Future<Bool, IvgidApiError> in
                return Future { promise in
                    return promise(.success(true))
                }
        }
            //        .flatMap { versionUpdated -> Future<Bool, IvgidApiError> in
            //            return self.getParcel()
            //        }
            .sink(receiveCompletion: { error in
                switch error {
                case .failure(let error):
                    print("test Get Profile Failed: \(String(describing: error))")
                    XCTFail()
                case .finished:
                    print("test getProfile SINK finished")
                    exp.fulfill()
                }
            }, receiveValue: { result in
                print("Got Profile result as value: \(result)")
                // If version is empty and the user is a resident,
                // goto version upgrade page
                //self.subscriptions.removeAll()
            })
            .store(in: &self.subscriptions)
        
        self.waitForExpectations(timeout: 7, handler: nil)
    }
    
    func createLegacyProfile(userId: String) -> Future<Bool, IvgidApiError>
    {
        print("createLegacyProfile")
        let docData: [String: Any] = [
            "addressObj": [
                "addrLine1": "123 Main Street",
                "addrLine2": "",
                "city": "Incline Village",
                "state": "NV",
                "zipcode": "894518530",
            ],
            "email": "chad.beaulac@inclinevillagetech.com",
            "eye": "BLU",
            "firstname": "Chad",
            "hair": "BROWN",
            "height": "6`01``",
            "id": userId,
            "idcode": "13540111",
            "lastname": "Beaulac",
            "idList": [
                [
                    "barcodeText": "13540111",
                    "idType": 0,
                    "name": "Chad Beaulac",
                    "primary": true
                ],
                [
                    "barcodeText": "45025",
                    "idType": 2,
                    "name": "Beaulac 1",
                    "primary": false
                ]
            ],
            "userType": "ALL_ACCESS_ID"
        ]
        return Future { promise in
            do {
                let db = Firestore.firestore()
                let _ = try db.collection("users").document(userId).setData(docData) { err in
                    if let err = err {
                        print("Error writing legacy profile document: \(err)")
                        return promise(.failure(IvgidApiError.documentWriteError))
                        
                    } else {
                        print("Wrote IvgidId document successfully!")
                        return promise(.success(true))
                    }
                }
            }
            catch {
                print("There was an error while trying to an ID entry \(error.localizedDescription).")
                return promise(.failure(IvgidApiError.unknownError))
            }
        }
    }
    
    
    func testCreateOneProfile() throws {
        // Create a legacy profile
        let exp = self.expectation(description: "Waiting for async operation")
        let userId = "legacy-user-id"
        let idEncodedText = "id-encoded-text"
        let ivgidIdBD = IvgidIdsBD()
        ivgidIdBD.addIdEntry(idCode: idEncodedText, idOwner: userId)
        
        self.createLegacyProfile(userId: userId)
            .flatMap { _ in
                return ivgidIdBD.addIdEntry(idCode: idEncodedText, idOwner: userId)
        }
        .flatMap { _ in
            return Future<Bool, IvgidApiError> { promise in
                return promise(.success(true))
            }
        }
        .sink(receiveCompletion: { error in
            switch error {
            case .failure(let error):
                print("Create legacy profile failed: \(String(describing: error))")
                XCTFail()
            case .finished:
                print("SINK finished")
                exp.fulfill()
            }
        }, receiveValue: { result in
            print("Got result")
        })
            .store(in: &self.subscriptions)
        // Wait for legacy profile to get created
        self.waitForExpectations(timeout: 7, handler: nil)
    }
    
    func addOneProfile(profileData: ProfileData, anId: IdentityDataItem) {
        let exp = self.expectation(description: "Waiting for addOneProfile")
        profileData.doCreateProfile()
            .sink(receiveCompletion: { error in
                switch error {
                case .failure(let error):
                    print("Add Profile failed: \(String(describing: error))")
                    XCTFail()
                case .finished:
                    print("addOneProfile SINK finished")
                    exp.fulfill()
                }
            }, receiveValue: { result in
                print("Got result")
            })
            .store(in: &self.subscriptions)
        
        self.waitForExpectations(timeout: 5, handler: nil)
    }
    
}


