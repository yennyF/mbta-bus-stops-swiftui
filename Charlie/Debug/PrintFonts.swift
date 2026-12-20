#if DEBUG
import SwiftUI

// Lists the internal names of the Bodoni fonts, to use in `.custom(...)`.
struct PrintFonts: View {
    var body: some View {
        List(UIFont.familyNames.filter { $0.contains("Bodoni") }, id: \.self) { family in
            Text("\(family): \(UIFont.fontNames(forFamilyName: family).joined(separator: ", "))")
        }
    }
}

#Preview {
    PrintFonts()
}
#endif
