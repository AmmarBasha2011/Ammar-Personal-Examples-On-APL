# مثال 453436 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453436-words-evlen-upper-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple"), ["PURPLE"], "حالة 2")
تأكد_يساوي(ف("kayak apple yellow over"), ["OVER", "YELLOW"], "حالة 3")
تأكد_يساوي(ف("summer lazy garden summer moon"), ["MOON", "SUMMER", "GARDEN", "LAZY", "SUMMER"], "حالة 4")
تأكد_يساوي(ف("eye data noon banana pencil banana"), ["BANANA", "PENCIL", "BANANA", "NOON", "DATA"], "حالة 5")
