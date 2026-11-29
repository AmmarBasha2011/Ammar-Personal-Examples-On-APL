# مثال 191364 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191364-words-nothe-rev-distinct.apl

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
      r.أضف(w[::-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone brown"), 2, "حالة 2")
تأكد_يساوي(ف("quick rocket tent summer pencil"), 5, "حالة 3")
تأكد_يساوي(ف("summer stone radar quick over fox"), 6, "حالة 4")
تأكد_يساوي(ف("ocean level cloud radar dog tree tent list jumps"), 9, "حالة 5")
