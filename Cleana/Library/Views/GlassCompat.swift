import SwiftUI

// Liquid Glass (glassEffect, GlassEffectContainer, the .glass button styles) only exists on macOS 26.
// These wrappers use it there and fall back to materials and bordered buttons on macOS 15.

/// A glass look that maps to `Glass` on macOS 26 and to a material on older systems.
struct CompatGlass {
    enum Base { case regular, clear }

    var base: Base
    var tintColor: Color?
    var isInteractive = false

    static let regular = CompatGlass(base: .regular)
    static let clear = CompatGlass(base: .clear)

    func tint(_ color: Color?) -> CompatGlass {
        var copy = self
        copy.tintColor = color
        return copy
    }

    func interactive(_ isEnabled: Bool = true) -> CompatGlass {
        var copy = self
        copy.isInteractive = isEnabled
        return copy
    }

    @available(macOS 26.0, *)
    var glass: Glass {
        var glass: Glass = base == .clear ? .clear : .regular
        if let tintColor { glass = glass.tint(tintColor) }
        if isInteractive { glass = glass.interactive() }
        return glass
    }
}

extension View {
    /// `glassEffect(_:in:)` on macOS 26, a material background with a hairline border before that.
    @ViewBuilder
    func compatGlassEffect<S: Shape>(_ glass: CompatGlass = .regular, in shape: S) -> some View {
        if #available(macOS 26.0, *) {
            glassEffect(glass.glass, in: shape)
        } else {
            background {
                ZStack {
                    if glass.base == .clear {
                        shape.fill(.ultraThinMaterial)
                    } else {
                        shape.fill(.regularMaterial)
                    }
                    if let tint = glass.tintColor {
                        shape.fill(tint)
                    }
                    shape.stroke(Color.primary.opacity(0.08), lineWidth: 1)
                }
            }
        }
    }

    /// `.buttonStyle(.glass)` on macOS 26, `.bordered` before that.
    @ViewBuilder
    func glassButtonStyle() -> some View {
        if #available(macOS 26.0, *) {
            buttonStyle(.glass)
        } else {
            buttonStyle(.bordered)
        }
    }

    /// `.buttonStyle(.glassProminent)` on macOS 26, `.borderedProminent` before that.
    @ViewBuilder
    func glassProminentButtonStyle() -> some View {
        if #available(macOS 26.0, *) {
            buttonStyle(.glassProminent)
        } else {
            buttonStyle(.borderedProminent)
        }
    }
}

/// `GlassEffectContainer` on macOS 26; on older systems the content is shown as is.
struct CompatGlassEffectContainer<Content: View>: View {
    var spacing: CGFloat?
    @ViewBuilder var content: Content

    init(spacing: CGFloat? = nil, @ViewBuilder content: () -> Content) {
        self.spacing = spacing
        self.content = content()
    }

    var body: some View {
        if #available(macOS 26.0, *) {
            GlassEffectContainer(spacing: spacing) { content }
        } else {
            content
        }
    }
}
