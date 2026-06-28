import SwiftUI

struct ContentView: View {
    @AppStorage(ServerConfig.prefsNickKey) private var nick = "Ivan_Petrov"
    @State private var status = "Проверка..."
    @State private var hint = ""

    private var serverLine: String {
        let s = ServerConfig.primaryServer
        return "\(s.host):\(s.port)"
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    header
                    profileCard
                    serverCard
                    platformCard
                    installCard
                }
                .padding()
            }
            .background(Color(red: 0.02, green: 0.03, blue: 0.06).ignoresSafeArea())
            .navigationBarHidden(true)
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("ANANAZPLAY")
                .font(.system(size: 32, weight: .bold))
                .foregroundStyle(Color(red: 0.96, green: 0.62, blue: 0.04))
            Text("Mobile Launcher v0.1")
                .foregroundStyle(.secondary)
            Text(status)
                .font(.caption.bold())
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color.white.opacity(0.08))
                .clipShape(Capsule())
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var profileCard: some View {
        card(title: "Профиль") {
            TextField("Name_Surname", text: $nick)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding(12)
                .background(Color.white.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            if !hint.isEmpty {
                Text(hint).font(.footnote).foregroundStyle(.secondary)
            }
        }
    }

    private var serverCard: some View {
        card(title: "Сервер") {
            Text(serverLine)
                .font(.system(.body, design: .monospaced))
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            Button("Скопировать адрес") {
                UIPasteboard.general.string = serverLine
                hint = "Адрес скопирован"
            }
            .buttonStyle(PrimaryButtonStyle(fill: Color.white.opacity(0.12)))
            Button("Открыть samp://") {
                guard let url = ServerConfig.sampURL(nick: nick) else { return }
                UIApplication.shared.open(url) { ok in
                    hint = ok ? "Клиент открыт" : "Нужен игровой клиент (Phase 4)"
                }
            }
            .buttonStyle(PrimaryButtonStyle(fill: Color(red: 0.96, green: 0.62, blue: 0.04)))
        }
    }

    private var platformCard: some View {
        card(title: "Статус платформ") {
            labelRow("Android игра", ok: true, note: "SAMP Mobile + лаунчер")
            labelRow("iOS игра", ok: false, note: "Клиент в разработке")
            labelRow("Этот IPA", ok: true, note: "Лаунчер без App Store")
        }
    }

    private var installCard: some View {
        card(title: "Установка IPA") {
            Text("Сборка на Mac: Xcode → Product → Archive → Export Ad Hoc.\nБез Mac: Sideloadly / AltStore + этот IPA.")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
    }

    private func card<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title.uppercased())
                .font(.caption.bold())
                .foregroundStyle(Color(red: 0.96, green: 0.62, blue: 0.04))
            content()
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.white.opacity(0.08)))
    }

    private func labelRow(_ title: String, ok: Bool, note: String) -> some View {
        HStack {
            Circle().fill(ok ? Color.green : Color.orange).frame(width: 8, height: 8)
            VStack(alignment: .leading) {
                Text(title).font(.subheadline.bold())
                Text(note).font(.caption).foregroundStyle(.secondary)
            }
        }
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    var fill: Color
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(fill.opacity(configuration.isPressed ? 0.7 : 1))
            .foregroundStyle(Color.primary)
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    ContentView()
}
