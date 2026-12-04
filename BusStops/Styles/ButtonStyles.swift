//
//  ButtonStyles.swift
//  BusStops
//
//  Created by Yenny on 12/3/26.
//

import SwiftUI

struct BlockButtonStyle: ButtonStyle {
    var bgColor: Color = .gray
    var bgOpacity: Double = 1

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 18))
            .padding()
            .frame(maxWidth: .infinity)
            .background(bgColor.opacity(bgOpacity))
            .foregroundStyle(.white)
            .clipShape(Capsule())
    }
}
