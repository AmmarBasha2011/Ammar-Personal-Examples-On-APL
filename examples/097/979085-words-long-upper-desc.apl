# مثال 979085 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979085-words-long-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop dog loop"), ["LOOP", "LOOP"], "حالة 2")
تأكد_يساوي(ف("quick quick yellow star"), ["YELLOW", "STAR", "QUICK", "QUICK"], "حالة 3")
تأكد_يساوي(ف("summer fox tent light apple moon window"), ["WINDOW", "TENT", "SUMMER", "MOON", "LIGHT", "APPLE"], "حالة 4")
تأكد_يساوي(ف("garden fox level purple star banana lazy radar data"), ["STAR", "RADAR", "PURPLE", "LEVEL", "LAZY", "GARDEN", "DATA", "BANANA"], "حالة 5")
