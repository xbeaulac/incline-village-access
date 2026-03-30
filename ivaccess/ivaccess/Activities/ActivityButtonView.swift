//
//  ActivityButtonView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/3/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct ActivityButtonView: View {
    @ObservedObject var activityData: ActivityData
    let activityButtonImage: String
    let activityDetail: ActivityPage
    let activityButtonName: String
    var body: some View {
        ZStack {
            Image("\(activityButtonImage)")
                .resizable()
                .scaledToFill()
                .frame(width: UIScreen.screenWidth/2-20, height: UIScreen.screenHeight/3-70)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 16))
            Button(action: {
                withAnimation(.spring()) {
                    self.activityData.activityPage = self.activityDetail
                }
            }) {
                VStack {
                    Spacer()
                    ZStack {
                        Rectangle()
                            .foregroundColor(Color(red: .zero, green: .zero, blue: .zero, opacity: 0.5))
                            .foregroundColor(.white)
                            .frame(width: UIScreen.screenWidth/2-20, height: UIScreen.screenHeight/12)
                            .cornerRadius(16, corners: [.bottomLeft, .bottomRight])
                        Text("\(activityButtonName)")
                            .font(.custom("Manrope-Bold", size: 32))
                            .foregroundColor(.white)
                    }
                }
            }
        }
        .frame(width: UIScreen.screenWidth/2-20, height: UIScreen.screenHeight/3-70)
    }
}

struct ActivityButtonView_Previews: PreviewProvider {
    static var previews: some View {
        ActivityButtonView(activityData: ActivityData(), activityButtonImage: "beach1", activityDetail: .beach, activityButtonName: "Beach")
    }
}
