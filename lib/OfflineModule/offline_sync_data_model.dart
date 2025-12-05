import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import '../../quick_order/model/measurment/measurment_add_item.dart';
import '../quick_order/model/ready_made/ready_made_product_request_model.dart';
import '../quick_order/model/ready_made_accessories/ready_made_accessories_request_model.dart';
import '../quick_order/model/speacial_instruction/add_Instruction.dart';
import '../quick_order/model/status_mark_response.dart';
import '../quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';

part 'offline_sync_data_model.g.dart';

class OfflineQuickOrderCustomers extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();

  @override
  Set<Column> get primaryKey => {id};

  TextColumn get dataType => text().withDefault(const Constant('customer'))();

  TextColumn get country => text().nullable()();

  TextColumn get phoneNumber => text().nullable()();

  TextColumn get email => text().nullable()();

  TextColumn get alternatePhoneNumber => text().nullable()();

  TextColumn get customerName => text().nullable()();

  TextColumn get gender => text().nullable()();

  TextColumn get dateOfBirth => text().nullable()();

  TextColumn get address => text().nullable()();

  TextColumn get customerFront => text().nullable()();

  TextColumn get customerBack => text().nullable()();

  TextColumn get customerSide => text().nullable()();

  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}

class OfflineQuickOrderProducts extends Table {
  IntColumn get localId => integer().autoIncrement()();

  TextColumn get customerId => text()();

  TextColumn get dataType => text().withDefault(const Constant('product'))();

  TextColumn get jsonBody => text().nullable()();
}

class OfflineAlterationProducts extends Table {
  IntColumn get localId => integer().autoIncrement()();

  TextColumn get dataType => text().withDefault(const Constant('Altproduct'))();

  TextColumn get customerId => text()(); // UUID
  TextColumn get productName => text()();

  TextColumn get frontImage => text().nullable()();

  TextColumn get backImage => text().nullable()();

  TextColumn get jsonBody => text().nullable()();
}

class OfflineProductMeasurements extends Table {
  IntColumn get localId => integer().autoIncrement()();

  TextColumn get dataType => text().withDefault(const Constant('custom_measurement'))();

  TextColumn get productId => text()();

  TextColumn get name => text().nullable()();

  TextColumn get measurmentVoiceRecording => text().nullable()();

  TextColumn get measurmentSizePreference => text().nullable()();

  TextColumn get mesurmentsJson => text().nullable()();

  TextColumn get customerId => text()();
// @override
// Set<Column> get primaryKey => {productId};
}

class OfflineSpecialInstructions extends Table {
  IntColumn get localId => integer().autoIncrement()();

  TextColumn get dataType => text().withDefault(const Constant('special_instruction'))();

  TextColumn get customerId => text().nullable()();

  TextColumn get productId => text().nullable()();

  TextColumn get name => text().nullable()();

  TextColumn get instructionPhotos => text().nullable()(); // JSON List<String>
  TextColumn get instructionNotes => text().nullable()();

  TextColumn get instructionHandNotes => text().nullable()();

  TextColumn get instructionVoice => text().nullable()();
}

class ReadyMadeProducts extends Table {
  IntColumn get localId => integer().autoIncrement()();

  TextColumn get dataType => text().withDefault(const Constant('ReadyMadeProducts'))();

  TextColumn get customerId => text().withLength(min: 1, max: 50)();

  TextColumn get gender => text().withLength(min: 1, max: 20)();

  TextColumn get productName => text().withLength(min: 1, max: 100)();

  TextColumn get readymadeProductImage => text().nullable()();

  TextColumn get productNumber => text().nullable()();

  RealColumn get productPrice => real().nullable()();

  TextColumn get sizeJson => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class ReadyMadeAccessories extends Table {
  IntColumn get localId => integer().autoIncrement()(); // local primary key
  TextColumn get dataType => text().withDefault(const Constant('ReadyMadeAccessories'))();

  TextColumn get customerId => text()();

  TextColumn get gender => text().nullable()();

  TextColumn get accessoriesName => text().nullable()();

  TextColumn get readymadeAccessoriesImage => text().nullable()();

  TextColumn get accessoriesNumber => text().nullable()();

  RealColumn get accessoriesPrice => real().nullable()(); // stored as double
  IntColumn get quantity => integer().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [
  OfflineQuickOrderCustomers,
  OfflineQuickOrderProducts,
  OfflineAlterationProducts,
  OfflineProductMeasurements,
  OfflineSpecialInstructions,
  ReadyMadeProducts,
  ReadyMadeAccessories
])
class OfflineSyncData extends _$OfflineSyncData {
  OfflineSyncData() : super(_openConnection());

