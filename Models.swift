import Foundation
struct Venue: Identifiable, Codable { let id:String; let name:String; let address:String?; let lat:Double?; let lon:Double?; let book_url:String?; let internal_mock:Bool?; let photo:String?; let distance_km:Double?; let sport:String?; let courts:[Court] }
struct Court: Identifiable, Codable { let id:String; let name:String; let surface:String?; let indoor:Bool?; let pricePerHour:Int? }
struct Slot: Identifiable, Codable { let id:String; let start:String; let end:String; let available:Bool }
struct BookingResponse: Codable { let bookingId:String?; let status:String; let message:String?; let redirectUrl:String? }
