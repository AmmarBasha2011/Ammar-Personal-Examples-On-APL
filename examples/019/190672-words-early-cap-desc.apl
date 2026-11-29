# مثال 190672 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190672-words-early-cap-desc.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree"), [], "حالة 2")
تأكد_يساوي(ف("river planet garden orange quick market"), ["Garden"], "حالة 3")
تأكد_يساوي(ف("loop item eye kayak star bridge night stone"), ["Loop", "Kayak", "Item", "Eye", "Bridge"], "حالة 4")
تأكد_يساوي(ف("item brown silver market loop lazy window fox jumps"), ["Loop", "Lazy", "Jumps", "Item", "Fox", "Brown"], "حالة 5")
