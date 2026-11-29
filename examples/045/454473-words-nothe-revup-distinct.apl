# مثال 454473 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454473-words-nothe-revup-distinct.apl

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
تأكد_يساوي(ف("fox silver yellow"), 3, "حالة 2")
تأكد_يساوي(ف("tent light bridge light"), 3, "حالة 3")
تأكد_يساوي(ف("brown kayak moon item star over fox"), 7, "حالة 4")
تأكد_يساوي(ف("silver over brown winter kayak radar"), 6, "حالة 5")
