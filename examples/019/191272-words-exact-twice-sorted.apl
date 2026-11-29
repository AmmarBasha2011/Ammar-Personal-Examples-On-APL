# مثال 191272 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191272-words-exact-twice-sorted.apl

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
    لو طول(w) == 5:
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple"), ["appleapple"], "حالة 2")
تأكد_يساوي(ف("tent summer bridge loop rocket"), [], "حالة 3")
تأكد_يساوي(ف("yellow winter winter night banana data banana"), ["nightnight"], "حالة 4")
تأكد_يساوي(ف("garden eye planet stone silver level market"), ["levellevel", "stonestone"], "حالة 5")
