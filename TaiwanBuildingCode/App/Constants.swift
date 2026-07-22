//
//  Constants.swift
//  室內裝修法規全圖解
//

import Foundation

enum Constants {
    // MARK: - IAP
    static let unlockProductID = "com.taiwanarch.interiorrenovation.illustrated.full"
    static let fallbackPriceText = "NT$390"

    // MARK: - Free preview limits
    /// 圖解：免費開放前 20 張，完整 224 張需進階解鎖。
    static let freeDesignIllustrationCount  = 20
    static let freeQuizQuestionCount         = 10
    static let freeBookmarkLimit            = 3
    /// 常用條文：第 0 個分類前 2 條免費；其他分類只開放第 1 條
    static let freeCommonClausesFirstGroup  = 2
    static let freeCommonClausesOtherGroups = 1

    // MARK: - Series mapping
    /// chapter id → series id
    static func seriesId(forChapter chapter: String) -> String {
        guard let n = Int(chapter) else { return "renovation" }
        switch n {
        case 1: return "renovation"
        case 2: return "changeuse"
        case 3: return "safety"
        case 4: return "inspection"
        case 5: return "integrated"
        default: return "renovation"
        }
    }

    static func seriesName(forSeriesId id: String) -> String {
        switch id {
        case "renovation": return "室內裝修"
        case "changeuse":  return "變更使用"
        case "safety":     return "公安申報"
        case "inspection": return "建物公安"
        case "integrated": return "綜合交叉"
        default:       return id
        }
    }

    // MARK: - Disclaimer
    static let legalDisclaimer =
        "本 App 為室內裝修法規速查與學習輔助，正式申請、審查與施工責任仍請依主管機關最新公告、圖說文件與專業人士判斷。"
}
