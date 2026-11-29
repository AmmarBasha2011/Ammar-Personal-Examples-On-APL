# مثال 191818 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191818-words-late-same-sorted.apl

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
    لو w[0] >= "m":
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window yellow"), ["window", "yellow"], "حالة 2")
تأكد_يساوي(ف("kayak apple data fox the level"), ["the"], "حالة 3")
تأكد_يساوي(ف("light garden pencil garden orange river window"), ["orange", "pencil", "river", "window"], "حالة 4")
تأكد_يساوي(ف("purple over lazy level ocean item forest window"), ["ocean", "over", "purple", "window"], "حالة 5")
