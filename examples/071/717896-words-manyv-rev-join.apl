# مثال 717896 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717896-words-manyv-rev-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak item brown"), "kayak meti", "حالة 2")
تأكد_يساوي(ف("purple radar over yellow market"), "elprup radar revo wolley tekram", "حالة 3")
تأكد_يساوي(ف("radar noon purple garden rocket kayak pencil apple"), "radar noon elprup nedrag tekcor kayak licnep elppa", "حالة 4")
تأكد_يساوي(ف("eye ocean river star tent cloud river moon purple"), "eye naeco revir duolc revir noom elprup", "حالة 5")
