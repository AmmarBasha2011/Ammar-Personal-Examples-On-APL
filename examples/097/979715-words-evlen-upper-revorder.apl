# مثال 979715 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979715-words-evlen-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the jumps"), [], "حالة 2")
تأكد_يساوي(ف("dog cloud night loop data forest"), ["FOREST", "DATA", "LOOP"], "حالة 3")
تأكد_يساوي(ف("river orange banana tent item rocket kayak lazy"), ["LAZY", "ROCKET", "ITEM", "TENT", "BANANA", "ORANGE"], "حالة 4")
تأكد_يساوي(ف("silver market silver noon data winter list data rocket"), ["ROCKET", "DATA", "LIST", "WINTER", "DATA", "NOON", "SILVER", "MARKET", "SILVER"], "حالة 5")
