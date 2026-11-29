# مثال 717125 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717125-words-uniq-twice-revorder.apl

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
تأكد_يساوي(ف("list"), ["listlist"], "حالة 2")
تأكد_يساوي(ف("garden noon winter item"), ["itemitem", "winterwinter", "gardengarden"], "حالة 3")
تأكد_يساوي(ف("stone rocket data radar light fox star list"), ["listlist", "starstar", "foxfox", "lightlight", "rocketrocket", "stonestone"], "حالة 4")
تأكد_يساوي(ف("forest night night bridge jumps river rocket bridge"), ["bridgebridge", "rocketrocket", "jumpsjumps", "bridgebridge", "nightnight", "nightnight", "forestforest"], "حالة 5")
