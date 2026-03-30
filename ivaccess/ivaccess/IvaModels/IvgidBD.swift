//
//  ParcelBD.swift
//  ivaccess
//
//  Created by Chad Beaulac on 7/22/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
import Combine
import Firebase
import FirebaseFirestore


class IvgidBD : IvgidInterface  {
    
    func getParcel(parcelId: String, userId: String) -> Future<Parcel, IvgidApiError> {
        return Future { promise in
            return promise(.failure(IvgidApiError.notImplemented))
        }
    }
    
    
    func getParcel(parcelId: String) -> Future<Parcel, IvgidApiError> {
        return Future { promise in
            return promise(.failure(IvgidApiError.notImplemented))
        }
    }
    
    func reportSuspiciousUsage() {
        
    }
    
    func getParcelImpl(parcelId: String) -> Future<Parcel, IvgidApiError> {
        print("loading parcel for parcelId: \(parcelId)")
        return Future { promise in
            let db = Firestore.firestore()
            let docRef = db.collection("parcels").document(parcelId)
            
            docRef.getDocument { (document, error) in
                if let document = document, document.exists {
                    let dataDescription = document.data().map(String.init(describing:)) ?? "nil"
                    print("Profile found. Document data: \(dataDescription)")
                    do {
                        let newParcel = try document.data(as: Parcel.self)
                        if let p = newParcel {
                            return promise(.success(p))
                        }
                        return promise(.failure(IvgidApiError.documentNotFound))
                    } catch let err {
                        print("Converting parcel to Parcel failed with \(err)")
                        return promise(.failure(IvgidApiError.documentConversionError))
                    }
                } else {
                    print("Profile not found")
                    return promise(.failure(IvgidApiError.documentNotFound))
                }
            }
        }
    }
    
    func addIdEntry(idCode: String, idOwner: String) {
        do {
            let db = Firestore.firestore()
            let _ = try db.collection("ivgidIds").document(idCode).setData(from: IvgidIdOwner(owner: idOwner)) { err in
                if let err = err {
                    print("Error writing IvgidIds document: \(err)")
                } else {
                    print("Wrote IvgidId document successfully!")
                }
            }
        }
        catch {
            print("There was an error while trying to an ID entry \(error.localizedDescription).")
        }
    }
    
    func removeIdEntry(idCode: String) {
        let db = Firestore.firestore()
        let _ = try db.collection("ivgidIds").document(idCode).delete() { err in
            if let err = err {
                print("Error removing ivgidIds document: \(err)")
            } else {
                print("Removed ivgidIds document with key \(idCode)")
            }
        }
    }
}
