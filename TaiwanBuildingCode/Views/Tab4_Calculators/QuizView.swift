//
//  QuizView.swift
//  室內裝修法規全圖解
//

import SwiftUI

struct CalculatorsHomeView: View {
    @EnvironmentObject private var iap: IAPManager
    @State private var showPaywall = false

    private let sections: [InteriorToolSection] = [
        .init(title: "送件檢核", subtitle: "申請前先抓缺件與審查風險", tools: [
            .init(title: "裝修許可判斷", subtitle: "是否需辦室內裝修許可", icon: "doc.badge.gearshape", accent: AppTheme.rust, steps: ["確認是否涉及固著天花板、牆面、隔間或主要材料變更。", "確認是否屬供公眾使用建築物或依法需專業簽證案件。", "整理平面圖、材料表、消防/機電影響範圍與施工範圍照片。"]),
            .init(title: "圖說文件清單", subtitle: "申請圖、竣工圖、材料表", icon: "list.clipboard", accent: AppTheme.resourceBlue, steps: ["平面配置圖標示施工範圍與既有/新增隔間。", "天花、牆面、地坪材料註記防火性能或證明文件。", "附設計/施工廠商登記資料與業主委託文件。"]),
            .init(title: "竣工查驗清單", subtitle: "完工前逐項自查", icon: "checkmark.seal", accent: AppTheme.leaf, steps: ["現場尺寸、材料、出口動線需與核准圖說一致。", "拍攝隱蔽工程、管線穿越、防火填塞與完工照片。", "彙整材料證明、施工紀錄與竣工圖版本。"]),
            .init(title: "變更使用初判", subtitle: "用途變更與裝修併案提醒", icon: "arrow.triangle.branch", accent: AppTheme.gold, steps: ["確認原核准用途、現況使用與擬變更用途。", "檢查防火避難、停車、無障礙、廁所與容留人數是否受影響。", "若涉及用途組別變更，先列入建管與消防雙軌審查。"], isPro: true),
        ]),
        .init(title: "尺寸快算", subtitle: "現場常見尺寸先做可行性檢核", tools: [
            .init(title: "逃生動線寬度", subtitle: "走廊、出口、動線瓶頸", icon: "figure.walk.motion", accent: AppTheme.primary, steps: ["量測最窄淨寬，扣除門扇、櫃體、展示架與固定設備。", "以實際通行瓶頸作為檢核點，不只看圖面標註尺寸。", "高人流或供公眾使用空間需回查現行技術規則。"]),
            .init(title: "門扇淨寬檢核", subtitle: "門框、把手、開啟角度", icon: "door.left.hand.open", accent: AppTheme.resourceBlue, steps: ["以門扇開啟後可通行淨寬檢核，不採門洞粗胚尺寸。", "確認門扇開啟方向不壓縮逃生路徑。", "涉及無障礙通路時同步查核門檻與操作空間。"]),
            .init(title: "樓梯級高級深", subtitle: "裝修後不可破壞原安全性", icon: "stairs", accent: AppTheme.rust, steps: ["裝修地坪厚度可能改變第一階/最後一階級高。", "防滑條、收邊條不得造成絆倒或有效級深不足。", "公共動線樓梯應保留照明、扶手與防滑辨識。"], isPro: true),
            .init(title: "天花淨高檢核", subtitle: "降板、管線、設備後淨高", icon: "arrow.up.and.down.square", accent: AppTheme.gold, steps: ["以完成面到完成面量測，包含燈具、風管與維修孔突出。", "低樑區、走道轉折與出入口上方需分點檢核。", "若降低原防煙/排煙或消防灑水效能，應列入專業檢討。"], isPro: true),
            .init(title: "材料面積估算", subtitle: "牆、天花、地坪快速盤點", icon: "ruler", accent: AppTheme.leaf, steps: ["依房間或防火區劃分區估算，避免材料證明與實際位置混淆。", "天花、牆面、固定櫃體飾材分別記錄。", "以可追溯品牌、型號、批號保留送審與查驗資料。"], isPro: true),
        ]),
        .init(title: "公安與防火", subtitle: "降低審查補件與現場違規機率", tools: [
            .init(title: "公安申報週期", subtitle: "依用途與規模提醒", icon: "calendar.badge.clock", accent: AppTheme.resourceBlue, steps: ["先確認建築物用途類組與是否供公眾使用。", "整理最近一次申報紀錄、改善事項與本次裝修影響。", "裝修若改變用途或動線，申報前應重新檢核現況。"]),
            .init(title: "內裝材料分級", subtitle: "耐燃、防焰、證明文件", icon: "flame", accent: AppTheme.rust, steps: ["區分耐燃材料、防焰物品與一般裝飾材料。", "證明文件需對應實際材料品牌、型號、厚度與施工位置。", "現場替代材料要先更新圖說與證明，不等竣工才補。"], isPro: true),
            .init(title: "防火區劃穿孔", subtitle: "管線穿越與防火填塞", icon: "shield.lefthalf.filled", accent: AppTheme.primary, steps: ["標註所有牆、樓板穿越位置與管線種類。", "使用合格防火填塞系統，保留施工前中後照片。", "竣工查驗時提供位置索引，避免查驗無法追溯。"], isPro: true),
            .init(title: "緊急照明檢核", subtitle: "出口標示、避難方向", icon: "lightbulb.max", accent: AppTheme.gold, steps: ["確認停電時仍可辨識出口、轉折與高低差。", "招牌、裝飾、隔間不得遮蔽出口標示。", "完工後以夜間或關燈狀態拍攝測試紀錄。"], isPro: true),
            .init(title: "排煙開口初判", subtitle: "隔間後排煙能力提醒", icon: "wind", accent: AppTheme.leaf, steps: ["確認新增隔間是否切斷原排煙開口或自然排煙路徑。", "機械排煙、風管、閘門與天花高度需一起檢討。", "有疑義時優先交由消防設備師或建築師確認。"], isPro: true),
        ]),
        .init(title: "現場管理", subtitle: "把法規要求轉成施工可執行項目", tools: [
            .init(title: "施工前風險盤點", subtitle: "鄰損、噪音、保護、撤離", icon: "exclamationmark.triangle", accent: AppTheme.rust, steps: ["確認管委會施工時段、電梯保護與垃圾清運規範。", "拍攝既有牆面、地坪、管線、消防設備與公共區域狀態。", "列出拆除、鑽孔、焊接、粉塵與用電風險。"]),
            .init(title: "管委會告知包", subtitle: "公告、保護、施工聯絡", icon: "building.2", accent: AppTheme.resourceBlue, steps: ["提供施工期間、負責人、緊急聯絡與每日進出規則。", "電梯、走廊、消防通道保護方式需明確。", "禁止阻塞逃生動線與消防設備。"], isPro: true),
            .init(title: "隱蔽工程紀錄", subtitle: "封板前照片與位置索引", icon: "camera.macro", accent: AppTheme.primary, steps: ["封板前拍攝管線、防火填塞、補強、吊架與檢修口。", "照片命名需包含日期、空間、方向與圖面編號。", "交屋時提供業主與日後維修查詢。"], isPro: true),
            .init(title: "完工交付清單", subtitle: "竣工圖、材料、保固、照片", icon: "shippingbox", accent: AppTheme.leaf, steps: ["交付竣工圖、材料證明、設備保固與施工紀錄。", "標註維修孔、閥件、弱電箱與消防設備位置。", "保留送審版、核准版、竣工版差異說明。"], isPro: true),
            .init(title: "題庫測驗", subtitle: "用案例複習高頻風險", icon: "questionmark.circle", accent: AppTheme.gold, steps: ["以選擇題確認裝修許可、公安申報與現場查驗觀念。", "答題後可回到相關圖解複習。", "免費題庫可先預覽，完整題庫隨 Pro 解鎖。"], destination: .quiz),
        ]),
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.paper.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        header
                        ForEach(sections) { section in
                            toolSection(section)
                        }
                        Spacer().frame(height: 104)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 18)
                }
            }
            .sheet(isPresented: $showPaywall) {
                PaywallView()
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("PRO TOOLBOX")
                        .font(.system(size: 9, weight: .medium))
                        .italic()
                        .kerning(3)
                        .foregroundStyle(AppTheme.mute)
                    Text("裝修法規工具")
                        .font(.system(size: 34, weight: .heavy, design: .serif))
                        .foregroundStyle(AppTheme.primary)
                }
                Spacer()
                NavigationLink { PaywallView() } label: {
                    Text("Pro / 解鎖完整圖解")
                        .font(.system(size: 13, weight: .heavy))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 9)
                        .background(AppTheme.primary, in: Capsule())
                }
            }
            Text("從申請、圖說、尺寸、防火公安到完工交付，把常用判斷整理成可勾選的現場工具。")
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(AppTheme.mute)
                .lineSpacing(3)
            Rectangle().fill(AppTheme.line).frame(height: 1).padding(.top, 4)
        }
    }

    private func toolSection(_ section: InteriorToolSection) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                Text(section.title)
                    .font(.system(size: 20, weight: .heavy))
                    .foregroundStyle(AppTheme.primary)
                Spacer()
                Text(section.subtitle)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(AppTheme.mute)
                    .lineLimit(1)
            }

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 158), spacing: 10)], spacing: 10) {
                ForEach(section.tools) { tool in
                    toolCard(tool)
                }
            }
        }
    }

    @ViewBuilder
    private func toolCard(_ tool: InteriorTool) -> some View {
        let locked = tool.isPro && !iap.isUnlocked
        if locked {
            Button { showPaywall = true } label: {
                toolCardContent(tool, locked: true)
            }
            .buttonStyle(.plain)
        } else {
            NavigationLink {
                switch tool.destination {
                case .checklist:
                    InteriorToolDetailView(tool: tool)
                case .quiz:
                    QuizView()
                }
            } label: {
                toolCardContent(tool, locked: false)
            }
            .buttonStyle(.plain)
        }
    }

    private func toolCardContent(_ tool: InteriorTool, locked: Bool) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: tool.icon)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(tool.accent)
                    .frame(width: 38, height: 38)
                    .background(tool.accent.opacity(0.12), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                Spacer()
                if locked {
                    Image(systemName: "crown.fill")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(AppTheme.rust)
                }
            }
            Text(tool.title)
                .font(.system(size: 16, weight: .heavy))
                .foregroundStyle(AppTheme.primary)
                .lineLimit(1)
            Text(tool.subtitle)
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(AppTheme.mute)
                .lineLimit(2)
            Spacer(minLength: 0)
        }
        .padding(13)
        .frame(maxWidth: .infinity, minHeight: 126, alignment: .topLeading)
        .background(.white.opacity(0.88), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(locked ? AppTheme.rust.opacity(0.3) : AppTheme.line, lineWidth: 1))
        .shadow(color: AppTheme.primary.opacity(0.04), radius: 6, y: 3)
    }
}

