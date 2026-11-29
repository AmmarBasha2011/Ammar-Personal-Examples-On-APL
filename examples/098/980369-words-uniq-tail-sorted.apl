# مثال 980369 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980369-words-uniq-tail-sorted.apl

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
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge purple summer"), ["ridge"], "حالة 2")
تأكد_يساوي(ف("apple ocean noon planet winter window"), ["cean", "inter", "lanet"], "حالة 3")
تأكد_يساوي(ف("tree yellow forest night noon"), ["ight", "orest"], "حالة 4")
تأكد_يساوي(ف("orange list radar lazy window item river tree"), ["azy", "ist", "range", "tem"], "حالة 5")
