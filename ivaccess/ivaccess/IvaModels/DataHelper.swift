//
//  DataHelper.swift
//  ivaccess
//
//  Created by Chad Beaulac on 5/6/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import Foundation
import CoreLocation
import UIKit
import SwiftUI

//let feedData: [FeedItem] = load("data/feedData.json")
//let innovationData: [InnovationItem] = load("data/innovationData.json")

final class DataHelper {
    static func decodeFromBundle<T: Decodable>(_ filename: String, withExtension fileEnding: String, withBundle bundle: Bundle = Bundle.main, as type: T.Type = T.self) -> T? {
        let data: Data
        
        guard let file = bundle.url(forResource: filename, withExtension: fileEnding)
            else {
                print("Couldn't find \(filename) in main bundle.")
                return nil
        }
        
        do {
            data = try Data(contentsOf: file)
        } catch {
            print("Couldn't load \(filename) from main bundle:\n\(error)")
            return nil
        }
        
        do {
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        } catch let error {
            print("Couldn't parse \(filename) as \(T.self):\n\(error)")
        }
        return nil
    }
    
    static func decodeFromFileSystem<T: Decodable>(forKey key: String, as type: T.Type = T.self) -> T? {
        
        do {
            guard let filePath = self.filePath(forKey: key),
                let data = FileManager.default.contents(atPath: filePath.path)
                else {
                    print("Couldn't find \(key) in file system.")
                    return nil
            }
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        } catch {
            print("Couldn't parse \(key) as \(T.self):\n\(error)")
        }
        return nil
    }
    
    /**
     Decode a JSON string into a Decodable struct
     - Parameter jsonStr: the JSON string to decode
     - Parameter as: the Type of the Decodable
     - Returns: The decoded JSON String as the generic type T, or nil if decoding fails.
     */
    static func decodeFromString<T: Decodable>(jsonStr: String, as type: T.Type = T.self) -> T? {
        
        do {
            if let data: Data = jsonStr.data(using: .utf8) {
                let decoder = JSONDecoder()
                return try decoder.decode(T.self, from: data)
            }
        } catch {
            print("Couldn't decode from string: \(jsonStr)")
        }
        return nil
    }
    
    
    
    static func saveToFileSystem<T: Encodable>(obj: T,
                                               forKey key: String) {
        print("DataHelper.saveToFileSystem: \(key)")
        
        let encoder = JSONEncoder()
        
        do {
            if let path = self.filePath(forKey: key) {
                let jsonData: Data = try encoder.encode(obj) 
                FileManager.default.createFile(atPath: path.path, contents: jsonData)
            }
        }
            
        catch let err{
            print("Saving file resulted in error: ", err)
        }
        
    }
    
    /**
     Encode an Encodable struct of generic type T
     - Parameter obj: the struct to encode
     - Returns: The encoded Data, or nil if encoding fails.
     */
    static func encodeFromObj<T: Encodable>(obj: T) -> Data! {
        let encoder = JSONEncoder()
        
        do {
            let jsonData: Data = try encoder.encode(obj)
            return jsonData
        }
            
        catch let err{
            print("Saving file resulted in error: ", err)
        }
        return nil
    }
    
    
    
    static func removeFile(forkey key: String) {
        print("DataHelper.removeFile: \(key)")
        let fileManager = FileManager.default
        let doumentDirectoryPath = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] as NSString
        let filePath = doumentDirectoryPath.appendingPathComponent("\(key)")
        
        if fileManager.fileExists(atPath: filePath){
            do{
                try fileManager.removeItem(atPath: filePath)
            }catch let error {
                print("error occurred, here are the details:\n \(error)")
            }
        }
    }
    
    
    
    static func filePath(forKey key: String) -> URL? {
        let fileManager = FileManager.default
        guard let documentURL = fileManager.urls(for: .documentDirectory,
                                                 in: FileManager.SearchPathDomainMask.userDomainMask).first else { return nil }
        
        return documentURL.appendingPathComponent(key)
    }
}

final class ImageStore {
    typealias _ImageDictionary = [String: CGImage]
    fileprivate var images: _ImageDictionary = [:]
    
    fileprivate static var scale = 2
    
    static var shared = ImageStore()
    
    func image(name: String) -> Image {
        let index = _guaranteeImage(name: name)
        
        return Image(images.values[index], scale: CGFloat(ImageStore.scale), label: Text(verbatim: name))
    }
    
    static func loadImage(name: String) -> CGImage? {
        guard
            let url = Bundle.main.url(forResource: "data/" + name, withExtension: "jpg"),
            let imageSource = CGImageSourceCreateWithURL(url as NSURL, nil),
            let image = CGImageSourceCreateImageAtIndex(imageSource, 0, nil)
            else {
                print("Couldn't load image \(name).jpg from main bundle.")
                return nil
        }
        return image
    }
    
    fileprivate func _guaranteeImage(name: String) -> _ImageDictionary.Index {
        if let index = images.index(forKey: name) { return index }
        
        images[name] = ImageStore.loadImage(name: name)
        return images.index(forKey: name)!
    }
}

