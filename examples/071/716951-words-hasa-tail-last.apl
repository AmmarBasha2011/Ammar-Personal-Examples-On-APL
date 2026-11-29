# مثال 716951 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter hasa, map tail, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716951-words-hasa-tail-last.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox garden market"), "arket", "حالة 2")
تأكد_يساوي(ف("kayak quick dog moon"), "ayak", "حالة 3")
تأكد_يساوي(ف("ocean dog night brown purple cloud tent"), "cean", "حالة 4")
تأكد_يساوي(ف("night banana market eye night light jumps loop"), "arket", "حالة 5")
