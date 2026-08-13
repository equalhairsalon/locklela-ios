import SwiftUI

struct AppearanceSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var store: AppStore

    private let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10)
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                IllustratedBackgroundView(enabled: store.preferences.useIllustratedBackground)

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        headerCard
                        typographySection
                        languageSection
                        backgroundSection
                    }
                    .padding(18)
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("完成") { dismiss() }
                }
            }
        }
        .tint(AppTheme.brown)
    }

    private var headerCard: some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(store.text(.appearance))
                .font(LockFont.font(
                    size: 31,
                    weight: .black,
                    role: .largeTitle,
                    style: store.preferences.typography,
                    language: store.preferences.language
                ))

            Text(store.text(.chooseStyle))
                .font(LockFont.font(
                    size: 14,
                    weight: .medium,
                    role: .subheadline,
                    style: store.preferences.typography,
                    language: store.preferences.language
                ))
                .foregroundStyle(AppTheme.muted)

            HStack {
                Spacer()
                Image("mascot_home")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 125)
                Spacer()
            }
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(Color.white.opacity(0.58))
                .shadow(color: AppTheme.shadow, radius: 10, y: 5)
        )
    }

    private var typographySection: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle(store.text(.typography))

            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(TypographyStyle.allCases) { option in
                    Button {
                        withAnimation(.easeInOut(duration: 0.18)) {
                            store.preferences.typography = option
                        }
                    } label: {
                        VStack(spacing: 8) {
                            Text("鎖了啦")
                                .font(LockFont.font(
                                    size: 19,
                                    weight: .black,
                                    role: .headline,
                                    style: option,
                                    language: store.preferences.language
                                ))
                                .foregroundStyle(AppTheme.ink)

                            Text(option.displayName)
                                .font(.system(size: 11, weight: .bold, design: .rounded))
                                .foregroundStyle(AppTheme.muted)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 88)
                        .background(
                            RoundedRectangle(cornerRadius: 18)
                                .fill(AppTheme.card)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 18)
                                        .stroke(
                                            store.preferences.typography == option
                                            ? AppTheme.accent
                                            : AppTheme.outline,
                                            lineWidth: store.preferences.typography == option ? 2 : 1
                                        )
                                )
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var languageSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle(store.text(.language))

            VStack(spacing: 0) {
                ForEach(AppLanguage.allCases) { language in
                    Button {
                        store.preferences.language = language
                    } label: {
                        HStack {
                            Text(language.shortLabel)
                                .font(.system(size: 14, weight: .black, design: .rounded))
                                .frame(width: 34, height: 34)
                                .background(Circle().fill(AppTheme.cardWarm))

                            Text(language.displayName)
                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                                .foregroundStyle(AppTheme.ink)

                            Spacer()

                            if store.preferences.language == language {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(AppTheme.success)
                            }
                        }
                        .padding(.vertical, 11)
                        .padding(.horizontal, 12)
                    }
                    .buttonStyle(.plain)

                    if language != AppLanguage.allCases.last {
                        Divider().opacity(0.45)
                    }
                }
            }
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(AppTheme.card)
            )
        }
    }

    private var backgroundSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle(store.text(.background))

            Toggle(isOn: $store.preferences.useIllustratedBackground) {
                HStack(spacing: 10) {
                    Image("plant_illustration")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 42, height: 42)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(store.text(.illustratedBackground))
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                        Text("暖米色插畫層次")
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundStyle(AppTheme.muted)
                    }
                }
            }
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(AppTheme.card)
            )
        }
    }

    private func sectionTitle(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 18, weight: .black, design: .rounded))
            .foregroundStyle(AppTheme.ink)
    }
}
