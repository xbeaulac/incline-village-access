//
//  AddNewIDData.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/22/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
import Combine

final class AddNewIDData: ObservableObject {
    @Published var photoData = PhotoDataObservable()
    @Published var newIDPage: NewIDPages = .name
    @Published var name = ""
    @Published var identityData = IdentityData.default
    @Published var addingDuplicate = false
    @Published var photo: UIImage?
    
    var subscriptions = Set<AnyCancellable>()
}
