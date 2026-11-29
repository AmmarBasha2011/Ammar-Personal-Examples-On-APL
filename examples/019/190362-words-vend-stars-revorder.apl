# مثال 190362 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vend, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190362-words-vend-stars-revorder.apl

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
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop banana"), ["*banana*"], "حالة 2")
تأكد_يساوي(ف("tree level data item"), ["*data*", "*tree*"], "حالة 3")
تأكد_يساوي(ف("ocean cloud lazy over data stone"), ["*stone*", "*data*"], "حالة 4")
تأكد_يساوي(ف("orange apple purple loop radar moon"), ["*purple*", "*apple*", "*orange*"], "حالة 5")
