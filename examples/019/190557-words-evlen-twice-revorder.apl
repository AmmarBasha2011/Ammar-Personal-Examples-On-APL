# مثال 190557 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190557-words-evlen-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent garden"), ["gardengarden", "tenttent"], "حالة 2")
تأكد_يساوي(ف("loop planet summer planet"), ["planetplanet", "summersummer", "planetplanet", "looploop"], "حالة 3")
تأكد_يساوي(ف("silver level apple the quick the data the"), ["datadata", "silversilver"], "حالة 4")
تأكد_يساوي(ف("banana radar level market night tree forest"), ["forestforest", "treetree", "marketmarket", "bananabanana"], "حالة 5")
