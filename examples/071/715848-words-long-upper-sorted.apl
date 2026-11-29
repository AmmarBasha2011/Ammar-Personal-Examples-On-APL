# مثال 715848 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715848-words-long-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps list"), [], "حالة 2")
تأكد_يساوي(ف("over eye yellow purple rocket"), ["PURPLE", "ROCKET", "YELLOW"], "حالة 3")
تأكد_يساوي(ف("brown over garden planet data orange over"), ["GARDEN", "ORANGE", "PLANET"], "حالة 4")
تأكد_يساوي(ف("purple ocean silver the river bridge jumps"), ["BRIDGE", "PURPLE", "SILVER"], "حالة 5")
