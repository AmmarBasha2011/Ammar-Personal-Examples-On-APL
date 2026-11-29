# مثال 190350 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vend, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190350-words-vend-same-revorder.apl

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
تأكد_يساوي(ف("winter banana item"), ["banana"], "حالة 2")
تأكد_يساوي(ف("apple eye the orange market kayak"), ["orange", "the", "eye", "apple"], "حالة 3")
تأكد_يساوي(ف("noon star noon planet level market over"), [], "حالة 4")
تأكد_يساوي(ف("summer code night river noon item tree data"), ["data", "tree", "code"], "حالة 5")
