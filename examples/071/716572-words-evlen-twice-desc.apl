# مثال 716572 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716572-words-evlen-twice-desc.apl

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
تأكد_يساوي(ف("radar loop over"), ["overover", "looploop"], "حالة 2")
تأكد_يساوي(ف("dog stone market over purple tent"), ["tenttent", "purplepurple", "overover", "marketmarket"], "حالة 3")
تأكد_يساوي(ف("item code the garden quick winter forest"), ["winterwinter", "itemitem", "gardengarden", "forestforest", "codecode"], "حالة 4")
تأكد_يساوي(ف("river kayak data ocean the winter list apple forest"), ["winterwinter", "listlist", "forestforest", "datadata"], "حالة 5")
