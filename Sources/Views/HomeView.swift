import SwiftUI

struct HomeView: View {
    @ObservedObject var store: AppStore
    @ObservedObject var locationManager: LocationManager

    @State private var showingLocationSetup = false
    @State private var showingAppearance = false
    @State private var editingItemIndex: Int?

    private var allConfirmedToday: Bool {
        store.home.items.allSatisfy {
            $0.lastConfirmedAt.map(Calendar.current.isDateInToday) ?? false
        }
    }

    private var mascotSubject: String {
        store.home.items.first(where: { $0.title.contains("毛") })?.title ?? "毛孩"
    }

    var body: some View {
        NavigationStack {
            ZStack {
                IllustratedBackgroundView(
                    enabled: store.preferences.useIllustratedBackground
                )

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 12) {
                        header
                        MascotView(
                            petName: mascotSubject,
                            typography: store.preferences.typography,
                            language: store.preferences.language
                        )
                        homePanel
                        bottomNav
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 22)
                }
            }
            .sheet(isPresented: $showingLocationSetup) {
                LocationSetupView(
                    store: store,
                    locationManager: locationManager
                )
            }
            .sheet(isPresented: $showingAppearance) {
                AppearanceSettingsView(store: store)
            }
            .sheet(
                isPresented: Binding(
                    get: { editingItemIndex != nil },
                    set: { if !$0 { editingItemIndex = nil } }
                )
            ) {
                if let index = editingItemIndex {
                    ItemPickerView(
                        store: store,
                        replacingIndex: index
                    )
                }
            }
        }
        .tint(AppTheme.accent)
    }

    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 1) {
                Text("鎖了啦")
                    .font(LockFont.font(
                        size: 34,
                        weight: .black,
                        role: .largeTitle,
                        style: store.preferences.typography,
                        language: store.preferences.language
                    ))
                    .foregroundStyle(AppTheme.ink)

                Text("LOCKLELA")
                    .font(.system(size: 9, weight: .bold, design: .rounded))
                    .tracking(3.2)
                    .foregroundStyle(AppTheme.ink.opacity(0.88))
            }

            Spacer()

            Button {
                showingAppearance = true
            } label: {
                Image(systemName: "paintpalette.fill")
                    .foregroundStyle(AppTheme.brown)
                    .frame(width: 42, height: 42)
                    .background(
                        Circle()
                            .fill(AppTheme.card)
                            .shadow(color: AppTheme.shadow, radius: 6, y: 3)
                    )
            }
        }
    }

    private var homePanel: some View {
        VStack(spacing: 10) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("🏠  \(store.home.name)⌄")
                        .font(LockFont.font(
                            size: 22,
                            weight: .black,
                            role: .title2,
                            style: store.preferences.typography,
                            language: store.preferences.language
                        ))

                    Text(store.text(.brandSubtitle))
                        .font(LockFont.font(
                            size: 12,
                            weight: .medium,
                            role: .caption,
                            style: store.preferences.typography,
                            language: store.preferences.language
                        ))
                        .foregroundStyle(AppTheme.muted)
                }

                Spacer()

                Button {
                    showingLocationSetup = true
                } label: {
                    Image(systemName: "location.fill")
                        .foregroundStyle(AppTheme.brown)
                        .frame(width: 38, height: 38)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.white.opacity(0.74))
                        )
                }
            }

            ForEach(Array(store.home.items.enumerated()), id: \.element.id) { index, item in
                CheckCardView(
                    item: item,
                    typography: store.preferences.typography,
                    language: store.preferences.language,
                    onConfirm: {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                            store.confirm(itemID: item.id)
                        }
                    },
                    onEdit: {
                        editingItemIndex = index
                    }
                )
            }

            Button {
                for item in store.home.items where item.lastConfirmedAt == nil {
                    store.confirm(itemID: item.id)
                }
            } label: {
                Label(
                    allConfirmedToday ? store.text(.allDone) : store.text(.allConfirmed),
                    systemImage: "lock.fill"
                )
                .font(LockFont.font(
                    size: 16,
                    weight: .bold,
                    role: .headline,
                    style: store.preferences.typography,
                    language: store.preferences.language
                ))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 17)
                        .fill(AppTheme.brown)
                )
            }
            .buttonStyle(.plain)

            Text(store.text(.freeThreeSlots))
                .font(.system(size: 11, weight: .medium, design: .rounded))
                .foregroundStyle(AppTheme.muted)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 25, style: .continuous)
                .fill(Color.white.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 25)
                        .stroke(AppTheme.outline, lineWidth: 1)
                )
                .shadow(color: AppTheme.shadow, radius: 10, y: 5)
        )
    }

    private var bottomNav: some View {
        HStack {
            nav("house.fill", store.text(.home), true)
            Spacer()
            nav("list.clipboard", store.text(.records), false)
            Spacer()
            nav("gearshape", store.text(.settings), false)
        }
        .padding(.horizontal, 34)
        .padding(.top, 5)
    }

    private func nav(_ icon: String, _ title: String, _ selected: Bool) -> some View {
        VStack(spacing: 3) {
            Image(systemName: icon)
                .font(.system(size: 20, weight: .semibold))

            Text(title)
                .font(.system(size: 10, weight: .bold, design: .rounded))
        }
        .foregroundStyle(selected ? AppTheme.accent : AppTheme.ink)
    }
}
