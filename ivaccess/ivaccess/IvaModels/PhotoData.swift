//
//  PhotoData.swift
//  ivaccess
//
//  Created by Chad Beaulac on 5/18/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

final class PhotoDataObservable: ObservableObject {
    @Published var photoDataVal = PhotoDataVal()
    // Callback handler closure
    var completionHandler: (_ uiImage: UIImage) -> Void = {_ in }
}

struct PhotoDataVal {
    var isShown: Bool = false
    var sourceType: UIImagePickerController.SourceType = .camera
}
