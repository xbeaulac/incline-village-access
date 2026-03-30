//
//  ImageHelper.swift
//  nike-orng
//
//  Created by Chad Beaulac on 1/28/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//
import Combine
import SwiftUI
import Firebase
import FirebaseStorage

class ImageHelper {
    static var subscriptions = Set<AnyCancellable>()

    
    class func store(image: UIImage,
                     forKey key: String,
                     withStorageType storageType: StorageType, compression: CGFloat = 0.85, completion: (() -> Void)? = nil) {
        print("ImageHelper.store storing image for key \(key)")
        if let jpgRepresentation = image.jpegData(compressionQuality: compression) {
            switch storageType {
            case .fileSystem:
                self.saveDataToFileSystem(forKey: key, data: jpgRepresentation)
            case .userDefaults:
                UserDefaults.standard.set(jpgRepresentation,
                                          forKey: key)
            case .cloud:
                print("Storing \(key) to the cloud")
                self.saveDataToCloud(forKey: key, data: jpgRepresentation)
            case .cloudAndFileSystem:
                print("Storing \(key) to the cloud and file system")
                self.saveDataToFileSystem(forKey: key, data: jpgRepresentation)
                self.saveDataToCloud(forKey: key, data: jpgRepresentation)
            }
        }
        if let handler = completion {
            handler()
        }
    }
    
    class func saveDataToFileSystem(forKey key: String, data: Data) {
        let directoryIndex = key.lastIndex(of: "/")
        // Create directory path if it doesn't exist
        if let dindex = directoryIndex {
            let directory = key[..<dindex]
            if let dirPath = filePath(forKey: String(directory)) {
                do {
                    try FileManager.default.createDirectory(at: dirPath, withIntermediateDirectories: true, attributes: nil)
                } catch let err {
                    print("Creating directory \(directory) failed with \(err)")
                }
            }
        }
        // Write file to dir path
        if let filePath = filePath(forKey: key) {
            do  {
                try data.write(to: filePath,
                               options: .atomic)
                print("wrote file to file system at \(key)")
            } catch let err {
                print("Saving file resulted in error: ", err)
            }
        }
        
    }
    
    class func saveDataToCloud(forKey key: String, data: Data) {
        let storage = Storage.storage()
        let storageRef = storage.reference()
        // Create file metadata including the content type
        let metadata = StorageMetadata()
        if key.hasSuffix("jpg") {
            metadata.contentType = "image/jpeg"
        }
        
        let dataRef = storageRef.child(key)
        // Upload the file to the path "images/rivers.jpg"
        let uploadTask = dataRef.putData(data, metadata: metadata) { (metadata, error) in
            guard let metadata = metadata else {
                // Uh-oh, an error occurred!
                print("Error occured saving profile pic to firebase in metadata")
                return
            }
            // Metadata contains file metadata such as size, content-type.
            let size = metadata.size
            // You can also access to download URL after upload.
            dataRef.downloadURL { (url, error) in
                guard let downloadURL = url else {
                    // Uh-oh, an error occurred!
                    print("Error occured saving profile pic. Could not get download ref")
                    return
                }
            }
            print("cloud upload for \(key) finished")
        }
    }
    
    
    class func retrieveImage(forKey key: String,
                             inStorageType storageType: StorageType) -> Future<UIImage, ImageError> {
        return Future { promise in
            switch storageType {
            case .fileSystem, .userDefaults:
                let img = getFromFileSystem(forKey: key)
                if img != nil {
                    return promise(.success(img!))
                }
                return promise(.failure(ImageError.imageNotFound))
            case .cloud:
                print("retrieve image from cloud")
                getFromCloud(forKey: key)
                    .sink(receiveCompletion: { error in
                        switch error {
                        case .failure(let error):
                            print("Get image Failed: \(String(describing: error))")
                            return promise(.failure(ImageError.imageNotFound))
                         
                        case .finished:
                            print("getFromCloud forKey \(key) SINK finished")
                        }
                    }, receiveValue: { result in
                        print("searching .cloud. Got cloud image result for key: \(key)")
                        return promise(.success(result))
                        //self.subscriptions.removeAll()
                    })
                    .store(in: &self.subscriptions)

            case .cloudAndFileSystem:
                print("retrieveImage from cloudAndFileSystem")
                let img = getFromFileSystem(forKey: key)
                if img != nil {
                    return promise(.success(img!))
                }
                else {
                    print("Didn't find \(key) on file system, searching cloud")
                    getFromCloud(forKey: key)
                        .sink(receiveCompletion: { error in
                            switch error {
                            case .failure(let error):
                                print("Get image Failed: \(String(describing: error))")
                                return promise(.failure(ImageError.imageNotFound))
                             
                            case .finished:
                                print("SINK finished")
                            }
                        }, receiveValue: { result in
                            print("searching cloud. Got image result for key: \(key)")
                            // We didn't find it on the file system initally and we found it in the cloud.
                            // Now cache it back to the file system. Don't compress it since it was compressed when sent to the cloud initially.
                            self.store(image: result, forKey: key, withStorageType: StorageType.fileSystem, compression: 1.0)
                            return promise(.success(result))
                            //self.subscriptions.removeAll()
                        })
                        .store(in: &self.subscriptions)
                    //return getFromCloud(forKey: key)
                }
            }
            
        }
    }
    
