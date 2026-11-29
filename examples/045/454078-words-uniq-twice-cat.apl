# مثال 454078 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454078-words-uniq-twice-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light"), "lightlight", "حالة 2")
تأكد_يساوي(ف("lazy planet yellow stone fox over"), "lazylazyplanetplanetstonestonefoxfoxoverover", "حالة 3")
تأكد_يساوي(ف("radar pencil fox rocket the"), "pencilpencilfoxfoxrocketrocketthethe", "حالة 4")
تأكد_يساوي(ف("garden apple purple item orange brown"), "gardengardenitemitemorangeorangebrownbrown", "حالة 5")
