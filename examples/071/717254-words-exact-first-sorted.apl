# مثال 717254 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717254-words-exact-first-sorted.apl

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
    لو طول(w) == 6:
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox river"), [], "حالة 2")
تأكد_يساوي(ف("orange garden orange apple eye"), ["g", "o", "o"], "حالة 3")
تأكد_يساوي(ف("kayak kayak code ocean apple market market jumps"), ["m", "m"], "حالة 4")
تأكد_يساوي(ف("lazy forest yellow tent over yellow eye kayak"), ["f", "y", "y"], "حالة 5")
