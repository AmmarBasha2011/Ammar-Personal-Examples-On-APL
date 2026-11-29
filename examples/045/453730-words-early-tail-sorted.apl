# مثال 453730 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453730-words-early-tail-sorted.apl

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
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window"), [], "حالة 2")
تأكد_يساوي(ف("window garden kayak garden"), ["arden", "arden", "ayak"], "حالة 3")
تأكد_يساوي(ف("stone level star tent fox planet"), ["evel", "ox"], "حالة 4")
تأكد_يساوي(ف("summer cloud eye kayak apple cloud quick fox"), ["ayak", "loud", "loud", "ox", "pple", "ye"], "حالة 5")
