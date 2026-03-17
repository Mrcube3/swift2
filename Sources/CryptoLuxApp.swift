import SwiftUI

// MARK: - Entry
@main
struct CryptoLuxApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(DashboardViewModel())
                .environmentObject(MarketViewModel())
                .environmentObject(TradeViewModel())
                .environmentObject(ProfileViewModel())
        }
    }
}

// MARK: - Root
struct RootView: View {
    @State private var selectedTab = 0
    @Namespace private var hero

    var body: some View {
        TabView(selection: $selectedTab) {
            DashboardView(hero: hero)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)

            MarketView(hero: hero)
                .tabItem {
                    Label("Market", systemImage: "chart.bar.fill")
                }
                .tag(1)

            TradeView()
                .tabItem {
                    Label("Trade", systemImage: "waveform.path.ecg")
                }
                .tag(2)

            AssetDetailsView(hero: hero)
                .tabItem {
                    Label("Asset", systemImage: "doc.text.magnifyingglass")
                }
                .tag(3)

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle")
                }
                .tag(4)
        }
        .accentColor(.yellow)
        .background(LiquidGlassBackground(selectedTab: selectedTab).ignoresSafeArea())
    }
}

// MARK: - Liquid Glass Background
struct LiquidGlassBackground: View {
    var selectedTab: Int = 0
    @State private var animate = false

    private var gradientColors: [Color] {
        switch selectedTab {
        case 1: return [Color(red: 0.03, green: 0.07, blue: 0.15), Color(red: 0.06, green: 0.03, blue: 0.16)]
        case 2: return [Color(red: 0.12, green: 0.03, blue: 0.04), Color(red: 0.08, green: 0.02, blue: 0.10)]
        case 3: return [Color(red: 0.05, green: 0.03, blue: 0.09), Color(red: 0.02, green: 0.05, blue: 0.03)]
        case 4: return [Color(red: 0.08, green: 0.02, blue: 0.04), Color(red: 0.03, green: 0.02, blue: 0.09)]
        default: return [Color(red: 0.02, green: 0.04, blue: 0.08), Color(red: 0.06, green: 0.02, blue: 0.09)]
        }
    }

    struct LiquidBlob: Identifiable {
        let id = UUID()
        let color: Color
        let diameter: CGFloat
        let startX: CGFloat
        let startY: CGFloat
        let endX: CGFloat
        let endY: CGFloat
        let duration: Double
    }

    private let blobs: [LiquidBlob] = [
        .init(color: Color.cyan.opacity(0.28), diameter: 160, startX: 0.25, startY: 0.20, endX: 0.17, endY: 0.13, duration: 12),
        .init(color: Color.purple.opacity(0.28), diameter: 146, startX: 0.76, startY: 0.17, endX: 0.68, endY: 0.26, duration: 13.3),
        .init(color: Color.blue.opacity(0.23), diameter: 132, startX: 0.50, startY: 0.88, endX: 0.58, endY: 0.78, duration: 11.4),
        .init(color: Color.indigo.opacity(0.21), diameter: 138, startX: 0.14, startY: 0.70, endX: 0.22, endY: 0.85, duration: 14.1),
        .init(color: Color.teal.opacity(0.18), diameter: 126, startX: 0.82, startY: 0.62, endX: 0.74, endY: 0.53, duration: 13.6),
        .init(color: Color.pink.opacity(0.16), diameter: 118, startX: 0.42, startY: 0.34, endX: 0.36, endY: 0.46, duration: 12.8)
    ]

    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let height = geo.size.height

            ZStack {
                LinearGradient(colors: gradientColors, startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()

                ForEach(blobs) { blob in
                    Circle()
                        .fill(blob.color)
                        .frame(width: blob.diameter, height: blob.diameter)
                        .position(
                            x: animate ? width * blob.endX : width * blob.startX,
                            y: animate ? height * blob.endY : height * blob.startY
                        )
                        .blur(radius: 24)
                        .animation(.easeInOut(duration: blob.duration).repeatForever(autoreverses: true), value: animate)
                }

                Rectangle()
                    .fill(Color.white.opacity(0.015))
                    .blendMode(.overlay)
            }
            .onAppear { animate = true }
        }
    }
}

