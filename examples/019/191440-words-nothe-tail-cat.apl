# مثال 191440 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191440-words-nothe-tail-cat.apl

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
      r.أضف(w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket"), "ocket", "حالة 2")
تأكد_يساوي(ف("light the rocket tree forest winter"), "ightocketreeorestinter", "حالة 3")
تأكد_يساوي(ف("over list loop cloud quick"), "veristooplouduick", "حالة 4")
تأكد_يساوي(ف("garden data tree apple apple ocean code tent orange"), "ardenatareeppleppleceanodeentrange", "حالة 5")
