//
//  ButtonStyles.swift
//  BusStops
//
//  Created by Yenny on 12/3/26.
//

import SwiftUI

struct BlockButtonStyle: ButtonStyle {
    var color: Color = .gray.opacity(0.5)

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 18))
            .padding()
            .frame(maxWidth: .infinity)
            .background(color)
            .foregroundStyle(.white)
            .clipShape(Capsule())
    }
}
