# مثال 454639 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454639-words-late-upper-sorted.apl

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
    لو w[0] >= "m":
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog"), [], "حالة 2")
تأكد_يساوي(ف("forest dog forest eye ocean"), ["OCEAN"], "حالة 3")
تأكد_يساوي(ف("level orange kayak garden the garden"), ["ORANGE", "THE"], "حالة 4")
تأكد_يساوي(ف("over stone moon river rocket orange level"), ["MOON", "ORANGE", "OVER", "RIVER", "ROCKET", "STONE"], "حالة 5")
