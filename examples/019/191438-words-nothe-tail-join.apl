# مثال 191438 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191438-words-nothe-tail-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river light tree"), "iver ight ree", "حالة 2")
تأكد_يساوي(ف("eye the light banana eye"), "ye ight anana ye", "حالة 3")
تأكد_يساوي(ف("level orange kayak rocket orange silver moon"), "evel range ayak ocket range ilver oon", "حالة 4")
تأكد_يساوي(ف("noon the apple item quick market rocket"), "oon pple tem uick arket ocket", "حالة 5")
