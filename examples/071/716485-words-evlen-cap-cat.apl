# مثال 716485 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716485-words-evlen-cap-cat.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data kayak"), "Data", "حالة 2")
تأكد_يساوي(ف("planet tree eye planet"), "PlanetTreePlanet", "حالة 3")
تأكد_يساوي(ف("silver the light star yellow dog"), "SilverStarYellow", "حالة 4")
تأكد_يساوي(ف("purple over window market moon summer tree code"), "PurpleOverWindowMarketMoonSummerTreeCode", "حالة 5")
