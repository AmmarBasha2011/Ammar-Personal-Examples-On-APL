# مثال 715980 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بين نجمتين، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter long, map stars, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715980-words-long-stars-longest.apl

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
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light river"), "*light*", "حالة 2")
تأكد_يساوي(ف("cloud loop summer tent summer purple"), "*summer*", "حالة 3")
تأكد_يساوي(ف("over orange over dog list winter stone tree"), "*orange*", "حالة 4")
تأكد_يساوي(ف("jumps apple stone tent ocean jumps over rocket yellow"), "*rocket*", "حالة 5")
