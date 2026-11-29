# مثال 454388 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454388-words-nothe-last-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window over winter"), "wrr", "حالة 2")
تأكد_يساوي(ف("moon window jumps summer winter"), "nwsrr", "حالة 3")
تأكد_يساوي(ف("river jumps radar cloud noon"), "rsrdn", "حالة 4")
تأكد_يساوي(ف("brown loop quick tent planet the jumps list loop"), "npkttstp", "حالة 5")
