# مثال 980042 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980042-words-early-tag-desc.apl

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
    لو w[0] < "m":
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level"), ["l5"], "حالة 2")
تأكد_يساوي(ف("kayak light item window orange"), ["l5", "k5", "i4"], "حالة 3")
تأكد_يساوي(ف("radar fox loop winter ocean silver purple loop"), ["l4", "l4", "f3"], "حالة 4")
تأكد_يساوي(ف("kayak silver over market dog summer winter moon"), ["k5", "d3"], "حالة 5")
