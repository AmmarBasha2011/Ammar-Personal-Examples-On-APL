# مثال 717225 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717225-words-exact-cap-join.apl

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
    لو طول(w) == 4:
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket"), "", "حالة 2")
تأكد_يساوي(ف("quick over star list loop"), "Over Star List Loop", "حالة 3")
تأكد_يساوي(ف("moon data river cloud market pencil stone"), "Moon Data", "حالة 4")
تأكد_يساوي(ف("summer purple forest noon eye pencil quick"), "Noon", "حالة 5")
