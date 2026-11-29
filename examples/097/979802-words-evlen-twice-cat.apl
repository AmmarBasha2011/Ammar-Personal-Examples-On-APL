# مثال 979802 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979802-words-evlen-twice-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code"), "codecode", "حالة 2")
تأكد_يساوي(ف("rocket kayak data garden light"), "rocketrocketdatadatagardengarden", "حالة 3")
تأكد_يساوي(ف("the lazy forest yellow star purple"), "lazylazyforestforestyellowyellowstarstarpurplepurple", "حالة 4")
تأكد_يساوي(ف("banana tent banana apple rocket brown moon stone stone"), "bananabananatenttentbananabananarocketrocketmoonmoon", "حالة 5")
