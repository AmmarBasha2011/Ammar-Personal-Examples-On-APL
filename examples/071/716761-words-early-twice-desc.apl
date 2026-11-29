# مثال 716761 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716761-words-early-twice-desc.apl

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
تأكد_يساوي(ف("noon winter"), [], "حالة 2")
تأكد_يساوي(ف("silver pencil window radar"), [], "حالة 3")
تأكد_يساوي(ف("forest river orange moon tent cloud"), ["forestforest", "cloudcloud"], "حالة 4")
تأكد_يساوي(ف("night cloud garden planet light eye lazy apple list"), ["listlist", "lightlight", "lazylazy", "gardengarden", "eyeeye", "cloudcloud", "appleapple"], "حالة 5")
