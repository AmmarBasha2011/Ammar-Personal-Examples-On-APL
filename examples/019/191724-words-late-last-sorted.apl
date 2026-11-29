# مثال 191724 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191724-words-late-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over data market"), ["r", "t"], "حالة 2")
تأكد_يساوي(ف("purple window apple pencil"), ["e", "l", "w"], "حالة 3")
تأكد_يساوي(ف("noon loop winter tent light forest fox level"), ["n", "r", "t"], "حالة 4")
تأكد_يساوي(ف("banana radar forest river apple light quick"), ["k", "r", "r"], "حالة 5")
