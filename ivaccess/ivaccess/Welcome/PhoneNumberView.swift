//
//  PhoneNumberView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 6/1/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct PhoneNumberView: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var welcomeData: WelcomeData
    @State var phoneNum: String
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                Text("What is your phone number?")
                    .font(.custom("Manrope-Bold", size: 32))
                .foregroundColor(.white)
                VStack(spacing: 0) {
                    TextField("1234567890", text: $phoneNum)
                        .keyboardType(.numberPad)
                        .textContentType(.telephoneNumber)
                        .font(.custom("Manrope-Light", size: 30))
                        .foregroundColor(self.phoneNum == "" ? .gray : .black)
                        .frame(height: UIScreen.screenHeight/10)
                        .padding(.leading)
                        .background(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 0.85))
                        .padding(.vertical)
                    HStack {
                        Spacer()
                        Button(action: {
                            withAnimation {
                                self.welcomeData.welcomePage = .address
                            }
                        }) {
                            Text("Skip This Step")
                                .foregroundColor(.white)
                                .font(.custom("Manrope-Regular", size: 16))
                                .padding(.trailing)
                        }
                    }
                }
                Button(action: {
                    self.userState.profileData.profile.phoneNum = self.phoneNum
                    withAnimation {
                        self.welcomeData.welcomePage = .address
                    }
                }) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 36)
                            .foregroundColor(phoneNum == "" ? .gray : welcomeData.userType == .guest ? .green : .blue)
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
                .disabled(self.phoneNum != "" ? false : true)
                Spacer()
            }
            .modifier(DismissingKeyboard())
            .padding(.top, userState.headerHeight)
        }
    }
}

struct PhoneNumberView_Previews: PreviewProvider {
    static var previews: some View {
        PhoneNumberView(welcomeData: WelcomeData(), phoneNum: "1231231234").environmentObject(UserState())
    }
}
