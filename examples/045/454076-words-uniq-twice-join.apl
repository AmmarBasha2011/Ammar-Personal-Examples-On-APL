# مثال 454076 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454076-words-uniq-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps ocean moon"), "jumpsjumps oceanocean", "حالة 2")
تأكد_يساوي(ف("market bridge winter purple tree"), "marketmarket bridgebridge winterwinter", "حالة 3")
تأكد_يساوي(ف("quick code pencil ocean cloud list radar"), "quickquick codecode pencilpencil oceanocean cloudcloud listlist", "حالة 4")
تأكد_يساوي(ف("stone over fox garden moon list level planet summer"), "stonestone overover foxfox gardengarden listlist planetplanet", "حالة 5")
