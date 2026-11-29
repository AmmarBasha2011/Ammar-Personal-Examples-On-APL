# مثال 453528 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453528-words-evlen-twice-revorder.apl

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
تأكد_يساوي(ف("market garden"), ["gardengarden", "marketmarket"], "حالة 2")
تأكد_يساوي(ف("tent pencil fox kayak"), ["pencilpencil", "tenttent"], "حالة 3")
تأكد_يساوي(ف("the code quick lazy list star market stone"), ["marketmarket", "starstar", "listlist", "lazylazy", "codecode"], "حالة 4")
تأكد_يساوي(ف("apple ocean over window ocean quick ocean market"), ["marketmarket", "windowwindow", "overover"], "حالة 5")
