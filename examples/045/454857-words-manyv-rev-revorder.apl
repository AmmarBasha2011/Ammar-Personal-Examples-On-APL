# مثال 454857 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454857-words-manyv-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone"), ["enots"], "حالة 2")
تأكد_يساوي(ف("banana silver jumps lazy over banana"), ["ananab", "revo", "revlis", "ananab"], "حالة 3")
تأكد_يساوي(ف("winter banana level silver night"), ["revlis", "level", "ananab", "retniw"], "حالة 4")
تأكد_يساوي(ف("kayak moon light code ocean night star"), ["naeco", "edoc", "noom", "kayak"], "حالة 5")
