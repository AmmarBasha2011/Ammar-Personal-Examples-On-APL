# مثال 190612 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190612-words-evlen-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river garden summer"), ["REMMUS", "NEDRAG"], "حالة 2")
تأكد_يساوي(ف("jumps kayak rocket quick pencil"), ["LICNEP", "TEKCOR"], "حالة 3")
تأكد_يساوي(ف("forest orange item eye ocean radar window"), ["WODNIW", "METI", "EGNARO", "TSEROF"], "حالة 4")
تأكد_يساوي(ف("level moon night loop brown fox silver"), ["REVLIS", "POOL", "NOOM"], "حالة 5")
