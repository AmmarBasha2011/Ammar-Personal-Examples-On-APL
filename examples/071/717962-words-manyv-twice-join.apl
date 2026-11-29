# مثال 717962 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717962-words-manyv-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak winter"), "kayakkayak winterwinter", "حالة 2")
تأكد_يساوي(ف("silver night radar level market"), "silversilver radarradar levellevel marketmarket", "حالة 3")
تأكد_يساوي(ف("jumps pencil orange summer tent"), "pencilpencil orangeorange summersummer", "حالة 4")
تأكد_يساوي(ف("dog orange lazy ocean lazy bridge"), "orangeorange oceanocean bridgebridge", "حالة 5")
