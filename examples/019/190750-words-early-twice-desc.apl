# مثال 190750 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190750-words-early-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code"), ["codecode"], "حالة 2")
تأكد_يساوي(ف("tree tent ocean item lazy yellow"), ["lazylazy", "itemitem"], "حالة 3")
تأكد_يساوي(ف("market jumps data radar silver bridge"), ["jumpsjumps", "datadata", "bridgebridge"], "حالة 4")
تأكد_يساوي(ف("code summer list window dog window garden"), ["listlist", "gardengarden", "dogdog", "codecode"], "حالة 5")
