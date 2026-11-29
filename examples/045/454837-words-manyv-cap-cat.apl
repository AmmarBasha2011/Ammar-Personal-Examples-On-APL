# مثال 454837 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454837-words-manyv-cap-cat.apl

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
تأكد_يساوي(ف("level"), "Level", "حالة 2")
تأكد_يساوي(ف("data the river river brown rocket"), "DataRiverRiverRocket", "حالة 3")
تأكد_يساوي(ف("planet pencil purple cloud garden pencil pencil ocean"), "PlanetPencilPurpleCloudGardenPencilPencilOcean", "حالة 4")
تأكد_يساوي(ف("the star silver winter stone cloud light tree banana"), "SilverWinterStoneCloudTreeBanana", "حالة 5")
