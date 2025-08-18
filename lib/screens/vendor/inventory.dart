import 'package:flutter/material.dart';
import '../../models/medicine_model.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  // Sample data - in a real app, this would come from an API or database
  final List<Medicine> _inventory = [
    Medicine(
      id: 'med101',
      name: 'Paracetamol 500mg',
      description: 'Pain reliever and fever reducer',
      price: 5.99,
      category: 'Pain Relief',
      vendorId: 'vendor123',
      vendorName: 'MedSupply Inc.',
      stockQuantity: 150,
      imageUrl: 'https://example.com/paracetamol.jpg',
      requiresPrescription: false,
    ),
    Medicine(
      id: 'med102',
      name: 'Amoxicillin 250mg',
      description: 'Antibiotic used to treat bacterial infections',
      price: 12.50,
      category: 'Antibiotics',
      vendorId: 'vendor123',
      vendorName: 'MedSupply Inc.',
      stockQuantity: 75,
      imageUrl: 'https://example.com/amoxicillin.jpg',
      requiresPrescription: true,
    ),
    Medicine(
      id: 'med201',
      name: 'Insulin 100IU/ml',
      description: 'Hormone that helps glucose get into cells',
      price: 45.99,
      category: 'Diabetes',
      vendorId: 'vendor123',
      vendorName: 'MedSupply Inc.',
      stockQuantity: 30,
      imageUrl: 'https://example.com/insulin.jpg',
      requiresPrescription: true,
    ),
    Medicine(
      id: 'med301',
      name: 'Vitamin D3 1000IU',
      description: 'Supports bone health and immune function',
      price: 8.99,
      category: 'Vitamins & Supplements',
      vendorId: 'vendor123',
      vendorName: 'MedSupply Inc.',
      stockQuantity: 200,
      imageUrl: 'https://example.com/vitamind.jpg',
      requiresPrescription: false,
    ),
  ];

  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Medicine> get _filteredInventory {
    if (_searchQuery.isEmpty) {
      return _inventory;
    }
    return _inventory.where((medicine) {
      return medicine.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          medicine.category.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search inventory...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.filter_list),
                  onPressed: () {
                    // TODO: Implement filtering
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: _filteredInventory.isEmpty
                ? const Center(child: Text('No items found'))
                : ListView.builder(
                    itemCount: _filteredInventory.length,
                    itemBuilder: (context, index) {
                      final medicine = _filteredInventory[index];
                      return _buildInventoryItem(medicine);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddEditMedicineDialog();
        },
        backgroundColor: const Color(0xFF1E8C4E),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildInventoryItem(Medicine medicine) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Medicine image or placeholder
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: medicine.imageUrl != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        medicine.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.medication_outlined,
                            size: 40,
                            color: Colors.grey,
                          );
                        },
                      ),
                    )
                  : const Icon(
                      Icons.medication_outlined,
                      size: 40,
                      color: Colors.grey,
                    ),
            ),
            const SizedBox(width: 16),
            // Medicine details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    medicine.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    medicine.category,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₹${medicine.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Color(0xFF1E8C4E),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        medicine.stockQuantity > 50
                            ? Icons.check_circle
                            : medicine.stockQuantity > 10
                                ? Icons.warning_amber_rounded
                                : Icons.error,
                        color: medicine.stockQuantity > 50
                            ? Colors.green
                            : medicine.stockQuantity > 10
                                ? Colors.orange
                                : Colors.red,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Stock: ${medicine.stockQuantity}',
                        style: TextStyle(
                          color: medicine.stockQuantity > 50
                              ? Colors.green
                              : medicine.stockQuantity > 10
                                  ? Colors.orange
                                  : Colors.red,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (medicine.requiresPrescription)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.blue[100],
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'Rx',
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            // Action buttons
            Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () {
                    _showAddEditMedicineDialog(medicine: medicine);
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    _showDeleteConfirmation(medicine);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAddEditMedicineDialog({Medicine? medicine}) {
    final isEditing = medicine != null;
    final nameController = TextEditingController(text: isEditing ? medicine.name : '');
    final descriptionController = TextEditingController(text: isEditing ? medicine.description : '');
    final priceController = TextEditingController(text: isEditing ? medicine.price.toString() : '');
    final categoryController = TextEditingController(text: isEditing ? medicine.category : '');
    final stockController = TextEditingController(text: isEditing ? medicine.stockQuantity.toString() : '');
    final imageUrlController = TextEditingController(text: isEditing ? medicine.imageUrl ?? '' : '');
    bool requiresPrescription = isEditing ? medicine.requiresPrescription : false;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: Text(isEditing ? 'Edit Medicine' : 'Add New Medicine'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Name *'),
                  ),
                  TextField(
                    controller: descriptionController,
                    decoration: const InputDecoration(labelText: 'Description *'),
                    maxLines: 2,
                  ),
                  TextField(
                    controller: priceController,
                    decoration: const InputDecoration(labelText: 'Price *'),
                    keyboardType: TextInputType.number,
                  ),
                  TextField(
                    controller: categoryController,
                    decoration: const InputDecoration(labelText: 'Category *'),
                  ),
                  TextField(
                    controller: stockController,
                    decoration: const InputDecoration(labelText: 'Stock Quantity *'),
                    keyboardType: TextInputType.number,
                  ),
                  TextField(
                    controller: imageUrlController,
                    decoration: const InputDecoration(labelText: 'Image URL'),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Checkbox(
                        value: requiresPrescription,
                        onChanged: (value) {
                          setState(() {
                            requiresPrescription = value!;
                          });
                        },
                        activeColor: const Color(0xFF1E8C4E),
                      ),
                      const Text('Requires Prescription'),
                    ],
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  // Validate inputs
                  if (nameController.text.isEmpty ||
                      descriptionController.text.isEmpty ||
                      priceController.text.isEmpty ||
                      categoryController.text.isEmpty ||
                      stockController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please fill all required fields')),
                    );
                    return;
                  }

                  // In a real app, this would save to a database
                  if (isEditing) {
                    // Update existing medicine
                    setState(() {
                      final index = _inventory.indexWhere((m) => m.id == medicine.id);
                      if (index != -1) {
                        _inventory[index] = Medicine(
                          id: medicine.id,
                          name: nameController.text,
                          description: descriptionController.text,
                          price: double.parse(priceController.text),
                          category: categoryController.text,
                          vendorId: medicine.vendorId,
                          vendorName: medicine.vendorName,
                          stockQuantity: int.parse(stockController.text),
                          imageUrl: imageUrlController.text.isEmpty
                              ? null
                              : imageUrlController.text,
                          requiresPrescription: requiresPrescription,
                        );
                      }
                    });
                  } else {
                    // Add new medicine
                    setState(() {
                      _inventory.add(Medicine(
                        id: 'med${DateTime.now().millisecondsSinceEpoch}',
                        name: nameController.text,
                        description: descriptionController.text,
                        price: double.parse(priceController.text),
                        category: categoryController.text,
                        vendorId: 'vendor123', // In a real app, this would be the current vendor's ID
                        vendorName: 'MedSupply Inc.', // In a real app, this would be the current vendor's name
                        stockQuantity: int.parse(stockController.text),
                        imageUrl: imageUrlController.text.isEmpty
                            ? null
                            : imageUrlController.text,
                        requiresPrescription: requiresPrescription,
                      ));
                    });
                  }

                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E8C4E),
                ),
                child: Text(isEditing ? 'Update' : 'Add'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showDeleteConfirmation(Medicine medicine) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Medicine'),
        content: Text('Are you sure you want to delete ${medicine.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _inventory.removeWhere((m) => m.id == medicine.id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${medicine.name} deleted')),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}