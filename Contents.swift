import UIKit
import Combine

//MARK: please read this: I wasn't sure should I either use subject(technically publisher), or just a publisher(like Just in this case) so I used both options

//1:
let namePublisher = PassthroughSubject<String, Never>()
let surnamePublisher = PassthroughSubject<String, Never>()

let cancellabe = namePublisher
    .map{ $0.uppercased() }
    .combineLatest(surnamePublisher)
    .sink {name, surname in
        print("\(name) \(surname)")
    }

namePublisher.send("lena")
surnamePublisher.send("hunanyan")

//2:
let name = Just("milena")
let surname = Just("sargsyan")

let cancellable2 = name
    .map{$0.uppercased()}
    .combineLatest(surname)
    .sink{name, surname in
        print("\(name) \(surname)")
    }
