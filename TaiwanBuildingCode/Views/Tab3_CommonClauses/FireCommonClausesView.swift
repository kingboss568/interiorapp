//
//  FireCommonClausesView.swift
//  室內裝修法規全圖解
//

import SwiftUI

struct FireCommonClausesView: View {
    private let groups: [FireClauseGroup] = [
        .init(title: "室內裝修", subtitle: "定義、申請、查驗", rows: [
            .init(article: "建築物室內裝修管理辦法 第3條", title: "室內裝修定義", note: "天花板、內部牆面、固定隔屏與分間牆等固定裝修，通常屬室內裝修判斷重點。"),
            .init(article: "建築物室內裝修管理辦法", title: "施工許可前不得施工", note: "應先完成圖說審查、取得施工許可，再進入現場施工與竣工查驗。"),
            .init(article: "建築物室內裝修管理辦法 第33條", title: "簡易案件條件", note: "住宅、樓地板面積、防火區劃等條件需整體檢核，不能只看單一項目。")
        ]),
        .init(title: "變更使用", subtitle: "類組、用途、執照", rows: [
            .init(article: "建築物使用類組及變更使用辦法 第2條", title: "依核定類組使用", note: "建築物應依核定用途使用，跨類組或用途變更時需檢討是否申請變更使用。"),
            .init(article: "建築物使用類組及變更使用辦法 附表三", title: "變更使用原則表", note: "原用途到新用途的變更路徑，需依附表原則判讀申請與檢討項目。"),
            .init(article: "建築物使用類組及變更使用辦法 附表四", title: "檢討標準表", note: "構造、防火區劃、防火避難、消防設備與停車空間都可能成為審查重點。")
        ]),
        .init(title: "防火避難", subtitle: "區劃、出口、樓梯", rows: [
            .init(article: "建築技術規則 建築設計施工編", title: "防火區劃", note: "裝修與用途變更常牽涉防火牆、防火門窗與區劃完整性檢討。"),
            .init(article: "建築技術規則 建築設計施工編", title: "避難動線", note: "出口、樓梯、走廊與避難方向不得因裝修而被縮減、遮蔽或改變使用安全。"),
            .init(article: "各類場所消防安全設備設置標準", title: "消防設備", note: "用途或裝修調整後，灑水、警報、排煙與緊急照明可能需要重新檢討。")
        ]),
        .init(title: "公安申報", subtitle: "檢查、申報、管理", rows: [
            .init(article: "建築物公共安全檢查簽證及申報辦法", title: "定期申報", note: "特定場所應依用途與規模辦理公共安全檢查簽證及申報。"),
            .init(article: "建築物公共安全檢查簽證及申報辦法", title: "檢查項目", note: "防火避難設施、設備安全、避難層出入口與直通樓梯常是檢查核心。"),
            .init(article: "建築法", title: "使用安全責任", note: "裝修後仍應維持合法使用與公共安全，管理權人需留意申報與維護責任。")
        ]),
        .init(title: "現場風險", subtitle: "先拆、遮蔽、誤用", rows: [
            .init(article: "建築物室內裝修管理辦法", title: "未申請先施工", note: "未完成許可即拆除或裝修，是室內裝修案件常見高風險樣態。"),
            .init(article: "建築物使用類組及變更使用辦法", title: "停車空間誤用", note: "停車空間改作倉儲、營業或其他用途時，通常需要檢討核定使用與安全條件。"),
            .init(article: "建築物公共安全檢查相關規定", title: "設備遮蔽", note: "撒水頭、消防栓、排煙與出口標示若被裝修遮蔽，會直接影響公共安全。")
        ])
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.paper.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        Text("QUICK REFERENCE")
                            .font(.system(size: 9, weight: .medium))
                            .italic()
                            .kerning(3)
                            .foregroundStyle(AppTheme.mute)
                            Text("常用法條")
                            .font(.system(size: 34, weight: .heavy))
                            .foregroundStyle(AppTheme.primary)
                        Rectangle().fill(AppTheme.line).frame(height: 1)

                        ForEach(groups) { group in
                            VStack(alignment: .leading, spacing: 10) {
                                HStack(alignment: .firstTextBaseline) {
                                    Text(group.title)
                                        .font(.system(size: 20, weight: .heavy))
                                    Spacer()
                                    Text(group.subtitle)
                                        .font(.system(size: 11, weight: .semibold))
                                        .foregroundStyle(AppTheme.mute)
                                }
                                ForEach(group.rows) { row in
                                    VStack(alignment: .leading, spacing: 5) {
                                        Text(row.article)
                                            .font(.system(size: 12, weight: .bold))
                                            .foregroundStyle(AppTheme.rust)
                                        Text(row.title)
                                            .font(.system(size: 17, weight: .heavy))
                                        Text(row.note)
                                            .font(.system(size: 13))
                                            .foregroundStyle(AppTheme.mute)
                                            .lineSpacing(3)
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(14)
                                    .background(.white, in: RoundedRectangle(cornerRadius: 12))
                                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(AppTheme.line, lineWidth: 1))
                                }
                            }
                        }
                        Spacer().frame(height: 104)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 54)
                }
            }
        }
    }
}

private struct FireClauseGroup: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let rows: [FireClauseRow]
}

private struct FireClauseRow: Identifiable {
    let id = UUID()
    let article: String
    let title: String
    let note: String
}

#Preview {
    FireCommonClausesView()
}
