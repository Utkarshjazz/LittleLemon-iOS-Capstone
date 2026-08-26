import Foundation
import CoreData

@objc(Dish)
public class Dish: NSManagedObject {
    @NSManaged public var id: UUID?
    @NSManaged public var title: String?
    @NSManaged public var descriptionText: String?
    @NSManaged public var price: Double
    @NSManaged public var category: String?
    @NSManaged public var imageName: String?
}

extension Dish {
    static func fetchRequest() -> NSFetchRequest<Dish> { NSFetchRequest<Dish>(entityName: "Dish") }
}
