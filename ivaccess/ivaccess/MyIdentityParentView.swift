//
//  MyIdentityParentView.swift
//  ivaccess
//
//  Created by Chad Beaulac on 5/1/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct MyIdentityParentView: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var newIdData = AddNewIDData()
    @State private var showMyIds = true
    
    var body: some View {
        return GeometryReader { geometry in
            VStack(spacing: 0) {
                if self.showMyIds == true || self.newIdData.newIDPage == .name {
                    HStack {
                        if self.showMyIds == true {
                            Image("iva-icon256")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 64, height: 44)
                                .padding(.leading)
                            if self.userState.parcel?.photoIds?.count == 1 {
                                Text("Your ID")
                                    .font(.custom("Manrope-Bold", size: 32))
                                    .foregroundColor(.black)
                            } else {
                                Text("Your IDs")
                                    .font(.custom("Manrope-Bold", size: 32))
                                    .foregroundColor(.black)
                            }
                            Spacer()
                        }
                        if self.userState.profileData.profile.userType != .guest {
                            Button(action: {
                                if self.showMyIds == true {
                                    withAnimation {
                                        self.userState.isShowingTabs = false
                                    }
                                } else if self.showMyIds == false {
                                    withAnimation {
                                        self.userState.isShowingTabs = true
                                    }
                                }
                                withAnimation {
                                    self.showMyIds.toggle()
                                }
                            }) {
                                if self.showMyIds {
                                    Image(systemName: "rectangle.stack.badge.plus")
                                        .resizable()
                                        .scaledToFit()
                                        .accentColor(.blue)
                                        .frame(width: 32)
                                        .padding(5)
                                        .padding(.horizontal)
                                } else {
                                    Image(systemName: "chevron.left")
                                        .resizable()
                                        .scaledToFit()
                                        .accentColor(.blue)
                                        .frame(width: 16)
                                        .padding(5)
                                        .padding(.horizontal)
                                }
                            }
                        }
                        if self.showMyIds == false {
                            Spacer()
                        }
                    }
                    .frame(height: self.userState.headerHeight)
                }
                if self.showMyIds {
                    MyIdentityView()
                        .transition(.offset(x: -geometry.size.width))
                }
                else {
                    AddNewIDNav(showMyIds: self.$showMyIds, newIdData: self.newIdData)
                        .transition(.offset(x: -geometry.size.width))
                }
                Spacer()
            }
        }
    }
}

struct MyIdentityParentView_Previews: PreviewProvider {
    static var previews: some View {
        
        MyIdentityParentView().environmentObject(UserState())
    }
}
