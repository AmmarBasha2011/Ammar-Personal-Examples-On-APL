# مثال 191666 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191666-words-late-cap-join.apl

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
    لو w[0] >= "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light cloud quick"), "Quick", "حالة 2")
تأكد_يساوي(ف("level item list kayak night"), "Night", "حالة 3")
تأكد_يساوي(ف("orange silver tent radar garden jumps noon purple"), "Orange Silver Tent Radar Noon Purple", "حالة 4")
تأكد_يساوي(ف("market eye data bridge fox summer item the market"), "Market Summer The Market", "حالة 5")
