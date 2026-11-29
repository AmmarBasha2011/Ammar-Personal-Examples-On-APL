# مثال 190015 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190015-words-short-twice-cat.apl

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
    لو طول(w) < 4:
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter brown"), "", "حالة 2")
تأكد_يساوي(ف("tent light night planet"), "", "حالة 3")
تأكد_يساوي(ف("banana apple level eye night apple dog"), "eyeeyedogdog", "حالة 4")
تأكد_يساوي(ف("planet rocket cloud code dog item market noon"), "dogdog", "حالة 5")
