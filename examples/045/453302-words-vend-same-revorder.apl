# مثال 453302 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vend, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453302-words-vend-same-revorder.apl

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
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code data ocean"), ["data", "code"], "حالة 2")
تأكد_يساوي(ف("summer bridge night light yellow"), ["bridge"], "حالة 3")
تأكد_يساوي(ف("cloud brown pencil stone pencil cloud stone forest"), ["stone", "stone"], "حالة 4")
تأكد_يساوي(ف("night dog brown the night code winter night silver"), ["code", "the"], "حالة 5")
