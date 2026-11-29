# مثال 979217 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979217-words-long-stars-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket eye fox"), ["*rocket*"], "حالة 2")
تأكد_يساوي(ف("stone brown ocean night jumps purple"), ["*stone*", "*purple*", "*ocean*", "*night*", "*jumps*", "*brown*"], "حالة 3")
تأكد_يساوي(ف("forest stone light bridge star item dog market"), ["*stone*", "*star*", "*market*", "*light*", "*item*", "*forest*", "*bridge*"], "حالة 4")
تأكد_يساوي(ف("item ocean eye the item data cloud"), ["*ocean*", "*item*", "*item*", "*data*", "*cloud*"], "حالة 5")
