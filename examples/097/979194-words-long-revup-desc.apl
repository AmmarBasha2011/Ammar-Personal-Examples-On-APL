# مثال 979194 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979194-words-long-revup-desc.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon moon summer"), ["REMMUS"], "حالة 2")
تأكد_يساوي(ف("over tree cloud planet pencil"), ["TENALP", "LICNEP"], "حالة 3")
تأكد_يساوي(ف("brown apple kayak summer window brown rocket ocean"), ["WODNIW", "TEKCOR", "REMMUS"], "حالة 4")
تأكد_يساوي(ف("jumps data over stone silver forest level the"), ["TSEROF", "REVLIS"], "حالة 5")
