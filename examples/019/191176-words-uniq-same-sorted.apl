# مثال 191176 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191176-words-uniq-same-sorted.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak"), [], "حالة 2")
تأكد_يساوي(ف("pencil noon item star"), ["item", "pencil", "star"], "حالة 3")
تأكد_يساوي(ف("brown list cloud market dog quick"), ["brown", "cloud", "dog", "list", "market", "quick"], "حالة 4")
تأكد_يساوي(ف("loop quick brown radar yellow star"), ["brown", "quick", "star"], "حالة 5")
