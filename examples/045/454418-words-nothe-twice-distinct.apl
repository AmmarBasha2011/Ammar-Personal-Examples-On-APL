# مثال 454418 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454418-words-nothe-twice-distinct.apl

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
      r.أضف(w + w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tree night"), 2, "حالة 2")
تأكد_يساوي(ف("star bridge light dog over"), 5, "حالة 3")
تأكد_يساوي(ف("noon quick orange night moon jumps market forest"), 8, "حالة 4")
تأكد_يساوي(ف("purple river winter the jumps dog star"), 6, "حالة 5")
