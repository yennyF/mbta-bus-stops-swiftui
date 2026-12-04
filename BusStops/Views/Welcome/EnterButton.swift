//
//  ContentView.swift
//  BusStops
//
//  Created by Yenny on 12/3/26.
//

import SwiftUI

struct EnterButton: View {
    @State private var opacity: Double = 0.0

    var body: some View {
        ZStack {
            Button("ENTER") {}
                .buttonStyle(.glass)
                .buttonSizing(.flexible)
                .controlSize(.large)
                .opacity(opacity)
        }
        .padding(.horizontal, 42)
        .onAppear {
            withAnimation(
                .bouncy(duration: WelcomeAnimation.duration).delay(WelcomeAnimation.delay)
            ) {
                opacity = 1
            }
        }
    }
}

#Preview {
    EnterButton()
}
