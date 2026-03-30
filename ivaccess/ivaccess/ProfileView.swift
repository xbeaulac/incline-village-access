//
//  ProfileView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/1/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var userState: UserState
    @State var isShowingPicChooser: Bool = false
    @State var isShowingSignOutAlert: Bool = false
    @ObservedObject var photoData = PhotoDataObservable()
    @ObservedObject var profileData: ProfileData
    
    func handleProfilePic(uiImage: UIImage) {
        print("ProfileView.handleProfilePic \(uiImage)")
        self.userState.profileData.updateProfile(pic: uiImage)
        self.isShowingPicChooser = false
        self.userState.isShowingTabs = true
    }
    
    var body: some View {
        
        return
            ScrollView {
                ZStack {
                    VStack(spacing: 0) {
                        HStack {
                            if userState.profileData.profilePic == nil {
                                ZStack {
                                    Circle()
                                        .frame(width: 100, height: 100)
                                        .foregroundColor(.gray)
                                    Image(systemName: "camera")
                                        .imageScale(.large)
                                        .foregroundColor(.white)
                                }
                            } else {
                                Image(uiImage: userState.profileData.profilePic!)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 100, height: 100)
                                    .clipShape(Circle())
                                    .rotation3DEffect(photoData.photoDataVal.sourceType == .camera ? .degrees(180) : .degrees(0), axis: (x: 0, y: 1, z: 0))
                            }
                            VStack(spacing: 0) {
                                VStack(alignment: .leading) {
                                    Text(userState.profileData.profile.name)
                                        .font(.custom("Manrope-Bold", size: 32))
                                        .padding(.horizontal)
                                    if userState.profileData.profile.userType == .guest {
                                        Text("Guest")
                                            .font(.custom("Manrope-Bold", size: 24))
                                            .padding(.horizontal)
                                            .foregroundColor(.green)
                                    } else if userState.profileData.profile.userType == .allAccessId {
                                        Text("All Access Resident")
                                            .font(.custom("Manrope-Bold", size: 24))
                                            .padding(.horizontal)
                                            .foregroundColor(.blue)
                                    } else if userState.profileData.profile.userType == .restrictedAccessId {
                                        Text("Restricted Access Resident")
                                            .font(.custom("Manrope-Bold", size: 24))
                                            .padding(.horizontal)
                                            .foregroundColor(.blue)
                                    }
                                }
                            }
                            Spacer()
                        }
                        .padding(.leading)
                        Divider()
                            .padding()
                        VStack {
                            HStack {
                                Text("Email")
                                    .font(.custom("Manrope-Light", size: 20))
                                    .padding(.leading)
                                Spacer()
                            }
                            HStack {
                                Text(userState.profileData.profile.email ?? "")
                                    .font(.custom("Manrope-Regular", size: 24))
                                    .padding(.horizontal)
                                    .foregroundColor(userState.profileData.profile.userType == .guest ? .green : .blue)
                                Spacer()
                            }
                        }
                        .padding(.bottom)
                        VStack {
                            HStack {
                                Text("Profile Identity Code")
                                    .font(.custom("Manrope-Light", size: 20))
                                    .padding(.leading)
                                Spacer()
                            }
                            Image(uiImage: generateQRCode())
                                 .interpolation(.none)
                                 .resizable()
                                 .scaledToFit()
                                 .frame(width: UIScreen.screenWidth*0.45, height: UIScreen.screenHeight*0.24)
                        }.padding(.bottom)
                        VStack {
                            HStack {
                                Text("Address")
                                    .font(.custom("Manrope-Light", size: 20))
                                    .padding(.leading)
                                Spacer()
                            }
                            HStack {
                                Text(userState.profileData.profile.addressObj?.addrLine1 ?? "")
                                    .font(.custom("Manrope-Regular", size: 24))
                                    .padding(.horizontal)
                                    .foregroundColor(userState.profileData.profile.userType == .guest ? .green : .blue)
                                Spacer()
                            }
                            if self.profileData.profile.addressObj?.addrLine2 != "" {
                                HStack {
                                    Text(userState.profileData.profile.addressObj?.addrLine2 ?? "")
                                        .font(.custom("Manrope-Regular", size: 24))
                                        .padding(.horizontal)
                                        .foregroundColor(userState.profileData.profile.userType == .guest ? .green : .blue)
                                    Spacer()
                                }
                            }
                            HStack {
                                Text(userState.profileData.profile.addressObj?.city ?? "")
                                    .font(.custom("Manrope-Regular", size: 24))
                                    .padding(.horizontal)
                                    .foregroundColor(userState.profileData.profile.userType == .guest ? .green : .blue)
                                Spacer()
                            }
                            HStack {
                                Text(userState.profileData.profile.addressObj?.state ?? "")
                                    .font(.custom("Manrope-Regular", size: 24))
                                    .padding(.horizontal)
                                    .foregroundColor(userState.profileData.profile.userType == .guest ? .green : .blue)
                                Spacer()
                            }
                            HStack {
                                Text(userState.profileData.profile.addressObj?.zipcode ?? "")
                                    .font(.custom("Manrope-Regular", size: 24))
                                    .padding(.horizontal)
                                    .foregroundColor(userState.profileData.profile.userType == .guest ? .green : .blue)
                                Spacer()
                            }
                        }
                        .padding(.bottom)
                        VStack {
                            HStack {
                                Text("Parcel ID")
                                    .font(.custom("Manrope-Light", size: 20))
                                    .padding(.leading)
                                Spacer()
                            }
                            HStack {
                                Text(userState.profileData.profile.parcelNum ?? "")
                                    .font(.custom("Manrope-Regular", size: 24))
                                    .padding(.horizontal)
                                    .foregroundColor(userState.profileData.profile.userType == .guest ? .green : .blue)
                                Spacer()
                            }
                        }
                        Spacer()
                        //                    Button(action: {
                        //                        self.isShowingSignOutAlert = true
                        //                    }) {
                        //                        Text("Sign Out")
                        //                            .font(.custom("Manrope-Semibold", size: 16))
                        //                            .foregroundColor(.red)
                        //                            .padding(.bottom, 90)
                        //                    }
                        //                    .alert(isPresented: $isShowingSignOutAlert) {
                        //                        Alert(title: Text("Are you sure you want to sign out?"), primaryButton: .default(Text("Cancel")), secondaryButton: .destructive(Text("Sign Out").foregroundColor(.red), action: ({
                        //                            self.userState.settings.username = ""
                        //                            self.userState.signOut();
                        //                        })))
                        //                    }
                    }
                    if self.isShowingPicChooser {
                        PicChooserParent(isShowingPicChooser: $isShowingPicChooser, photoData: photoData)
                        
                    }
                }.onAppear {
                    self.photoData.completionHandler = self.handleProfilePic
                }
        }
    }
    
    func generateQRCode() -> UIImage {
        let context = CIContext()
        let filter = CIFilter.qrCodeGenerator()
        let profileQr = ProfileQr()

        let profileQrCode = ProfileQrCode(id: profileData.profile.id, parcelId: profileData.profile.parcelNum ?? """
            {"id": "unknown", "parcelId: "unknown"}
            """)
        let data = profileQr.getProfileQrData(profileQrCode: profileQrCode)
         filter.setValue(data, forKey: "inputMessage")
         
         if let outputImage = filter.outputImage {
             if let cgimg = context.createCGImage(outputImage, from: outputImage.extent) {
                 return UIImage(cgImage: cgimg)
             }
         }
         
         return UIImage(systemName: "xmark.circle") ?? UIImage()
     }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        let us = UserState()
        us.profileData.profile.firstname = "Xander"
        return ProfileView(profileData: us.profileData).environmentObject(us)
    }
}
