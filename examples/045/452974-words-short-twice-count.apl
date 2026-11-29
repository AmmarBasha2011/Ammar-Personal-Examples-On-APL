# مثال 452974 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter short, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452974-words-short-twice-count.apl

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
    لو طول(w) < 6:
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("moon yellow lazy"), 2, "حالة 2")
تأكد_يساوي(ف("planet bridge rocket lazy summer loop"), 2, "حالة 3")
تأكد_يساوي(ف("tree lazy summer fox planet dog fox orange"), 5, "حالة 4")
تأكد_يساوي(ف("the ocean the bridge yellow quick level moon night"), 7, "حالة 5")
