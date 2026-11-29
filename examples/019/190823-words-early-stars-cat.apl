# مثال 190823 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190823-words-early-stars-cat.apl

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
    لو w[0] < "m":
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud quick"), "*cloud*", "حالة 2")
تأكد_يساوي(ف("cloud over star ocean yellow market"), "*cloud*", "حالة 3")
تأكد_يساوي(ف("winter ocean orange star quick eye river apple"), "*eye**apple*", "حالة 4")
تأكد_يساوي(ف("eye code level lazy bridge fox level planet summer"), "*eye**code**level**lazy**bridge**fox**level*", "حالة 5")
