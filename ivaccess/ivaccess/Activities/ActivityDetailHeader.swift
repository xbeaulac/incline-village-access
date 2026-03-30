//
//  ActivityDetailHeader.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/4/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct ActivityDetailHeader: View {
    @ObservedObject var activityData: ActivityData
    let detailImage: String
    let detailName: String
    var body: some View {
        VStack {
            ZStack {
                VStack {
                    Image("\(detailImage)")
                        .resizable()
                        .scaledToFill()
                        .frame(width: UIScreen.screenWidth, height: UIScreen.screenWidth)
                        .clipped()
                        .shadow(radius: 14)
                        .edgesIgnoringSafeArea(.top)
                    Spacer()
                }
                VStack {
                    HStack {
                        Button(action: {
                            withAnimation {
                                self.activityData.activityPage = .view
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
                    HStack {
                        Text("\(detailName)")
                            .font(.custom("Lato-Bold", size: 50))
                            .foregroundColor(.white)
                            .padding()
                        Spacer()
                    }
                    .padding(.bottom, UIScreen.screenHeight/25)
                }
                .frame(width: UIScreen.screenWidth, height: UIScreen.screenWidth)
//                VStack {
//                    Spacer()
//
//                }
            }
            .frame(width: UIScreen.screenWidth, height: UIScreen.screenWidth)
            
        }
    }
}

struct ActivityDetailHeader_Previews: PreviewProvider {
    static var previews: some View {
        ActivityDetailHeader(activityData: ActivityData(), detailImage: "beach1", detailName: "Incline Beaches")
    }
}
