# مثال 981113 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981113-words-manyv-cap-cat.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow winter"), "YellowWinter", "حالة 2")
تأكد_يساوي(ف("quick the lazy river yellow planet"), "QuickRiverYellowPlanet", "حالة 3")
تأكد_يساوي(ف("eye item forest tree apple level level ocean"), "EyeItemForestTreeAppleLevelLevelOcean", "حالة 4")
تأكد_يساوي(ف("winter code dog code data night"), "WinterCodeCodeData", "حالة 5")
