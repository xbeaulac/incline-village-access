//
//  WelcomeData.swift
//  ivaccess
//
//  Created by Chad Beaulac on 5/25/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
import Combine

final class WelcomeData: ObservableObject {
    @Published var welcomePage: WelcomePages = .who
    @Published var userType: UserEnum = .allAccessId
    @Published var photoData = PhotoDataObservable()
    @Published var newIDPage: NewIDPages = .name
    @Published var name = ""
    @Published var identityData = IdentityData.default
    @Published var addingDuplicate = false
    @Published var profilePhoto: UIImage?
    @Published var idPhoto: UIImage?
    
    var parcel: Parcel?
    var chooseLicense = false
    var idCodeText: String = ""
    var licenseData: LicenseData = LicenseData(firstName: "", lastName: "", hair: "", eye: "", height: "", street1: "", street2: "", city: "", state: "", zipcode: "", raw: "")

    var subscriptions = Set<AnyCancellable>()

}
