# مثال 717428 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717428-words-nothe-last-distinct.apl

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
تأكد_يساوي(ف("bridge"), 1, "حالة 2")
تأكد_يساوي(ف("moon river banana bridge"), 4, "حالة 3")
تأكد_يساوي(ف("pencil quick market loop yellow yellow purple"), 6, "حالة 4")
تأكد_يساوي(ف("over garden moon noon garden moon"), 2, "حالة 5")
