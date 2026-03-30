//
//  GetImageView.swift
//  ivaccess
//
//  Created by Chad Beaulac on 5/3/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//


import SwiftUI

struct GetImageView {
    var photoData: PhotoDataObservable
    
    func makeCoordinator() -> GetImageCoordinator {
        return GetImageCoordinator(photoData: photoData)
    }
}

extension GetImageView: UIViewControllerRepresentable {
    func makeUIViewController(context: UIViewControllerRepresentableContext<GetImageView>) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = photoData.photoDataVal.sourceType
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController,
                                context: UIViewControllerRepresentableContext<GetImageView>) {
        
    }
}

