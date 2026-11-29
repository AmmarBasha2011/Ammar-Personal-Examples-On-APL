# مثال 452841 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق آخر حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter long, map last, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452841-words-long-last-distinct.apl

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
    لو طول(w) > 5:
      r.أضف(w[-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge level summer"), 2, "حالة 2")
تأكد_يساوي(ف("silver item night light jumps river"), 1, "حالة 3")
تأكد_يساوي(ف("cloud orange moon orange list brown apple winter"), 2, "حالة 4")
تأكد_يساوي(ف("light winter jumps banana garden jumps"), 3, "حالة 5")
