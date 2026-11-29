# مثال 979152 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979152-words-long-twice-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil winter ocean"), ["pencilpencil", "winterwinter"], "حالة 2")
تأكد_يساوي(ف("banana summer loop silver banana eye"), ["bananabanana", "bananabanana", "silversilver", "summersummer"], "حالة 3")
تأكد_يساوي(ف("noon cloud tree eye ocean kayak market data"), ["marketmarket"], "حالة 4")
تأكد_يساوي(ف("ocean dog dog cloud star winter"), ["winterwinter"], "حالة 5")
