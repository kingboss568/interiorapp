//
//  RegulatoryResource.swift
//  室內裝修法規全圖解
//
//  Curated official links for law lookup and interior renovation work.
//

import Foundation

struct RegulatoryResource: Identifiable, Hashable {
    enum Category: String, CaseIterable, Identifiable {
        case law = "法規"
        case agency = "機關"
        case engineering = "工程"
        case system = "系統"

        var id: String { rawValue }
    }

    let id: String
    let title: String
    let subtitle: String
    let category: Category
    let url: URL
    let symbolName: String
    let keywords: [String]

    static let official: [RegulatoryResource] = [
        .init(
            id: "interior-renovation-law",
            title: "建築物室內裝修管理辦法",
            subtitle: "全國法規資料庫：室內裝修定義、申請、施工許可與查驗",
            category: .law,
            url: URL(string: "https://law.moj.gov.tw/Law/LawSearchResult.aspx?ty=ONEBAR&kw=%E5%BB%BA%E7%AF%89%E7%89%A9%E5%AE%A4%E5%85%A7%E8%A3%9D%E4%BF%AE%E7%AE%A1%E7%90%86%E8%BE%A6%E6%B3%95")!,
            symbolName: "scroll.fill",
            keywords: ["室內裝修", "施工許可", "竣工查驗", "管理辦法"]
        ),
        .init(
            id: "change-use-law",
            title: "建築物使用類組及變更使用辦法",
            subtitle: "全國法規資料庫：使用類組、變更使用與檢討標準",
            category: .law,
            url: URL(string: "https://law.moj.gov.tw/Law/LawSearchResult.aspx?ty=ONEBAR&kw=%E5%BB%BA%E7%AF%89%E7%89%A9%E4%BD%BF%E7%94%A8%E9%A1%9E%E7%B5%84%E5%8F%8A%E8%AE%8A%E6%9B%B4%E4%BD%BF%E7%94%A8%E8%BE%A6%E6%B3%95")!,
            symbolName: "building.2.fill",
            keywords: ["變更使用", "使用類組", "附表", "用途"]
        ),
        .init(
            id: "building-safety-report-law",
            title: "建築物公共安全檢查簽證及申報辦法",
            subtitle: "全國法規資料庫：公安檢查、簽證、申報與管理責任",
            category: .law,
            url: URL(string: "https://law.moj.gov.tw/Law/LawSearchResult.aspx?ty=ONEBAR&kw=%E5%BB%BA%E7%AF%89%E7%89%A9%E5%85%AC%E5%85%B1%E5%AE%89%E5%85%A8%E6%AA%A2%E6%9F%A5%E7%B0%BD%E8%AD%89%E5%8F%8A%E7%94%B3%E5%A0%B1%E8%BE%A6%E6%B3%95")!,
            symbolName: "checkmark.shield.fill",
            keywords: ["公共安全", "公安申報", "簽證", "檢查"]
        ),
        .init(
            id: "building-design-construction-code",
            title: "建築技術規則建築設計施工編",
            subtitle: "全國法規資料庫：防火避難、樓梯、出口、停車與建築設計施工規定",
            category: .law,
            url: URL(string: "https://law.moj.gov.tw/Law/LawSearchResult.aspx?ty=ONEBAR&kw=%E5%BB%BA%E7%AF%89%E6%8A%80%E8%A1%93%E8%A6%8F%E5%89%87%E5%BB%BA%E7%AF%89%E8%A8%AD%E8%A8%88%E6%96%BD%E5%B7%A5%E7%B7%A8")!,
            symbolName: "ruler.fill",
            keywords: ["建築技術規則", "防火避難", "樓梯", "出口", "停車"]
        ),
        .init(
            id: "nlma",
            title: "內政部國土管理署",
            subtitle: "建築管理、公共安全、建築法規與主管機關公告入口",
            category: .agency,
            url: URL(string: "https://www.nlma.gov.tw/")!,
            symbolName: "building.columns.fill",
            keywords: ["國土管理署", "建築管理", "公共安全", "建築法規"]
        ),
        .init(
            id: "law-search-system",
            title: "全國法規資料庫",
            subtitle: "法規條文、沿革、主管機關與最新公告查詢",
            category: .system,
            url: URL(string: "https://law.moj.gov.tw/")!,
            symbolName: "network",
            keywords: ["全國法規資料庫", "法規查詢", "條文", "沿革"]
        ),
        .init(
            id: "taipei-building-management",
            title: "臺北市建築管理工程處",
            subtitle: "地方建管、室內裝修與公共安全申報相關資訊入口",
            category: .engineering,
            url: URL(string: "https://cmo.gov.taipei/Default.aspx")!,
            symbolName: "doc.text.magnifyingglass",
            keywords: ["臺北市", "建管處", "室內裝修", "公安申報"]
        )
    ]

    static func filtered(query: String, category: Category?) -> [RegulatoryResource] {
        let normalized = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return official.filter { resource in
            let categoryMatches = category == nil || resource.category == category
            guard !normalized.isEmpty else { return categoryMatches }
            let haystack = ([resource.title, resource.subtitle, resource.category.rawValue] + resource.keywords)
                .joined(separator: " ")
            return categoryMatches && haystack.localizedCaseInsensitiveContains(normalized)
        }
    }
}
