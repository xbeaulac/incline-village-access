//
//  IdentityData.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/7/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import Foundation
import Combine

struct IdentityData {
    
    var idTypeName: IdentityType
    
    static let `default` = Self(idTypeName: .allAccessPictureId)
    
    init(idTypeName: IdentityType = .allAccessPictureId) {
        self.idTypeName = idTypeName
    }
    
    enum IdentityType: String, CaseIterable {
        case allAccessPictureId = "All Access ID"
        case allAccessPunchCard = "All Access Punchcard"
        case restrictedAccessPictureId = "Restricted Access ID"
        case restrictedAccessPunchCard = "Restricted Access Punchcard"
        case dayUsePass = "Day Use Pass"
    }
    
    func convertToIdType() -> IdType {
        switch idTypeName {
        case .allAccessPictureId:
            return IdType.allAccessPictureId
        case .restrictedAccessPictureId:
            return IdType.restrictedAccessPictureId
        case .allAccessPunchCard:
            return IdType.allAccessPunchCard
        case .restrictedAccessPunchCard:
            return IdType.restrictedAccessPunchCard
        case .dayUsePass:
            return IdType.dayUsePass
        default:
            return IdType.dayUsePass
        }
    }

    func convertToIdCardTypeEnum() -> IdCardTypeEnum {
        switch idTypeName {
        case .allAccessPictureId:
            return IdCardTypeEnum.allAccessId
        case .restrictedAccessPictureId:
            return IdCardTypeEnum.restrictedAccessId
        case .allAccessPunchCard:
            return IdCardTypeEnum.allAccessPunchcardId
        case .restrictedAccessPunchCard:
            return IdCardTypeEnum.restrictedAccessPunchcardId
        case .dayUsePass:
            return IdCardTypeEnum.guest
        default:
            return IdCardTypeEnum.guest
        }
    }

}
