//
//  BeachDetailView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/4/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct BeachDetailView: View {
    @ObservedObject var activityData: ActivityData
    var body: some View {
        GeometryReader { geometry in
            VStack {
                ActivityDetailHeader(activityData: self.activityData, detailImage: "beach1", detailName: "Beaches").padding(.bottom, geometry.safeAreaInsets.top * -1)
                VStack {
                    HStack {
                        Text("Burnt Cedar Beach")
                            .font(.custom("Manrope-Semibold", size: 20))
                        Spacer()
                    }
                    HStack {
                        Text("Swimming pool, Kids playground, Concession, Bar, Bathrooms, Kayak and paddleboard rentals, Picnic tables, Volleyball, Grilling areas, Parking.")
                            .font(.custom("Manrope-light", size: 14))
                        Spacer()
                    }
                    .padding()
                    HStack {
                        Text("Incline Beach")
                            .font(.custom("Manrope-Semibold", size: 20))
                        Spacer()
                    }
                    HStack {
                        Text("Kids playground, Concession, Bar, Bathrooms, Picnic Tables, Grilling areas, Parking.")
                            .font(.custom("Manrope-light", size: 14))
                        Spacer()
                    }
                    .padding()
                    HStack {
                        Text("Ski Beach")
                            .font(.custom("Manrope-Semibold", size: 20))
                        Spacer()
                    }
                    HStack {
                        Text("Connected to Incline Beach. Boat Launch, Bathrooms, Picnic Tables, Volleyball, Bocce ball, Grilling areas")
                            .font(.custom("Manrope-light", size: 14))
                        Spacer()
                    }
                    .padding()
                }
                .padding(.leading)
            }
            Spacer()
        }
    }
}

struct BeachDetailView_Previews: PreviewProvider {
    static var previews: some View {
        BeachDetailView(activityData: ActivityData())
    }
}
