import UIKit
import PhotosUI

@available(iOS 14, *)
class VideoPickerController: NSObject, PHPickerViewControllerDelegate {
    var presentingViewController: UIViewController?
    var completionHandler: ((URL?) -> Void)?
    
    func pickVideo(from viewController: UIViewController, completion: @escaping (URL?) -> Void) {
        self.presentingViewController = viewController
        self.completionHandler = completion
        
        var config = PHPickerConfiguration()
        config.selectionLimit = 1
        config.filter = .videos
        
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = self
        
        viewController.present(picker, animated: true)
    }
    
    // MARK: - PHPickerViewControllerDelegate
    
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        // Dismiss the picker
        picker.dismiss(animated: true, completion: nil)
        
        guard !results.isEmpty else {
            completionHandler?(nil)
            return
        }
        
        let itemProvider = results[0].itemProvider
        
        // Load the video file
        if itemProvider.hasItemConformingToTypeIdentifier("public.movie") {
            itemProvider.loadFileRepresentation(forTypeIdentifier: "public.movie") { [weak self] url, error in
                if let error = error {
                    print("Error loading video: \(error.localizedDescription)")
                    self?.completionHandler?(nil)
                    return
                }
                
                guard let videoURL = url else {
                    self?.completionHandler?(nil)
                    return
                }
                
                // Copy to temporary documents directory
                let tempURL = self?.copyVideoToDocuments(videoURL) ?? videoURL
                self?.completionHandler?(tempURL)
            }
        }
    }
    
    private func copyVideoToDocuments(_ sourceURL: URL) -> URL? {
        let fileManager = FileManager.default
        let documentDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let timestamp = Int(Date().timeIntervalSince1970 * 1000)
        let destinationURL = documentDirectory.appendingPathComponent("video_\(timestamp).mov")
        
        do {
            try fileManager.copyItem(at: sourceURL, to: destinationURL)
            return destinationURL
        } catch {
            print("Error copying video: \(error.localizedDescription)")
            return nil
        }
    }
}
