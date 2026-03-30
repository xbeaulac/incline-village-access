//
//  ActivityView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/2/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct ActivityView: View {
    @ObservedObject var activityData: ActivityData
    var body: some View {
        VStack {
            Spacer()
            VStack(spacing: 0) {
//                HStack(spacing: 0) {
//                    Image("iva-icon256")
//                        .resizable()
//                        .scaledToFill()
//                        .frame(width: 64, height: 50)
//                    Text("Activities")
//                        .font(.custom("Manrope-Bold", size: 32))
//                        .foregroundColor(.black)
//                }
                HStack {
                    ActivityButtonView(activityData: activityData, activityButtonImage: "beach1", activityDetail: .beach, activityButtonName: "Beach")
                    ActivityButtonView(activityData: activityData, activityButtonImage: "skiing1", activityDetail: .ski, activityButtonName: "Ski")
                }
            }
            HStack {
                ActivityButtonView(activityData: activityData, activityButtonImage: "golf1", activityDetail: .golf, activityButtonName: "Golf")
                ActivityButtonView(activityData: activityData, activityButtonImage: "tennis1", activityDetail: .tennis, activityButtonName: "Tennis")
            }
            HStack {
                ActivityButtonView(activityData: activityData, activityButtonImage: "basketball1", activityDetail: .rec, activityButtonName: "Rec Center")
                ActivityButtonView(activityData: activityData, activityButtonImage: "hiking1", activityDetail: .hike, activityButtonName: "Hike")
            }
            Spacer()
        }
    }
}

struct ActivityView_Previews: PreviewProvider {
    static var previews: some View {
        ActivityView(activityData: ActivityData())
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape( RoundedCorner(radius: radius, corners: corners) )
    }
}

extension UIScreen{
    static let screenWidth = UIScreen.main.bounds.size.width
    static let screenHeight = UIScreen.main.bounds.size.height
    static let screenSize = UIScreen.main.bounds.size
}

struct RoundedCorner: Shape {
    
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}
