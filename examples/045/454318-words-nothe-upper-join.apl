# مثال 454318 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454318-words-nothe-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree"), "TREE", "حالة 2")
تأكد_يساوي(ف("yellow ocean garden kayak"), "YELLOW OCEAN GARDEN KAYAK", "حالة 3")
تأكد_يساوي(ف("item summer jumps data data river lazy"), "ITEM SUMMER JUMPS DATA DATA RIVER LAZY", "حالة 4")
تأكد_يساوي(ف("forest window list loop garden winter"), "FOREST WINDOW LIST LOOP GARDEN WINTER", "حالة 5")
