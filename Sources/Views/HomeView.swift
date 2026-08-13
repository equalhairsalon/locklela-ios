import SwiftUI

struct HomeView: View {
    @ObservedObject var store: AppStore
    @ObservedObject var locationManager: LocationManager

    @State private var showingLocationSetup = false
    @State private var editingItemIndex: Int?

    var allConfirmedToday: Bool {
        let calendar = Calendar.current
        return store.home.items.allSatisfy { item in
            guard let date = item.lastConfirmedAt else { return false }
            return calendar.isDateInToday(date)
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.background
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 18) {
                        header

                        MascotView(
                            name: "鎖寶",
                            petName: mascotSubject
                        )

                        statusHeader

                        VStack(spacing: 12) {
                            ForEach(Array(store.home.items.enumerated()), id: \.element.id) { index, item in
                                CheckCardView(
                                    item: item,
                                    onConfirm: {
                                        withAnimation(.spring(response: 0.32, dampingFraction: 0.72)) {
                                            store.confirm(itemID: item.id)
                                        }
                                    },
                                    onEdit: {
                                        editingItemIndex = index
                                    }
                                )
                            }
                        }

                        Text("免費版固定 3 格 · 三格內容都可以自由換")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundStyle(AppTheme.muted)

                        locationCard

                        if allConfirmedToday {
                            HStack(spacing: 8) {
                                Image(systemName: "checkmark.seal.fill")
                                Text("全部都好了啦！")
                            }
                            .font(.system(size: 17, weight: .bold, design: .rounded))
                            .foregroundStyle(AppTheme.success)
                            .padding(.vertical, 13)
                            .frame(maxWidth: .infinity)
                            .background(
                                Capsule()
                                    .fill(AppTheme.success.opacity(0.12))
                            )
                        }
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 10)
                    .padding(.bottom, 32)
                }
            }
            .sheet(isPresented: $showingLocationSetup) {
                LocationSetupView(
                    store: store,
                    locationManager: locationManager
                )
            }
            .sheet(
                isPresented: Binding(
                    get: { editingItemIndex != nil },
                    set: { if !$0 { editingItemIndex = nil } }
                )
            ) {
                if let index = editingItemIndex {
                    ItemPickerView(store: store, replacingIndex: index)
                }
            }
        }
        .tint(AppTheme.accent)
    }

    private var mascotSubject: String {
        if let pet = store.home.items.first(where: { $0.title.contains("毛") || $0.emoji == "🐾" }) {
            return pet.title
        }
        return store.home.items.first?.title ?? "今天"
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("鎖了啦")
                    .font(.system(size: 33, weight: .black, design: .rounded))
                    .foregroundStyle(AppTheme.ink)

                Text("不用再回頭想第二次")
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundStyle(AppTheme.muted)
            }

            Spacer()

            Button {
                showingLocationSetup = true
            } label: {
                Image(systemName: "gearshape.fill")
                    .font(.system(size: 18))
                    .foregroundStyle(AppTheme.ink)
                    .frame(width: 44, height: 44)
                    .background(Circle().fill(AppTheme.card))
            }
        }
    }

    private var statusHeader: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text("\(store.home.emoji) \(store.home.name)")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(AppTheme.ink)

                Text("今天好了沒？")
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundStyle(AppTheme.muted)
            }

            Spacer()

            if allConfirmedToday {
                Text("安心 ✓")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundStyle(AppTheme.success)
            }
        }
        .padding(.top, 4)
    }

    private var locationCard: some View {
        Button {
            showingLocationSetup = true
        } label: {
            HStack(spacing: 12) {
                Image(systemName: store.home.coordinate == nil ? "location.circle" : "location.fill")
                    .font(.system(size: 23))

                VStack(alignment: .leading, spacing: 3) {
                    Text(store.home.coordinate == nil ? "設定我家的位置" : "離開我家時自動提醒")
                        .font(.system(size: 15, weight: .bold, design: .rounded))

                    Text(store.home.coordinate == nil ? "設定後才會啟用離家提醒" : "核心資料只存在你的 iPhone")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundStyle(AppTheme.muted)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(AppTheme.muted)
            }
            .foregroundStyle(AppTheme.ink)
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(AppTheme.card)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .stroke(AppTheme.outline, lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}
