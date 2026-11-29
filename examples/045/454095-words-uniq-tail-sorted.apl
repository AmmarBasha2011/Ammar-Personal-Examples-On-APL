# مثال 454095 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454095-words-uniq-tail-sorted.apl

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
تأكد_يساوي(ف("garden banana brown"), ["arden", "rown"], "حالة 2")
تأكد_يساوي(ف("quick apple garden list"), ["arden", "ist", "uick"], "حالة 3")
تأكد_يساوي(ف("brown cloud silver item data orange silver"), ["ilver", "ilver", "loud", "range", "rown", "tem"], "حالة 4")
تأكد_يساوي(ف("kayak planet over night orange forest silver"), ["ight", "ilver", "lanet", "orest", "range", "ver"], "حالة 5")
