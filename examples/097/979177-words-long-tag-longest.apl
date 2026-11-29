# مثال 979177 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق أول حرف مع الطول، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter long, map tag, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979177-words-long-tag-longest.apl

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
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver"), "s6", "حالة 2")
تأكد_يساوي(ف("banana rocket eye silver summer apple"), "b6", "حالة 3")
تأكد_يساوي(ف("purple bridge item code bridge light light market"), "p6", "حالة 4")
تأكد_يساوي(ف("winter planet tent moon silver summer cloud forest"), "w6", "حالة 5")
