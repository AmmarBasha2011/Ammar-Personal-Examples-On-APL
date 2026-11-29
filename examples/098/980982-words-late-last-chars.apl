# مثال 980982 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter late, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980982-words-late-last-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data cloud"), 0, "حالة 2")
تأكد_يساوي(ف("night silver purple banana level fox"), 3, "حالة 3")
تأكد_يساوي(ف("star data summer rocket orange data"), 4, "حالة 4")
تأكد_يساوي(ف("over quick code market pencil moon lazy winter"), 6, "حالة 5")
