//
//  GetImageCoordinator.swift
//  ivaccess
//
//  Created by Chad Beaulac on 5/3/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
class GetImageCoordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
    var photoData: PhotoDataObservable
    
    init(photoData: PhotoDataObservable) {
        self.photoData = photoData
    }
    
    func imagePickerController(_ picker: UIImagePickerController,
                               didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        guard let unwrapImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage else { return }
        print("GetImageCoordinator got an image")
        let fixedImage = unwrapImage.fixedOrientation()
        // Set results back on main thread so views update properly
        DispatchQueue.main.async {
            self.photoData.photoDataVal.isShown = false
            self.photoData.completionHandler(fixedImage!)
        }
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        photoData.photoDataVal.isShown = false
    }
}
