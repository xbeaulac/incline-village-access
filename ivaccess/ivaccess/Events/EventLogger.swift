//
//  EventLogger.swift
//  ivaccess
//
//  Created by Daniel Weimer on 7/20/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import Foundation

import Firebase
import FirebaseFirestore
import FirebaseFirestoreSwift

class EventLogger {

    static let shared = EventLogger()

    static func LogPassEvent(passId:String, parcelId:String, fromUser:UInt8, toUser:UInt8) {
       Analytics.logEvent("transfer-pass", parameters: [
       "passId": passId as NSObject,
       "parcelId": parcelId as NSObject,
       "fromUser": fromUser as NSObject,
       "toUser": toUser as NSObject
    ])
    }
    
    // Just for testing to get working - needs to take arguments
    static func logPassTransfer() {
        Analytics.logEvent("transfer-pass", parameters: [
           "passId": "123456" as NSObject,
           "parcelId": "56789" as NSObject,
           "fromUser": "Dan" as NSObject,
            "toUser": "Chad" as NSObject
        ])
    }

}
