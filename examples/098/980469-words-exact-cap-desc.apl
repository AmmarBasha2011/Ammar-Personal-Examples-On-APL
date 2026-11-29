# مثال 980469 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980469-words-exact-cap-desc.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden night level"), ["Garden"], "حالة 2")
تأكد_يساوي(ف("data purple lazy yellow"), ["Yellow", "Purple"], "حالة 3")
تأكد_يساوي(ف("brown list winter dog brown window pencil"), ["Winter", "Window", "Pencil"], "حالة 4")
تأكد_يساوي(ف("yellow summer star item code light code radar"), ["Yellow", "Summer"], "حالة 5")
