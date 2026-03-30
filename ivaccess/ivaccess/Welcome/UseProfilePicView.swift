//
//  UseProfilePicView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/18/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct UseProfilePicView: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var welcomeData: WelcomeData
    @State var isShowingPicChooser = false
    @ObservedObject var photoData = PhotoDataObservable()
    
    func handleProfilePic(uiImage: UIImage) {
        // This is the last step in the initial sign in process
        // We'll save the profile in the cloud and locally now
        self.isShowingPicChooser = false
        self.userState.currentPage = .myidQR
        self.userState.isShowingTabs = true
        self.welcomeData.profilePhoto = uiImage
        self.userState.parcel = welcomeData.parcel
        self.userState.saveProfile(welcomeData: welcomeData)
    }
    
    var body: some View {
                
        return ZStack {
            HStack {
                Spacer()
                VStack {
                    Spacer()
                    VStack {
                        Text("Take A Profile Pic?")
                            .font(.custom("Manrope-Bold", size: 32))
                        .foregroundColor(.white)
                        Text("You can either use your camera, or your photo library.")
                            .font(.custom("Manrope-Bold", size: 16))
                            .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                    }
                    .padding(.vertical)
                    Button(action: {
                        withAnimation {
                            self.isShowingPicChooser = true
                        }
                    }) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 36)
                                .foregroundColor(welcomeData.userType == .guest ? .green : .blue)
                            Text("Yes, Please!")
                                .foregroundColor(.white)
                                .font(.custom("Manrope-Bold", size: 28))
                                .multilineTextAlignment(.center)
                                .frame(width: UIScreen.screenWidth/4*3, height: UIScreen.screenHeight/5)
                        }
                        .frame(width: UIScreen.screenWidth/6*5, height: UIScreen.screenHeight/5)
                        .shadow(radius: 10)
                        .padding(.vertical)
                    }
                    .buttonStyle(ShrinkingButtonStyle())
                    Button(action: {
                        withAnimation {
                            self.userState.currentPage = .myidQR
                            self.userState.isShowingTabs = true
                            self.userState.saveProfile(welcomeData: self.welcomeData)
                        }
                    }) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 36)
                                .foregroundColor(welcomeData.userType == .guest ? .green : .blue)
                            Text("No, Thank you.")
                                .foregroundColor(.white)
                                .font(.custom("Manrope-Bold", size: 28))
                                .frame(width: UIScreen.screenWidth/4*3, height: UIScreen.screenHeight/5)
                        }
                        .frame(width: UIScreen.screenWidth/6*5, height: UIScreen.screenHeight/5)
                        .shadow(radius: 10)
                    }
                    .buttonStyle(ShrinkingButtonStyle())
                    Spacer()
                }
                Spacer()
            }
            VStack {
                HStack {
                    Button(action: {
                        withAnimation {
                            if self.welcomeData.userType != .guest {
                                self.welcomeData.welcomePage = .idpic
                            } else {
                                if self.welcomeData.chooseLicense == true {
                                    self.welcomeData.welcomePage = .license
                                } else {
                                    self.welcomeData.welcomePage = .address
                                }
                            }
                        }
                    }) {
                        Image(systemName: "chevron.left")
                            .resizable()
                            .scaledToFit()
                            .accentColor(.white)
                            .frame(width: 16)
                            .padding(5)
                            .padding(.horizontal)
                    }
                    Spacer()
                }
                Spacer()
            }
            if self.isShowingPicChooser {
                PicChooserParent(isShowingPicChooser: $isShowingPicChooser, photoData: photoData)
                    .shadow(radius: 10)
            }
        }.onAppear {
            self.photoData.completionHandler = self.handleProfilePic
        }
    }
}

struct UseProfilePicView_Previews: PreviewProvider {
    static var previews: some View {
        UseProfilePicView(welcomeData: WelcomeData()).environmentObject(UserState())
    }
}
