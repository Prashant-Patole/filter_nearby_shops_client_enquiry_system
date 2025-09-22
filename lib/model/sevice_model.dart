class Service {
  final String name;
  final String description;
  final String price;
  final String image;
  Service({
    required this.name,
    required this.description,
    required this.price,
    required this.image,
  });
}

final List<Service> allServices = [
  Service(
    name: "Service",
    description:
        "Thorough inspection and repair of your RO for issues like leakage, less water flow, dirty/smelly water etc. Cleaning of Machine and Filters, Complete Water Purifier Checkup, Water Quality Test (TDS). Filter / Spare Parts Rate applicable as per rate card.",
    price: "₹399",
    image: "assets/images/service.png",
  ),
  Service(
    name: "Repair",
    description:
        "Price include visit & diagnosis charges. Spare part rate applicable as per rate card. Chip, control box repair charge applicable extra. Water Quality Test (TDS).",
    price: "₹399",
    image: "assets/images/service2.jpg",
  ),
  Service(
    name: "AMC Plan 1",
    description:
        "Three periodical services. Any additional visit by intimation. Backwashing filters/tank cleaning and TDS check.",
    price: "₹999",
    image: "assets/images/amc.jpg",
  ),
  Service(
    name: "AMC Plan 2",
    description:
        "Three periodical services. Any additional visit by intimation. Three pre-sediment spun filters & inline filters. Replacements of filters/tank cleaning and TDS check. This plan includes RCI parts only.",
    price: "₹2500",
    image: "assets/images/amc.jpg",
  ),
  Service(
    name: "AMC Plan 3",
    description:
        "Three periodical services. Any additional visit by intimation. Three pre-sediment spun filters & electrical parts. Backwashing filters/tank cleaning and TDS check. This plan includes RCI parts only.",
    price: "₹2600",
    image: "assets/images/amc.jpg",
  ),
  Service(
    name: "AMC Plan 4",
    description:
        "Three periodical services. Any additional visit by intimation. Three pre-sediment spun filters, inline filters & membrane. Replacements of filters & membrane / tank cleaning and TDS check. This plan includes RCI parts only.",
    price: "₹3999",
    image: "assets/images/amc.jpg",
  ),
  Service(
    name: "AMC Plan 5 (CAMC)",
    description:
        "Three periodic services. Additional visits with prior intimation. Includes sediment spun, inline filters, membrane, and electrical parts. Covers filter & membrane, tank cleaning, and TDS check. RCI parts only.",
    price: "₹4999",
    image: "assets/images/amc.jpg",
  ),
  Service(
    name: "AMC Plan 6 (CAMC)",
    description:
        "Three periodic services. Additional visits with prior intimation. Includes sediment spun, inline filters, membrane, electrical, and faulty parts. Includes tank cleaning and TDS check. Only RCI parts included.",
    price: "₹5999",
    image: "assets/images/amc.jpg",
  ),
  Service(
    name: "Installation",
    description:
        "Include Fixing of water purifier stand on wall. Connect inlet water assembly to water purifier. Connect electricity supply to water purifier. Free Water Quality Test (TDS) every time.",
    price: "₹499",
    image: "assets/images/service3.jpg",
  ),
  Service(
    name: "Un-installation",
    description:
        "Dismantle of water purifier from the wall. Dismantle of inlet water assembly from water purifier. Disconnect electricity supply. Packing water purifier at a place.",
    price: "₹399",
    image: "assets/images/service4.jpg",
  ),
];
