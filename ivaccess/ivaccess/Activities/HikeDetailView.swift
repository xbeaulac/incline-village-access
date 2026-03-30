//
//  HikeDetailView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/3/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct HikeDetailView: View {
    @ObservedObject var activityData: ActivityData
    var body: some View {
        GeometryReader { geometry in
            VStack {
                ActivityDetailHeader(activityData: self.activityData, detailImage: "hiking1", detailName: "Hiking").padding(.bottom, geometry.safeAreaInsets.top * -1)
                Spacer()
                
            }
        }
    }
}

struct HikeDetailView_Previews: PreviewProvider {
    static var previews: some View {
        HikeDetailView(activityData: ActivityData())
    }
}
