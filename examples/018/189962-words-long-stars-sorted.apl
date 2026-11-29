# مثال 189962 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189962-words-long-stars-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden cloud pencil"), ["*cloud*", "*garden*", "*pencil*"], "حالة 2")
تأكد_يساوي(ف("list over tent window list"), ["*window*"], "حالة 3")
تأكد_يساوي(ف("lazy night jumps planet garden ocean garden"), ["*garden*", "*garden*", "*jumps*", "*night*", "*ocean*", "*planet*"], "حالة 4")
تأكد_يساوي(ف("light moon orange cloud noon cloud river bridge level"), ["*bridge*", "*cloud*", "*cloud*", "*level*", "*light*", "*orange*", "*river*"], "حالة 5")
