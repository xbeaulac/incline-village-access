//
//  ActivityData.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/3/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

final class ActivityData: ObservableObject {
    @Published var activityPage: ActivityPage = .view
}
