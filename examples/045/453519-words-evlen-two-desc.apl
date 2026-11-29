# مثال 453519 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453519-words-evlen-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden over code"), ["ov", "ga", "co"], "حالة 2")
تأكد_يساوي(ف("radar moon moon quick winter forest"), ["wi", "mo", "mo", "fo"], "حالة 3")
تأكد_يساوي(ف("light cloud yellow stone fox item level stone"), ["ye", "it"], "حالة 4")
تأكد_يساوي(ف("night the eye kayak tree quick"), ["tr"], "حالة 5")
