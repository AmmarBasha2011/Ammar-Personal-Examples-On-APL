# مثال 979147 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979147-words-long-twice-join.apl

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
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean window"), "oceanocean windowwindow", "حالة 2")
تأكد_يساوي(ف("market radar eye data radar"), "marketmarket radarradar radarradar", "حالة 3")
تأكد_يساوي(ف("garden jumps tent apple bridge over"), "gardengarden jumpsjumps appleapple bridgebridge", "حالة 4")
تأكد_يساوي(ف("river summer brown lazy moon orange"), "riverriver summersummer brownbrown orangeorange", "حالة 5")
