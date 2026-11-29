# مثال 191338 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191338-words-nothe-upper-revorder.apl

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
    لو w != "the":
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code"), ["CODE"], "حالة 2")
تأكد_يساوي(ف("the list ocean window"), ["WINDOW", "OCEAN", "LIST"], "حالة 3")
تأكد_يساوي(ف("night jumps market garden pencil radar"), ["RADAR", "PENCIL", "GARDEN", "MARKET", "JUMPS", "NIGHT"], "حالة 4")
تأكد_يساوي(ف("light pencil garden silver quick code forest radar"), ["RADAR", "FOREST", "CODE", "QUICK", "SILVER", "GARDEN", "PENCIL", "LIGHT"], "حالة 5")
