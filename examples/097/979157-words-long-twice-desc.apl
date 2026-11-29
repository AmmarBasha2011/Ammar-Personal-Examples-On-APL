# مثال 979157 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979157-words-long-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone code rocket"), ["rocketrocket"], "حالة 2")
تأكد_يساوي(ف("radar apple star garden bridge"), ["gardengarden", "bridgebridge"], "حالة 3")
تأكد_يساوي(ف("silver light noon fox banana silver"), ["silversilver", "silversilver", "bananabanana"], "حالة 4")
تأكد_يساوي(ف("night the tent pencil pencil pencil pencil"), ["pencilpencil", "pencilpencil", "pencilpencil", "pencilpencil"], "حالة 5")
