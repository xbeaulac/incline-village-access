//
//  NameView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/15/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct NameView: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var welcomeData: WelcomeData
    @ObservedObject private var keyboard = KeyboardResponder()
    @State var firstname: String
    @State var lastname: String
    
    var body: some View {
        ZStack {
            ScrollView(.vertical, showsIndicators: false) {
                VStack {
                    Text("Is This Your Name?")
                        .font(.custom("Manrope-Bold", size: 32))
                        .foregroundColor(.white)
                    Text("Please use your formal name, not a username.")
                        .font(.custom("Manrope-Light", size: 16))
                        .foregroundColor(.white)
                        .padding(.bottom)
                    VStack(spacing: 0) {
                        HStack {
                            Text("Change your first name if needed.")
                                .font(.custom("Manrope-Light", size: 16))
                                .foregroundColor(.white)
                        }
                        TextField("First Name", text: $firstname)
                            .textContentType(.name)
                            .foregroundColor(firstname == "" ? .gray : .black)
                            .autocapitalization(.words)
                            .modifier(TextFieldIVAStyle())
                    }
                    .padding(.vertical)
                    VStack(spacing: 0) {
                        HStack {
                            Text("Change your last name if needed.")
                                .font(.custom("Manrope-Light", size: 16))
                                .foregroundColor(.white)
                        }
                        TextField("Last Name", text: $lastname)
                            .textContentType(.name)
                            .foregroundColor(lastname == "" ? .gray : .black)
                            .autocapitalization(.words)
                            .modifier(TextFieldIVAStyle())
                    }
                    .padding(.vertical)
                    Button(action: {
                        self.welcomeData.licenseData.firstName = self.firstname
                        self.welcomeData.licenseData.lastName = self.lastname
                        withAnimation {
                            if self.userState.profileData.profile.userType == .guest {
                                self.welcomeData.welcomePage = .address
                            } else {
                                self.welcomeData.welcomePage = .parcel
                            }
                        }
                    }) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 36)
                                .foregroundColor(welcomeData.userType == .guest ? .green : .blue)
                            Text("Next")
                                .foregroundColor(.white)
                                .font(.custom("Manrope-Bold", size: 28))
                                .multilineTextAlignment(.center)
                        }
                        .frame(width: UIScreen.screenWidth/3, height: UIScreen.screenHeight/12)
                        .shadow(radius: 10)
                        .padding(.vertical)
                    }
                    .buttonStyle(ShrinkingButtonStyle())
                    .disabled(firstname != "" && lastname != "" ? false : true)
                    Spacer()
                    Rectangle()
                    .foregroundColor(.clear)
                    .frame(height: keyboard.currentHeight)
                }
                .modifier(DismissingKeyboard())
                .padding(.top, userState.headerHeight)
            }
            VStack {
                HStack {
                    Button(action: {
                        withAnimation {
                            self.welcomeData.welcomePage = .license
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

struct NameView_Previews: PreviewProvider {
    static var previews: some View {
        NameView(welcomeData: WelcomeData(), firstname: "Xander", lastname: "Beaulac").environmentObject(UserState())
    }
}
