# مثال 191485 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191485-words-nothe-revup-distinct.apl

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
      r.أضف(w[::-1].علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("rocket garden rocket"), 2, "حالة 2")
تأكد_يساوي(ف("banana light light tree"), 3, "حالة 3")
تأكد_يساوي(ف("tent loop code summer radar ocean forest level"), 8, "حالة 4")
تأكد_يساوي(ف("eye kayak ocean data river over"), 6, "حالة 5")
