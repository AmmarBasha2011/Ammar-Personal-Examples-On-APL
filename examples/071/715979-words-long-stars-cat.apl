# مثال 715979 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715979-words-long-stars-cat.apl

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
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest"), "*forest*", "حالة 2")
تأكد_يساوي(ف("eye pencil data apple lazy stone"), "*pencil*", "حالة 3")
تأكد_يساوي(ف("dog banana list banana moon banana list"), "*banana**banana**banana*", "حالة 4")
تأكد_يساوي(ف("night bridge tree silver garden fox night apple"), "*bridge**silver**garden*", "حالة 5")
