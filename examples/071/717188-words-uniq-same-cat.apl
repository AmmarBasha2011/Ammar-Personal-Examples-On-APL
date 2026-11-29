# مثال 717188 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717188-words-uniq-same-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the forest"), "theforest", "حالة 2")
تأكد_يساوي(ف("rocket brown bridge ocean lazy banana"), "rocketbrownbridgeoceanlazy", "حالة 3")
تأكد_يساوي(ف("orange data banana level market cloud"), "orangemarketcloud", "حالة 4")
تأكد_يساوي(ف("bridge quick level tree night market over brown dog"), "bridgequicknightmarketoverbrowndog", "حالة 5")
