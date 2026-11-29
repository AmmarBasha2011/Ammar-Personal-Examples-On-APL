# مثال 191660 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191660-words-late-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow winter lazy"), ["WINTER", "YELLOW"], "حالة 2")
تأكد_يساوي(ف("loop star moon winter"), ["WINTER", "MOON", "STAR"], "حالة 3")
تأكد_يساوي(ف("jumps winter noon noon garden summer over rocket"), ["ROCKET", "OVER", "SUMMER", "NOON", "NOON", "WINTER"], "حالة 4")
تأكد_يساوي(ف("star bridge purple moon orange list yellow"), ["YELLOW", "ORANGE", "MOON", "PURPLE", "STAR"], "حالة 5")
