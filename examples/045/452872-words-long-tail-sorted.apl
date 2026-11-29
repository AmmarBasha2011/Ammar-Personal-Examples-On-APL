# مثال 452872 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452872-words-long-tail-sorted.apl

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
    لو طول(w) > 4:
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest"), ["orest"], "حالة 2")
تأكد_يساوي(ف("tree market star light"), ["arket", "ight"], "حالة 3")
تأكد_يساوي(ف("eye code bridge garden stone garden"), ["arden", "arden", "ridge", "tone"], "حالة 4")
تأكد_يساوي(ف("garden list banana level forest summer"), ["anana", "arden", "evel", "orest", "ummer"], "حالة 5")
