# مثال 189968 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189968-words-long-stars-desc.apl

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
تأكد_يساوي(ف("night purple radar"), ["*radar*", "*purple*", "*night*"], "حالة 2")
تأكد_يساوي(ف("moon item night tree purple forest"), ["*purple*", "*night*", "*forest*"], "حالة 3")
تأكد_يساوي(ف("over list quick over noon"), ["*quick*"], "حالة 4")
تأكد_يساوي(ف("yellow ocean window silver moon moon level garden"), ["*yellow*", "*window*", "*silver*", "*ocean*", "*level*", "*garden*"], "حالة 5")
