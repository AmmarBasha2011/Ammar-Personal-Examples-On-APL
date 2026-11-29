# مثال 980702 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980702-words-nothe-tail-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean stone"), "cean", "حالة 2")
تأكد_يساوي(ف("data river kayak rocket rocket"), "ata", "حالة 3")
تأكد_يساوي(ف("data the night list moon pencil silver river"), "ata", "حالة 4")
تأكد_يساوي(ف("market lazy tree quick moon star banana"), "arket", "حالة 5")
