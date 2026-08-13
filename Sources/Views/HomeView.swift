import SwiftUI

struct HomeView: View {
    @ObservedObject var store: AppStore
    @ObservedObject var locationManager: LocationManager

    @State private var showingLocationSetup = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("鎖了啦")
                                .font(.system(size: 34, weight: .bold))

                            Text("不用再回頭想第二次。")
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Text(store.home.emoji)
                            .font(.system(size: 42))
                    }

                    if store.home.coordinate == nil {
                        Button {
                            showingLocationSetup = true
                        } label: {
                            Label(
                                "先設定「我家」的位置",
                                systemImage: "location.circle"
                            )
                            .frame(maxWidth: .infinity)
                            .padding()
                        }
                        .buttonStyle(.borderedProminent)
                    } else {
                        HStack(spacing: 8) {
                            Image(systemName: "location.fill")
                            Text("離開我家時會提醒")
                        }
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.secondary)
                    }

                    Text("今天好了沒？")
                        .font(.title2.bold())
                        .padding(.top, 8)

                    ForEach(store.home.items) { item in
                        CheckCardView(item: item) {
                            withAnimation(.snappy) {
                                store.confirm(itemID: item.id)
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("免費版")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)

                        Text("1 個地方 · 3 個確認格")
                            .font(.subheadline)
                    }
                    .padding(.top, 10)
                }
                .padding(20)
            }
            .background(Color(.systemGroupedBackground))
            .sheet(isPresented: $showingLocationSetup) {
                LocationSetupView(
                    store: store,
                    locationManager: locationManager
                )
            }
        }
    }
}
