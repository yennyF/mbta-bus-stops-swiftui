import CoreLocation
import SwiftUI

struct WelcomeView: View {
    @Environment(LocationManager.self) private var locationManager
    var location: CLLocation?
    @State private var scaleX: CGFloat = 1
    @State private var showNearbyStops = false
    @State private var opacity: Double = 0.0

    var body: some View {
        NavigationStack {
            ZStack {
                SplashLayer(foreground: .black, background: .white)  // bottom
                SplashLayer(foreground: .white, background: .black)  // top
                    .mask {  // cut in half the top layer
                        Rectangle()
                            .scaleEffect(x: scaleX, y: 1.0, anchor: .leading)
                            .ignoresSafeArea()
                    }
            }
            .safeAreaInset(edge: .bottom) {
                Button {
                    if locationManager.needsPermission {
                        // Prompt shows over the stops screen; the list fills in
                        // once they allow and the first location arrives.
                        locationManager.requestPermission()
                    }
                    showNearbyStops = true
                } label: {
                    Text("ENTER")
                }
                .buttonStyle(.glass)
                .buttonSizing(.flexible)
                .controlSize(.large)
                .padding(.horizontal, 42)
                .opacity(opacity)
            }
            .navigationDestination(isPresented: $showNearbyStops) {
                NearbyStopsView(location: location ?? locationManager.location)
                    .navigationBarBackButtonHidden()
            }
            .onAppear {
                withAnimation(
                    .easeOut(duration: WelcomeAnimation.duration).delay(
                        WelcomeAnimation.delay
                    )
                ) {
                    scaleX = 0.5
                    opacity = 1
                }
            }

        }
    }
}

#Preview {
    WelcomeView(location: LocationManager.sampleLocation)
        .environment(LocationManager.sample)
}
