//
//  NewIDPic.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/22/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct NewIDPic: View {
    @EnvironmentObject var userState: UserState
    @ObservedObject var newIdData: AddNewIDData
    @Binding var showMyIds: Bool
    @State var isShowingPicChooser = false
    
    func photoCompletionHandler(_ uiImage: UIImage) {
        newIdData.photo = uiImage
        print("Completing IVGID ID import\n" +
            "scanned text: \(self.userState.profileData.profile.idcode)\n" +
            "name: \(self.newIdData.name)\n" +
            "photo: \(String(describing: self.newIdData.photo))")
        self.newIdData.newIDPage = .scan
    }
    
    var body: some View {
        ZStack {
            VStack {
                HStack {
                    Button(action: {
                        withAnimation {
                            self.newIdData.newIDPage = .scan
                        }
                    }) {
                        Image(systemName: "chevron.left")
                            .resizable()
                            .scaledToFit()
                            .accentColor(.blue)
                            .frame(width: 16)
                            .padding(5)
                            .padding(.horizontal)
                    }
                    Spacer()
                }
                .frame(height: userState.headerHeight)
                Spacer()
                VStack {
                Text("Take A Picture For Your Pass")
                    .font(.custom("Manrope-Bold", size: 32))
                    .padding()
                Button(action: {
                    withAnimation {
                        self.isShowingPicChooser.toggle()
                    }
                }) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 36)
                            .foregroundColor(.blue)
                        HStack(spacing: 0) {
                            Text("Ok")
                                .foregroundColor(.white)
                                .font(.custom("Manrope-Bold", size: 28))
                                .multilineTextAlignment(.center)
                            Image(systemName: "camera")
                                .resizable()
                                .scaledToFit()
                                .foregroundColor(.white)
                                .frame(width: 32)
                                .padding(5)
                                .padding(.leading, 5)
                        }
                    }
                    .frame(width: UIScreen.screenWidth/3, height: UIScreen.screenHeight/12)
                    .shadow(radius: 10)
                    .padding(.vertical)
                }
                .buttonStyle(ShrinkingButtonStyle())
                }
                .padding(.bottom, 100)
                Spacer()
                
            }
            if self.isShowingPicChooser {
                PicChooserParent(isShowingPicChooser: $isShowingPicChooser, photoData: newIdData.photoData)
                    .shadow(radius: 10)
            }
        }.onAppear {
            self.newIdData.photoData.completionHandler = self.photoCompletionHandler
        }
    }
}

struct NewIDPic_Previews: PreviewProvider {
    static var previews: some View {
        NewIDPic(newIdData: AddNewIDData(), showMyIds: .constant(false))
        .environmentObject(UserState())
    }
}
