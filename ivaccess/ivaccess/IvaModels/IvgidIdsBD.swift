//
//  IvgidIdsBD.swift
//  ivaccess
//
//  Created by Xander Beaulac on 7/13/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
import Combine
import Firebase
import FirebaseFirestore


class IvgidIdsBD {
    
    func addIdEntry(idCode: String, idOwner: String) -> Future<Bool, IvgidApiError> {
        print("IvgidIdsBD.addIdEntry")
        return Future { promise in
            do {
                let db = Firestore.firestore()
                let _ = try db.collection("ivgidIds").document(idCode).setData(from: IvgidIdOwner(owner: idOwner)) { err in
                    if let err = err {
                        print("Error writing IvgidIds document: \(err)")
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
