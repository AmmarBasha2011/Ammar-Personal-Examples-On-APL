# مثال 191668 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter late, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191668-words-late-cap-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow fox item"), "Yellow", "حالة 2")
تأكد_يساوي(ف("yellow quick dog night bridge moon"), "YellowQuickNightMoon", "حالة 3")
تأكد_يساوي(ف("lazy radar purple loop noon level"), "RadarPurpleNoon", "حالة 4")
تأكد_يساوي(ف("silver dog list summer code planet"), "SilverSummerPlanet", "حالة 5")
