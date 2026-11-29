# مثال 716469 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716469-words-evlen-upper-join.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star dog river"), "STAR", "حالة 2")
تأكد_يساوي(ف("apple data forest lazy lazy apple"), "DATA FOREST LAZY LAZY", "حالة 3")
تأكد_يساوي(ف("purple kayak data the purple planet quick item"), "PURPLE DATA PURPLE PLANET ITEM", "حالة 4")
تأكد_يساوي(ف("silver winter brown cloud kayak summer"), "SILVER WINTER SUMMER", "حالة 5")
