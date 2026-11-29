# مثال 191728 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter late, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191728-words-late-last-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye planet eye"), "t", "حالة 2")
تأكد_يساوي(ف("tent stone tree quick planet fox"), "t", "حالة 3")
تأكد_يساوي(ف("brown purple market ocean summer over data radar"), "e", "حالة 4")
تأكد_يساوي(ف("radar the night fox eye noon moon silver quick"), "r", "حالة 5")
