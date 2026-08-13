import SwiftUI

struct HomeView: View {
    @ObservedObject var store: AppStore
    @ObservedObject var locationManager: LocationManager
    @State private var showingLocationSetup = false
    @State private var editingItemIndex: Int?

    private var allConfirmedToday: Bool {
        store.home.items.allSatisfy { $0.lastConfirmedAt.map(Calendar.current.isDateInToday) ?? false }
    }
    private var mascotSubject: String {
        store.home.items.first(where:{$0.title.contains("毛")})?.title ?? "毛孩"
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.background.ignoresSafeArea()
                ScrollView(showsIndicators:false) {
                    VStack(spacing: 12) {
                        header
                        MascotView(petName: mascotSubject)
                        homePanel
                        bottomNav
                    }.padding(.horizontal,16).padding(.top,8).padding(.bottom,22)
                }
            }
            .sheet(isPresented:$showingLocationSetup){ LocationSetupView(store:store, locationManager:locationManager) }
            .sheet(isPresented: Binding(get:{editingItemIndex != nil}, set:{if !$0 {editingItemIndex=nil}})) {
                if let index=editingItemIndex { ItemPickerView(store:store,replacingIndex:index) }
            }
        }.tint(AppTheme.accent)
    }

    private var header: some View {
        HStack(alignment:.top) {
            VStack(alignment:.leading,spacing:0){
                Text("鎖了嗎？").font(.system(size:31,weight:.black,design:.rounded)).foregroundStyle(AppTheme.ink)
                Text("LOCKLELA").font(.system(size:9,weight:.bold,design:.rounded)).tracking(3).foregroundStyle(AppTheme.ink)
            }
            Spacer()
            Button{showingLocationSetup=true}label:{Image(systemName:"gearshape.fill").foregroundStyle(AppTheme.brown).frame(width:42,height:42).background(Circle().fill(AppTheme.card).shadow(color:AppTheme.shadow,radius:6,y:3))}
        }
    }

    private var homePanel: some View {
        VStack(spacing:10){
            HStack {
                VStack(alignment:.leading,spacing:2){
                    Text("🏠  \(store.home.name)⌄").font(.system(size:21,weight:.black,design:.rounded))
                    Text("出門前，確認一下吧！").font(.system(size:12,weight:.medium,design:.rounded)).foregroundStyle(AppTheme.muted)
                }
                Spacer()
                Button{showingLocationSetup=true}label:{Image(systemName:"pencil").foregroundStyle(AppTheme.brown).frame(width:38,height:38).background(RoundedRectangle(cornerRadius:12).fill(Color.white.opacity(0.72)))}
            }
            ForEach(Array(store.home.items.enumerated()),id:\.element.id){index,item in
                CheckCardView(item:item,onConfirm:{withAnimation(.spring(response:0.3,dampingFraction:0.75)){store.confirm(itemID:item.id)}},onEdit:{editingItemIndex=index})
            }
            Button { for item in store.home.items where item.lastConfirmedAt == nil { store.confirm(itemID:item.id) } } label: {
                Label(allConfirmedToday ? "全部都確認完成！" : "一切都確認好了！", systemImage:"lock.fill")
                    .font(.system(size:16,weight:.bold,design:.rounded)).foregroundStyle(.white).frame(maxWidth:.infinity).padding(.vertical,14)
                    .background(RoundedRectangle(cornerRadius:17).fill(AppTheme.brown))
            }.buttonStyle(.plain)
            Text("免費版 3 格都可以自由更換").font(.system(size:11,weight:.medium,design:.rounded)).foregroundStyle(AppTheme.muted)
        }
        .padding(14).background(RoundedRectangle(cornerRadius:25,style:.continuous).fill(Color.white.opacity(0.40)).overlay(RoundedRectangle(cornerRadius:25).stroke(AppTheme.outline,lineWidth:1)))
    }

    private var bottomNav: some View {
        HStack { nav("house.fill","首頁",true); Spacer(); nav("list.clipboard","紀錄",false); Spacer(); nav("gearshape","設定",false) }.padding(.horizontal,34).padding(.top,5)
    }
    private func nav(_ icon:String,_ title:String,_ selected:Bool)->some View {
        VStack(spacing:3){Image(systemName:icon).font(.system(size:20,weight:.semibold));Text(title).font(.system(size:10,weight:.bold,design:.rounded))}.foregroundStyle(selected ? AppTheme.accent : AppTheme.ink)
    }
}
