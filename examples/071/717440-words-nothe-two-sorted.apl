# مثال 717440 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717440-words-nothe-two-sorted.apl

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
    لو w != "the":
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar"), ["ra"], "حالة 2")
تأكد_يساوي(ف("yellow apple over purple level star"), ["ap", "le", "ov", "pu", "st", "ye"], "حالة 3")
تأكد_يساوي(ف("quick list star window lazy night item banana"), ["ba", "it", "la", "li", "ni", "qu", "st", "wi"], "حالة 4")
تأكد_يساوي(ف("night light ocean jumps the lazy"), ["ju", "la", "li", "ni", "oc"], "حالة 5")
