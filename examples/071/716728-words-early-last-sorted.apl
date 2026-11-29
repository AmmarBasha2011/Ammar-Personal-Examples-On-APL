# مثال 716728 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716728-words-early-last-sorted.apl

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
    لو w[0] < "m":
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over code lazy"), ["e", "y"], "حالة 2")
تأكد_يساوي(ف("bridge tree pencil cloud pencil orange"), ["d", "e"], "حالة 3")
تأكد_يساوي(ف("lazy noon noon forest silver ocean jumps"), ["s", "t", "y"], "حالة 4")
تأكد_يساوي(ف("light summer garden bridge tree the"), ["e", "n", "t"], "حالة 5")
