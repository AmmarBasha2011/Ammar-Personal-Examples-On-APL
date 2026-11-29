# مثال 980920 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980920-words-late-upper-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps lazy"), [], "حالة 2")
تأكد_يساوي(ف("banana list level brown yellow"), ["YELLOW"], "حالة 3")
تأكد_يساوي(ف("apple yellow light winter eye"), ["YELLOW", "WINTER"], "حالة 4")
تأكد_يساوي(ف("garden level yellow lazy cloud stone kayak noon rocket"), ["YELLOW", "STONE", "ROCKET", "NOON"], "حالة 5")
