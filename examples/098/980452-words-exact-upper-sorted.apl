# مثال 980452 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980452-words-exact-upper-sorted.apl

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
    لو طول(w) == 3:
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree"), [], "حالة 2")
تأكد_يساوي(ف("brown light night stone lazy eye"), ["EYE"], "حالة 3")
تأكد_يساوي(ف("window winter window the jumps"), ["THE"], "حالة 4")
تأكد_يساوي(ف("forest night silver tent jumps jumps garden apple planet"), [], "حالة 5")
