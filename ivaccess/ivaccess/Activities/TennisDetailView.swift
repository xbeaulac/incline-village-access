//
//  TennisDetailView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/3/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct TennisDetailView: View {
    @ObservedObject var activityData: ActivityData
    let tennisNumber = "775-832-1235"
    var body: some View {
        GeometryReader { geometry in
            VStack {
                ActivityDetailHeader(activityData: self.activityData, detailImage: "tennis1", detailName: "Tennis").padding(.bottom, geometry.safeAreaInsets.top * -1)
                VStack {
                    HStack {
                        Text("Reserve A Court")
                            .font(.custom("Manrope-Semibold", size: 20))
                        Spacer()
                    }
                    VStack {
                        HStack(spacing: 0) {
                            Text("Tennis Office  - ")
                                .font(.custom("Manrope-Light", size: 16))
                            Button(action: {
                                let tel = "tel://"
                                let formattedString = tel + self.tennisNumber
                                guard let url = URL(string: formattedString) else { return }
                                UIApplication.shared.open(url)
                            }) {
                                Text("(775) 832-1235")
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

struct TennisDetailView_Previews: PreviewProvider {
    static var previews: some View {
        TennisDetailView(activityData: ActivityData())
    }
}
