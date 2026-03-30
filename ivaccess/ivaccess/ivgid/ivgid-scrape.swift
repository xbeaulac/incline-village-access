//
//  ivgid-scrape.swift
//  ivaccess
//
//  Created by Daniel Weimer on 7/20/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import Foundation
import Combine
// IVGID implementation scrapes IVGID web site(s)

class IvgidScrape : IvgidInterface {
    func getParcel(parcelId:String, userId:String) -> Future<Parcel, IvgidApiError> {
        return Future { promise in
            return promise(.success(Parcel(parcelNumber:parcelId, physicalLocation: Address())))
        }
    }
    
    func getParcel(parcelId:String) -> Future<Parcel, IvgidApiError> {
        return Future { promise in
            return promise(.success(Parcel(parcelNumber:parcelId, physicalLocation: Address())))
        }
    }
    
    func reportSuspiciousUsage() {
        
    }
}

