//
//  WhoAreYouView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/15/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct WhoAreYouView: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var welcomeData: WelcomeData
    @State var isShowingSignOutAlert: Bool = false
    
    var body: some View {
        VStack {
            Image("iva-icon256")
                .resizable()
                .scaledToFit()
                .frame(height: UIScreen.screenHeight/10)
            VStack {
                Text("Welcome!")
                    .font(.custom("Manrope-Bold", size: 32))
                    .foregroundColor(.white)
                Text("\(userState.profileData.profile.name)")
                    .font(.custom("Manrope-Bold", size: 24))
                    .foregroundColor(.white)
            }
            .padding(.bottom)
            Button(action: {
                self.welcomeData.userType = .allAccessId
                self.userState.profileData.profile.userType = .allAccessId
                self.welcomeData.licenseData.firstName = self.userState.profileData.profile.firstname
                self.welcomeData.licenseData.lastName = self.userState.profileData.profile.lastname
                withAnimation {
                    self.welcomeData.welcomePage = .license
                }
            }) {
                ZStack {
                    RoundedRectangle(cornerRadius: 36)
                        .foregroundColor(.blue)
                    Text("I have an IVGID Picture ID")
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
                self.welcomeData.licenseData.firstName = self.userState.profileData.profile.firstname
                self.welcomeData.licenseData.lastName = self.userState.profileData.profile.lastname
                self.welcomeData.userType = .guest
                self.userState.profileData.profile.userType = .guest
                withAnimation {
                    self.welcomeData.welcomePage = .license
                }
            }) {
                ZStack {
                    RoundedRectangle(cornerRadius: 36)
                        .foregroundColor(.green)
                    Text("I'm a Guest")
                        .foregroundColor(.white)
                        .font(.custom("Manrope-Bold", size: 28))
                        .frame(width: UIScreen.screenWidth/4*3, height: UIScreen.screenHeight/5)
                }
                .frame(width: UIScreen.screenWidth/6*5, height: UIScreen.screenHeight/5)
                .shadow(radius: 10)
            }
            .buttonStyle(ShrinkingButtonStyle())
            HStack {
                Text("Wrong Account?")
                    .font(.custom("Manrope-Semibold", size: 16))
                    .foregroundColor(.white)
                Button(action: {
                    self.isShowingSignOutAlert = true
                }) {
                    Text("Sign Out")
                        .font(.custom("Manrope-Semibold", size: 16))
                        .foregroundColor(.red)
                }
                .alert(isPresented: $isShowingSignOutAlert) {
                    Alert(title: Text("Are you sure you want to sign out?"), primaryButton: .default(Text("Cancel")), secondaryButton: .destructive(Text("Sign Out").foregroundColor(.red), action: ({
                        self.userState.settings.username = ""
                        self.userState.signOut();
                    })))
                }
            }
            .padding(.vertical)
            Spacer()
        }
        .padding(.top, userState.headerHeight)
    }
}

struct ShrinkingButtonStyle: ButtonStyle {
    func makeBody(configuration: Self.Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
    }
}

struct GrowingButtonStyle: ButtonStyle {
    func makeBody(configuration: Self.Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 1.1 : 1.0)
    }
}

struct TextFieldIVAStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.custom("Manrope-Light", size: 30))
            .frame(height: UIScreen.screenHeight/10)
            .padding(.leading)
            .background(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 0.85))
    }
}

struct WhoAreYouView_Previews: PreviewProvider {
    static var previews: some View {
        WhoAreYouView(welcomeData: WelcomeData()).environmentObject(UserState())
    }
}
