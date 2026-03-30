//
//  ivgid-firebase.swift
//  ivaccess
//
//  Created by Daniel Weimer on 7/20/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import Foundation
import Combine
import Firebase
// Implementation utilizes IVGID data loaded into the IVAccess Database

class IvgidFirebase : IvgidInterface {
    func getParcel(parcelId: String, userId: String) -> Future<Parcel, IvgidApiError> {
        return Future { promise in
            return promise(.success(Parcel(parcelNumber:parcelId, physicalLocation: Address())))
        }
    }
    
    func getParcel(parcelId: String) -> Future<Parcel, IvgidApiError> {
        return Future { promise in
            return promise(.success(Parcel(parcelNumber:parcelId, physicalLocation: Address())))
        }
    }
    
    func reportSuspiciousUsage() {
        
    }
}
