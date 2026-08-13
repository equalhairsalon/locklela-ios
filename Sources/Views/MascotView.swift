import SwiftUI

struct MascotView: View {
    var name: String = "鎖寶"
    var petName: String = "毛孩"

    var body: some View {
        VStack(spacing: 8) {
            speechBubble

            mascot
                .frame(height: 175)
                .accessibilityHidden(true)
        }
    }

    private var speechBubble: some View {
        VStack(spacing: 3) {
            Text("門鎖了嗎？")
                .font(.system(size: 28, weight: .black, design: .rounded))

            Text("\(petName)餵了嗎？")
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundStyle(AppTheme.accent)
        }
        .foregroundStyle(AppTheme.ink)
        .padding(.horizontal, 24)
        .padding(.vertical, 17)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(AppTheme.card)
                .overlay(
                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                        .stroke(AppTheme.ink.opacity(0.15), lineWidth: 2)
                )
        )
        .overlay(alignment: .bottom) {
            Triangle()
                .fill(AppTheme.card)
                .frame(width: 28, height: 18)
                .rotationEffect(.degrees(180))
                .offset(y: 12)
        }
    }

    private var mascot: some View {
        ZStack {
            // ears
            HStack(spacing: 58) {
                Triangle()
                    .fill(Color(red: 0.92, green: 0.63, blue: 0.34))
                    .frame(width: 48, height: 52)
                    .rotationEffect(.degrees(-8))

                Triangle()
                    .fill(Color(red: 0.92, green: 0.63, blue: 0.34))
                    .frame(width: 48, height: 52)
                    .rotationEffect(.degrees(8))
            }
            .offset(y: -62)

            // body
            RoundedRectangle(cornerRadius: 58, style: .continuous)
                .fill(Color(red: 0.94, green: 0.70, blue: 0.40))
                .frame(width: 170, height: 150)
                .overlay(
                    RoundedRectangle(cornerRadius: 58, style: .continuous)
                        .stroke(AppTheme.ink.opacity(0.10), lineWidth: 1.5)
                )

            // belly
            Capsule()
                .fill(Color(red: 1.00, green: 0.94, blue: 0.85))
                .frame(width: 86, height: 95)
                .offset(y: 30)

            // arms on hips
            HStack(spacing: 106) {
                Capsule()
                    .fill(Color(red: 0.90, green: 0.62, blue: 0.33))
                    .frame(width: 28, height: 70)
                    .rotationEffect(.degrees(24))
                Capsule()
                    .fill(Color(red: 0.90, green: 0.62, blue: 0.33))
                    .frame(width: 28, height: 70)
                    .rotationEffect(.degrees(-24))
            }
            .offset(y: 20)

            // face
            VStack(spacing: 10) {
                HStack(spacing: 32) {
                    eyebrow
                        .rotationEffect(.degrees(12))
                    eyebrow
                        .rotationEffect(.degrees(-12))
                }

                HStack(spacing: 34) {
                    Circle()
                        .fill(AppTheme.ink)
                        .frame(width: 12, height: 12)
                    Circle()
                        .fill(AppTheme.ink)
                        .frame(width: 12, height: 12)
                }

                HStack(spacing: 7) {
                    Circle()
                        .fill(Color.pink.opacity(0.38))
                        .frame(width: 17, height: 10)

                    VStack(spacing: 2) {
                        Circle()
                            .fill(AppTheme.ink)
                            .frame(width: 8, height: 6)
                        Capsule()
                            .fill(AppTheme.ink)
                            .frame(width: 22, height: 3)
                    }

                    Circle()
                        .fill(Color.pink.opacity(0.38))
                        .frame(width: 17, height: 10)
                }
            }
            .offset(y: -22)

            // collar
            Capsule()
                .fill(AppTheme.accent)
                .frame(width: 84, height: 9)
                .offset(y: 30)

            Circle()
                .fill(Color(red: 0.94, green: 0.73, blue: 0.22))
                .frame(width: 20, height: 20)
                .overlay(
                    Image(systemName: "lock.fill")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundStyle(AppTheme.ink)
                )
                .offset(y: 42)
        }
    }

    private var eyebrow: some View {
        Capsule()
            .fill(AppTheme.ink)
            .frame(width: 30, height: 5)
    }
}

private struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}
