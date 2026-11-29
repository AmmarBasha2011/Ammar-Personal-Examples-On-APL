# مثال 717469 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717469-words-nothe-tail-chars.apl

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
      r.أضف(w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest item quick"), 12, "حالة 2")
تأكد_يساوي(ف("winter silver ocean quick bridge data"), 26, "حالة 3")
تأكد_يساوي(ف("jumps market list stone ocean"), 20, "حالة 4")
تأكد_يساوي(ف("star radar over winter planet cloud noon yellow river"), 36, "حالة 5")
