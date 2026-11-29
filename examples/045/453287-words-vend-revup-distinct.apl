# مثال 453287 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter vend, map revup, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453287-words-vend-revup-distinct.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[::-1].علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest"), 0, "حالة 2")
تأكد_يساوي(ف("tent list noon code silver rocket"), 1, "حالة 3")
تأكد_يساوي(ف("moon forest tree pencil purple over night"), 2, "حالة 4")
تأكد_يساوي(ف("kayak code cloud light planet yellow banana purple summer"), 3, "حالة 5")
