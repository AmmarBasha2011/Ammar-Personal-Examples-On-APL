# مثال 715923 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715923-words-long-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown garden"), ["gardengarden", "brownbrown"], "حالة 2")
تأكد_يساوي(ف("river lazy star rocket bridge"), ["bridgebridge", "rocketrocket", "starstar", "lazylazy", "riverriver"], "حالة 3")
تأكد_يساوي(ف("forest purple tent eye forest market loop"), ["looploop", "marketmarket", "forestforest", "tenttent", "purplepurple", "forestforest"], "حالة 4")
تأكد_يساوي(ف("star bridge river stone rocket radar light"), ["lightlight", "radarradar", "rocketrocket", "stonestone", "riverriver", "bridgebridge", "starstar"], "حالة 5")
