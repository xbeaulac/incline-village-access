//
//  IvgidIdOwnerBD.swift
//  ivaccess
//
//  Created by Chad Beaulac on 7/12/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
import Combine
import Firebase
import FirebaseFirestore

class IvgidIdOwnerBD {
    
    func canScanCard(scannedText: String) -> Future<Bool, Never> {
         print("Seeing if a card is already owned for cardId:  \(String(describing: scannedText))")
         return Future { promise in
             let db = Firestore.firestore()
             let docRef = db.collection("ivgidIds").document(scannedText)
             
             docRef.getDocument { (document, error) in
                 if let document = document, document.exists {
                     print("Card with id \(scannedText) is already owned")
                     return promise(.success(false))
                 } else {
                     print("Card with id \(scannedText) is not already owned")
                     return promise(.success(true))
                 }
             }
         }
     }
}
