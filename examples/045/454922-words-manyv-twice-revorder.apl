# مثال 454922 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454922-words-manyv-twice-revorder.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent"), [], "حالة 2")
تأكد_يساوي(ف("yellow eye eye purple winter"), ["winterwinter", "purplepurple", "eyeeye", "eyeeye", "yellowyellow"], "حالة 3")
تأكد_يساوي(ف("garden cloud planet night list stone"), ["stonestone", "planetplanet", "cloudcloud", "gardengarden"], "حالة 4")
تأكد_يساوي(ف("kayak garden kayak night jumps the list stone code"), ["codecode", "stonestone", "kayakkayak", "gardengarden", "kayakkayak"], "حالة 5")
