# مثال 716956 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق حروف الكلمة مرتبة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map sortw, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716956-words-hasa-sortw-count.apl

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
    لو "a" في w:
      r.أضف("".ضم(sorted(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("banana market jumps"), 2, "حالة 2")
تأكد_يساوي(ف("river item radar over brown bridge"), 1, "حالة 3")
تأكد_يساوي(ف("item night purple silver winter jumps cloud"), 0, "حالة 4")
تأكد_يساوي(ف("night quick list cloud silver list bridge planet summer"), 1, "حالة 5")
