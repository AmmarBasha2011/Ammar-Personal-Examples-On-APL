# مثال 980645 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980645-words-nothe-first-sorted.apl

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
    لو w != "the":
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye"), ["e"], "حالة 2")
تأكد_يساوي(ف("dog tent tent night"), ["d", "n", "t", "t"], "حالة 3")
تأكد_يساوي(ف("level summer loop star orange rocket forest stone"), ["f", "l", "l", "o", "r", "s", "s", "s"], "حالة 4")
تأكد_يساوي(ف("item kayak garden code banana star window garden"), ["b", "c", "g", "g", "i", "k", "s", "w"], "حالة 5")
