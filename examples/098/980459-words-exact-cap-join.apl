# مثال 980459 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980459-words-exact-cap-join.apl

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
    لو طول(w) == 5:
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon item jumps"), "Jumps", "حالة 2")
تأكد_يساوي(ف("apple radar yellow tree"), "Apple Radar", "حالة 3")
تأكد_يساوي(ف("code dog code jumps eye loop ocean radar"), "Jumps Ocean Radar", "حالة 4")
تأكد_يساوي(ف("market banana ocean purple radar brown window"), "Ocean Radar Brown", "حالة 5")
