# مثال 717464 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717464-words-nothe-tail-cat.apl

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
تأكد_يساوي(ف("pencil"), "encil", "حالة 2")
تأكد_يساوي(ف("planet data kayak silver noon dog"), "lanetataayakilveroonog", "حالة 3")
تأكد_يساوي(ف("tree radar bridge purple loop kayak river"), "reeadarridgeurpleoopayakiver", "حالة 4")
تأكد_يساوي(ف("code garden apple apple night rocket winter"), "odeardenppleppleightocketinter", "حالة 5")
