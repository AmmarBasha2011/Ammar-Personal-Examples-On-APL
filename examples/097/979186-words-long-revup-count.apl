# مثال 979186 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق العكس بحروف كبيرة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter long, map revup, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979186-words-long-revup-count.apl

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
      r.أضف(w[::-1].علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("yellow code"), 2, "حالة 2")
تأكد_يساوي(ف("jumps river lazy river level kayak"), 6, "حالة 3")
تأكد_يساوي(ف("bridge night river night banana yellow fox window"), 7, "حالة 4")
تأكد_يساوي(ف("light market night ocean planet cloud planet eye"), 7, "حالة 5")