  OfflineSyncData._internal() : super(_openConnection());
  static final OfflineSyncData _instance = OfflineSyncData._internal();

  // Getter to access the singleton instance
  static OfflineSyncData get instance => _instance;

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2 && to >= 2) {
            await m.addColumn(offlineQuickOrderProducts, offlineQuickOrderProducts.jsonBody);
          }
          if (from < 6 && to >= 6) {
            await m.createTable(offlineAlterationProducts);
            await m.createTable(offlineProductMeasurements);
            await m.createTable(offlineSpecialInstructions);
            await m.createTable(readyMadeProducts);
            await m.createTable(readyMadeAccessories);
          }
        },
      );

  Future<Map<String, dynamic>> insertReadyMadeProduct(
    ReadyMadeSaveProduct product,
    String customerId,
  ) async
  {
    double? parsedPrice;
    if (product.productPrice != null) {
      parsedPrice = double.tryParse(product.productPrice!);
    }
    String? sizeJson;
    if (product.size != null) {
      sizeJson = jsonEncode({
        product.size!.key.toLowerCase(): product.size!.value,
      });
    }
    final int localId = await into(readyMadeProducts).insert(
      ReadyMadeProductsCompanion(
        customerId: Value(customerId),
        gender: Value(product.gender ?? ""),
        productName: Value(product.productName ?? ""),
        readymadeProductImage: Value(product.productImage),
        productNumber: Value(product.productNumber),
        productPrice: Value(parsedPrice),
        sizeJson: Value(sizeJson),
      ),
    );

    final insertedRow = await (select(readyMadeProducts)..where((tbl) => tbl.localId.equals(localId))).getSingle();
    final resultJson = {
      "localId": insertedRow.localId,
      "customerId": insertedRow.customerId,
      "gender": insertedRow.gender,
      "productName": insertedRow.productName,
      "readymadeProductImage": insertedRow.readymadeProductImage,
      "productNumber": insertedRow.productNumber,
      "productPrice": insertedRow.productPrice,
      "sizeJson": insertedRow.sizeJson,
      "createdAt": insertedRow.createdAt.toIso8601String(),
    };

    debugPrint("Saved ReadyMadeProduct: ${jsonEncode(resultJson)}");

    return resultJson;
  }

  Future<int> insertReadyMadeAccessory(
    SaveAccessory accessory,
    String customerId,
  )
  {
    double? parsedPrice = accessory.accessoriesPrice != null ? double.tryParse(accessory.accessoriesPrice!) : null;

    int? parsedQuantity = accessory.quantity != null ? int.tryParse(accessory.quantity!) : null;

    final dataToSave = {
      "customerId": customerId,
      "gender": accessory.gender,
      "accessoriesName": accessory.accessoriesName,
      "readymadeAccessoriesImage": accessory.readymadeAccessoriesImage,
      "accessoriesNumber": accessory.accessoriesNumber,
      "accessoriesPrice": parsedPrice,
      "quantity": parsedQuantity,
    };

    // Print it in JSON format
    debugPrint("Saving accessory locally: ${jsonEncode(dataToSave)}");

    // Save to Drift DB
    return into(readyMadeAccessories).insert(
      ReadyMadeAccessoriesCompanion(
        customerId: Value(customerId),
        gender: Value(accessory.gender),
        accessoriesName: Value(accessory.accessoriesName),
        readymadeAccessoriesImage: Value(accessory.readymadeAccessoriesImage),
        accessoriesNumber: Value(accessory.accessoriesNumber),
        accessoriesPrice: Value(parsedPrice),
        quantity: Value(parsedQuantity),
      ),
    );
  }

  Future<void> insertProductMeasurement(String customerId, Product product)
  async {
    final mesurmentsJson = product.mesurments != null && product.mesurments!.isNotEmpty
        ? jsonEncode(product.mesurments!.map((m) => m.toJson()).toList())
        : null;

    final entry = OfflineProductMeasurementsCompanion(
      customerId: Value(customerId),
      productId: Value(product.productId ?? ''),
      name: product.name != null ? Value(product.name!) : Value.absent(),
      measurmentVoiceRecording: product.measurmentVoiceRecording != null && product.measurmentVoiceRecording!.isNotEmpty
          ? Value(json.encode(product.measurmentVoiceRecording))
          : Value.absent(),
      measurmentSizePreference:
          product.measurmentSizePreference != null ? Value(product.measurmentSizePreference!) : Value.absent(),
      mesurmentsJson: mesurmentsJson != null ? Value(mesurmentsJson) : Value.absent(),
    );

    final Map<String, dynamic> debugData = {
      "customerId": customerId,
      "productId": product.productId,
      "name": product.name,
      "measurmentVoiceRecording": product.measurmentVoiceRecording,
      "measurmentSizePreference": product.measurmentSizePreference,
      "mesurments": product.mesurments?.map((e) => e.toJson()).toList(),
    };

    final prettyJson = const JsonEncoder.withIndent('  ').convert(debugData);
    debugPrint("Saving full product with customerId to local DB:\n$prettyJson");

    await into(offlineProductMeasurements).insertOnConflictUpdate(entry);

    debugPrint("Product '${product.productId}' saved locally for customer '$customerId'.\n");
  }

  Future<List<OfflineQuickOrderCustomer>> getAllOfflineCustomers() {
    return select(offlineQuickOrderCustomers).get();
  }

  Future<List<Product>> getAllProductMeasurements() async {
    final rows = await select(offlineProductMeasurements).get();
    return rows.map((row) {
      List<Mesurment>? mesurments;
      if (row.mesurmentsJson != null) {
        final decoded = jsonDecode(row.mesurmentsJson!) as List<dynamic>;
        mesurments = decoded
            .map((e) => Mesurment(
                  mesurmentName: e['mesurmentName'],
                  mesurmentNumber: e['mesurmentNumber'],
                  mesurmentImage: e['mesurmentImage'],
                  size: e['size'],
                  alt1: e['alt1'],
                  alt2: e['alt2'],
                  customerOwnMeasurmentImage: e['customerOwnMeasurmentImage'],
                ))
            .toList();
      }

      return Product(
        productId: row.productId,
        name: row.name,
        measurmentVoiceRecording: row.measurmentVoiceRecording != null 
            ? List<String>.from(json.decode(row.measurmentVoiceRecording!))
            : [],
        measurmentSizePreference: row.measurmentSizePreference,
        mesurments: mesurments,
      );
    }).toList();
  }

  Future<void> insertSpecialInstruction(Product1 product, String? customerId) async {
    for (var instruction in product.specialInstructions ?? []) {
      final entry = OfflineSpecialInstructionsCompanion(
        customerId: Value(customerId),
        productId: Value(product.productId ?? ''),
        name: Value(product.name ?? ''),
        instructionPhotos: Value(jsonEncode(instruction.instructionPhoto ?? [])),
        instructionNotes: Value(jsonEncode(instruction.instructionNotes ?? [])),
        instructionHandNotes: Value(jsonEncode(instruction.instructionHandNotes ?? [])),
        instructionVoice: Value(jsonEncode(instruction.instructionVoice ?? [])),
      );

      await into(offlineSpecialInstructions).insert(entry);
      debugPrint('Inserted: ${entry.toString()}');
    }
  }

  Future<void> insertCustomerAndPrintAll(OfflineQuickOrderCustomersCompanion customer) async {
    try {
      final insertedId = await into(offlineQuickOrderCustomers).insertOnConflictUpdate(customer);

      if (insertedId > 0) {
        final allCustomers = await getAllSavedCustomers();
        for (var c in allCustomers) {
          debugPrint("ID: ${c.id}, Name: ${c.customerName}, Phone: ${c.phoneNumber}, Address: \${c.address}");
        }
      } else {
        debugPrint("Insert returned 0, no changes made.");
      }
    } catch (e) {
      debugPrint("Error saving draft: \$e");
    }
  }

  Future<List<OfflineQuickOrderCustomer>> getAllSavedCustomers() {
    return select(offlineQuickOrderCustomers).get();
  }

  Future<List<OfflineQuickOrderCustomer>> getUnsyncedCustomers() {
    return (select(offlineQuickOrderCustomers)
          ..where((tbl) => tbl.isSynced.equals(false) & tbl.dataType.equals('customer')))
        .get();
  }

  Future<void> markAsSynced(String id) {
    return (update(offlineQuickOrderCustomers)..where((tbl) => tbl.id.equals(id)))
        .write(OfflineQuickOrderCustomersCompanion(isSynced: Value(true)));
  }

  Future<Map<String, dynamic>?> insertProduct(OfflineQuickOrderProductsCompanion product) async {
    try {
      final insertedId = await into(offlineQuickOrderProducts).insertOnConflictUpdate(product);

      if (insertedId > 0) {
        debugPrint("Product saved successfully. Local ID: \$insertedId");
        final insertedProduct =
            await (select(offlineQuickOrderProducts)..where((tbl) => tbl.localId.equals(insertedId))).getSingleOrNull();

        if (insertedProduct != null) {
          final jsonData = {
            "localId": insertedProduct.localId,
            "customerId": insertedProduct.customerId,
            "dataType": insertedProduct.dataType,
            "jsonBody": insertedProduct.jsonBody,
          };

          debugPrint("Inserted Product JSON: \$jsonData");

          return jsonData;
        }
      } else {
        debugPrint("Product insert returned 0, no changes made.");
      }
    } catch (e, _) {
      debugPrint("Error saving product: \$e");
      debugPrint("StackTrace: \$stackTrace");
    }

    return null;
  }

  Future<List<OfflineQuickOrderProduct>> getAllProducts() {
    return select(offlineQuickOrderProducts).get();
  }

  Future<List<OfflineQuickOrderProduct>> getProductsByCustomerId(String customerId) {
    return (select(offlineQuickOrderProducts)..where((tbl) => tbl.customerId.equals(customerId))).get();
  }

  Future<void> insertAlterationProduct(OfflineAlterationProductsCompanion product) async {
    try {
      final insertedId = await into(offlineAlterationProducts).insertOnConflictUpdate(product);

      if (insertedId > 0) {
        debugPrint("Alteration product saved successfully. Local ID: \$insertedId");

        final inserted =
            await (select(offlineAlterationProducts)..where((tbl) => tbl.localId.equals(insertedId))).getSingle();

        debugPrint("Saved JSON Body: \${inserted.jsonBody}" + inserted.jsonBody.toString());
      } else {
        debugPrint("Alteration insert returned 0, no changes made.");
      }
    } catch (e, _) {
      debugPrint("Error saving alteration product: \$e" + e.toString());
      debugPrint("StackTrace: \$stackTrace");
    }
  }

  Future<void> syncAllUnsyncedCustomers(BuildContext context) async {
    final unsyncedCustomers = await (select(offlineQuickOrderCustomers)..where((c) => c.isSynced.equals(false))).get();

    if (unsyncedCustomers.isEmpty) {
      debugPrint("✅ All customers are already synced.");
      return;
    }

    final total = unsyncedCustomers.length;
    int processedCount = 0;
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

    const androidChannel = AndroidNotificationDetails(
      'sync_channel_id',
      'Customer Sync',
      channelDescription: 'Shows syncing progress of offline customers',
      importance: Importance.high,
      priority: Priority.high,
      showProgress: true,
      maxProgress: 100,
      onlyAlertOnce: true,
      ongoing: true,
    );

    const platformChannelSpecifics = NotificationDetails(android: androidChannel);

    await flutterLocalNotificationsPlugin.show(
      0,
      'Syncing Customers',
      'Starting processing...',
      platformChannelSpecifics,
    );

    for (final customer in unsyncedCustomers) {
      final customerId = customer.id;

      debugPrint("Customer id = " + customerId);

      if (customerId.trim().isEmpty) {
        debugPrint("Skipping customer with invalid ID: ${customer.customerName}");
        continue;
      }
      final products = await (select(offlineQuickOrderProducts)..where((p) => p.customerId.equals(customerId))).get();
      final alterations =
          await (select(offlineAlterationProducts)..where((a) => a.customerId.equals(customerId))).get();
      final measurements =
          await (select(offlineProductMeasurements)..where((m) => m.customerId.equals(customerId))).get();
      final instructions =
          await (select(offlineSpecialInstructions)..where((s) => s.customerId.equals(customerId))).get();
      final readyMades = await (select(readyMadeProducts)..where((r) => r.customerId.equals(customerId))).get();
      final accessories = await (select(readyMadeAccessories)..where((a) => a.customerId.equals(customerId))).get();

      final payload = {
        "customerId": customerId,
        "customer": {
          "name": customer.customerName,
          "phone": customer.phoneNumber,
        },
        "products": products.map((p) => p.toJson()).toList(),
        "alterations": alterations.map((a) => a.toJson()).toList(),
        "measurements": measurements.map((m) => m.toJson()).toList(),
        "instructions": instructions.map((i) => i.toJson()).toList(),
        "readyMades": readyMades.map((r) => r.toJson()).toList(),
        "accessories": accessories.map((a) => a.toJson()).toList(),
      };

      debugPrint("📦 Prepared payload for customer ${customer.customerName} ($customerId):");
      debugPrint(jsonEncode(payload));
      debugPrint("---------------------------------------------------------");
      final token = context.read<GlobalDataCubit>().token ?? '';

      debugPrint("Token IS===== " + token);

      try {
        final success = await markOrderStatusSimpleHttp(
          customerId: customerId,
          status: true,
          token: token,
        );

        if (success) {
          debugPrint("✅ Successfully synced customer $customerId. Deleting local data...");
          await deleteAllOfflineDataByCustomerId(customerId);

          // BlocProvider.of<QuickOrderBloc>(context).add(
          //   QuickOrderStatusMarkEvent(
          //     customerId: customerId,
          //     status: true,
          //     context: context,
          //   ),
          // );

          processedCount++;
        } else {
          debugPrint("❌ Sync failed for customer $customerId");
        }
      } catch (e) {
        debugPrint("❌ Exception syncing customer $customerId: $e");
      }

      final progressPercent = ((processedCount / total) * 100).toInt();
      await flutterLocalNotificationsPlugin.show(
        0,
        'Syncing Draft Customers',
        'Processed $processedCount of $total customers',
        NotificationDetails(
          android: AndroidNotificationDetails(
            'sync_channel_id',
            'Customer Sync',
            channelDescription: 'Shows syncing progress of offline customers',
            importance: Importance.high,
            priority: Priority.high,
            showProgress: true,
            maxProgress: 100,
            progress: progressPercent,
            onlyAlertOnce: true,
            ongoing: true,
          ),
        ),
      );

      await Future.delayed(const Duration(milliseconds: 500)); // slight delay
    }

    await flutterLocalNotificationsPlugin.show(
      0,
      'Syncing Complete',
      'Syncing $processedCount of $total customers',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'sync_channel_id',
          'Customer Sync',
          channelDescription: 'Shows syncing progress of offline customers',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );
  }

  Future<bool> markOrderStatusSimpleHttp({
    required String customerId,
    required bool status,
    required String token,
  }) async {
    final url = Uri.parse("https://stagingb2b.lovoj.com/api/v1/quick/customer/quickorderstatus");

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          "customerId": customerId,
          "markedStatus": status,
        }),
      );

      debugPrint("Status Code: ${response.statusCode}");
      debugPrint("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final res = QuickOrderMarkStatus.fromJson(data);

        if (res.quickorderStatus?.orderNumber != null) {
          QuickOrderFormState().order.value.isMarked = true;
          QuickOrderFormState().order.notifyListeners();
          QuickOrderFormState().clearALl();
          QuickOrderFormState().order.notifyListeners();
          return true;
        }
      }

      return false;
    } catch (e) {
      debugPrint("HTTP Error: $e");
      return false;
    }
  }

  Future<void> deleteAllOfflineDataByCustomerId(String customerId) async {
    await batch((batch) {
      batch.deleteWhere(offlineQuickOrderCustomers, (tbl) => tbl.id.equals(customerId));
      batch.deleteWhere(offlineQuickOrderProducts, (tbl) => tbl.customerId.equals(customerId));
      batch.deleteWhere(offlineAlterationProducts, (tbl) => tbl.customerId.equals(customerId));
      batch.deleteWhere(offlineProductMeasurements, (tbl) => tbl.customerId.equals(customerId));
      batch.deleteWhere(offlineSpecialInstructions, (tbl) => tbl.customerId.equals(customerId));
      batch.deleteWhere(readyMadeProducts, (tbl) => tbl.customerId.equals(customerId));
      batch.deleteWhere(readyMadeAccessories, (tbl) => tbl.customerId.equals(customerId));
    });
  }

  Future<List<OfflineAlterationProduct>> getAllAlterationProducts() {
    return select(offlineAlterationProducts).get();
  }

  Future<OfflineQuickOrderCustomer?> getOfflineCustomerById(String customerId) {
    return (select(offlineQuickOrderCustomers)..where((tbl) => tbl.id.equals(customerId))).getSingleOrNull();
  }

  Future<List<OfflineAlterationProduct>> getAlterationProductsByCustomerId(String customerId) {
    return (select(offlineAlterationProducts)..where((tbl) => tbl.customerId.equals(customerId))).get();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'offline_sync_data.sqlite'));
    return NativeDatabase(file);
  });
}
