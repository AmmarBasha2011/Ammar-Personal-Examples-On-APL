# مثال 191026 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191026-words-uniq-cap-cat.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest list garden"), "ForestListGarden", "حالة 2")
تأكد_يساوي(ف("dog star list the moon radar"), "DogStarListThe", "حالة 3")
تأكد_يساوي(ف("garden data tent planet ocean moon"), "GardenPlanetOcean", "حالة 4")
تأكد_يساوي(ف("tent orange banana loop list level kayak rocket"), "OrangeListRocket", "حالة 5")
