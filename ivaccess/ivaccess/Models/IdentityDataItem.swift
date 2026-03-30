//
//  IdentityDataItem.swift
//  ivaccess
//
//  Created by Chad Beaulac on 5/7/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//
import Foundation
import SwiftUI

struct IdentityDataItem: Hashable, Codable {
    enum CodingKeys: String, CodingKey {
        case barcodeText
        case name
        case idType
        case primary
        case validStartDate
        case validThroughDate
    }
    
    var barcodeText: String
    var name: String
    var idType: IdType
    var primary: Bool = false
    var validStartDate: Date? = nil
    var validThroughDate: Date? = nil
    var idPic: UIImage?
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(barcodeText)
    }
    
    func convertToIdentityType() -> IdentityData.IdentityType {
        switch idType {
        case .allAccessPictureId:
            return IdentityData.IdentityType.allAccessPictureId
        case .restrictedAccessPictureId:
            return IdentityData.IdentityType.restrictedAccessPictureId
        case .allAccessPunchCard:
            return IdentityData.IdentityType.allAccessPunchCard
        case .restrictedAccessPunchCard:
            return IdentityData.IdentityType.restrictedAccessPunchCard
        case .dayUsePass:
            return IdentityData.IdentityType.dayUsePass
        default:
            return IdentityData.IdentityType.dayUsePass
            
        }
    }
    
    func getValidDateRangeString() -> String {
        let format = DateFormatter()
        format.dateFormat = "yyyy-MM-dd"
        if let validStartDate = validStartDate,
            let validThroughDate = validThroughDate {
            let start = format.string(from: validStartDate)
            let end = format.string(from: validThroughDate)
            return "\(start) - \(end)"
        }
        return ""
    }
    
    
    mutating func setDefaultValidDates() {
        if idType == .dayUsePass {
            let date = Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: Date())!
            let weekLater = Calendar.current.date(byAdding: .day, value: 7, to: date)
            
            validStartDate = date
            validThroughDate = weekLater
        }
    }
    
}

enum IdType: Int, Codable {
    case allAccessPictureId
    case restrictedAccessPictureId
    case allAccessPunchCard
    case restrictedAccessPunchCard
    case dayUsePass
}
