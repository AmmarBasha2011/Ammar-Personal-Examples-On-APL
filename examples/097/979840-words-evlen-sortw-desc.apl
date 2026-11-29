# مثال 979840 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979840-words-evlen-sortw-desc.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar over jumps"), ["eorv"], "حالة 2")
تأكد_يساوي(ف("bridge river tree fox"), ["eert", "bdegir"], "حالة 3")
تأكد_يساوي(ف("lazy garden eye ocean apple"), ["alyz", "adegnr"], "حالة 4")
تأكد_يساوي(ف("stone kayak jumps banana noon ocean tree moon"), ["nnoo", "mnoo", "eert", "aaabnn"], "حالة 5")
