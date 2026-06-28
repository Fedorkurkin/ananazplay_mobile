import Foundation

struct ServerEntry: Codable, Identifiable {
    let id: String
    let name: String
    let host: String
    let port: Int
    let mode: String?
    let language: String?
}

struct SharedConfig: Codable {
    let project: String
    let version: String
    let servers: [ServerEntry]
}

enum ServerConfig {
    static let defaultHost = "127.0.0.1"
    static let defaultPort = 7777
    static let prefsNickKey = "ananaz_nick"

    static var primaryServer: (host: String, port: Int) {
        if let url = Bundle.main.url(forResource: "server", withExtension: "json"),
           let data = try? Data(contentsOf: url),
           let cfg = try? JSONDecoder().decode(SharedConfig.self, from: data),
           let s = cfg.servers.first {
            return (s.host, s.port)
        }
        return (defaultHost, defaultPort)
    }

    static func sampURL(nick: String) -> URL? {
        let (host, port) = primaryServer
        let safe = nick.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? nick
        return URL(string: "samp://\(safe)@\(host):\(port)")
    }
}
