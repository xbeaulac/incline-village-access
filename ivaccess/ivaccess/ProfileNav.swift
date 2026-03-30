//
//  ProfileNav.swift
//  nike-orng
//
//  Created by Chad Beaulac on 1/22/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct ProfileNav: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var profileData: ProfileData
    @ObservedObject var photoData = PhotoDataObservable()
    @State var isShowingPicChooser = false
    
    func handleProfilePic(uiImage: UIImage) {
        print("ProfileView.handleProfilePic \(uiImage)")
        self.userState.profileData.updateProfile(pic: uiImage)
        self.isShowingPicChooser = false
        self.userState.isShowingTabs = true
    }
    
    var body: some View {
        ZStack {
            VStack {
                HStack {
                    if profileData.profilePage == .view {
                        Image("iva-icon256")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 64, height: 64)
                            .padding(.leading)
                        Text("Profile")
                            .font(.custom("Manrope-Bold", size: 32))
                        Spacer()
                    }
                    Button(action: {
                        withAnimation {
                            if self.profileData.profilePage == .view {
                                self.profileData.profilePage = .edit
                                self.userState.isShowingTabs = false
                            } else {
                                self.profileData.profilePage = .view
                                self.userState.isShowingTabs = true
                            }
                        }
                    }) {
                        if profileData.profilePage == .view {
                            Text("Edit")
                                .font(.custom("Manrope-Light", size: 20))
                                .padding()
                        } else {
                            Image(systemName: "chevron.left")
                                .resizable()
                                .scaledToFit()
                                .accentColor(.blue)
                                .frame(width: 16)
                                .padding(5)
                                .padding(.horizontal)
                        }
                    }
                    if profileData.profilePage == .edit {
                        Spacer()
                        Button(action: {
                            print("boom")
                        }) {
                            Text("Done")
                            .font(.custom("Manrope-Light", size: 20))
                            .padding()
                        }
                    }
                }
                .frame(height: self.userState.headerHeight)
                if userState.profileData.profilePage == .view {
                    ProfileView(profileData: userState.profileData)
                        .transition(.offset(x: -UIScreen.screenWidth))
                } else if userState.profileData.profilePage == .edit {
                    ProfileEditView(isShowingPicChooser: $isShowingPicChooser, profileData: userState.profileData)
                        .transition(.offset(x: -UIScreen.screenWidth))
                }
            }
            if self.isShowingPicChooser {
                PicChooserParent(isShowingPicChooser: $isShowingPicChooser, photoData: photoData)
                
            }
        }
        .onAppear {
                self.photoData.completionHandler = self.handleProfilePic
        }
    }
}

enum ProfilePages {
    case view
    case edit
}


struct ProfileNav_Previews: PreviewProvider {
    static var previews: some View {
        let us = UserState()
        return ProfileNav(profileData: us.profileData).environmentObject(us)
    }
}