// MARK: - Glass Card
struct LiquidGlassButtonStyle: ButtonStyle {
    var start: Color = Color.cyan.opacity(0.72)
    var end: Color = Color.blue.opacity(0.72)

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.vertical, 10)
            .padding(.horizontal, 16)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(LinearGradient(colors: [start, end], startPoint: .topLeading, endPoint: .bottomTrailing))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(Color.white.opacity(0.24), lineWidth: 1)
                    .shadow(color: Color.white.opacity(0.12), radius: 1, x: 0, y: 0)
            )
            .shadow(color: Color.blue.opacity(configuration.isPressed ? 0.20 : 0.16), radius: configuration.isPressed ? 12 : 8, x: 0, y: configuration.isPressed ? 2 : 4)
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .opacity(configuration.isPressed ? 0.95 : 1.0)
            .foregroundColor(.white)
    }
}

struct GlassCard<Content: View>: View {
    var height: CGFloat? = nil
    var cornerRadius: CGFloat = 26
    @ViewBuilder var content: Content

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(LinearGradient(colors: [Color.white.opacity(0.18), Color.white.opacity(0.08)], startPoint: .topLeading, endPoint: .bottomTrailing))
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .stroke(LinearGradient(colors: [Color.cyan.opacity(0.45), Color.purple.opacity(0.45)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 1.2)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .stroke(Color.white.opacity(0.12), lineWidth: 1)
                        .blur(radius: 0.3)
                )
                .shadow(color: Color.cyan.opacity(0.2), radius: 25, x: 0, y: 9)
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(
                            LinearGradient(colors: [Color.white.opacity(0.2), Color.clear], startPoint: .top, endPoint: .bottom)
                        )
                        .blendMode(.overlay)
                )

            content
                .padding(14)
        }
        .frame(maxWidth: .infinity, minHeight: height ?? 0)
        .background(
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(Color.white.opacity(0.0001))
        )
        .compositingGroup()
        .blendMode(.plusLighter)
    }
}

// MARK: - Model
struct CryptoAsset: Identifiable {
    let id = UUID()
    let symbol: String
    let name: String
    var price: Double
    var changePercentage: Double
    let holdings: Double
    let color: Color
}

// MARK: - ViewModels
class DashboardViewModel: ObservableObject {
    @Published var assets: [CryptoAsset] = [
        CryptoAsset(symbol: "BTC", name: "Bitcoin", price: 60240.24, changePercentage: 5.3, holdings: 1.24, color: .orange),
        CryptoAsset(symbol: "ETH", name: "Ethereum", price: 3800.18, changePercentage: -2.1, holdings: 6.9, color: .blue),
        CryptoAsset(symbol: "SOL", name: "Solana", price: 112.55, changePercentage: 8.7, holdings: 32.0, color: .purple)
    ]

    @Published var portfolioValue: Double = 223_150.34
    @Published var profitLoss: Double = 14_755.12
    @Published var selectedAsset: CryptoAsset? = nil

    func updatePrice() {
        withAnimation(.spring(response: 1.2, dampingFraction: 0.8, blendDuration: 0.6)) {
            portfolioValue += Double.random(in: -4500...4500)
            profitLoss += Double.random(in: -340...520)
        }
    }
}

class MarketViewModel: ObservableObject {
    @Published var marketAssets: [CryptoAsset] = [
        CryptoAsset(symbol: "ADA", name: "Cardano", price: 1.12, changePercentage: 3.9, holdings: 5000, color: .cyan),
        CryptoAsset(symbol: "XRP", name: "Ripple", price: 0.94, changePercentage: -1.4, holdings: 11000, color: .mint),
        CryptoAsset(symbol: "DOT", name: "Polkadot", price: 28.40, changePercentage: 2.2, holdings: 1500, color: .teal),
        CryptoAsset(symbol: "BNB", name: "Binance Coin", price: 520.10, changePercentage: 1.7, holdings: 450, color: .yellow)
    ]
    @Published var filterTopGainers = true

