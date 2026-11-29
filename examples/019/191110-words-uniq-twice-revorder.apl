# مثال 191110 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191110-words-uniq-twice-revorder.apl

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
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the summer star"), ["starstar", "thethe"], "حالة 2")
تأكد_يساوي(ف("brown purple stone cloud"), ["cloudcloud", "stonestone", "brownbrown"], "حالة 3")
تأكد_يساوي(ف("noon quick market ocean tree market loop cloud"), ["cloudcloud", "marketmarket", "oceanocean", "marketmarket", "quickquick"], "حالة 4")
تأكد_يساوي(ف("the the lazy bridge silver stone winter"), ["winterwinter", "stonestone", "silversilver", "bridgebridge", "lazylazy", "thethe", "thethe"], "حالة 5")
