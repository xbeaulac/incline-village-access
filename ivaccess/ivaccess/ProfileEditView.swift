//
//  ProfileEditView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 7/19/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct ProfileEditView: View {
    @EnvironmentObject private var userState: UserState
    @Binding var isShowingPicChooser: Bool
    @State var isShowingScanner: Bool = false
    @State var isShowingSignOutAlert: Bool = false
    @ObservedObject var photoData = PhotoDataObservable()
    @ObservedObject var profileData: ProfileData
    
    func handleProfilePic(uiImage: UIImage) {
        print("ProfileView.handleProfilePic \(uiImage)")
        self.userState.profileData.updateProfile(pic: uiImage)
        self.isShowingPicChooser = false
        self.userState.isShowingTabs = true
    }
    
    //completion handler for changing parcel
    func scannerCompletionHandler(_ scannedText: String) {
        print(scannedText)
    }
    
    var body: some View {
        VStack {
            if isShowingScanner {
                ScannerView(isShowingScanner: $isShowingScanner, completionHandler: scannerCompletionHandler)
                    .edgesIgnoringSafeArea(.bottom)
            } else {
                VStack(spacing: 0) {
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(spacing: 5) {
                            Button(action: {
                                self.isShowingPicChooser = true
                            }) {
                                Text("Change Profile Pic")
                                    .font(.custom("Manrope-Light", size: 20))
                            }
                            if userState.profileData.profilePic == nil {
                                Button(action: {
                                    withAnimation {
                                        self.isShowingPicChooser = true
                                    }
                                }) {
                                    ZStack {
                                        Circle()
                                            .frame(width: 100, height: 100)
                                            .foregroundColor(.gray)
                                        Image(systemName: "camera")
                                            .imageScale(.large)
                                            .foregroundColor(.white)
                                    }
                                }
                                
                            } else {
                                Image(uiImage: userState.profileData.profilePic!)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 100, height: 100)
                                    .clipShape(Circle())
                                    .rotation3DEffect(photoData.photoDataVal.sourceType == .camera ? .degrees(180) : .degrees(0), axis: (x: 0, y: 1, z: 0))
                                    .onTapGesture {
                                        withAnimation {
                                            self.isShowingPicChooser = true
                                        }
                                }
                            }
                        }
                        .padding(.bottom)
                        VStack {
                            Divider()
                                .padding(.horizontal)
                            HStack {
                                Text("Name")
                                    .font(.custom("Manrope-Light", size: 20))
                                    .padding(.leading)
                                Spacer()
                                TextField("Parcel ID", text: $profileData.profile.name)
                                    .textContentType(.name)
                                    .font(.custom("Manrope-Light", size: 20))
                                    .frame(width: UIScreen.screenWidth/3*2)
                                    .padding(.leading, 5)
                                    .padding(.vertical, 5)
                                    .background(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 0.85))
                            }
                            HStack {
                                Text("Parcel ID")
                                    .font(.custom("Manrope-Light", size: 20))
                                    .padding(.leading)
                                Spacer()
                                //                        TextField("Parcel ID", text: $profileData.profile.parcelNum ?? "")
                                //                            .keyboardType(.numberPad)
                                //                            .font(.custom("Manrope-Light", size: 20))
                                //                            .frame(width: UIScreen.screenWidth/3*2)
                                //                            .padding(.leading, 5)
                                //                            .padding(.vertical, 5)
                                //                            .background(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 0.85))
                                Button(action: {
                                    print("change parcel ID")
                                }) {
                                    HStack {
                                        Text("Change")
                                            .font(.custom("Manrope-Light", size: 20))
                                        Spacer()
                                    }
                                    .frame(width: UIScreen.screenWidth/3*2)
                                }
                            }
                            Divider()
                                .padding(.horizontal)
                        }
                        .padding(.bottom)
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
                            HStack {
                                Text(userState.profileData.profile.addressObj?.addrLine2 ?? "")
                                    .font(.custom("Manrope-Regular", size: 24))
                                    .padding(.horizontal)
                                    .foregroundColor(userState.profileData.profile.userType == .guest ? .green : .blue)
                                Spacer()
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
                        Spacer()
                        Button(action: {
                            self.isShowingSignOutAlert = true
                        }) {
                            Text("Sign Out")
                                .font(.custom("Manrope-Semibold", size: 16))
                                .foregroundColor(.red)
                                .padding(.bottom, 90)
                        }
                        .alert(isPresented: $isShowingSignOutAlert) {
                            Alert(title: Text("Are you sure you want to sign out?"), primaryButton: .default(Text("Cancel")), secondaryButton: .destructive(Text("Sign Out").foregroundColor(.red), action: ({
                                self.userState.settings.username = ""
                                self.userState.signOut();
                            })))
                        }
                    }
                }
                .modifier(DismissingKeyboard())
            }
        }
    }
}

struct ProfileEditView_Previews: PreviewProvider {
    static var previews: some View {
        let us = UserState()
        us.profileData.profile.firstname = "Xander"
        return ProfileView(isShowingPicChooser: false, profileData: us.profileData).environmentObject(us)
    }
}

//funtion for making normal bindings into optional bindings
func ??<T>(lhs: Binding<Optional<T>>, rhs: T) -> Binding<T> {
    Binding(
        get: { lhs.wrappedValue ?? rhs },
        set: { lhs.wrappedValue = $0 }
    )
}