    func refreshMarket() {
        withAnimation(.easeInOut) {
            marketAssets = marketAssets.map { asset in
                var clone = asset
                clone.changePercentage += Double.random(in: -2...2)
                clone.price *= 1 + clone.changePercentage / 1000
                return clone
            }
        }
    }
}

class TradeViewModel: ObservableObject {
    @Published var buyAmount: Double = 0.3
    @Published var selectedOrderType: OrderType = .market
    @Published var quantity: Double = 0.5

    enum OrderType: String, CaseIterable {
        case market = "Market"
        case limit = "Limit"
        case stop = "Stop"
    }

    var computedValue: String {
        String(format: "$%.2f", quantity * 60240.24)
    }
}

class ProfileViewModel: ObservableObject {
    @Published var displayName = "Alex Trader"
    @Published var totalAssets: Double = 238_042.63
    @Published var transactions: [String] = ["Buy BTC 0.1", "Sell ETH 1.2", "Deposit USD 5,000", "Staked SOL"]
    @Published var isFaceIDEnabled = true
}

// MARK: - Views
struct DashboardView: View {
    @EnvironmentObject var vm: DashboardViewModel
    var hero: Namespace.ID
    @State private var showPortfolioDetail = false

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.black, Color(red: 0.05, green: 0.06, blue: 0.08)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    header
                    portfolioCard
                    quickActions
                    watchlist
                    aiInsightCard
                }
                .padding(.horizontal)
                .padding(.top, 12)
            }
        }
        .onAppear {
            vm.updatePrice()
        }
    }

    private var quickActions: some View {
        GlassCard {
            HStack(spacing: 12) {
                Button(action: {}) { glassActionContent(label: "Buy", icon: "arrow.up.circle") }
                    .buttonStyle(LiquidGlassButtonStyle(start: Color.yellow.opacity(0.9), end: Color.orange.opacity(0.8)))
                Button(action: {}) { glassActionContent(label: "Sell", icon: "arrow.down.circle") }
                    .buttonStyle(LiquidGlassButtonStyle(start: Color.red.opacity(0.85), end: Color.pink.opacity(0.8)))
                Button(action: {}) { glassActionContent(label: "Deposit", icon: "plus.circle") }
                    .buttonStyle(LiquidGlassButtonStyle(start: Color.green.opacity(0.75), end: Color.cyan.opacity(0.75)))
            }
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("CryptoLux")
                    .font(.title2.bold())
                    .foregroundColor(.white)
                Text("Portfolio Overview")
                    .font(.footnote)
                    .foregroundColor(.gray)
            }
            Spacer()
            Button(action: { vm.updatePrice() }) {
                Image(systemName: "arrow.clockwise")
                    .font(.title3)
                    .foregroundStyle(LinearGradient(colors: [.yellow, .orange], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .padding(12)
                    .background(
                        Circle()
                            .fill(Color.white.opacity(0.12))
                            .background(.ultraThinMaterial, in: Circle())
                    )
                    .overlay(
                        Circle().stroke(LinearGradient(colors: [Color.cyan.opacity(0.7), Color.blue.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 1.5)
                    )
                    .shadow(color: Color.blue.opacity(0.3), radius: 12, x: 0, y: 2)
            }
        }
        .padding(.vertical, 4)
    }

    private var portfolioCard: some View {
        GlassCard(height: 210) {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Portfolio Value")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.footnote)
                        Text(String(format: "$%.2f", vm.portfolioValue))
                            .font(.system(.largeTitle, design: .rounded)).bold()
                            .foregroundStyle(LinearGradient(colors: [.yellow, .orange], startPoint: .leading, endPoint: .trailing))
                            .matchedGeometryEffect(id: "portfolio", in: hero)
                    }
                    Spacer()
                    VStack(alignment: .trailing, spacing: 4) {
                        Text(vm.profitLoss >= 0 ? "+$" : "-$" + String(format: "%.2f", abs(vm.profitLoss)))
                            .foregroundColor(vm.profitLoss >= 0 ? .green : .red)
                            .bold()
                        Text("24h P/L")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.75))
                    }
                }

                SparklineChartView(data: vm.assets.map { $0.price })
                    .frame(height: 70)

                HStack(spacing: 12) {
                    Button(action: {}) { glassActionContent(label: "Buy", icon: "arrow.up.circle") }
                        .buttonStyle(LiquidGlassButtonStyle(start: Color.yellow.opacity(0.92), end: Color.orange.opacity(0.82)))
                    Button(action: {}) { glassActionContent(label: "Sell", icon: "arrow.down.circle") }
                        .buttonStyle(LiquidGlassButtonStyle(start: Color.red.opacity(0.84), end: Color.pink.opacity(0.78)))
                    Button(action: {}) { glassActionContent(label: "Deposit", icon: "plus.circle") }
                        .buttonStyle(LiquidGlassButtonStyle(start: Color.green.opacity(0.80), end: Color.cyan.opacity(0.76)))
                }
            }
        }
        .onTapGesture {
            withAnimation(.spring()) {
                showPortfolioDetail.toggle()
            }
        }
    }

    private func glassActionContent(label: String, icon: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.subheadline)
                .foregroundStyle(LinearGradient(colors: [Color.yellow, Color.orange], startPoint: .topLeading, endPoint: .bottomTrailing))
            Text(label)
                .font(.subheadline.weight(.semibold))
                .foregroundColor(.white)
        }
        .padding(10)
        .background(
            LinearGradient(colors: [Color.white.opacity(0.16), Color.blue.opacity(0.08)], startPoint: .topLeading, endPoint: .bottomTrailing),
            in: RoundedRectangle(cornerRadius: 14, style: .continuous)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(LinearGradient(colors: [Color.cyan.opacity(0.6), Color.purple.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 1)
        )
        .shadow(color: Color.blue.opacity(0.22), radius: 4, x: 0, y: 3)
    }

    private var watchlist: some View {
        GlassCard(height: 250) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Watchlist")
                    .font(.headline)
                    .foregroundColor(.white)

                ForEach(vm.assets) { asset in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(asset.symbol).font(.headline).foregroundColor(.white)
                            Text(asset.name).font(.caption).foregroundColor(.white.opacity(0.75))
                        }
                        Spacer()
                        Text(String(format: "$%.2f", asset.price))
                            .foregroundColor(.white)
                            .bold()
                        Text(String(format: "%+.2f%%", asset.changePercentage))
                            .foregroundColor(asset.changePercentage >= 0 ? .green : .red)
                            .font(.caption)
                            .padding(6)
                            .background((asset.changePercentage >= 0 ? Color.green : Color.red).opacity(0.22), in: RoundedRectangle(cornerRadius: 8))
                    }
                    .padding(.vertical, 4)
                }
            }
        }
    }

    private var aiInsightCard: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text("AI Insights")
                        .font(.headline)
                        .foregroundColor(.white)
                    Spacer()
                    Label("Live", systemImage: "sparkles")
                        .font(.caption)
                        .foregroundColor(.yellow)
                }

                Text("Market sentiment is bullish on BTC and ETH. Recommended: rebalance 12% into altcoins for risk-adjusted growth.")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.8))
                    .lineLimit(3)

                HStack {
                    Button(action: {}) {
                        Text("Apply 1-Click Strategy")
                            .font(.footnote).bold()
                            .foregroundColor(.black)
                            .padding(.vertical, 8).padding(.horizontal, 12)
                            .background(LinearGradient(colors: [Color.yellow, Color.orange], startPoint: .leading, endPoint: .trailing))
                            .cornerRadius(12)
                    }
                    Spacer()
                }
            }
        }
    }
}

