//
//  AddOtherIDData.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/24/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

final class AddOtherIDData: ObservableObject {
    @Published var photoData = PhotoDataObservable()
    @Published var newIDPage: OtherIDPages = .sides
    @Published var name = ""
    @Published var photo: UIImage?
}
