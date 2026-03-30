//
//  ParcelRelationshipType.swift
//  ivaccess
//
//  Created by Daniel Weimer on 7/20/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import Foundation

// Currently known roles that a User can have with a Parcel
// Owners, RelativesOfOwner (granted privileges by Owner, and Agent (granted privilegs by Owner) can manage Punch Cards for the Parcel
// App Users can have relationships with multuple Parcels and have a distinct login if fir each parcel
// A User's picture ID is associated with one Parcel

enum ParcelRelationshipType {
    case Owner, ChildOfOwner, RelativeOfOwner, Agent, Guest
}

struct ParcelRelationship : Codable {
    
    // var user : User
    // var login : UInt8
    // var parcel : Parcel
    // var relationship : ParcelRelationshipType    // Must be made Decodable
    // var pass : Pass   // looks like CardOwner to be used
    // var startDate : Date
    // var endDate : Date

    
    init() {
        
    }
    
}
