# مثال 452800 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452800-words-long-cap-cat.apl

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
    لو طول(w) > 3:
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market orange"), "MarketOrange", "حالة 2")
تأكد_يساوي(ف("stone silver moon purple noon level"), "StoneSilverMoonPurpleNoonLevel", "حالة 3")
تأكد_يساوي(ف("fox rocket star silver the planet silver"), "RocketStarSilverPlanetSilver", "حالة 4")
تأكد_يساوي(ف("kayak window pencil moon item bridge ocean"), "KayakWindowPencilMoonItemBridgeOcean", "حالة 5")
