import SwiftUI
import AVFoundation
import UIKit
import Combine

@main
struct HearthApp: App {
    var body: some Scene {
        WindowGroup { Fireplace() }
    }
}

@MainActor
struct Fireplace: View {
    @Environment(\.scenePhase) private var phase
    @State private var paused = false
    @StateObject private var playback = Playback()

    var body: some View {
        VideoSurface(player: playback.player)
            .ignoresSafeArea()
            .background(Color.black)
            .overlay {
                if playback.failed {
                    VStack(spacing: 24) {
                        Text("The fire couldn’t start").font(.title)
                        Text("Press Play/Pause to try again.")
                    }
                    .padding(50)
                    .background(.black.opacity(0.85), in: RoundedRectangle(cornerRadius: 28))
                    .foregroundColor(.white)
                }
            }
            .onAppear { playback.run(phase == .active && !paused) }
            .onChange(of: phase) { value in
                playback.run(value == .active && !paused)
            }
            .onPlayPauseCommand {
                if playback.failed {
                    paused = false
                    playback.prepare()
                } else {
                    paused.toggle()
                }
                playback.run(phase == .active && !paused)
            }
            .onDisappear { playback.run(false) }
    }
}

@MainActor
final class Playback: ObservableObject {
    let player = AVQueuePlayer()
    private var crackle: AVAudioPlayer?
    private var loop: AVPlayerLooper?

    @Published private(set) var failed = false
    private var observation: AnyCancellable?

    init() { prepare() }

    func prepare() {
        observation = nil
        loop?.disableLooping()
        loop = nil
        player.removeAllItems()
        failed = false
        guard let url = Bundle.main.url(forResource: "Hearth", withExtension: "mp4") else {
            failed = true
            return
        }
        // Keep the ambience independent of the much shorter video loop.
        crackle?.stop()
        crackle = nil
        do {
            guard let sound = Bundle.main.url(forResource: "Crackle", withExtension: "wav")
            else { throw CocoaError(.fileNoSuchFile) }
            let audio = try AVAudioPlayer(contentsOf: sound)
            audio.numberOfLoops = -1
            audio.prepareToPlay()
            crackle = audio
        } catch {
            print("Hearth could not load Crackle.wav:", error)
        }
        player.isMuted = true
        let looper = AVPlayerLooper(player: player, templateItem: AVPlayerItem(url: url))
        loop = looper
        observation = looper.publisher(for: \.status)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] status in
                guard status == .failed, let self else { return }
                self.failed = true
                self.run(false)
            }
    }

    func run(_ active: Bool) {
        let active = active && !failed
        UIApplication.shared.isIdleTimerDisabled = active
        if active {
            player.play()
            if let crackle, !crackle.isPlaying {
                crackle.play()
            }
        } else {
            crackle?.pause()
            player.pause()
        }
    }
}

final class FireView: UIView {
    override var canBecomeFocused: Bool { true }
    override class var layerClass: AnyClass { AVPlayerLayer.self }
}

struct VideoSurface: UIViewRepresentable {
    let player: AVQueuePlayer
    func makeUIView(context: Context) -> FireView {
        let view = FireView()
        view.backgroundColor = .black
        let layer = view.layer as! AVPlayerLayer
        layer.videoGravity = .resizeAspectFill
        layer.player = player
        return view
    }
    func updateUIView(_ view: FireView, context: Context) {}
}
