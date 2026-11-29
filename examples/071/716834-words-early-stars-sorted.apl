# مثال 716834 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716834-words-early-stars-sorted.apl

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
تأكد_يساوي(ف("brown item"), ["*brown*", "*item*"], "حالة 2")
تأكد_يساوي(ف("yellow summer orange yellow kayak"), ["*kayak*"], "حالة 3")
تأكد_يساوي(ف("over fox level lazy pencil radar"), ["*fox*", "*lazy*", "*level*"], "حالة 4")
تأكد_يساوي(ف("jumps summer fox noon banana forest"), ["*banana*", "*forest*", "*fox*", "*jumps*"], "حالة 5")
