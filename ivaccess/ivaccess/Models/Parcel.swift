//
//  Parcel.swift
//  ivaccess
//
//  Created by Daniel Weimer on 7/20/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import Foundation

public struct Parcel : Codable, Identifiable {
    public var id : String
    var physicalLocation : Address?   // Move to Address
    //var unitsOnParcel : UInt8
    //var chargeableUnits : UInt8
    //var recFee : Double
    //var singleIssuanceValue : Double
    //var standardRecPrivilegeIssuances : UInt8
    //var issuancesInUse : UInt8
    //var remainingIssuances : UInt8
    
    // Array of Owners
    //var Owners : [String]
    
    
    // Array of Photo IDs
    var photoIds: [IdentityDataItem]? = []
    
    // Array of Punch Cards
    var punchcards: [IdentityDataItem]? = []
    var validated : Bool
    
    enum CodingKeys: String, CodingKey {
        case id
        case physicalLocation
        case photoIds
        case punchcards
        case validated
    }
    
    init(parcelNumber: String, physicalLocation: Address?) {
        self.id=parcelNumber
        self.physicalLocation = physicalLocation
        self.validated = false
    }
}
