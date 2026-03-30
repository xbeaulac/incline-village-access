//
//  VersionUpgradeView.swift
//  ivaccess
//
//  Created by Chad Beaulac on 7/26/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
import Combine

struct VersionUpgradeView: View {
    @EnvironmentObject private var userState: UserState
    @State var parcelId: String = ""
    @State var error: Bool = false
    @State var errorText: String = ""
    @State var isShowingScanner = false
    let parcelURL = URL(string: "https://www.shopincline.com/PunchCards/ParcelLU.aspx")
    
    func scannerCompletionHandler(_ scannedText: String) {
        withAnimation {
            userState.currentPage = .myidQR
        }
    }
    
    var body: some View {
        VStack {
        if isShowingScanner == true {
            ScannerView(isShowingScanner: $isShowingScanner, completionHandler: scannerCompletionHandler)
                .edgesIgnoringSafeArea(.bottom)
        } else {
            ZStack {
                Image("beach1")
                    .resizable()
                    .scaledToFill()
                    .edgesIgnoringSafeArea(.all)
                    .frame(maxWidth: UIScreen.screenWidth, maxHeight: UIScreen.screenHeight)
                Rectangle()
                    .edgesIgnoringSafeArea(.all)
                    .foregroundColor(Color(red: .zero, green: .zero, blue: .zero, opacity: 0.45))
                
                VStack(spacing: 0) {
                    Text("Welcome to IVAccess")
                        .font(.custom("Manrope-Bold", size: 28))
                        .foregroundColor(.white)
                    Text("Version \(Bundle.main.longVersionNumber)")
                        .font(.custom("Manrope-Bold", size: 24))
                        .foregroundColor(.white)
                    Text(" ")
                    HStack {
                        Text("We have to connect your IVGID ID with its parcel")
                            .font(.custom("Manrope-Bold", size: 22))
                            .foregroundColor(.white)
                        Spacer()
                    }
                    Text(" ")
                    HStack {
                        Text("Option 1 - Enter parcel ID below and click Next")
                            .font(.custom("Manrope-Bold", size: 20))
                            .foregroundColor(.white)
                        Spacer()
                    }
                    VStack(spacing: 0) {
                        if error {
                            Text(errorText)
                                .font(.custom("Manrope-Bold", size: 15))
                                .foregroundColor(.red)
                        }
                        TextField("1234567890", text: $parcelId)
                            .keyboardType(.numberPad)
                            .textContentType(.telephoneNumber)
                            .font(.custom("Manrope-Light", size: 22))
                            .foregroundColor(self.parcelId == "" ? .gray : .black)
                            .frame(height: UIScreen.screenHeight/18)
                            .padding(.leading)
                            .background(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 0.85))
                            .padding(.vertical)
                        Button(action: {
                            UIApplication.shared.open(self.parcelURL!)
                        }) {
                            Text("If you don't know your parcel ID, ")
                                .font(.custom("Manrope-Regular", size: 18))
                                .foregroundColor(.white)
                                + Text("tap this")
                                    .font(.custom("Manrope-Regular", size: 18))
                                    .foregroundColor(.white)
                                    .underline()
                        }
                    }
                    Button(action: {
                        self.userState.performUpgrade(parcelId: self.parcelId)
                            .sink(receiveCompletion: { error in
                                switch error {
                                case .failure(let error):
                                    switch error {
                                    case .parcelIdAlreadyExists:
                                        DispatchQueue.main.async {
                                            self.errorText = "\(self.parcelId) already exists. Choose a unique value or join a parcel using option 2"
                                            self.error = true
                                        }
                                    case .documentNotFound, .documentWriteError,.documentConversionError,.notImplemented, .unknownError:
                                        DispatchQueue.main.async {
                                            self.errorText = "\(self.parcelId) Unknown error. Try option 2 or enter a different parcel ID"
                                            self.error = true
                                        }
                                    }
                                    print("performUpgrade Failed: \(String(describing: error))")
                                case .finished:
                                    print("performUpgrade SINK finished")
                                }
                            }, receiveValue: { result in
                                print("performUpgrade result as value: \(result)")
                                DispatchQueue.main.async {
                                    self.error = false
                                    self.userState.currentPage = .myidQR
                                    self.userState.isShowingTabs = true
                                    self.userState.loggedIn = true
                                    self.userState.parcel = result
                                }
                                //self.subscriptions.removeAll()
                            })
                            .store(in: &self.userState.subscriptions)
                        
                        //                    withAnimation {
                        //                        self.welcomeData.welcomePage = .phone
                        //                    }
                    }) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 36)
                                .foregroundColor(parcelId == "" ? .gray : self.userState.profileData.profile.userType == .guest ? .green : .blue)
                            Text("Next")
                                .foregroundColor(.white)
                                .font(.custom("Manrope-Bold", size: 28))
                                .multilineTextAlignment(.center)
                        }
                        .frame(width: UIScreen.screenWidth/4, height: UIScreen.screenHeight/14)
                        .shadow(radius: 10)
                        .padding(.vertical)
                    }
                    .buttonStyle(ShrinkingButtonStyle())
                    .disabled(self.parcelId != "" ? false : true)
                    
                    VStack {
                        HStack {
                            Text("Option 2 - Somebody from your household has already entered the parcel ID. Use the scanner to scan their profile QR code from their IVAccess profile page")
                                .font(.custom("Manrope-Bold", size: 20))
                                .foregroundColor(.white)
                                .lineLimit(nil)
                            Spacer()
                        }
                        Button(action: {
                            self.userState.profileData.profile.parcelNum = self.parcelId
                            self.isShowingScanner = true
                            //                    withAnimation {
                            //                        self.welcomeData.welcomePage = .phone
                            //                    }
                        }) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 36)
                                    .foregroundColor( self.userState.profileData.profile.userType == .guest ? .green : .blue)
                                Text("Scan")
                                    .foregroundColor(.white)
                                    .font(.custom("Manrope-Bold", size: 28))
                                    .multilineTextAlignment(.center)
                            }
                            .frame(width: UIScreen.screenWidth/4, height: UIScreen.screenHeight/14)
                            .shadow(radius: 10)
                            .padding(.vertical)
                        }
                    }
                    Spacer()
                }
                .modifier(DismissingKeyboard())
            }
        }
        }
    }
}

struct VersionUpgradeView_Previews: PreviewProvider {
    static var previews: some View {
        var ustate = UserState()
        let profile = Profile(id: "user-id", firstname: "Chad", lastname: "Beaulac", email: "myemail@nobody.com", idcode: "12345", userType: UserEnum.allAccessId, bio: "", status: "", emoji: "", profilePic: "", owner: "", hair: "Brown", eye: "Blue", height: "6`01``", phoneNum: "555-5555", parcelNum: nil, version: nil)
        ustate.profileData.profile = profile
        return VersionUpgradeView().environmentObject(ustate)
    }
}
