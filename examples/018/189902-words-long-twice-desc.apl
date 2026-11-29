# مثال 189902 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189902-words-long-twice-desc.apl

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
تأكد_يساوي(ف("night river"), [], "حالة 2")
تأكد_يساوي(ف("planet rocket purple summer tree window"), ["windowwindow", "summersummer", "rocketrocket", "purplepurple", "planetplanet"], "حالة 3")
تأكد_يساوي(ف("window radar bridge market forest planet kayak"), ["windowwindow", "planetplanet", "marketmarket", "forestforest", "bridgebridge"], "حالة 4")
تأكد_يساوي(ف("orange brown quick list window pencil summer"), ["windowwindow", "summersummer", "pencilpencil", "orangeorange"], "حالة 5")
