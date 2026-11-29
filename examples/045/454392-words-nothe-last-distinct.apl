# مثال 454392 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454392-words-nothe-last-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("banana list radar"), 3, "حالة 2")
تأكد_يساوي(ف("garden purple brown moon"), 2, "حالة 3")
تأكد_يساوي(ف("moon orange banana eye loop night stone brown"), 5, "حالة 4")
تأكد_يساوي(ف("summer jumps quick bridge level star orange"), 5, "حالة 5")
