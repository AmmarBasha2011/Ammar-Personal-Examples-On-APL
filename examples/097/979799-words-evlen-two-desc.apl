# مثال 979799 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979799-words-evlen-two-desc.apl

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
تأكد_يساوي(ف("ocean jumps"), [], "حالة 2")
تأكد_يساوي(ف("market over bridge list forest apple"), ["ov", "ma", "li", "fo", "br"], "حالة 3")
تأكد_يساوي(ف("river river silver kayak fox"), ["si"], "حالة 4")
تأكد_يساوي(ف("orange stone purple apple rocket banana rocket star"), ["st", "ro", "ro", "pu", "or", "ba"], "حالة 5")
