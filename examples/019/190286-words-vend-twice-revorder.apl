# مثال 190286 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vend, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190286-words-vend-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud light"), [], "حالة 2")
تأكد_يساوي(ف("apple level silver code"), ["codecode", "appleapple"], "حالة 3")
تأكد_يساوي(ف("code quick lazy star list brown night tent"), ["codecode"], "حالة 4")
تأكد_يساوي(ف("cloud river silver winter cloud list radar"), [], "حالة 5")
