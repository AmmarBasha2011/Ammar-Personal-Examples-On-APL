# مثال 716991 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter hasa, map revup, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716991-words-hasa-revup-last.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river item bridge"), "", "حالة 2")
تأكد_يساوي(ف("kayak market ocean orange market"), "TEKRAM", "حالة 3")
تأكد_يساوي(ف("yellow tree planet apple garden market market"), "TEKRAM", "حالة 4")
تأكد_يساوي(ف("the brown list noon orange tree night"), "EGNARO", "حالة 5")
