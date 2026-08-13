import SwiftUI

struct ItemPickerView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var store: AppStore
    let replacingIndex: Int
    @State private var customTitle=""
    @State private var customEmoji="✨"
    @State private var customVerb="好了"
    @State private var showingCustom=false
    private let columns=[GridItem(.flexible(),spacing:10),GridItem(.flexible(),spacing:10),GridItem(.flexible(),spacing:10)]

    var body: some View {
        NavigationStack {
            ZStack { AppTheme.background.ignoresSafeArea(); ScrollView(showsIndicators:false){
                VStack(alignment:.leading,spacing:16){
                    Text("選擇項目").font(.system(size:28,weight:.black,design:.rounded)).frame(maxWidth:.infinity,alignment:.center)
                    Text("選 3 個你最常忘記的 · 免費版可選 3 項").font(.system(size:12,weight:.medium,design:.rounded)).foregroundStyle(AppTheme.muted).frame(maxWidth:.infinity,alignment:.center)
                    LazyVGrid(columns:columns,spacing:10){
                        ForEach(CheckPreset.defaults){preset in
                            Button{store.replaceFreeItem(at:replacingIndex,with:preset);dismiss()}label:{
                                VStack(spacing:6){Image(preset.assetName).resizable().scaledToFit().frame(height:49).clipShape(RoundedRectangle(cornerRadius:10));Text(preset.title).font(.system(size:13,weight:.bold,design:.rounded)).foregroundStyle(AppTheme.ink)}
                                .frame(maxWidth:.infinity).frame(height:96).padding(5).background(RoundedRectangle(cornerRadius:17).fill(AppTheme.card).shadow(color:AppTheme.shadow,radius:5,y:3)).overlay(RoundedRectangle(cornerRadius:17).stroke(AppTheme.outline,lineWidth:1))
                            }.buttonStyle(.plain)
                        }
                        Button{showingCustom.toggle()}label:{VStack(spacing:7){Image(systemName:"plus").font(.system(size:29,weight:.medium));Text("自訂").font(.system(size:13,weight:.bold,design:.rounded))}.foregroundStyle(AppTheme.ink).frame(maxWidth:.infinity).frame(height:96).background(RoundedRectangle(cornerRadius:17).fill(AppTheme.card))}.buttonStyle(.plain)
                    }
                    if showingCustom { customEditor }
                }.padding(18)
            }}
            .toolbar{ToolbarItem(placement:.topBarLeading){Button{dismiss()}label:{Image(systemName:"chevron.left")}}}
        }
    }

    private var customEditor: some View {
        VStack(alignment:.leading,spacing:12){
            Text("自訂項目").font(.system(size:20,weight:.black,design:.rounded))
            HStack{TextField("圖示",text:$customEmoji).frame(width:70);TextField("例如：離子夾",text:$customTitle)}.textFieldStyle(.roundedBorder)
            TextField("完成文字，例如：拔了",text:$customVerb).textFieldStyle(.roundedBorder)
            Button("儲存這一格"){store.replaceFreeItem(at:replacingIndex,customTitle:customTitle,emoji:customEmoji,completedVerb:customVerb);dismiss()}
                .font(.system(size:15,weight:.bold,design:.rounded)).frame(maxWidth:.infinity).padding(.vertical,13).foregroundStyle(.white).background(RoundedRectangle(cornerRadius:15).fill(AppTheme.brown)).disabled(customTitle.trimmingCharacters(in:.whitespacesAndNewlines).isEmpty)
        }.padding(15).background(RoundedRectangle(cornerRadius:20).fill(AppTheme.card))
    }
}
