# مثال 190062 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190062-words-short-revup-desc.apl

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
    لو طول(w) < 4:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item pencil bridge"), [], "حالة 2")
تأكد_يساوي(ف("star forest winter brown orange moon"), [], "حالة 3")
تأكد_يساوي(ف("market bridge moon yellow kayak data the banana"), ["EHT"], "حالة 4")
تأكد_يساوي(ف("over tent rocket quick the light star eye"), ["EYE", "EHT"], "حالة 5")
