# مثال 452860 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452860-words-long-twice-cat.apl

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
    لو طول(w) > 5:
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "", "حالة 2")
تأكد_يساوي(ف("lazy lazy ocean the light"), "", "حالة 3")
تأكد_يساوي(ف("eye forest radar brown list the kayak bridge"), "forestforestbridgebridge", "حالة 4")
تأكد_يساوي(ف("list noon loop apple rocket silver moon"), "rocketrocketsilversilver", "حالة 5")
