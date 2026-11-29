# مثال 191084 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191084-words-uniq-last-revorder.apl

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
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer level loop"), [], "حالة 2")
تأكد_يساوي(ف("banana code jumps orange brown code"), ["e", "n", "e", "s", "e"], "حالة 3")
تأكد_يساوي(ف("bridge pencil apple window silver"), ["r", "l", "e"], "حالة 4")
تأكد_يساوي(ف("light rocket jumps radar river star banana bridge orange"), ["e", "e", "r", "s", "t", "t"], "حالة 5")
