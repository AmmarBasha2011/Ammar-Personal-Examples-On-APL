# مثال 716781 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716781-words-early-sortw-sorted.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil brown"), ["bnorw"], "حالة 2")
تأكد_يساوي(ف("the market brown silver kayak"), ["aakky", "bnorw"], "حالة 3")
تأكد_يساوي(ف("star summer noon kayak forest code light garden"), ["aakky", "adegnr", "cdeo", "eforst", "ghilt"], "حالة 4")
تأكد_يساوي(ف("apple noon star market radar loop star eye"), ["aelpp", "eey", "loop"], "حالة 5")
