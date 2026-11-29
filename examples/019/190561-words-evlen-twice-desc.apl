# مثال 190561 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190561-words-evlen-twice-desc.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon jumps dog"), ["moonmoon"], "حالة 2")
تأكد_يساوي(ف("quick loop apple rocket"), ["rocketrocket", "looploop"], "حالة 3")
تأكد_يساوي(ف("noon night over summer summer light orange"), ["summersummer", "summersummer", "overover", "orangeorange", "noonnoon"], "حالة 4")
تأكد_يساوي(ف("tree river bridge orange stone river tent garden window"), ["windowwindow", "treetree", "tenttent", "orangeorange", "gardengarden", "bridgebridge"], "حالة 5")
