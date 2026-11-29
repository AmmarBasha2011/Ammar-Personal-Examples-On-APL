# مثال 454338 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454338-words-nothe-cap-distinct.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tent tent jumps"), 2, "حالة 2")
تأكد_يساوي(ف("moon item stone winter market"), 5, "حالة 3")
تأكد_يساوي(ف("list list radar quick market moon yellow"), 6, "حالة 4")
تأكد_يساوي(ف("fox purple code yellow light kayak purple winter"), 7, "حالة 5")
