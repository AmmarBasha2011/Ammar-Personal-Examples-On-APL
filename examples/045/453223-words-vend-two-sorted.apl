# مثال 453223 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453223-words-vend-two-sorted.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple stone brown"), ["pu", "st"], "حالة 2")
تأكد_يساوي(ف("apple item purple yellow silver"), ["ap", "pu"], "حالة 3")
تأكد_يساوي(ف("tree garden dog planet yellow cloud"), ["tr"], "حالة 4")
تأكد_يساوي(ف("moon river tent kayak light over code radar banana"), ["ba", "co"], "حالة 5")
