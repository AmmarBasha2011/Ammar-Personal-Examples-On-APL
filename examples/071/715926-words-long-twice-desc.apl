# مثال 715926 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715926-words-long-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown the"), ["brownbrown"], "حالة 2")
تأكد_يساوي(ف("lazy radar window code the ocean"), ["windowwindow", "radarradar", "oceanocean", "lazylazy", "codecode"], "حالة 3")
تأكد_يساوي(ف("winter noon silver ocean river pencil"), ["winterwinter", "silversilver", "riverriver", "pencilpencil", "oceanocean", "noonnoon"], "حالة 4")
تأكد_يساوي(ف("summer dog night fox star kayak kayak night"), ["summersummer", "starstar", "nightnight", "nightnight", "kayakkayak", "kayakkayak"], "حالة 5")
