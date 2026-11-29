# مثال 716294 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter vend, map twice, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716294-words-vend-twice-chars.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w + w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("river banana brown"), 12, "حالة 2")
تأكد_يساوي(ف("radar river river data"), 8, "حالة 3")
تأكد_يساوي(ف("winter noon level dog ocean stone"), 10, "حالة 4")
تأكد_يساوي(ف("window banana forest window light forest radar winter planet"), 12, "حالة 5")
