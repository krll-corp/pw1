//
//  pw1App.swift
//  pw1
//
//  Created by Kyryll Kochkin on 12/16/25.
//

import SwiftUI

@main
struct pw1App: App {
    
    /*@AppStorage("appearanceSelection") private var appearanceSelection: Int = 0

        var appearanceSwitch: ColorScheme? {
            if appearanceSelection == 1 {
                return .light
            }
            else if appearanceSelection == 2 {
                return .dark
            }
            else {
                return .none
            }
        }*/
    
    var body: some Scene {
        WindowGroup {
            ContentView()//.preferredColorScheme(appearanceSwitch)
        }
    }
}
