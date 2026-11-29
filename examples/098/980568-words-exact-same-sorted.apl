# مثال 980568 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980568-words-exact-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest pencil"), [], "حالة 2")
تأكد_يساوي(ف("window noon market banana"), ["noon"], "حالة 3")
تأكد_يساوي(ف("data bridge yellow bridge data rocket the market"), ["data", "data"], "حالة 4")
تأكد_يساوي(ف("forest light bridge level list dog apple stone"), ["list"], "حالة 5")
