# مثال 715961 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715961-words-long-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge noon"), ["EGDIRB", "NOON"], "حالة 2")
تأكد_يساوي(ف("bridge item lazy loop dog"), ["EGDIRB", "METI", "POOL", "YZAL"], "حالة 3")
تأكد_يساوي(ف("rocket forest item noon cloud"), ["DUOLC", "METI", "NOON", "TEKCOR", "TSEROF"], "حالة 4")
تأكد_يساوي(ف("forest ocean over tent brown cloud radar level moon"), ["DUOLC", "LEVEL", "NAECO", "NOOM", "NWORB", "RADAR", "REVO", "TNET", "TSEROF"], "حالة 5")
