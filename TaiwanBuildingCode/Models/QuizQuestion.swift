//
//  QuizQuestion.swift
//  室內裝修法規全圖解
//

import Foundation

struct QuizQuestion: Identifiable, Hashable {
    let id: String
    let topic: String
    let question: String
    let options: [String]
    let correctIndex: Int
    let explanation: String
    let relatedArticleId: String?

    static let all: [QuizQuestion] = [
        .init(
            id: "Q001",
            topic: "室內裝修",
            question: "固定天花板、內部牆面或分間牆施工，通常應先判斷是否屬於什麼範圍？",
            options: ["室內裝修", "家具擺設", "一般清潔", "純裝飾陳列"],
            correctIndex: 0,
            explanation: "固定於建築物的裝修項目，常會落入室內裝修管理辦法的判斷範圍。",
            relatedArticleId: "01-001"
        ),
        .init(
            id: "Q002",
            topic: "申請流程",
            question: "室內裝修案件最保守的程序順序是什麼？",
            options: ["先施工再補件", "圖說審查、施工許可、施工、竣工查驗", "只拍照存證", "完工後再決定是否申請"],
            correctIndex: 1,
            explanation: "正式案件應先完成圖說審查與施工許可，再施工並辦理竣工查驗。",
            relatedArticleId: "01-006"
        ),
        .init(
            id: "Q003",
            topic: "第33條",
            question: "判斷第33條簡易案件時，下列哪一項最需要一併檢核？",
            options: ["住宅用途、面積與防火區劃條件", "家具品牌", "油漆顏色", "搬家日期"],
            correctIndex: 0,
            explanation: "簡易案件不能只看單一條件，需整體檢查用途、面積與防火區劃等要求。",
            relatedArticleId: "01-014"
        ),
        .init(
            id: "Q004",
            topic: "變更使用",
            question: "店面改成餐廳、補習班或其他不同用途時，通常要優先確認什麼？",
            options: ["是否需要變更使用檢討", "招牌字體", "室內香氛", "音響品牌"],
            correctIndex: 0,
            explanation: "用途改變可能涉及使用類組與變更使用執照，不能只用裝修角度判斷。",
            relatedArticleId: "02-004"
        ),
        .init(
            id: "Q005",
            topic: "防火區劃",
            question: "裝修拆改牆面或門窗時，哪一項安全條件常需要特別檢討？",
            options: ["防火區劃是否被破壞", "窗簾顏色", "家具排列風格", "室內香氣"],
            correctIndex: 0,
            explanation: "防火牆、防火門窗與區劃完整性，是裝修與變更使用審查的高風險重點。",
            relatedArticleId: "02-007"
        ),
        .init(
            id: "Q006",
            topic: "避難動線",
            question: "室內隔間或裝修最不應影響哪一類路徑？",
            options: ["防火避難動線", "收納分類", "家具展示線", "風格走道"],
            correctIndex: 0,
            explanation: "出口、樓梯、走廊與避難通道不能因裝修而被遮蔽或縮減。",
            relatedArticleId: "02-008"
        ),
        .init(
            id: "Q007",
            topic: "消防設備",
            question: "裝修後若灑水頭、警報或排煙設備位置受到影響，應如何處理？",
            options: ["視為裝飾即可", "重新檢討消防設備與核定用途", "用櫃子遮住", "只通知住戶"],
            correctIndex: 1,
            explanation: "用途與裝修調整可能改變消防設備需求，應依最新規定與專業圖說檢討。",
            relatedArticleId: "02-009"
        ),
        .init(
            id: "Q008",
            topic: "公安申報",
            question: "特定營業或公共使用場所，裝修後仍需留意哪一項週期性責任？",
            options: ["公共安全檢查簽證及申報", "每週更換油漆", "每日改家具", "只做社群公告"],
            correctIndex: 0,
            explanation: "特定用途建築可能需定期辦理公共安全檢查簽證及申報。",
            relatedArticleId: "03-001"
        ),
        .init(
            id: "Q009",
            topic: "管理責任",
            question: "裝修完成後，正式使用安全仍應以什麼為準？",
            options: ["主管機關最新公告、核准圖說與現場合格狀態", "設計美感", "網路留言", "口頭承諾"],
            correctIndex: 0,
            explanation: "App 是學習輔助，正式責任仍需回到主管機關規定、核准文件與專業判斷。",
            relatedArticleId: "04-001"
        ),
        .init(
            id: "Q010",
            topic: "現場缺失",
            question: "裝修時把出口標示、消防栓或撒水頭遮住，最主要的風險是什麼？",
            options: ["影響公共安全與檢查合格", "節省空間一定合法", "提高美觀即可", "沒有任何影響"],
            correctIndex: 0,
            explanation: "消防與避難設備被遮蔽會影響公共安全，也可能造成公安檢查或使用安全問題。",
            relatedArticleId: "05-001"
        ),
        .init(
            id: "Q011",
            topic: "申請文件",
            question: "室內裝修申請時，哪一類資料最常是審查核心？",
            options: ["設計圖說、申請書與相關委託/證明文件", "餐廳菜單", "家電保固卡", "社群貼文"],
            correctIndex: 0,
            explanation: "申請文件、設計圖說、施工許可與合格證明是程序追蹤核心。",
            relatedArticleId: "01-012"
        ),
        .init(
            id: "Q012",
            topic: "綜合判斷",
            question: "一個裝修案同時改用途、改隔間又影響消防設備時，應採取哪種判斷方式？",
            options: ["只看室內美感", "分別檢討室內裝修、變更使用、公安與消防條件", "只問鄰居", "先營業再補辦"],
            correctIndex: 1,
            explanation: "正式案件常是多制度交叉，需把裝修、用途、公安與消防一起檢討。",
            relatedArticleId: "05-002"
        )
    ]

    static func canAccess(_ question: QuizQuestion, unlocked: Bool) -> Bool {
        unlocked || all.prefix(Constants.freeQuizQuestionCount).contains(question)
    }
}
