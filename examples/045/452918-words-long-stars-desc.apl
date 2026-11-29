# مثال 452918 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452918-words-long-stars-desc.apl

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
    لو طول(w) > 4:
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone fox"), ["*stone*"], "حالة 2")
تأكد_يساوي(ف("purple light forest moon stone jumps"), ["*stone*", "*purple*", "*light*", "*jumps*", "*forest*"], "حالة 3")
تأكد_يساوي(ف("item brown kayak eye yellow yellow night rocket"), ["*yellow*", "*yellow*", "*rocket*", "*night*", "*kayak*", "*brown*"], "حالة 4")
تأكد_يساوي(ف("tree list the fox orange winter the window"), ["*winter*", "*window*", "*orange*"], "حالة 5")
