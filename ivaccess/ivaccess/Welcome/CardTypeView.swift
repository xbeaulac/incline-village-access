//
//  CardTypeView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/18/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct CardTypeView: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var welcomeData: WelcomeData
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                Text("Choose Your Pass Type:")
                    .font(.custom("Manrope-Bold", size: 32))
                    .foregroundColor(.white)
                    .padding()
                Button(action: {
                    withAnimation {
                        self.welcomeData.userType = .allAccessId
                        self.welcomeData.welcomePage = .idpic
                    }
                }) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 36)
                            .foregroundColor(.blue)
                        Text("All Access Pass")
                            .foregroundColor(.white)
                            .font(.custom("Manrope-Bold", size: 28))
                    }
                    .frame(width: UIScreen.screenWidth/8*7, height: UIScreen.screenHeight/12)
                    .shadow(radius: 10)
                    .padding(.vertical)
                }
                .buttonStyle(ShrinkingButtonStyle())
                Button(action: {
                    withAnimation {
                        self.welcomeData.userType = .restrictedAccessId
                        self.welcomeData.welcomePage = .idpic
                    }
                }) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 36)
                            .foregroundColor(.blue)
                        Text("Restricted Access Pass")
                            .foregroundColor(.white)
                            .font(.custom("Manrope-Bold", size: 28))
                    }
                    .frame(width: UIScreen.screenWidth/8*7, height: UIScreen.screenHeight/12)
                    .shadow(radius: 10)
                    .padding(.vertical)
                }
                .buttonStyle(ShrinkingButtonStyle())
                Spacer()
            }
            .padding(.top, userState.headerHeight)
            VStack {
                HStack {
                    Button(action: {
                        withAnimation {
                            self.welcomeData.welcomePage = .idcard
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

struct CardTypeView_Previews: PreviewProvider {
    static var previews: some View {
        CardTypeView(welcomeData: WelcomeData()).environmentObject(UserState())
    }
}
