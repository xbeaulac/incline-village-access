//
//  GolfDetailView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/3/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
import UIKit

struct GolfDetailView: View {
    @ObservedObject var activityData: ActivityData
    let championCourseNumber = "755-832-1146"
    let mountainCourseNumber = "755-832-1150"
    let passBothCourseNumber = "755-832-1146"
    let championUrl = URL(string: "https://www.golfnow.com/tee-times/facility/1716-incline-village-golf-course-championship/search")
    let mountainUrl = URL(string: "https://www.golfnow.com/tee-times/facility/1717-incline-village-golf-course-mountain/search")
    let passBothUrl = URL(string: "https://register.yourtahoeplace.com/wbwsc/webtrac.wsc/search.html?display=detail&module=GR")
    var body: some View {
        GeometryReader { geometry in
            VStack {
                ActivityDetailHeader(activityData: self.activityData, detailImage: "golf1", detailName: "Golfing").padding(.bottom, geometry.safeAreaInsets.top * -1)
                VStack {
                    HStack {
                        Text("Schedule A Tee Time")
                            .font(.custom("Manrope-Semibold", size: 20))
                        Spacer()
                    }
                    VStack {
                        HStack(spacing: 0) {
                            Text("Championship Course  - ")
                                .font(.custom("Manrope-Light", size: 16))
                            Button(action: {
                                let tel = "tel://"
                                let formattedString = tel + self.championCourseNumber
                                guard let url = URL(string: formattedString) else { return }
                                UIApplication.shared.open(url)
                            }) {
                                Text("(775) 832-1146")
                                    .font(.custom("Manrope-Light", size: 16))
                            }
                            Spacer()
                        }
                        HStack {
                            Button(action: {
                                UIApplication.shared.open(self.championUrl!)
                            }) {
                                Text("Or Book The Championship Course Online")
                                    .font(.custom("Manrope-Light", size: 16))
                            }
                            Spacer()
                        }
                        HStack(spacing: 0) {
                            Text("Mountain Course  - ")
                                .font(.custom("Manrope-Light", size: 16))
                            Button(action: {
                                let tel = "tel://"
                                let formattedString = tel + self.mountainCourseNumber
                                guard let url = URL(string: formattedString) else { return }
                                UIApplication.shared.open(url)
                            }) {
                                Text("(775) 832-1150")
                                    .font(.custom("Manrope-Light", size: 16))
                            }
                            Spacer()
                        }
                        HStack {
                            Button(action: {
                                UIApplication.shared.open(self.mountainUrl!)
                            }) {
                                Text("Or Book The Mountain Course Online")
                                    .font(.custom("Manrope-Light", size: 16))
                            }
                            Spacer()
                        }
                    }
                    .padding()
                }
                .padding(.leading)
                VStack {
                    HStack {
                        Text("Are You An IVGID Picture Pass Holder?")
                            .font(.custom("Manrope-Semibold", size: 20))
                        Spacer()
                    }
                    VStack {
                        HStack(spacing: 0) {
                            Text("Both Courses  - ")
                                .font(.custom("Manrope-Light", size: 16))
                            Button(action: {
                                let tel = "tel://"
                                let formattedString = tel + self.passBothCourseNumber
                                guard let url = URL(string: formattedString) else { return }
                                UIApplication.shared.open(url)
                            }) {
                                Text("(775) 832-1146")
                                    .font(.custom("Manrope-Light", size: 16))
                            }
                            Spacer()
                        }
                        HStack {
                            Button(action: {
                                UIApplication.shared.open(self.passBothUrl!)
                            }) {
                                Text("Or Book The Courses Online")
                                    .font(.custom("Manrope-Light", size: 16))
                            }
                            Spacer()
                        }
                    }
                    .padding()
                }
                .padding(.leading)

            }
            Spacer()
        }
    }
}

struct GolfDetailView_Previews: PreviewProvider {
    static var previews: some View {
        GolfDetailView(activityData: ActivityData())
    }
}
