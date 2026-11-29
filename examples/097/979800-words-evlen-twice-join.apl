# مثال 979800 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979800-words-evlen-twice-join.apl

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
تأكد_يساوي(ف("banana kayak"), "bananabanana", "حالة 2")
تأكد_يساوي(ف("list planet ocean tent winter banana"), "listlist planetplanet tenttent winterwinter bananabanana", "حالة 3")
تأكد_يساوي(ف("light night lazy pencil summer pencil orange"), "lazylazy pencilpencil summersummer pencilpencil orangeorange", "حالة 4")
تأكد_يساوي(ف("rocket rocket light code loop list the purple"), "rocketrocket rocketrocket codecode looploop listlist purplepurple", "حالة 5")
