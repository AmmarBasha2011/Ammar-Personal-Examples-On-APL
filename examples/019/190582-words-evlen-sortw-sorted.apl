# مثال 190582 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190582-words-evlen-sortw-sorted.apl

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
تأكد_يساوي(ف("kayak"), [], "حالة 2")
تأكد_يساوي(ف("data window dog quick"), ["aadt", "dinoww"], "حالة 3")
تأكد_يساوي(ف("dog purple moon dog tent item garden eye"), ["adegnr", "eimt", "elppru", "entt", "mnoo"], "حالة 4")
تأكد_يساوي(ف("window kayak dog level list quick market cloud forest"), ["aekmrt", "dinoww", "eforst", "ilst"], "حالة 5")
