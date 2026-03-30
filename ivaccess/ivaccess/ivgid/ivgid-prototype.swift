//
//  ivgid-prototype.swift
//  ivaccess
//
//  Created by Daniel Weimer on 7/20/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import Foundation
import Combine

protocol IvgidInterface {
    func getParcel(parcelId:String, userId:String) -> Future<Parcel, IvgidApiError>
    func getParcel(parcelId:String) -> Future<Parcel, IvgidApiError>
    func reportSuspiciousUsage()
}

enum IvgidApiError: LocalizedError {
    case documentNotFound
    case documentWriteError
    case documentConversionError
    case parcelIdAlreadyExists
    case notImplemented
    case unknownError
}

