# مثال 716941 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasa, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716941-words-hasa-tail-join.apl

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
    لو "a" في w:
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window"), "", "حالة 2")
تأكد_يساوي(ف("market over jumps kayak list dog"), "arket ayak", "حالة 3")
تأكد_يساوي(ف("light cloud stone garden night light night"), "arden", "حالة 4")
تأكد_يساوي(ف("fox tree lazy purple orange bridge"), "azy range", "حالة 5")
