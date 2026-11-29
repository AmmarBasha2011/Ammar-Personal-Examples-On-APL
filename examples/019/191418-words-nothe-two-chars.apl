# مثال 191418 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191418-words-nothe-two-chars.apl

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
      r.أضف(w[:2])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud radar market"), 6, "حالة 2")
تأكد_يساوي(ف("forest fox planet ocean quick"), 10, "حالة 3")
تأكد_يساوي(ف("stone purple fox brown apple"), 10, "حالة 4")
تأكد_يساوي(ف("orange ocean window winter quick ocean winter purple star"), 18, "حالة 5")
