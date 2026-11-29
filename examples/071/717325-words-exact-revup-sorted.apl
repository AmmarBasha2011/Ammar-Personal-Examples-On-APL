# مثال 717325 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717325-words-exact-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket radar"), ["RADAR"], "حالة 2")
تأكد_يساوي(ف("tent light star tent"), ["THGIL"], "حالة 3")
تأكد_يساوي(ف("fox forest tent noon apple river"), ["ELPPA", "REVIR"], "حالة 4")
تأكد_يساوي(ف("dog radar river yellow quick silver level lazy night"), ["KCIUQ", "LEVEL", "RADAR", "REVIR", "THGIN"], "حالة 5")
