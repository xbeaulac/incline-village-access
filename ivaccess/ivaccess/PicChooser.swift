//
//  PicChooser.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/5/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct PicChooser: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var photoData: PhotoDataObservable
    
    
    var body: some View {
        return ZStack {
            if photoData.photoDataVal.isShown {
                GetImageView(photoData: self.photoData)
                    .edgesIgnoringSafeArea(photoData.photoDataVal.sourceType == .camera ? .top : .bottom)
            } else {
                Rectangle()
                    .foregroundColor(.white)
                    .frame(width: UIScreen.screenWidth/3*2, height: UIScreen.screenHeight/3)
                    .cornerRadius(16)
                VStack {
                    Spacer()
                    Button(action: {
                        self.photoData.photoDataVal.sourceType = .camera
                        self.photoData.photoDataVal.isShown = true
                    }) {
                        Text("Take A Picture")
                            .font(.custom("Manrope-Semibold", size: 16))
                    }
                    Spacer()
                    Button(action: {
                        self.photoData.photoDataVal.sourceType = .photoLibrary
                        self.photoData.photoDataVal.isShown = true
                    }) {
                        Text("Use Photo Library")
                            .font(.custom("Manrope-Semibold", size: 16))
                    }
                    Spacer()
                }
                .frame(width: UIScreen.screenWidth/3*2, height: UIScreen.screenHeight/3)
            }
        }
    }
}

struct PicChooser_Previews: PreviewProvider {
    static var previews: some View {
        PreviewWrapper()
    }
    
    struct PreviewWrapper: View {
        @ObservedObject var photoData = PhotoDataObservable()
        
        var body: some View {
            return PicChooser(photoData: photoData)
        }
    }
}
