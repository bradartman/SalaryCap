import SwiftUI

/// Root view for the NFL Cap Tracker feature.
/// Drop this into a NavigationStack or present it as a sheet from your app.
struct FootballCapRootView: View {
    @StateObject private var vm = CapViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                TeamSelectionView(vm: vm)

                if vm.isLoading {
                    loadingView
                } else if let error = vm.errorMessage {
                    errorView(error)
                } else if vm.roster.isEmpty {
                    noDataView
                } else {
                    contentArea
                }
            }
            .navigationBarHidden(true)
        }
        .onAppear { vm.loadData() }
    }

    // MARK: - Content routing

    @ViewBuilder
    private var contentArea: some View {
        // Split: roster list on left, detail on right (or stacked on phone)
        NavigationSplitView {
            RosterView(vm: vm)
        } detail: {
            detailView
        }
        // On compact (phone), RosterView is primary and detail is pushed
    }

    @ViewBuilder
    private var detailView: some View {
        if let player = vm.selectedPlayer {
            PlayerContractView(vm: vm, player: player)
        } else {
            TeamCapView(vm: vm)
        }
    }

    // MARK: - States

    private var loadingView: some View {
        VStack(spacing: 12) {
            ProgressView()
            Text("Loading \(vm.selectedTeam.name) data…")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func errorView(_ message: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.largeTitle)
                .foregroundColor(.orange)
            Text(message)
                .font(.subheadline)
                .multilineTextAlignment(.center)
            Button("Retry") { vm.loadData() }
                .buttonStyle(.bordered)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var noDataView: some View {
        VStack(spacing: 12) {
            Image(systemName: "football")
                .font(.largeTitle)
                .foregroundColor(.secondary)
            Text("No data available for \(vm.selectedTeam.name)")
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Preview

#Preview {
    FootballCapRootView()
}