    class func getFromCloud(forKey key: String) -> Future<UIImage, ImageError> {
        // Create a reference to the file you want to download
        return Future { promise in
            let storage = Storage.storage()
            let storageRef = storage.reference().child(key)
            // Download in memory with a maximum allowed size of 5MB (5 * 1024 * 1024 bytes)
            storageRef.getData(maxSize: 5 * 1024 * 1024) { data, error in
                if let error = error {
                    // Uh-oh, an error occurred!
                    return promise(.failure(ImageError.imageNotFound))

                } else {
                    // image is returned
                    let image = UIImage(data: data!)!
                    return promise(.success(image))
                }
            }
        }
        
    }
    
    
    
    class func getFromFileSystem(forKey key: String) -> UIImage? {
        if let filePath = self.filePath(forKey: key),
            let fileData = FileManager.default.contents(atPath: filePath.path),
            let image = UIImage(data: fileData) {
            return image.fixedOrientation()
        }
        return nil
    }
    
    
    
    class func filePath(forKey key: String) -> URL? {
        let fileManager = FileManager.default
        guard let documentURL = fileManager.urls(for: .documentDirectory,
                                                 in: FileManager.SearchPathDomainMask.userDomainMask).first else { return nil }
        
        return documentURL.appendingPathComponent(key)
    }
}

extension UIImage {
    
    /// Fix image orientaton to protrait up
    func fixedOrientation() -> UIImage? {
        guard imageOrientation != UIImage.Orientation.up else {
            // This is default orientation, don't need to do anything
            return self.copy() as? UIImage
        }
        
        guard let cgImage = self.cgImage else {
            // CGImage is not available
            return nil
        }
        
        guard let colorSpace = cgImage.colorSpace, let ctx = CGContext(data: nil, width: Int(size.width), height: Int(size.height), bitsPerComponent: cgImage.bitsPerComponent, bytesPerRow: 0, space: colorSpace, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else {
            return nil // Not able to create CGContext
        }
        
        var transform: CGAffineTransform = CGAffineTransform.identity
        
        switch imageOrientation {
        case .down, .downMirrored:
            transform = transform.translatedBy(x: size.width, y: size.height)
            transform = transform.rotated(by: CGFloat.pi)
        case .left, .leftMirrored:
            transform = transform.translatedBy(x: size.width, y: 0)
            transform = transform.rotated(by: CGFloat.pi / 2.0)
        case .right, .rightMirrored:
            transform = transform.translatedBy(x: 0, y: size.height)
            transform = transform.rotated(by: CGFloat.pi / -2.0)
        case .up, .upMirrored:
            break
        @unknown default:
            break
        }
        
        // Flip image one more time if needed to, this is to prevent flipped image
        switch imageOrientation {
        case .upMirrored, .downMirrored:
            transform = transform.translatedBy(x: size.width, y: 0)
            transform = transform.scaledBy(x: -1, y: 1)
        case .leftMirrored, .rightMirrored:
            transform = transform.translatedBy(x: size.height, y: 0)
            transform = transform.scaledBy(x: -1, y: 1)
        case .up, .down, .left, .right:
            break
        @unknown default:
            break
        }
        
        ctx.concatenate(transform)
        
        switch imageOrientation {
        case .left, .leftMirrored, .right, .rightMirrored:
            ctx.draw(cgImage, in: CGRect(x: 0, y: 0, width: size.height, height: size.width))
        default:
            ctx.draw(cgImage, in: CGRect(x: 0, y: 0, width: size.width, height: size.height))
            break
        }
        
        guard let newCGImage = ctx.makeImage() else { return nil }
        return UIImage.init(cgImage: newCGImage, scale: 1, orientation: .up)
    }
}


enum ImageError: LocalizedError {
    case imageNotFound
}
