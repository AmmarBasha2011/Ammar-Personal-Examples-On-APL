# مثال 191038 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191038-words-uniq-rev-join.apl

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
تأكد_يساوي(ف("window planet forest"), "tenalp tserof", "حالة 2")
تأكد_يساوي(ف("yellow market pencil item"), "tekram licnep meti", "حالة 3")
تأكد_يساوي(ف("kayak planet banana window dog tent"), "tenalp god", "حالة 4")
تأكد_يساوي(ف("code forest silver river jumps forest fox radar"), "edoc tserof revlis spmuj tserof xof", "حالة 5")
