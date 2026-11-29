# مثال 190890 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190890-words-hasa-first-sorted.apl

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
    لو "a" في w:
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden winter"), ["g"], "حالة 2")
تأكد_يساوي(ف("tree stone the bridge"), [], "حالة 3")
تأكد_يساوي(ف("over noon ocean planet summer fox"), ["o", "p"], "حالة 4")
تأكد_يساوي(ف("forest ocean window cloud item silver planet data the"), ["d", "o", "p"], "حالة 5")
