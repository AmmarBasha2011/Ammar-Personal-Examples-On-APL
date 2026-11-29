# مثال 190658 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190658-words-early-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean stone silver"), [], "حالة 2")
تأكد_يساوي(ف("bridge forest window night orange"), ["FOREST", "BRIDGE"], "حالة 3")
تأكد_يساوي(ف("quick banana data over yellow data"), ["DATA", "DATA", "BANANA"], "حالة 4")
تأكد_يساوي(ف("lazy dog lazy winter kayak river"), ["LAZY", "LAZY", "KAYAK", "DOG"], "حالة 5")
