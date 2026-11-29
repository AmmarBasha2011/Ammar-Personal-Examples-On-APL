# مثال 190909 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190909-words-hasa-two-join.apl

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
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox rocket"), "", "حالة 2")
تأكد_يساوي(ف("code banana bridge night banana radar"), "ba ba ra", "حالة 3")
تأكد_يساوي(ف("bridge dog the apple jumps loop ocean list"), "ap oc", "حالة 4")
تأكد_يساوي(ف("kayak quick apple silver over brown moon stone"), "ka ap", "حالة 5")
