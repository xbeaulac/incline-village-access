//
//  AddressView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/18/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct AddressView: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var welcomeData: WelcomeData
    @ObservedObject private var keyboard = KeyboardResponder()
    @State var street1: String
    @State var street2: String
    @State var city: String
    @State var state: String
    @State var zipcode: String
    
    @State private var selectedState = 0
    var states = ["--", "NV", "OR", "MD"]
    var body: some View {
        return ZStack {
            ScrollView(.vertical, showsIndicators: false) {
                VStack {
                    Text("What Is Your Address?")
                        .font(.custom("Manrope-Bold", size: 32))
                        .foregroundColor(.white)
                        .padding(.bottom)
                    //            Text("Please use your formal name, not a username.")
                    //                .font(.custom("Manrope-Light", size: 16))
                    //                .foregroundColor(.gray)
                    
                    VStack(spacing: 0) {
                        HStack {
                            Text("Street 1")
                                .font(.custom("Manrope-Light", size: 16))
                                .foregroundColor(.white)
                        }
                        TextField("123 Main Street", text: $street1)
                            .textContentType(.streetAddressLine1)
                            .foregroundColor(street1 == "" ? .gray : .black)
                            .autocapitalization(.words)
                            .modifier(TextFieldIVAStyle())
                    }
                    VStack(spacing: 0) {
                        HStack {
                            Text("Street 2 (optional)")
                                .font(.custom("Manrope-Light", size: 16))
                                .foregroundColor(.white)
                        }
                        TextField("Apt 104, Ste 102", text: $street2)
                            .textContentType(.streetAddressLine2)
                            .foregroundColor(street2 == "" ? .gray : .black)
                            .autocapitalization(.words)
                            .modifier(TextFieldIVAStyle())
                    }
                    VStack(spacing: 0) {
                        HStack {
                            Text("City")
                                .font(.custom("Manrope-Light", size: 16))
                                .foregroundColor(.white)
                        }
                        TextField("Incline Village", text: $city)
                            .textContentType(.streetAddressLine2)
                            .foregroundColor(city == "" ? .gray : .black)
                            .autocapitalization(.words)
                            .modifier(TextFieldIVAStyle())
                    }
                    HStack {
                        VStack(spacing: 0) {
                            HStack {
                                Text("State")
                                    .font(.custom("Manrope-Light", size: 16))
                                    .foregroundColor(.white)
                            }
                            TextField("NV", text: $state)
                                .textContentType(.postalCode)
                                .foregroundColor(state == "" ? .gray : .black)
                                .autocapitalization(.allCharacters)
                                .modifier(TextFieldIVAStyle())
                        }
                        Divider()
                            .frame(height: UIScreen.screenHeight/8)
                            .padding(.horizontal, 5)
                        VStack(spacing: 0) {
                            HStack {
                                Text("Zipcode")
                                    .font(.custom("Manrope-Light", size: 16))
                                    .foregroundColor(.white)
                            }
                            TextField("89451", text: $zipcode)
                                .textContentType(.postalCode)
                                .foregroundColor(zipcode == "" ? .gray : .black)
                                .keyboardType(.numberPad)
                                .modifier(TextFieldIVAStyle())
                        }
                    }
                    .padding(.horizontal)
                    Button(action: {
                        self.welcomeData.licenseData =
                            LicenseData(firstName: self.welcomeData.licenseData.firstName, lastName: self.welcomeData.licenseData.lastName, hair: self.welcomeData.licenseData.hair, eye: self.welcomeData.licenseData.eye, height: self.welcomeData.licenseData.height, street1: self.street1, street2: self.street2, city: self.city, state: self.state, zipcode: self.zipcode, raw: self.welcomeData.licenseData.raw)
                        withAnimation {
                            if self.welcomeData.userType == .guest {
                                self.welcomeData.welcomePage = .profilepic
                            } else {
                                self.welcomeData.welcomePage = .idcard
                            }
                        }
                    }) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 36)
                                .foregroundColor(street1 == "" || city == "" || state == "" || zipcode == "" ? .gray : welcomeData.userType == .guest ? .green : .blue)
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
                    .disabled(street1 == "" || city == "" || state == "" || zipcode == "" ? true : false)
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
                            if self.userState.profileData.profile.userType == .guest {
                                self.welcomeData.welcomePage = .name
                            } else {
                                self.welcomeData.welcomePage = .parcel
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
        }
    }
}

struct AddressView_Previews: PreviewProvider {
    static var previews: some View {
        AddressView(welcomeData: WelcomeData(), street1: "123 Main Street", street2: "", city: "Incline Village", state: "NV", zipcode: "89451").environmentObject(UserState())
    }
}
