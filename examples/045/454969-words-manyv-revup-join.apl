# مثال 454969 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454969-words-manyv-revup-join.apl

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
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog radar quick"), "RADAR KCIUQ", "حالة 2")
تأكد_يساوي(ف("winter market radar bridge loop pencil"), "RETNIW TEKRAM RADAR EGDIRB POOL LICNEP", "حالة 3")
تأكد_يساوي(ف("list summer night window loop loop data"), "REMMUS WODNIW POOL POOL ATAD", "حالة 4")
تأكد_يساوي(ف("fox jumps code dog noon dog"), "EDOC NOON", "حالة 5")
