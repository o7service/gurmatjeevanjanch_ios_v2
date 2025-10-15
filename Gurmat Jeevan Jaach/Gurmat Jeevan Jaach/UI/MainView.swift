import SwiftUI

struct MainView: View {

    @EnvironmentObject var router: AppRouter

   

    var body: some View {
        ZStack {
            TabView(selection: $router.selectedTab) {

                // Home
                NavigationStack(path: $router.homePath) {
                    HomeView()
                        .padding(.bottom, 20)
                        .background(Color.colorBg)
                        .navigationDestination(for: AppRouter.MainFlow.self) { routeView($0) }
                }
                .tabItem {
                    Image("home")
                    Text("Home")
                }
                .tag(AppRouter.Tab.home)


                // Audio
                NavigationStack(path: $router.audioPath) {
                    AudioView()
                        .padding(.bottom, 20)
                        .navigationDestination(for: AppRouter.MainFlow.self) { routeView($0) }
                }
                .tabItem {
                 
                         Image("audio")
                         Text("Audios")
                   
                }
                .tag(AppRouter.Tab.audio)

             
                // Samagam
                NavigationStack(path: $router.samagamPath) {
                    SamagamView()
                        .padding(.bottom, 20)
                        .navigationDestination(for: AppRouter.MainFlow.self) { routeView($0) }
                }
                .tabItem {
                    Image("samagam")
                    Text("Samagams")
                }
                .tag(AppRouter.Tab.samagam)

                // Settings
                NavigationStack(path: $router.morePath) {
                    MoreView()
                        .padding(.bottom, 20)
                        .navigationDestination(for: AppRouter.MainFlow.self) { routeView($0) }
                }
                .tabItem {
                    Image("more")
                    Text("More")
                }
                .tag(AppRouter.Tab.more)
            }
            .background(Color.lightGray01)
            .accentColor(.colorPrimary)
        }
        .tint(.colorPrimary)


    
    }

    // Navigation mapping
    @ViewBuilder
    func routeView(_ route: AppRouter.MainFlow) -> some View {
        switch route {
        case .addSamagam: AddSamagamView()
            
            
        }
    }
}
