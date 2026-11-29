# مثال 454151 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454151-words-uniq-same-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river"), [], "حالة 2")
تأكد_يساوي(ف("fox pencil cloud river"), ["cloud", "pencil", "fox"], "حالة 3")
تأكد_يساوي(ف("loop fox item tree river forest summer brown"), ["brown", "forest", "item", "fox"], "حالة 4")
تأكد_يساوي(ف("stone loop light radar list stone forest quick data"), ["quick", "forest", "stone", "list", "light", "stone"], "حالة 5")
