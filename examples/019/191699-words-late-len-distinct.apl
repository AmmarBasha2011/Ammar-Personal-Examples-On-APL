# مثال 191699 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق طول الكلمة كنص، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter late, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191699-words-late-len-distinct.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud"), 0, "حالة 2")
تأكد_يساوي(ف("silver over river ocean star garden"), 3, "حالة 3")
تأكد_يساوي(ف("brown fox market lazy loop code silver night"), 2, "حالة 4")
تأكد_يساوي(ف("ocean eye bridge banana the window bridge lazy banana"), 3, "حالة 5")