struct MarketView: View {
    @EnvironmentObject var vm: MarketViewModel
    var hero: Namespace.ID

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 12) {
                    topToolbar
                    filteredList
                }
                .padding()
            }
        }
    }

    private var topToolbar: some View {
        GlassCard { 
            HStack {
                Text("Market" )
                    .font(.title2.bold())
                    .foregroundColor(.white)
                Spacer()
                Button(action: vm.refreshMarket) {
                    Label("Refresh", systemImage: "arrow.clockwise.circle")
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Color.white.opacity(0.12), in: Capsule())
                }
                .buttonStyle(LiquidGlassButtonStyle(start: Color.cyan.opacity(0.6), end: Color.blue.opacity(0.6)))
            }
            .padding(.vertical, 6)
        }
    }

    private var filteredList: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Toggle("Top Gainers", isOn: $vm.filterTopGainers)
                        .toggleStyle(SwitchToggleStyle(tint: .yellow))
                    Spacer()
                }

                ForEach(vm.marketAssets) { asset in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(asset.symbol).font(.headline).foregroundColor(.white)
                            Text(asset.name).font(.caption).foregroundColor(.white.opacity(0.6))
                        }
                        Spacer()
                        Text(String(format: "$%.2f", asset.price)).foregroundColor(.white)
                        labelForChange(asset.changePercentage)
                    }
                    .padding(.vertical, 8)
                }
            }
        }
    }

    private func labelForChange(_ value: Double) -> some View {
        Text(String(format: "%+.2f%%", value))
            .font(.caption).bold()
            .foregroundColor(value >= 0 ? .green : .red)
            .padding(6)
            .background((value >= 0 ? Color.green : Color.red).opacity(0.2), in: RoundedRectangle(cornerRadius: 9))
    }
}

