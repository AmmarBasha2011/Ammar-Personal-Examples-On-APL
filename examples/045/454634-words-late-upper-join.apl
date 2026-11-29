# مثال 454634 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454634-words-late-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown window lazy"), "WINDOW", "حالة 2")
تأكد_يساوي(ف("orange eye river purple noon"), "ORANGE RIVER PURPLE NOON", "حالة 3")
تأكد_يساوي(ف("loop kayak noon window data"), "NOON WINDOW", "حالة 4")
تأكد_يساوي(ف("purple window purple item night moon night banana list"), "PURPLE WINDOW PURPLE NIGHT MOON NIGHT", "حالة 5")
