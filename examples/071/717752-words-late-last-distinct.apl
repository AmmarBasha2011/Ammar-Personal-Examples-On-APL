# مثال 717752 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter late, map last, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717752-words-late-last-distinct.apl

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
      r.أضف(w[-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden"), 0, "حالة 2")
تأكد_يساوي(ف("tree lazy pencil planet banana winter"), 4, "حالة 3")
تأكد_يساوي(ف("window tent banana moon data eye"), 3, "حالة 4")
تأكد_يساوي(ف("planet planet over loop jumps jumps star banana yellow"), 3, "حالة 5")