struct TradeView: View {
    @EnvironmentObject var vm: TradeViewModel

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.03, green: 0.04, blue: 0.05), Color.black], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            ScrollView {
                VStack(spacing: 12) {
                    Text("Trade")
                        .font(.largeTitle.bold())
                        .foregroundStyle(LinearGradient(colors: [.white, .yellow], startPoint: .leading, endPoint: .trailing))
                        .padding(.top, 16)

                    GlassCard {
                        VStack(alignment: .leading, spacing: 14) {
                            HStack { Text("Order Type").foregroundColor(.white); Spacer() }
                            Picker("Order Type", selection: $vm.selectedOrderType) {
                                ForEach(TradeViewModel.OrderType.allCases, id: \.self) { type in
                                    Text(type.rawValue).tag(type)
                                }
                            }
                            .pickerStyle(SegmentedPickerStyle())
                        }
                    }

                    GlassCard {
                        VStack(spacing: 14) {
                            HStack {
                                Text("Amount")
                                Spacer()
                                Text(vm.computedValue).bold().foregroundColor(.yellow)
                            }
                            Slider(value: $vm.quantity, in: 0.01...10, step: 0.01) {
                                Text("Quantity")
                            }
                        }
                    }

                    HStack { buyButton; sellButton }
                        .frame(height: 60)

                    voiceCommandButton
                        .padding(.horizontal)

                }
                .padding()
            }
        }
    }

    private var buyButton: some View {
        Button(action: {}) {
            Text("BUY")
                .bold().frame(maxWidth: .infinity)
        }
        .buttonStyle(LiquidGlassButtonStyle(start: Color.green.opacity(0.88), end: Color.teal.opacity(0.72)))
    }

    private var sellButton: some View {
        Button(action: {}) {
            Text("SELL")
                .bold().frame(maxWidth: .infinity)
        }
        .buttonStyle(LiquidGlassButtonStyle(start: Color.red.opacity(0.88), end: Color.pink.opacity(0.64)))
    }

    private var voiceCommandButton: some View {
        Button(action: {
            // conceptual stub for voice command trading
        }) {
            HStack {
                Image(systemName: "mic.fill")
                Text("Trade by Voice")
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(LiquidGlassButtonStyle(start: Color.blue.opacity(0.82), end: Color.purple.opacity(0.72)))
    }
}


struct AssetDetailsView: View {
    var hero: Namespace.ID
    @EnvironmentObject var marketVM: MarketViewModel

    var body: some View {
        ZStack {
            Color(red: 0.06, green: 0.06, blue: 0.08).ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(spacing: 14) {
                    Text("Asset Insights")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)
                        .padding(.top, 18)

                    GlassCard(height: 250) {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("BTC / USD").foregroundColor(.white).font(.title3.bold()).matchedGeometryEffect(id: "portfolio", in: hero)
                            SparklineChartView(data: marketVM.marketAssets.map { $0.price }.reversed(), lineColor: .yellow)
                                .frame(height: 150)
                        }
                    }

                    GlassCard {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("News & Sentiment").font(.headline).foregroundColor(.white)
                            Text("Market sentiment remains optimistic despite short-term corrections. AI recommends diversification with ETH/BNB.")
                                .font(.subheadline).foregroundColor(.white.opacity(0.78))
                        }
                    }

                    GlassCard {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack { Text("Trade Depth").foregroundColor(.white).font(.headline); Spacer() }
                            OrderBookView(orders: marketVM.marketAssets)
                        }
                    }
                }
                .padding()
            }
        }
    }
}

