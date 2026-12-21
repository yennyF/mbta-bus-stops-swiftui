import SwiftUI

/// iOS only shows the permission prompt once, so send them to Settings instead
struct LocationOffView: View {
    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.medium) {
            Text("Turn on location to see bus stops near you.")
                .foregroundStyle(.secondary)
            Button("Open Settings") {
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    openURL(url)
                }
            }
        }
    }
}

#Preview {
    List {
        LocationOffView()
    }
}
