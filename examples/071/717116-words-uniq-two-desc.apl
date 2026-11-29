# مثال 717116 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717116-words-uniq-two-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light brown radar"), ["li", "br"], "حالة 2")
تأكد_يساوي(ف("the bridge dog quick window purple"), ["th", "qu", "do", "br"], "حالة 3")
تأكد_يساوي(ف("star bridge moon moon stone"), ["st", "st", "br"], "حالة 4")
تأكد_يساوي(ف("stone noon forest winter noon bridge market orange"), ["wi", "st", "or", "ma", "fo", "br"], "حالة 5")
