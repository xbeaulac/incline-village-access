//
//  XCTestCase.swift
//  ivaccessTests
//
//  Created by Chad Beaulac on 5/8/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import XCTest
import Firebase

extension XCTestCase {
    
    func clearFirestore() {
        let semaphore = DispatchSemaphore(value: 0)
        let projectId = FirebaseApp.app()!.options.projectID!
        let url = URL(string: "http://localhost:8585/emulator/v1/projects/\(projectId)/databases/(default)/documents")!
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        let task = URLSession.shared.dataTask(with: request) { _,_,_ in
            print("Firestore cleared")
            semaphore.signal()
        }
        task.resume()
        semaphore.wait()
    }
    
    
    func decodeFromBundle<T: Decodable>(_ filename: String, as type: T.Type = T.self) -> T? {
        let data: Data
        let bundle = Bundle(for: classForCoder)
        
        guard let file = bundle.url(forResource: filename, withExtension: nil)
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
    
    
    func loadStubFromBundle(withName name: String, extension: String) -> Data {
        let bundle = Bundle(for: classForCoder)
        let url = bundle.url(forResource: name, withExtension: `extension`)
        
        return try! Data(contentsOf: url!)
    }
    
}
