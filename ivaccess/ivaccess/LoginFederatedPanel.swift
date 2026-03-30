//
//  LoginFederatedPanel.swift
//  ivaccess
//
//  Created by Xander Beaulac on 4/30/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct LoginFederatedPanel: View {
    @EnvironmentObject private var userState: UserState
    var body: some View {
        return ZStack {

            GeometryReader { geometry in
                VStack {
                    VStack {
                        VStack(spacing: 0) {
                            HStack {
                                Image("iva-icon256")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 64, height: 64)
                                    .padding(.leading)
                                Text("IVAccess")
                                    .font(.custom("Manrope-Bold", size: 32))
                                    .foregroundColor(.white)
                                Spacer()
                            }
                            CustomLoginViewController { (error) in
                                if error == nil {
                                    print("user logged in")
                //                    self.status()
                                }
                            }
//                            HStack {
//                                Text("Sign in with one of the following:")
//                                    .font(.custom("Manrope-Regular", size: 14))
//                                    .foregroundColor(.white)
//                                    .padding(.leading)
//                                    .offset(y: -10)
//                                Spacer()
//                            }
//                        }
//                        HStack {
//                            Button(action: {
//                                signInVC.signInWithApple()
//                            }) {
//                                VStack(spacing: 0) {
//                                    Image("appleIcon")
//                                        .resizable()
//                                        .scaledToFit()
//                                        .frame(width: 64, height: 64)
//                                    Text("Apple")
//                                        .font(.custom("Manrope-Regular", size: 14))
//                                }
//                            }
//                            Spacer()
//                            Button(action: {
//                                signInVC.signInWithGoogle()
//                            }) {
//                                VStack(spacing: 0) {
//                                    Image("googleIcon")
//                                        .resizable()
//                                        .scaledToFit()
//                                        .frame(width: 64, height: 64)
//                                    Text("Google")
//                                        .font(.custom("Manrope-Regular", size: 14))
//                                }
//                            }
//                            Spacer()
//                            Button(action: {
//                                signInVC.signInWithFacebook()
//                            }) {
//                                VStack(spacing: 0) {
//                                    Image("facebookIcon")
//                                        .resizable()
//                                        .scaledToFit()
//                                        .frame(width: 64, height: 64)
//                                    Text("Facebook")
//                                        .font(.custom("Manrope-Regular", size: 14))
//                                }
//                            }
//                            Spacer()
//                            Button(action: {
//                                signInVC.signInWithAmazon()
//                            }) {
//                                VStack(spacing: 0) {
//                                    Image("amazonIcon")
//                                        .resizable()
//                                        .scaledToFit()
//                                        .frame(width: 64, height: 64)
//                                    Text("Amazon")
//                                        .font(.custom("Manrope-Regular", size: 14))
//                                }
//                            }
//                        }
//                        .padding(.horizontal)
//                        Spacer()
//                        HStack {
//                            Spacer()
//                            Button(action: {
//                                signInVC.signInWithCognito()
//                            }) {
//                                HStack {
//                                    Text("Log in with email")
//                                        .font(.custom("Manrope-Regular", size: 18))
//                                }
//                                .padding(.vertical, 5)
//                                .padding(.horizontal)
//                            }
                        }
                    }
                    .frame(width: geometry.size.width/7*6, height: geometry.size.height/3*2)
                    .accentColor(.gray)
                    .background(Color(red: .zero, green: .zero, blue: .zero, opacity: 0.5))
                    .padding(.top, geometry.size.height/10)
                    Spacer()
                }
            }
        }
    }
}

struct LoginFederatedPanel_Previews: PreviewProvider {
    static var previews: some View {
        LoginFederatedPanel().environmentObject(UserState())
    }
}
