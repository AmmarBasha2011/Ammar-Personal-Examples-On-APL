# مثال 717904 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717904-words-manyv-rev-revorder.apl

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
تأكد_يساوي(ف("bridge banana over"), ["revo", "ananab", "egdirb"], "حالة 2")
تأكد_يساوي(ف("planet banana dog yellow ocean"), ["naeco", "wolley", "ananab", "tenalp"], "حالة 3")
تأكد_يساوي(ف("moon banana pencil silver quick rocket over"), ["revo", "tekcor", "kciuq", "revlis", "licnep", "ananab", "noom"], "حالة 4")
تأكد_يساوي(ف("kayak the radar kayak cloud jumps level rocket planet"), ["tenalp", "tekcor", "level", "duolc", "kayak", "radar", "kayak"], "حالة 5")
