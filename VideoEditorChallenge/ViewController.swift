import UIKit
import AVFoundation
import Photos

class ViewController: UIViewController {

    // MARK: - Properties
    private var player: AVPlayer?
    private var playerLayer: AVPlayerLayer?
    private var playerLooper: AVPlayerLooper?

    // MARK: - UI Elements
    private let videoPlayerView: UIView = {
        let view = UIView()
        view.backgroundColor = .black
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    lazy var exportButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = "Export Video"
        config.baseBackgroundColor = .systemBlue
        config.cornerStyle = .medium
        let button = UIButton(configuration: config, primaryAction: UIAction { [weak self] _ in
            self?.handleExportTapped()
        })
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    // MARK: - View Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        setupPlayer()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        // Ensure the player layer fits the view bounds after layout changes
        playerLayer?.frame = videoPlayerView.bounds
    }

    // MARK: - Setup
    private func setupUI() {
        view.addSubview(videoPlayerView)
        view.addSubview(exportButton)

        let safeArea = view.safeAreaLayoutGuide

        NSLayoutConstraint.activate([
            // Video Player View Constraints
            videoPlayerView.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 20),
            videoPlayerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            videoPlayerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            videoPlayerView.heightAnchor.constraint(equalTo: videoPlayerView.widthAnchor, multiplier: 16.0/9.0), // 16:9 aspect ratio

            // Export Button Constraints
            exportButton.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor, constant: -20),
            exportButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            exportButton.widthAnchor.constraint(equalToConstant: 200),
            exportButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    private func setupPlayer() {
        guard let videoURL = Bundle.main.url(forResource: "sample", withExtension: "mp4") else {
            print("Error: Could not find sample.mp4 in bundle.")
            showAlert(title: "Error", message: "Sample video not found.")
            return
        }

        let playerItem = AVPlayerItem(url: videoURL)
        let player = AVQueuePlayer(playerItem: playerItem)
        self.player = player
        
        playerLayer = AVPlayerLayer(player: player)
        playerLayer?.videoGravity = .resizeAspectFill
        playerLayer?.frame = videoPlayerView.bounds
        
        if let playerLayer = self.playerLayer {
            videoPlayerView.layer.addSublayer(playerLayer)
        }
        
        // Loop the video
        playerLooper = AVPlayerLooper(player: player, templateItem: playerItem)
        
        player.play()
    }

    // MARK: - Actions
    private func handleExportTapped() {
        print("Export button tapped!")
        
        // --- CANDIDATE IMPLEMENTATION STARTS HERE ---

        // 1. Get the video asset from the app's bundle
        guard let videoURL = Bundle.main.url(forResource: "sample", withExtension: "mp4") else {
            print("Error: Could not find sample.mp4 in bundle.")
            showAlert(title: "Error", message: "Sample video not found.")
            return
        }
        
        let asset = AVURLAsset(url: videoURL)

        // 2. TODO: Create the ExportConfiguration and call the exporter
        //    (The candidate will write this part)
    }
    
    // MARK: - Helper Methods
    private func saveVideoToPhotoLibrary(url: URL) {
        PHPhotoLibrary.requestAuthorization { status in
            guard status == .authorized else {
                DispatchQueue.main.async {
                    self.showAlert(title: "Error", message: "Photo library access denied.")
                }
                return
            }

            PHPhotoLibrary.shared().performChanges({
                PHAssetChangeRequest.creationRequestForAssetFromVideo(atFileURL: url)
            }) { success, error in
                DispatchQueue.main.async {
                    if success {
                        self.showAlert(title: "Success", message: "Video saved to photo library!")
                    } else if let error = error {
                        self.showAlert(title: "Error", message: "Failed to save video: \(error.localizedDescription)")
                    }
                }
            }
        }
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
