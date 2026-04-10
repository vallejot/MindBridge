import SwiftUI

// MARK: - CONTENEDOR PRINCIPAL DE TABS

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        VStack(spacing: 0) {
            // Pantalla activa según el tab
            ZStack {
                switch selectedTab {
                case 0: DashboardView()
                case 1: MoodCheckInView()
                case 2: ScheduleView()
                case 3: ProfileView()
                default: DashboardView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            // Tab bar personalizada
            MainTabBar(selected: selectedTab) { tab in
                withAnimation(.easeInOut(duration: 0.15)) {
                    selectedTab = tab
                }
            }
        }
        .navigationBarHidden(true)
        .ignoresSafeArea(.keyboard)
    }
}

#Preview {
    NavigationStack {
        MainTabView()
    }
    .environmentObject(AppState())
}
