# مثال 717368 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717368-words-nothe-cap-join.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w != "the":
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown orange yellow"), "Brown Orange Yellow", "حالة 2")
تأكد_يساوي(ف("silver eye rocket cloud forest"), "Silver Eye Rocket Cloud Forest", "حالة 3")
تأكد_يساوي(ف("garden garden over night moon yellow"), "Garden Garden Over Night Moon Yellow", "حالة 4")
تأكد_يساوي(ف("purple purple garden item code forest kayak pencil market"), "Purple Purple Garden Item Code Forest Kayak Pencil Market", "حالة 5")
