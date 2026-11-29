# مثال 191094 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191094-words-uniq-two-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick over window"), ["ov", "qu"], "حالة 2")
تأكد_يساوي(ف("kayak over winter cloud"), ["cl", "ov", "wi"], "حالة 3")
تأكد_يساوي(ف("summer market window tent market list over purple"), ["li", "ma", "ma", "ov"], "حالة 4")
تأكد_يساوي(ف("night pencil eye bridge yellow banana rocket purple"), ["br", "ni", "pe", "ro"], "حالة 5")
