# مثال 979165 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979165-words-long-tail-desc.apl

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
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter"), ["inter"], "حالة 2")
تأكد_يساوي(ف("dog cloud night tent"), ["loud", "ight"], "حالة 3")
تأكد_يساوي(ف("star eye radar yellow summer night"), ["ummer", "ight", "ellow", "adar"], "حالة 4")
تأكد_يساوي(ف("item cloud winter lazy forest winter cloud"), ["orest", "loud", "loud", "inter", "inter"], "حالة 5")
