//
//  ContentView.swift
//  CRED-Problem-statement
//
//  Created by jatin foujdar on 19/11/25.
//

import SwiftUI
import Combine

struct ContentView: View {
    @StateObject private var viewModel = ContentViewModel()

    var body: some View {
        ZStack {
            Color.neoBackground.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    NeoPopNavBar(viewModel: viewModel.navBar)
                    NeoPopHeroSection(viewModel: viewModel.heroSection)
                    NeoPopBillSection(viewModel: viewModel.billSection)
                    NeoPopRewardsSection(viewModel: viewModel.rewardsSection)
                    NeoPopQuickActions(viewModel: viewModel.quickActionsSection)
                }
                .padding(.top, 20)
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
        }
    }
}

#Preview {
    ContentView()
}
