import Foundation

struct ProfessionalTool: Identifiable, Hashable {
    let id: Int
    let title: String
    let group: String
    let focus: String
    let icon: String

    var checklist: [String] {
        [
            "確認「\(title)」的適用場所、對象、條件、法源與負責角色。",
            "逐項核對重點：\(focus)。",
            "完成必要量測、圖說、照片、證明或紀錄，標示版本與日期。",
            "記錄缺失、改善責任人、完成期限、複查結果與待追蹤事項。"
        ]
    }
}

enum ProfessionalToolCatalog {
    static let headerEyebrow = "PROFESSIONAL RENOVATION TOOLBOX"
    static let headerTitle = "室內裝修專業工具箱"
    static let headerSubtitle = "每個工具都有可勾選查核、風險分數速算、持久化案件筆記與分享紀錄。"
    static let searchPrompt = "搜尋申請、圖說或施工重點"
    static let storageKeyPrefix = "interior-renovation-tool.notes"
    static let disclaimer = Constants.legalDisclaimer

    private static let specs: [(String, String, [String])] = [
        ("裝修許可", "doc.badge.gearshape.fill", ["裝修行為定義初判", "免申請範圍檢核", "申請人資格檢核", "審查機構選擇檢核", "簡易室裝程序檢核", "二階段申請程序檢核", "許可期限檢核", "變更設計程序檢核", "施工許可張貼檢核", "竣工期限追蹤"]),
        ("圖說文件", "doc.text.magnifyingglass", ["現況平面圖檢核", "裝修平面圖檢核", "天花板圖檢核", "地坪圖檢核", "隔間尺寸圖檢核", "材料表檢核", "消防設備圖檢核", "電氣設備圖檢核", "簽章資格檢核", "送審文件總檢核"]),
        ("防火區劃", "shield.lefthalf.filled", ["防火區劃範圍檢核", "防火牆完整性檢核", "防火門性能檢核", "防火捲門檢核", "垂壁與排煙區劃", "管線貫穿填塞檢核", "挑空區劃檢核", "避難層區劃檢核", "防煙區劃檢核", "區劃變更衝擊檢核"]),
        ("材料設備", "square.3.layers.3d.down.right", ["耐燃一級材料檢核", "耐燃二級材料檢核", "耐燃三級材料檢核", "天花材料證明檢核", "牆面材料證明檢核", "地坪材料檢核", "固定家具材料檢核", "照明設備安全檢核", "空調設備界面檢核", "材料證明歸檔"]),
        ("施工管理", "hammer.fill", ["開工前現場會勘", "施工圍籬防護檢核", "動火作業檢核", "臨時用電檢核", "粉塵噪音控制", "廢棄物清運檢核", "施工日誌檢核", "隱蔽工程拍照", "專業技術人員查核", "施工變更追蹤"]),
        ("竣工查驗", "checkmark.seal.fill", ["竣工平面圖檢核", "竣工材料表檢核", "現場尺寸複核", "防火設備複核", "消防設備複核", "避難動線複核", "照片紀錄總檢核", "竣工查驗申請", "查驗缺失改善", "合格證明歸檔"]),
        ("變更使用", "arrow.left.arrow.right.square.fill", ["使用類組變更初判", "跨組變更條件檢核", "變更使用文件表", "停車空間影響檢核", "避難設施影響檢核", "防火區劃影響檢核", "消防設備影響檢核", "結構安全影響檢核", "無障礙設施影響", "變更使用竣工檢核"]),
        ("公安申報", "building.badge.exclamationmark.fill", ["公安申報頻率檢核", "檢查簽證範圍", "防火避難設施檢查", "設備安全項目檢查", "改善計畫書檢核", "申報附件檢核", "檢查人資格檢核", "線上申報資料檢核", "申報結果追蹤", "公安紀錄歸檔"]),
        ("專業責任", "person.badge.shield.checkmark.fill", ["設計人資格檢核", "施工業資格檢核", "專業技術人員資格", "簽證責任範圍", "監造界面檢核", "承攬契約重點檢核", "材料責任文件", "變更紀錄責任", "保固責任檢核", "專業責任文件歸檔"]),
        ("現場風險", "exclamationmark.triangle.fill", ["逃生通道淨空", "出口門開啟方向", "走廊寬度檢核", "樓梯安全檢核", "高差防墜檢核", "玻璃安全檢核", "浴廁防滑檢核", "兒童場所安全檢核", "高齡場所安全檢核", "完工交付安全巡檢"])
    ]

    static let groups = specs.map(\.0)

    static let tools: [ProfessionalTool] = specs.enumerated().flatMap { groupIndex, spec in
        spec.2.enumerated().map { itemIndex, title in
            ProfessionalTool(
                id: groupIndex * 10 + itemIndex + 1,
                title: title,
                group: spec.0,
                focus: "\(spec.0)情境的適用條件、現場狀態、文件完整性與期限風險",
                icon: spec.1
            )
        }
    }
}
