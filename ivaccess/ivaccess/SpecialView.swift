//
//  SpecialView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/20/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct SpecialView: View {
    @EnvironmentObject private var userState: UserState
    let specialName: String
    let specialImage: String
    let specialText: String
    let specialAction: ActivityPage
    var body: some View {
        ZStack {
            Image("\(specialImage)")
                .resizable()
                .scaledToFill()
                .frame(width: UIScreen.screenWidth-40, height: UIScreen.screenHeight/3*2)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 16))
            VStack {
                HStack {
                    Text("\(specialName)")
                        .font(.custom("Manrope-ExtraBold", size: 25))
                        .foregroundColor(.white)
                        .padding()
                        .padding(.leading, 20)
                        .shadow(radius: 10)
                    Spacer()
                }
                Spacer()
                ZStack {
                    Rectangle()
                        .foregroundColor(Color(red: .zero, green: .zero, blue: .zero, opacity: 0.5))
                        .foregroundColor(.white)
                        .frame(width: UIScreen.screenWidth-40, height: UIScreen.screenHeight/4)
                        .cornerRadius(16, corners: [.bottomLeft, .bottomRight])
                    VStack(spacing: 5) {
                        Text("\(specialText)")
                            .font(.custom("Manrope-Bold", size: 20))
                            .foregroundColor(.white)
                            .padding(.horizontal)
                        Spacer()
                        HStack {
                            Spacer()
                            Button(action: {
                                withAnimation {
                                    self.userState.currentPage = .activityNav
                                }
                                self.userState.activityData.activityPage = self.specialAction
                            }) {
                                Text("Book")
                                    .font(.custom("Manrope-Bold", size: 28))
                                    .multilineTextAlignment(.center)
                                    .padding(10)
                                    .padding(.horizontal, 12)
                                    .foregroundColor(.white)
                                    .background(LinearGradient(gradient: Gradient(colors: [.orange, .red]), startPoint: .leading, endPoint: .trailing))
                                    .cornerRadius(36)
                            }
                            .buttonStyle(GrowingButtonStyle())
                        }
                        .padding(.trailing)
                    }
                    .padding(.vertical)
                    .frame(width: UIScreen.screenWidth-40, height: UIScreen.screenHeight/4)
                }
            }
        }
        .frame(width: UIScreen.screenWidth-40, height: UIScreen.screenHeight/3*2)
        .shadow(radius: 10)
        .padding(.vertical, 5)
    }
}

struct SpecialView_Previews: PreviewProvider {
    static var previews: some View {
        SpecialView(specialName: "Tennis", specialImage: "tennis2", specialText: "There are 5 open courts this afternoon. Book them before they're gone!", specialAction: .tennis).environmentObject(UserState())
    }
}
