//
//  JokesViewModel.swift
//  JokesAppSwiftUI
//
//  Created by Barış Ekin Aslan on 6.10.2025.
//

import Foundation
import Alamofire
import Combine

class JokesViewModel : ObservableObject{
    
    @Published var jokes = [Value]()

    init() {
        getJokes()
    }
    
    func getJokes(count: Int = 6)
    {
        AF.request("https://api.chucknorris.io/jokes/random/\(count)",method: .get).responseDecodable(of:Welcome.self) { response in
            
            switch response.result {
                case .success(let data):
                let value = data.value
                self.jokes += value
                case .failure(let error):
                    print(error)
            }
        }
    }
}


