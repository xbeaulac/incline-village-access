//
//  NewIDType.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/22/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct NewIDType: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var newIdData: AddNewIDData
    var body: some View {
        VStack {
            HStack {
                Button(action: {
                    withAnimation {
                        self.newIdData.newIDPage = .name
                    }
                }) {
                    Image(systemName: "chevron.left")
                        .resizable()
                        .scaledToFit()
                        .accentColor(.blue)
                        .frame(width: 16)
                        .padding(5)
                        .padding(.horizontal)
                }
                Spacer()
            }
            .frame(height: userState.headerHeight)
            Text("Choose Your Pass Type:")
                .font(.custom("Manrope-Bold", size: 32))
                .padding()
            Button(action: {
                withAnimation {
                    print("clicked all access id")
                    self.newIdData.identityData.idTypeName = .allAccessPictureId
                    self.newIdData.newIDPage = .pic
                }
            }) {
                ZStack {
                    RoundedRectangle(cornerRadius: 36)
                        .foregroundColor(.blue)
                    Text("All Access ID")
                        .foregroundColor(.white)
                        .font(.custom("Manrope-Bold", size: 24))
                }
                .frame(width: UIScreen.screenWidth/8*7, height: UIScreen.screenHeight/12)
                .shadow(radius: 10)
                .padding(.vertical, 5)
            }
            .buttonStyle(ShrinkingButtonStyle())
            Button(action: {
                withAnimation {
                    self.newIdData.identityData.idTypeName = .restrictedAccessPictureId
                    self.newIdData.newIDPage = .pic
                }
            }) {
                ZStack {
                    RoundedRectangle(cornerRadius: 36)
                        .foregroundColor(.blue)
                    Text("Restricted Access ID")
                        .foregroundColor(.white)
                        .font(.custom("Manrope-Bold", size: 24))
                }
                .frame(width: UIScreen.screenWidth/8*7, height: UIScreen.screenHeight/12)
                .shadow(radius: 10)
                .padding(.vertical, 5)
            }
            .buttonStyle(ShrinkingButtonStyle())
            Button(action: {
                withAnimation {
                    self.newIdData.identityData.idTypeName = .allAccessPunchCard
                    self.newIdData.newIDPage = .scan
                }
            }) {
                ZStack {
                    RoundedRectangle(cornerRadius: 36)
                        .foregroundColor(.blue)
                    Text("All Access Punchcard")
                        .foregroundColor(.white)
                        .font(.custom("Manrope-Bold", size: 24))
                }
                .frame(width: UIScreen.screenWidth/8*7, height: UIScreen.screenHeight/12)
                .shadow(radius: 10)
                .padding(.vertical, 5)
            }
            .buttonStyle(ShrinkingButtonStyle())
            Button(action: {
                withAnimation {
                    self.newIdData.identityData.idTypeName = .restrictedAccessPunchCard
                    self.newIdData.newIDPage = .scan
                }
            }) {
                ZStack {
                    RoundedRectangle(cornerRadius: 36)
                        .foregroundColor(.blue)
                    Text("Restricted Access Punchcard")
                        .foregroundColor(.white)
                        .font(.custom("Manrope-Bold", size: 20))
                }
                .frame(width: UIScreen.screenWidth/8*7, height: UIScreen.screenHeight/12)
                .shadow(radius: 10)
                .padding(.vertical, 5)
            }
            .buttonStyle(ShrinkingButtonStyle())
//            Button(action: {
//                withAnimation {
//                    self.newIdData.identityData.idTypeName = .dayUsePass
//                    self.newIdData.newIDPage = .scan
//                }
//            }) {
//                ZStack {
//                    RoundedRectangle(cornerRadius: 36)
//                        .foregroundColor(.blue)
//                    Text("Day Use Pass")
//                        .foregroundColor(.white)
//                        .font(.custom("Manrope-Bold", size: 24))
//                }
//                .frame(width: UIScreen.screenWidth/8*7, height: UIScreen.screenHeight/12)
//                .shadow(radius: 10)
//                .padding(.vertical, 5)
//            }
//            .buttonStyle(ShrinkingButtonStyle())
            Spacer()
        }
    }
}

struct NewIDType_Previews: PreviewProvider {
    static var previews: some View {
        NewIDType(newIdData: AddNewIDData()).environmentObject(UserState())
    }
}
