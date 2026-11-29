# مثال 191354 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191354-words-nothe-cap-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item dog"), "Dog", "حالة 2")
تأكد_يساوي(ف("silver quick silver quick eye over"), "Over", "حالة 3")
تأكد_يساوي(ف("dog night over lazy brown winter dog garden"), "Garden", "حالة 4")
تأكد_يساوي(ف("orange cloud list star apple loop kayak rocket"), "Rocket", "حالة 5")
