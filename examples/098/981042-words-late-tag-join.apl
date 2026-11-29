# مثال 981042 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف مع الطول، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map tag, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981042-words-late-tag-join.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye"), "", "حالة 2")
تأكد_يساوي(ف("silver silver market winter item rocket"), "s6 s6 m6 w6 r6", "حالة 3")
تأكد_يساوي(ف("apple forest cloud river ocean silver kayak winter"), "r5 o5 s6 w6", "حالة 4")
تأكد_يساوي(ف("apple forest dog river over loop forest light"), "r5 o4", "حالة 5")
