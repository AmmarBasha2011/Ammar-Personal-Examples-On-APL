# مثال 716856 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasa, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716856-words-hasa-cap-join.apl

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
    لو "a" في w:
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana"), "Banana", "حالة 2")
تأكد_يساوي(ف("orange market level cloud"), "Orange Market", "حالة 3")
تأكد_يساوي(ف("market eye kayak star winter"), "Market Kayak Star", "حالة 4")
تأكد_يساوي(ف("data banana orange window noon bridge ocean"), "Data Banana Orange Ocean", "حالة 5")
