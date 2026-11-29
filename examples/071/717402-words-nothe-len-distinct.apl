# مثال 717402 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717402-words-nothe-len-distinct.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy cloud"), 2, "حالة 2")
تأكد_يساوي(ف("yellow jumps level loop dog"), 4, "حالة 3")
تأكد_يساوي(ف("dog purple fox code planet ocean"), 4, "حالة 4")
تأكد_يساوي(ف("the jumps silver banana river orange dog the"), 3, "حالة 5")
