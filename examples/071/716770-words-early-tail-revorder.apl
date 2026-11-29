# مثال 716770 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716770-words-early-tail-revorder.apl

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
    لو w[0] < "m":
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge"), ["ridge"], "حالة 2")
تأكد_يساوي(ف("purple brown planet quick"), ["rown"], "حالة 3")
تأكد_يساوي(ف("code forest star brown data fox yellow brown"), ["rown", "ox", "ata", "rown", "orest", "ode"], "حالة 4")
تأكد_يساوي(ف("pencil orange tree garden level tree lazy"), ["azy", "evel", "arden"], "حالة 5")
