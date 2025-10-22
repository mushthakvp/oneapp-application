class InitiateRazorpayModel {
  bool? success;
  Order? order;
  String? currency;
  Options? options;

  InitiateRazorpayModel({
    this.success,
    this.order,
    this.currency,
    this.options,
  });

  factory InitiateRazorpayModel.fromJson(Map<String, dynamic> json) =>
      InitiateRazorpayModel(
        success: json["success"],
        order: json["order"] == null ? null : Order.fromJson(json["order"]),
        currency: json["currency"],
        options:
            json["options"] == null ? null : Options.fromJson(json["options"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "order": order?.toJson(),
        "currency": currency,
        "options": options?.toJson(),
      };
}

class Options {
  String? key;
  int? amount;
  String? name;
  String? description;
  String? contact;
  String? email;

  Options({
    this.key,
    this.amount,
    this.name,
    this.description,
    this.contact,
    this.email,
  });

  factory Options.fromJson(Map<String, dynamic> json) => Options(
        key: json["key"],
        amount: json["amount"],
        name: json["name"],
        description: json["description"],
        contact: json["contact"],
        email: json["email"],
      );

  Map<String, dynamic> toJson() => {
        "key": key,
        "amount": amount,
        "name": name,
        "description": description,
        "contact": contact,
        "email": email,
      };
}

class Order {
  int? amount;
  int? amountDue;
  int? amountPaid;
  int? attempts;
  int? createdAt;
  String? currency;
  String? entity;
  String? id;
  List<dynamic>? notes;
  dynamic offerId;
  String? receipt;
  String? status;

  Order({
    this.amount,
    this.amountDue,
    this.amountPaid,
    this.attempts,
    this.createdAt,
    this.currency,
    this.entity,
    this.id,
    this.notes,
    this.offerId,
    this.receipt,
    this.status,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        amount: json["amount"],
        amountDue: json["amount_due"],
        amountPaid: json["amount_paid"],
        attempts: json["attempts"],
        createdAt: json["created_at"],
        currency: json["currency"],
        entity: json["entity"],
        id: json["id"],
        notes: json["notes"] == null
            ? []
            : List<dynamic>.from(json["notes"]!.map((x) => x)),
        offerId: json["offer_id"],
        receipt: json["receipt"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "amount": amount,
        "amount_due": amountDue,
        "amount_paid": amountPaid,
        "attempts": attempts,
        "created_at": createdAt,
        "currency": currency,
        "entity": entity,
        "id": id,
        "notes": notes == null ? [] : List<dynamic>.from(notes!.map((x) => x)),
        "offer_id": offerId,
        "receipt": receipt,
        "status": status,
      };
}
