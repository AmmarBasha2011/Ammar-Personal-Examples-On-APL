# مثال 454010 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454010-words-uniq-rev-join.apl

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
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the item window"), "eht meti", "حالة 2")
تأكد_يساوي(ف("orange kayak fox level planet bridge"), "egnaro xof tenalp egdirb", "حالة 3")
تأكد_يساوي(ف("apple winter rocket code moon market list"), "retniw tekcor edoc tekram tsil", "حالة 4")
تأكد_يساوي(ف("market orange radar silver ocean rocket"), "tekram egnaro revlis naeco tekcor", "حالة 5")