private struct InteriorToolDetailView: View {
    let tool: InteriorTool
    @State private var checked: Set<String> = []

    var body: some View {
        ZStack {
            AppTheme.paper.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack(spacing: 14) {
                        Image(systemName: tool.icon)
                            .font(.system(size: 28, weight: .semibold))
                            .foregroundStyle(tool.accent)
                            .frame(width: 58, height: 58)
                            .background(tool.accent.opacity(0.12), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                        VStack(alignment: .leading, spacing: 4) {
                            Text(tool.title)
                                .font(.system(size: 28, weight: .heavy, design: .serif))
                                .foregroundStyle(AppTheme.primary)
                            Text(tool.subtitle)
                                .font(.system(size: 14, weight: .medium))
                                .foregroundStyle(AppTheme.mute)
                        }
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(tool.steps, id: \.self) { step in
                            Button {
                                if checked.contains(step) {
                                    checked.remove(step)
                                } else {
                                    checked.insert(step)
                                }
                            } label: {
                                HStack(alignment: .top, spacing: 12) {
                                    Image(systemName: checked.contains(step) ? "checkmark.circle.fill" : "circle")
                                        .font(.system(size: 22, weight: .semibold))
                                        .foregroundStyle(checked.contains(step) ? AppTheme.leaf : AppTheme.mute)
                                    Text(step)
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundStyle(AppTheme.primary)
                                        .multilineTextAlignment(.leading)
                                    Spacer(minLength: 0)
                                }
                                .padding(14)
                                .background(.white.opacity(0.88), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                                .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).stroke(AppTheme.line, lineWidth: 1))
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    Text(Constants.legalDisclaimer)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(AppTheme.mute)
                        .padding(14)
                        .background(AppTheme.kraft.opacity(0.8), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                .padding(20)
                .padding(.bottom, 80)
            }
        }
        .navigationTitle(tool.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct InteriorToolSection: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let tools: [InteriorTool]
}

private struct InteriorTool: Identifiable {
    enum Destination {
        case checklist
        case quiz
    }

    let id = UUID()
    let title: String
    let subtitle: String
    let icon: String
    let accent: Color
    let steps: [String]
    var isPro: Bool = false
    var destination: Destination = .checklist
}

struct QuizView: View {
    @EnvironmentObject private var iap: IAPManager
    @EnvironmentObject private var store: ArticleStore
    @State private var selectedQuestion = QuizQuestion.all.first!
    @State private var selectedOption: Int?
    @State private var showPaywall = false

    private var currentIndex: Int {
        QuizQuestion.all.firstIndex(of: selectedQuestion) ?? 0
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.paper.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        header
                        questionPicker
                        questionCard
                        relatedArticleSection
                        Spacer().frame(height: 104)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 54)
                }
            }
            .sheet(isPresented: $showPaywall) {
                PaywallView()
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("PRACTICE DESK")
                .font(.system(size: 9, weight: .medium))
                .italic()
                .kerning(3)
                .foregroundStyle(AppTheme.mute)
            Text("題庫測驗")
                .font(.system(size: 34, weight: .heavy))
                .foregroundStyle(AppTheme.primary)
            Text("用裝修情境複習常見法規風險，答題後可回到相關圖解。")
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(AppTheme.mute)
            Rectangle().fill(AppTheme.line).frame(height: 1).padding(.top, 4)
        }
    }

    private var questionPicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(QuizQuestion.all) { question in
                    let locked = !QuizQuestion.canAccess(question, unlocked: iap.isUnlocked)
                    Button {
                        if locked {
                            showPaywall = true
                        } else {
                            selectedQuestion = question
                            selectedOption = nil
                        }
                    } label: {
                        HStack(spacing: 5) {
                            if locked { Image(systemName: "lock.fill") }
                            Text(question.id)
                        }
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(selectedQuestion == question ? .white : AppTheme.primary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(selectedQuestion == question ? AppTheme.resourceBlue : .white, in: Capsule())
                        .overlay(Capsule().stroke(AppTheme.line, lineWidth: selectedQuestion == question ? 0 : 1))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var questionCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(selectedQuestion.topic)
                    .font(.system(size: 12, weight: .heavy))
                    .foregroundStyle(AppTheme.resourceBlue)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(AppTheme.resourceSurface, in: Capsule())
                Spacer()
                Text("\(currentIndex + 1) / \(QuizQuestion.all.count)")
                    .font(.custom("Times New Roman", size: 15))
                    .italic()
                    .foregroundStyle(AppTheme.mute)
            }

            Text(selectedQuestion.question)
                .font(.system(size: 22, weight: .heavy))
                .foregroundStyle(AppTheme.primary)
                .lineSpacing(3)

            VStack(spacing: 10) {
                ForEach(Array(selectedQuestion.options.enumerated()), id: \.offset) { index, option in
                    answerButton(index: index, option: option)
                }
            }

            if let selectedOption {
                let isCorrect = selectedOption == selectedQuestion.correctIndex
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 8) {
                        Image(systemName: isCorrect ? "checkmark.seal.fill" : "xmark.seal.fill")
                        Text(isCorrect ? "答對了" : "再檢查一次")
                    }
                    .font(.system(size: 16, weight: .heavy))
                    .foregroundStyle(isCorrect ? AppTheme.leaf : AppTheme.rust)
                    Text(selectedQuestion.explanation)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(AppTheme.mute)
                        .lineSpacing(4)
                }
                .padding(14)
                .background(AppTheme.kraft, in: RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(AppTheme.line, lineWidth: 1))
    }

    private func answerButton(index: Int, option: String) -> some View {
        let isSelected = selectedOption == index
        let isCorrect = index == selectedQuestion.correctIndex
        let background: Color = {
            guard selectedOption != nil else { return AppTheme.paper }
            if isCorrect { return AppTheme.leaf.opacity(0.16) }
            if isSelected { return AppTheme.rust.opacity(0.12) }
            return AppTheme.paper
        }()

        return Button {
            selectedOption = index
        } label: {
            HStack(spacing: 10) {
                Text(String(UnicodeScalar(65 + index)!))
                    .font(.system(size: 12, weight: .heavy))
                    .foregroundStyle(.white)
                    .frame(width: 24, height: 24)
                    .background(isSelected ? AppTheme.rust : AppTheme.resourceBlue, in: Circle())
                Text(option)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(AppTheme.primary)
                    .multilineTextAlignment(.leading)
                Spacer()
            }
            .padding(12)
            .background(background, in: RoundedRectangle(cornerRadius: 12))
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(AppTheme.line, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private var relatedArticleSection: some View {
        if let id = selectedQuestion.relatedArticleId,
           let article = store.article(by: id) {
            NavigationLink {
                if iap.canAccess(article: article, allArticles: store.allArticles) {
                    ArticleDetailView(article: article)
                } else {
                    PaywallView()
                }
            } label: {
                HStack(spacing: 12) {
                    Image(systemName: "doc.text.magnifyingglass")
                        .foregroundStyle(AppTheme.resourceBlue)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("相關圖解")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(AppTheme.mute)
                        Text(article.title_zh)
                            .font(.system(size: 16, weight: .heavy))
                            .foregroundStyle(AppTheme.primary)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundStyle(AppTheme.mute)
                }
                .padding(14)
                .background(AppTheme.resourceSurface, in: RoundedRectangle(cornerRadius: 14))
            }
            .buttonStyle(.plain)
        }
    }
}

#Preview {
    QuizView()
        .environmentObject(IAPManager())
        .environmentObject(ArticleStore.preview)
}
