# مثال 454084 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454084-words-uniq-twice-revorder.apl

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
تأكد_يساوي(ف("lazy star light"), ["lightlight", "starstar", "lazylazy"], "حالة 2")
تأكد_يساوي(ف("pencil quick orange winter summer over"), ["overover", "winterwinter", "orangeorange", "quickquick", "pencilpencil"], "حالة 3")
تأكد_يساوي(ف("quick market item river yellow market list"), ["listlist", "marketmarket", "itemitem", "marketmarket", "quickquick"], "حالة 4")
تأكد_يساوي(ف("brown brown apple brown moon lazy silver"), ["silversilver", "lazylazy", "brownbrown", "brownbrown", "brownbrown"], "حالة 5")
