//
//  RecDetailView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/3/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct RecDetailView: View {
    @ObservedObject var activityData: ActivityData
    let recUrl = URL(string: "https://www.yourtahoeplace.com/parks-recreation/rec-center")
    var body: some View {
        GeometryReader { geometry in
            VStack {
                ActivityDetailHeader(activityData: self.activityData, detailImage: "basketball1", detailName: "Rec Center").padding(.bottom, geometry.safeAreaInsets.top * -1)
                VStack {
                    HStack {
                        Text("Receation Center")
                            .font(.custom("Manrope-Semibold", size: 20))
                        Spacer()
                    }
                    VStack {
                        HStack {
                            Button(action: {
                                UIApplication.shared.open(self.recUrl!)
                            }) {
                                Text("Look At Rec Center Events")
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

struct RecDetailView_Previews: PreviewProvider {
    static var previews: some View {
        RecDetailView(activityData: ActivityData())
    }
}
