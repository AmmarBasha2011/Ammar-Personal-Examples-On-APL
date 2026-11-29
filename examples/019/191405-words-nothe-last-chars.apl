# مثال 191405 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191405-words-nothe-last-chars.apl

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
    لو w != "the":
      r.أضف(w[-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("list winter cloud"), 3, "حالة 2")
تأكد_يساوي(ف("winter jumps data code quick"), 5, "حالة 3")
تأكد_يساوي(ف("bridge planet lazy quick apple jumps purple"), 7, "حالة 4")
تأكد_يساوي(ف("jumps kayak star ocean tent pencil"), 6, "حالة 5")
