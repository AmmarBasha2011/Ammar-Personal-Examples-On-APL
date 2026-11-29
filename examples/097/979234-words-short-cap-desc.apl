# مثال 979234 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979234-words-short-cap-desc.apl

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
    لو طول(w) < 6:
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy planet"), ["Lazy"], "حالة 2")
تأكد_يساوي(ف("noon lazy market tree night"), ["Tree", "Noon", "Night", "Lazy"], "حالة 3")
تأكد_يساوي(ف("winter ocean lazy eye pencil garden forest noon"), ["Ocean", "Noon", "Lazy", "Eye"], "حالة 4")
تأكد_يساوي(ف("item night quick noon loop fox banana fox"), ["Quick", "Noon", "Night", "Loop", "Item", "Fox", "Fox"], "حالة 5")
