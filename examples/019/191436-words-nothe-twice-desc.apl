# مثال 191436 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191436-words-nothe-twice-desc.apl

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
    لو w != "the":
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river"), ["riverriver"], "حالة 2")
تأكد_يساوي(ف("garden bridge list star"), ["starstar", "listlist", "gardengarden", "bridgebridge"], "حالة 3")
تأكد_يساوي(ف("tree summer winter tent forest"), ["winterwinter", "treetree", "tenttent", "summersummer", "forestforest"], "حالة 4")
تأكد_يساوي(ف("cloud light pencil silver winter apple tent over rocket"), ["winterwinter", "tenttent", "silversilver", "rocketrocket", "pencilpencil", "overover", "lightlight", "cloudcloud", "appleapple"], "حالة 5")
