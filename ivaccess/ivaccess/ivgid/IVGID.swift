//
//  IVGID.swift
//  ivaccess
//
//  Created by Daniel Weimer on 7/20/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import Foundation
import Combine

public class IVGID {
    var strategy : IvgidInterface
    
    func getParcel(parcelId:String, userId:String) -> Future<Parcel, IvgidApiError> {
        return Future { promise in
            return promise(.success(Parcel(parcelNumber:parcelId, physicalLocation: Address())))
        }
    }
    
    func reportSuspiciousUsage() {
        return strategy.reportSuspiciousUsage()
    }
    
    func setStrategy(ii:IvgidInterface) {
        strategy = ii
    }
    
    init() {
        strategy = IvgidMock()
    }
    
    init(s: IvgidInterface) {
        self.strategy=s
    }
}
