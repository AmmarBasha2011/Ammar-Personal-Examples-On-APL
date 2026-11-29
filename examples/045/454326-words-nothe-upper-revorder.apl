# مثال 454326 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454326-words-nothe-upper-revorder.apl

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
تأكد_يساوي(ف("window pencil yellow"), ["YELLOW", "PENCIL", "WINDOW"], "حالة 2")
تأكد_يساوي(ف("light pencil orange kayak apple"), ["APPLE", "KAYAK", "ORANGE", "PENCIL", "LIGHT"], "حالة 3")
تأكد_يساوي(ف("list planet item river forest"), ["FOREST", "RIVER", "ITEM", "PLANET", "LIST"], "حالة 4")
تأكد_يساوي(ف("moon noon eye brown river planet"), ["PLANET", "RIVER", "BROWN", "EYE", "NOON", "MOON"], "حالة 5")
