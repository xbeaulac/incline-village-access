//
//  ProfileQr.swift
//  ivaccess
//
//  Created by Chad Beaulac on 8/25/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

/// Handles encoding and decoding of ProfileQrCode struct
class ProfileQr {
    
    /**
     Encode a ProfileQrCode Struct
     
     - Parameter profileQrCode: The ProfileQrCode to Encode
     - Returns: Data
     */
    func getProfileQrData(profileQrCode: ProfileQrCode) -> Data {
        let jsonData: Data = DataHelper.encodeFromObj(obj: profileQrCode)
        return jsonData
    }
    
    /**
     Decode JSON into a ProfileQrCode Struct
     
     - Parameter jsonStr: The JSON representing a ProfileQrCode
     - Returns: Data or nil if decoding fails
     */
    func getProfileQr(jsonStr: String) -> ProfileQrCode? {
        if let qrCode = DataHelper.decodeFromString(jsonStr: jsonStr, as: ProfileQrCode.self) {
            return qrCode
        }
        return nil
    }
    
}

public struct ProfileQrCode: Codable, Identifiable {
    // This is the userId
    public var id: String
    public var parcelId: String
    
    public init(id: String,
                parcelId: String) {
        self.id = id
        self.parcelId = parcelId
    }
}
