# مثال 717684 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717684-words-late-upper-sorted.apl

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
تأكد_يساوي(ف("orange"), ["ORANGE"], "حالة 2")
تأكد_يساوي(ف("brown river noon loop quick"), ["NOON", "QUICK", "RIVER"], "حالة 3")
تأكد_يساوي(ف("item the noon quick garden window cloud garden"), ["NOON", "QUICK", "THE", "WINDOW"], "حالة 4")
تأكد_يساوي(ف("pencil ocean winter planet apple fox fox tree dog"), ["OCEAN", "PENCIL", "PLANET", "TREE", "WINTER"], "حالة 5")
