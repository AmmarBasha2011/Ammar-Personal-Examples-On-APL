# مثال 979088 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979088-words-long-cap-cat.apl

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
تأكد_يساوي(ف("river forest data"), "RiverForestData", "حالة 2")
تأكد_يساوي(ف("winter moon pencil cloud forest item"), "WinterMoonPencilCloudForestItem", "حالة 3")
تأكد_يساوي(ف("over moon planet forest night"), "OverMoonPlanetForestNight", "حالة 4")
تأكد_يساوي(ف("winter lazy bridge market moon summer fox ocean"), "WinterLazyBridgeMarketMoonSummerOcean", "حالة 5")
