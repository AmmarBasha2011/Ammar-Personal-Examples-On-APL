# مثال 716474 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716474-words-evlen-upper-sorted.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window"), ["WINDOW"], "حالة 2")
تأكد_يساوي(ف("ocean rocket noon brown pencil radar"), ["NOON", "PENCIL", "ROCKET"], "حالة 3")
تأكد_يساوي(ف("yellow light bridge yellow yellow night garden"), ["BRIDGE", "GARDEN", "YELLOW", "YELLOW", "YELLOW"], "حالة 4")
تأكد_يساوي(ف("cloud level light purple brown garden rocket"), ["GARDEN", "PURPLE", "ROCKET"], "حالة 5")
