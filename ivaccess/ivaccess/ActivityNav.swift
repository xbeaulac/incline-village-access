//
//  ActivityNav.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/3/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct ActivityNav: View {
    @ObservedObject var activityData: ActivityData
    var body: some View {
        ZStack {
            if activityData.activityPage == .view {
                ActivityView(activityData: activityData)
            } else if activityData.activityPage == .beach {
                BeachDetailView(activityData: activityData)
                    .transition(.move(edge: .bottom))
            } else if activityData.activityPage == .ski {
                SkiDetailView(activityData: activityData)
                    .transition(.move(edge: .bottom))
            } else if activityData.activityPage == .golf {
                GolfDetailView(activityData: activityData)
                    .transition(.move(edge: .bottom))
            } else if activityData.activityPage == .tennis {
                TennisDetailView(activityData: activityData)
                    .transition(.move(edge: .bottom))
            } else if activityData.activityPage == .rec {
                RecDetailView(activityData: activityData)
                    .transition(.move(edge: .bottom))
            } else if activityData.activityPage == .hike {
                HikeDetailView(activityData: activityData)
                    .transition(.move(edge: .bottom))
            }
        }
    }
}

enum ActivityPage {
    case view
    case beach
    case ski
    case golf
    case tennis
    case rec
    case hike
}

struct ActivityNav_Previews: PreviewProvider {
    static var previews: some View {
        ActivityNav(activityData: ActivityData())
    }
}
