import SwiftUI
import UniformTypeIdentifiers

@main
struct File2DyLibApp: App {
    var body: some Scene {
        WindowGroup { ContentView().preferredColorScheme(.dark) }
    }
}

struct ContentView: View {
    @State private var showImporter = false
    @State private var selectedFile: URL?
    @State private var showInfo = false
    private let accent = Color(red: 0.34, green: 0.91, blue: 0.70)

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [Color(red: 0.055, green: 0.075, blue: 0.12), .black], startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 22) {
                        header
                        hero
                        fileCard
                        pipelineCard
                        HStack {
                            Circle().fill(accent).frame(width: 6, height: 6)
                            Text("MACOS CLOUD BUILD").font(.system(size: 10, weight: .bold)).tracking(1.2).foregroundStyle(.white.opacity(0.42))
                            Spacer()
                            Text("v0.1").font(.system(size: 10, weight: .medium, design: .monospaced)).foregroundStyle(.white.opacity(0.3))
                        }.padding(.horizontal, 4)
                    }.padding(20).padding(.bottom, 24)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .fileImporter(isPresented: $showImporter, allowedContentTypes: [.zip, .folder, .data], allowsMultipleSelection: false) { result in
                if case .success(let urls) = result { selectedFile = urls.first }
            }
            .alert("About File2DyLib", isPresented: $showInfo) {
                Button("Got it", role: .cancel) {}
            } message: {
                Text("File2DyLib is an iOS companion for preparing your own project files and following a cloud build. Compilation runs on a macOS runner, not on the iPhone.")
            }
        }
    }

    private var header: some View {
        HStack(spacing: 10) {
            Image(systemName: "shippingbox.fill").font(.system(size: 17, weight: .bold)).foregroundStyle(.black)
                .frame(width: 38, height: 38).background(accent, in: RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 1) {
                Text("FILE2DYLIB").font(.system(size: 13, weight: .black, design: .rounded)).tracking(1.5)
                Text("iOS BUILD COMPANION").font(.system(size: 9, weight: .semibold)).tracking(1.2).foregroundStyle(.secondary)
            }
            Spacer()
            Button { showInfo = true } label: {
                Image(systemName: "info").font(.system(size: 14, weight: .bold)).foregroundStyle(.white.opacity(0.8))
                    .frame(width: 36, height: 36).background(.white.opacity(0.08), in: Circle())
            }
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label("CLOUD TOOLCHAIN", systemImage: "cloud.fill").font(.system(size: 10, weight: .bold, design: .rounded)).tracking(1)
                    .foregroundStyle(accent).padding(.horizontal, 10).padding(.vertical, 7).background(accent.opacity(0.12), in: Capsule())
                Spacer()
                Image(systemName: "terminal.fill").foregroundStyle(.white.opacity(0.12)).font(.system(size: 42))
            }
            Text("Your build.\nYour iPhone.").font(.system(size: 37, weight: .bold, design: .rounded)).tracking(-1.3).foregroundStyle(.white)
            Text("Prepare a project on your phone and build it with a macOS runner in the cloud.")
                .font(.system(size: 15)).foregroundStyle(.white.opacity(0.58)).lineSpacing(4)
        }
        .padding(22).frame(maxWidth: .infinity, alignment: .leading)
        .background(LinearGradient(colors: [Color(red: 0.12, green: 0.22, blue: 0.27), Color(red: 0.09, green: 0.12, blue: 0.20)], startPoint: .topLeading, endPoint: .bottomTrailing), in: RoundedRectangle(cornerRadius: 26))
        .overlay(RoundedRectangle(cornerRadius: 26).stroke(.white.opacity(0.08), lineWidth: 1))
    }

    private var fileCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionTitle("PROJECT FILE", subtitle: "Choose a project archive or folder")
            HStack(spacing: 12) {
                Image(systemName: selectedFile == nil ? "doc.zipper" : "doc.fill").font(.system(size: 22)).foregroundStyle(accent)
                    .frame(width: 48, height: 48).background(accent.opacity(0.10), in: RoundedRectangle(cornerRadius: 14))
                VStack(alignment: .leading, spacing: 4) {
                    Text(selectedFile?.lastPathComponent ?? "No project selected").font(.system(size: 14, weight: .semibold)).lineLimit(1)
                    Text(selectedFile == nil ? "ZIP archive or project folder" : "Selected on this device").font(.system(size: 11)).foregroundStyle(.secondary)
                }
                Spacer(minLength: 0)
            }
            Button { showImporter = true } label: {
                Label("Choose project", systemImage: "folder").font(.system(size: 14, weight: .bold)).foregroundStyle(.black)
                    .frame(maxWidth: .infinity).padding(.vertical, 14).background(accent, in: RoundedRectangle(cornerRadius: 14))
            }
        }
        .padding(18).background(Color.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(.white.opacity(0.07), lineWidth: 1))
    }

    private var pipelineCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionTitle("BUILD PIPELINE", subtitle: "How your project becomes an IPA")
            pipelineStep("01", title: "Prepare", detail: "Add your own Xcode project to GitHub", icon: "doc.badge.plus")
            pipelineStep("02", title: "Compile", detail: "GitHub Actions runs Xcode on macOS", icon: "hammer.fill")
            pipelineStep("03", title: "Export", detail: "Download the unsigned IPA artifact", icon: "shippingbox")
            Text("The current cloud workflow builds ordinary iOS app projects. It does not compile standalone tweaks or modify third-party apps.")
                .font(.system(size: 11)).foregroundStyle(.white.opacity(0.42)).lineSpacing(3).padding(.top, 2)
        }
        .padding(18).background(Color.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(.white.opacity(0.07), lineWidth: 1))
    }

    private func sectionTitle(_ title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.system(size: 11, weight: .black)).tracking(1.4).foregroundStyle(accent)
            Text(subtitle).font(.system(size: 13, weight: .medium)).foregroundStyle(.white.opacity(0.72))
        }
    }

    private func pipelineStep(_ number: String, title: String, detail: String, icon: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(number).font(.system(size: 11, weight: .bold, design: .monospaced)).foregroundStyle(accent)
                .frame(width: 28, height: 28).background(accent.opacity(0.10), in: RoundedRectangle(cornerRadius: 9))
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.system(size: 14, weight: .semibold)).foregroundStyle(.white)
                Text(detail).font(.system(size: 12)).foregroundStyle(.white.opacity(0.48)).fixedSize(horizontal: false, vertical: true)
            }
            Spacer()
            Image(systemName: icon).font(.system(size: 15)).foregroundStyle(.white.opacity(0.35)).padding(.top, 5)
        }
    }
}
