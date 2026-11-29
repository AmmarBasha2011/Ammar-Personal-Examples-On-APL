# مثال 454179 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454179-words-exact-upper-desc.apl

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
    لو طول(w) == 6:
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket river rocket"), ["ROCKET", "ROCKET"], "حالة 2")
تأكد_يساوي(ف("purple lazy forest noon"), ["PURPLE", "FOREST"], "حالة 3")
تأكد_يساوي(ف("window eye dog stone fox code apple"), ["WINDOW"], "حالة 4")
تأكد_يساوي(ف("eye silver yellow fox lazy summer tent pencil"), ["YELLOW", "SUMMER", "SILVER", "PENCIL"], "حالة 5")
