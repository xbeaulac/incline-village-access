//
//  SkiDetailView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/3/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct SkiDetailView: View {
    @ObservedObject var activityData: ActivityData
    let skiUrl = URL(string: "https://shopdp.yourtahoeplace.com/estore")
    var body: some View {
        GeometryReader { geometry in
            VStack {
                ActivityDetailHeader(activityData: self.activityData, detailImage: "skiing1", detailName: "Skiing").padding(.bottom, geometry.safeAreaInsets.top * -1)
                VStack {
                    HStack {
                        Text("Diamond Peak")
                            .font(.custom("Manrope-Semibold", size: 20))
                        Spacer()
                    }
                    VStack {
                        HStack {
                            Button(action: {
                                UIApplication.shared.open(self.skiUrl!)
                            }) {
                                Text("Buy Or Renew Passes Or Tickets")
                                    .font(.custom("Manrope-Light", size: 16))
                            }
                            Spacer()
                        }
                    }
                    .padding()
                }
                .padding(.leading)
                Spacer()
            }
        }
    }
}

struct SkiDetailView_Previews: PreviewProvider {
    static var previews: some View {
        SkiDetailView(activityData: ActivityData())
    }
}
