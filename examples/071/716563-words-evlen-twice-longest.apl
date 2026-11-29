# مثال 716563 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716563-words-evlen-twice-longest.apl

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
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean cloud"), "", "حالة 2")
تأكد_يساوي(ف("tent quick purple over apple"), "purplepurple", "حالة 3")
تأكد_يساوي(ف("brown purple item orange banana forest fox garden"), "purplepurple", "حالة 4")
تأكد_يساوي(ف("forest summer radar radar bridge noon"), "forestforest", "حالة 5")
