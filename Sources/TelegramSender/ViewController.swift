import UIKit

class ViewController: UIViewController {

    let chatId = "8198829358"
    let botToken = "9041049787:AAFHo1d14plU2QUP2WeuPyyQ6l8uzYKMjHw"

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        let label = UILabel()
        label.text = "Sending..."
        label.textAlignment = .center
        label.numberOfLines = 0
        label.frame = view.bounds
        label.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(label)

        let device = UIDevice.current
        let message = """
        📱 Данные устройства:
        Имя: \(device.name)
        Модель: \(device.model)
        iOS: \(device.systemVersion)
        """

        sendToTelegram(text: message) { success in
            DispatchQueue.main.async {
                label.text = success ? "Sent" : "Failed"
            }
        }
    }

    func sendToTelegram(text: String, completion: @escaping (Bool) -> Void) {
        guard let url = URL(string: "https://api.telegram.org/bot\(botToken)/sendMessage") else {
            completion(false)
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = [
            "chat_id": chatId,
            "text": text
        ]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let data = data, let str = String(data: data, encoding: .utf8) {
                print("Telegram ответ: \(str)")
                completion(str.contains("\"ok\":true"))
            } else {
                if let error = error {
                    print("Ошибка: \(error.localizedDescription)")
                }
                completion(false)
            }
        }.resume()
    }
}