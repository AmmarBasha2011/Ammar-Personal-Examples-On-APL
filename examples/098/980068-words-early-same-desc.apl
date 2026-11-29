# مثال 980068 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980068-words-early-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge apple apple"), ["bridge", "apple", "apple"], "حالة 2")
تأكد_يساوي(ف("lazy tree item fox radar"), ["lazy", "item", "fox"], "حالة 3")
تأكد_يساوي(ف("kayak apple pencil forest level"), ["level", "kayak", "forest", "apple"], "حالة 4")
تأكد_يساوي(ف("data night loop list ocean orange"), ["loop", "list", "data"], "حالة 5")
