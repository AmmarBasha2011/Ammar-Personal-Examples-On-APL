# مثال 979833 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979833-words-evlen-sortw-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market"), ["aekmrt"], "حالة 2")
تأكد_يساوي(ف("level jumps bridge noon"), ["bdegir", "nnoo"], "حالة 3")
تأكد_يساوي(ف("list bridge jumps fox stone brown winter"), ["bdegir", "einrtw", "ilst"], "حالة 4")
تأكد_يساوي(ف("noon yellow tree summer purple item star orange winter"), ["aegnor", "arst", "eert", "eimt", "einrtw", "ellowy", "elppru", "emmrsu", "nnoo"], "حالة 5")
