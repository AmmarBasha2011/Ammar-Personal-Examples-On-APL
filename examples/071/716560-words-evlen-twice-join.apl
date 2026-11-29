# مثال 716560 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716560-words-evlen-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye fox"), "", "حالة 2")
تأكد_يساوي(ف("forest brown garden planet"), "forestforest gardengarden planetplanet", "حالة 3")
تأكد_يساوي(ف("loop banana star bridge loop yellow"), "looploop bananabanana starstar bridgebridge looploop yellowyellow", "حالة 4")
تأكد_يساوي(ف("banana list purple tent list kayak"), "bananabanana listlist purplepurple tenttent listlist", "حالة 5")
