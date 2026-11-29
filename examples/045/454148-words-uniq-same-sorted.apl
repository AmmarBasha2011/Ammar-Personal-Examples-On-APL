# مثال 454148 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454148-words-uniq-same-sorted.apl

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
تأكد_يساوي(ف("orange"), ["orange"], "حالة 2")
تأكد_يساوي(ف("window list planet moon brown"), ["brown", "list", "planet"], "حالة 3")
تأكد_يساوي(ف("item lazy radar tree pencil tent data"), ["item", "lazy", "pencil"], "حالة 4")
تأكد_يساوي(ف("winter tree tent radar silver brown silver noon rocket"), ["brown", "rocket", "silver", "silver", "winter"], "حالة 5")
