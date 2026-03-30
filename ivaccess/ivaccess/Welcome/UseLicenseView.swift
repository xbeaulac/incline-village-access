//
//  UseLicenseView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/17/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct UseLicenseView: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var welcomeData: WelcomeData
    @State var isShowingScanner = false
    
    func scannerCompletionHandler(_ scannedText: String) {
        let licenseData = LicenseHelper.parseLicenseData(data: scannedText)
        welcomeData.licenseData = licenseData
        withAnimation {
            self.welcomeData.welcomePage = .name
        }
    }
    
    var body: some View {
        
        return VStack {
            if isShowingScanner == true {
                ScannerView(isShowingScanner: $isShowingScanner, completionHandler: scannerCompletionHandler)
                    .edgesIgnoringSafeArea(.bottom)
            } else {
                ZStack {
                    VStack {
                        Spacer()
                        VStack {
                            Text("Make It Easy?")
                                .font(.custom("Manrope-Bold", size: 32))
                                .foregroundColor(.white)
                            Text("Would you like to scan your driver's license to sign up faster?")
                                .font(.custom("Manrope-Light", size: 16))
                                .multilineTextAlignment(.center)
                                .foregroundColor(.white)
                        }
                        .padding(.vertical)
                        Button(action: {
                            withAnimation {
                                self.isShowingScanner = true
                            }
                            self.welcomeData.chooseLicense = true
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
                                self.welcomeData.welcomePage = .name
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
                    VStack {
                        HStack {
                            Button(action: {
                                withAnimation {
                                    self.welcomeData.welcomePage = .who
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
                }
            }
        }
    }
}

struct UseLicenseView_Previews: PreviewProvider {
    static var previews: some View {
        UseLicenseView(welcomeData: WelcomeData()).environmentObject(UserState())
    }
}
