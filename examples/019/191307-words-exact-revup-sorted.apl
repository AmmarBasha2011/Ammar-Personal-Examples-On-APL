# مثال 191307 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191307-words-exact-revup-sorted.apl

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
تأكد_يساوي(ف("garden"), [], "حالة 2")
تأكد_يساوي(ف("tent cloud river tree data list"), ["DUOLC", "REVIR"], "حالة 3")
تأكد_يساوي(ف("jumps lazy the list banana"), ["SPMUJ"], "حالة 4")
تأكد_يساوي(ف("forest ocean window kayak banana cloud quick night rocket"), ["DUOLC", "KAYAK", "KCIUQ", "NAECO", "THGIN"], "حالة 5")
