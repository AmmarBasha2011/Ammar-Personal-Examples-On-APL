# مثال 452836 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452836-words-long-last-join.apl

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
    لو طول(w) > 3:
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog"), "", "حالة 2")
تأكد_يساوي(ف("apple summer moon tree item yellow"), "e r n e m w", "حالة 3")
تأكد_يساوي(ف("eye winter loop kayak light tent lazy"), "r p k t t y", "حالة 4")
تأكد_يساوي(ف("code purple code night eye cloud garden ocean cloud"), "e e e t d n n d", "حالة 5")
