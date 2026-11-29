# مثال 191516 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191516-words-nothe-stars-first.apl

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
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light data winter"), "*light*", "حالة 2")
تأكد_يساوي(ف("bridge garden star ocean"), "*bridge*", "حالة 3")
تأكد_يساوي(ف("lazy level winter list pencil"), "*lazy*", "حالة 4")
تأكد_يساوي(ف("planet kayak lazy dog apple rocket"), "*planet*", "حالة 5")