struct OrderBookView: View {
    let orders: [CryptoAsset]

    var body: some View {
        VStack(spacing: 8) {
            ForEach(orders.prefix(5)) { asset in
                HStack {
                    Text(asset.symbol).foregroundColor(.white.opacity(0.9)).bold()
                    ProgressView(value: min(abs(asset.changePercentage) / 20, 1.0))
                        .progressViewStyle(LinearProgressViewStyle(tint: asset.changePercentage >= 0 ? .green : .red))
                        .frame(height: 8)
                }
            }
        }
    }
}

struct ProfileView: View {
    @EnvironmentObject var vm: ProfileViewModel

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.black, Color(red: 0.05, green: 0.05, blue: 0.09)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 16) {
                    GlassCard {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Welcome back, \(vm.displayName)").font(.title2.bold()).foregroundColor(.white)
                            Text("Total Net Worth")
                                .font(.subheadline).foregroundColor(.white.opacity(0.7))
                            Text(String(format: "$%.2f", vm.totalAssets))
                                .font(.title).bold().foregroundColor(.yellow)
                        }
                    }

                    GlassCard {
                        HStack { Text("Security").foregroundColor(.white).bold(); Spacer(); Toggle("Face ID", isOn: $vm.isFaceIDEnabled).labelsHidden() }
                    }

                    GlassCard {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Transaction History").font(.headline).foregroundColor(.white)
                            ForEach(vm.transactions, id: \ .self) { tx in
                                Text("• \(tx)").foregroundColor(.white.opacity(0.9))
                            }
                        }
                    }
                }
                .padding()
            }
        }
    }
}

// MARK: - Helpers
struct SparklineChartView: View {
    let data: [Double]
    var lineColor: Color = .green

    var body: some View {
        GeometryReader { geo in
            let maxVal = data.max() ?? 1
            let minVal = data.min() ?? 0
            let points = data.enumerated().map { idx, val -> CGPoint in
                let x = geo.size.width * CGFloat(idx) / CGFloat(max(data.count - 1, 1))
                let yRange = maxVal - minVal
                let y = yRange > 0 ? (1 - CGFloat((val - minVal) / yRange)) * geo.size.height : geo.size.height / 2
                return CGPoint(x: x, y: y)
            }

            Path { path in
                guard let first = points.first else { return }
                path.move(to: first)
                for point in points.dropFirst() { path.addLine(to: point) }
            }
            .trim(from: 0, to: 1)
            .stroke(LinearGradient(colors: [lineColor, lineColor.opacity(0.1)], startPoint: .leading, endPoint: .trailing), style: StrokeStyle(lineWidth: 2.8, lineCap: .round, lineJoin: .round))
            .shadow(color: lineColor.opacity(0.36), radius: 12, x: 0, y: 4)

            Path { path in
                guard let first = points.first else { return }
                path.move(to: first)
                for point in points.dropFirst() { path.addLine(to: point) }
                path.addLine(to: CGPoint(x: geo.size.width, y: geo.size.height))
                path.addLine(to: CGPoint(x: 0, y: geo.size.height))
                path.closeSubpath()
            }
            .fill(LinearGradient(colors: [lineColor.opacity(0.24), lineColor.opacity(0.001)], startPoint: .top, endPoint: .bottom))
        }
    }
}

// MARK: - Previews
struct CryptoLuxApp_Previews: PreviewProvider {
    static var previews: some View {
        RootView()
            .environmentObject(DashboardViewModel())
            .environmentObject(MarketViewModel())
            .environmentObject(TradeViewModel())
            .environmentObject(ProfileViewModel())
    }
}
