# مثال 715897 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715897-words-long-last-join.apl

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
تأكد_يساوي(ف("winter cloud"), "r d", "حالة 2")
تأكد_يساوي(ف("silver moon rocket the star data"), "r n t r a", "حالة 3")
تأكد_يساوي(ف("purple night purple ocean banana"), "e t e n a", "حالة 4")
تأكد_يساوي(ف("summer fox winter brown level summer tent loop"), "r r n l r t p", "حالة 5")
