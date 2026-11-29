# مثال 981083 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981083-words-late-stars-join.apl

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
تأكد_يساوي(ف("loop cloud apple"), "", "حالة 2")
تأكد_يساوي(ف("garden garden level star winter data"), "*star* *winter*", "حالة 3")
تأكد_يساوي(ف("apple eye moon orange level planet"), "*moon* *orange* *planet*", "حالة 4")
تأكد_يساوي(ف("purple garden purple rocket planet banana fox yellow"), "*purple* *purple* *rocket* *planet* *yellow*", "حالة 5")
