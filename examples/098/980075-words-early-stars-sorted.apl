# مثال 980075 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980075-words-early-stars-sorted.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light code radar"), ["*code*", "*light*"], "حالة 2")
تأكد_يساوي(ف("market apple noon level"), ["*apple*", "*level*"], "حالة 3")
تأكد_يساوي(ف("quick item apple item moon stone"), ["*apple*", "*item*", "*item*"], "حالة 4")
تأكد_يساوي(ف("banana moon dog night level purple night tree"), ["*banana*", "*dog*", "*level*"], "حالة 5")
