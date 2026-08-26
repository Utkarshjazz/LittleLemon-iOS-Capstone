import CoreData
import Foundation

struct PersistenceController {
    static let shared = PersistenceController()
    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        let model = NSManagedObjectModel()
        let entity = NSEntityDescription()
        entity.name = "Dish"
        entity.managedObjectClassName = NSStringFromClass(Dish.self)
        let attrs: [(String, NSAttributeType, Bool)] = [
            ("id", .UUIDAttributeType, true),
            ("title", .stringAttributeType, true),
            ("descriptionText", .stringAttributeType, true),
            ("price", .doubleAttributeType, false),
            ("category", .stringAttributeType, true),
            ("imageName", .stringAttributeType, true)
        ]
        entity.properties = attrs.map { name, type, optional in
            let a = NSAttributeDescription(); a.name = name; a.attributeType = type; a.isOptional = optional; return a
        }
        model.entities = [entity]
        container = NSPersistentContainer(name: "LittleLemon", managedObjectModel: model)
        if inMemory { container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null") }
        container.loadPersistentStores { _, error in
            if let error { fatalError("Core Data store failed: \(error)") }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
        seedIfNeeded()
    }

    func seedIfNeeded() {
        let context = container.viewContext
        let count = (try? context.count(for: Dish.fetchRequest())) ?? 0
        guard count == 0 else { return }
        let data: [(String,String,Double,String,String)] = [
            ("Greek Salad","Crisp greens, olives, peppers and feta with a lemon dressing.",12.99,"Starters","greek_salad"),
            ("Bruschetta","Toasted bread topped with tomato, basil and olive oil.",8.49,"Starters","bruschetta"),
            ("Grilled Fish","Fresh grilled fish with seasonal vegetables and lemon.",18.99,"Mains","grilled_fish"),
            ("Pasta Primavera","Pasta tossed with vegetables in a light herb sauce.",15.49,"Mains","pasta"),
            ("Lemon Chicken","Tender chicken with lemon, herbs and roasted potatoes.",17.99,"Mains","chicken"),
            ("Baklava","Layers of pastry, nuts and honey syrup.",7.99,"Desserts","baklava"),
            ("Lemon Tart","Bright lemon curd on a buttery pastry base.",6.99,"Desserts","lemon_tart")
        ]
        data.forEach { item in
            let dish = Dish(context: context); dish.id = UUID(); dish.title = item.0; dish.descriptionText = item.1; dish.price = item.2; dish.category = item.3; dish.imageName = item.4
        }
        try? context.save()
    }

    func clear() {
        let request: NSFetchRequest<NSFetchRequestResult> = NSFetchRequest(entityName: "Dish")
        let delete = NSBatchDeleteRequest(fetchRequest: request)
        _ = try? container.viewContext.execute(delete)
        try? container.viewContext.save()
        seedIfNeeded()
    }
}
