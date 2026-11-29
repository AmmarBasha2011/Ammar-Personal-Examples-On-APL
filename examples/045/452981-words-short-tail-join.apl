# مثال 452981 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452981-words-short-tail-join.apl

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
    لو طول(w) < 6:
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange window"), "", "حالة 2")
تأكد_يساوي(ف("quick apple jumps rocket"), "uick pple umps", "حالة 3")
تأكد_يساوي(ف("kayak brown river moon code night planet cloud"), "ayak rown iver oon ode ight loud", "حالة 4")
تأكد_يساوي(ف("night night item tent list summer star ocean kayak"), "ight ight tem ent ist tar cean ayak", "حالة 5")
