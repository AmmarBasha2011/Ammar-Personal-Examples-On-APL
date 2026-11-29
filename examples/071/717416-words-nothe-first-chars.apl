# مثال 717416 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717416-words-nothe-first-chars.apl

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
    لو w != "the":
      r.أضف(w[0])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("rocket forest winter"), 3, "حالة 2")
تأكد_يساوي(ف("yellow moon bridge over bridge purple"), 6, "حالة 3")
تأكد_يساوي(ف("kayak garden dog brown quick"), 5, "حالة 4")
تأكد_يساوي(ف("noon item silver stone ocean apple"), 6, "حالة 5")
