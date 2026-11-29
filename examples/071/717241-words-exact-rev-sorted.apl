# مثال 717241 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717241-words-exact-rev-sorted.apl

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
    لو طول(w) == 4:
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop"), ["pool"], "حالة 2")
تأكد_يساوي(ف("quick tent noon ocean apple tree"), ["eert", "noon", "tnet"], "حالة 3")
تأكد_يساوي(ف("light silver level over star radar night item"), ["meti", "rats", "revo"], "حالة 4")
تأكد_يساوي(ف("night planet over summer banana stone"), ["revo"], "حالة 5")
