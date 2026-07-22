//
//  OnboardingView.swift
//  室內裝修法規全圖解
//
//  3-page intro shown on first launch.
//

import SwiftUI

struct OnboardingView: View {
    let onFinish: () -> Void
    @State private var page = 0

    var body: some View {
        VStack {
            TabView(selection: $page) {
                isoHousePage(
                    title: "224 張裝修圖解",
                    body: "把室內裝修、變更使用、公安申報與防火避難整理成一張就懂的法規圖說。"
                ).tag(0)

                onboardPage(
                    icon: "checklist",
                    title: "題庫測驗",
                    body: "用裝修情境題複習常見法規風險，答題後回到相關圖解。",
                    color: AppTheme.structSeries
                ).tag(1)

                onboardPage(
                    icon: "lock.shield.fill",
                    title: "一次買斷 永久使用",
                    body: "免費試用前 20 張圖解與 10 題測驗；NT$390 一次買斷全功能，沒有訂閱、沒有廣告。",
                    color: AppTheme.primary
                ).tag(2)
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            .background(AppTheme.paperBG.ignoresSafeArea())

            Button(page < 2 ? "下一步" : "開始使用") {
                if page < 2 {
                    withAnimation { page += 1 }
                } else {
                    onFinish()
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(AppTheme.primary, in: RoundedRectangle(cornerRadius: 12))
            .foregroundStyle(.white)
            .padding()
        }
    }

    private func onboardPage(icon: String, title: String, body: String, color: Color) -> some View {
        VStack(spacing: 22) {
            Spacer()
            Image(systemName: icon).font(.system(size: 84)).foregroundStyle(color)
            Text(title).font(.largeTitle.bold())
            Text(body)
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            Spacer()
        }
    }

    private func isoHousePage(title: String, body: String) -> some View {
        VStack(spacing: 22) {
            Spacer()
            IsoHouseView(size: 220)
            Text(title).font(.largeTitle.bold())
            Text(body)
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            Spacer()
        }
    }
}

#Preview {
    OnboardingView(onFinish: {})
}
