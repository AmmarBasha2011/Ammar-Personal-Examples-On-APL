# مثال 454807 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454807-words-late-stars-join.apl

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
    لو w[0] >= "m":
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item forest dog"), "", "حالة 2")
تأكد_يساوي(ف("loop data rocket market tent lazy"), "*rocket* *market* *tent*", "حالة 3")
تأكد_يساوي(ف("stone eye forest yellow winter"), "*stone* *yellow* *winter*", "حالة 4")
تأكد_يساوي(ف("rocket bridge lazy item rocket window tent apple"), "*rocket* *rocket* *window* *tent*", "حالة 5")
