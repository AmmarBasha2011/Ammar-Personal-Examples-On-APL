# مثال 979822 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979822-words-evlen-tail-revorder.apl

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
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop"), ["oop"], "حالة 2")
تأكد_يساوي(ف("loop silver fox level lazy night"), ["azy", "ilver", "oop"], "حالة 3")
تأكد_يساوي(ف("market list yellow fox kayak banana yellow fox"), ["ellow", "anana", "ellow", "ist", "arket"], "حالة 4")
تأكد_يساوي(ف("bridge jumps eye item purple radar pencil"), ["encil", "urple", "tem", "ridge"], "حالة 5")
