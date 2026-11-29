# مثال 190965 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف مع الطول، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map tag, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190965-words-hasa-tag-revorder.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog tent jumps"), [], "حالة 2")
تأكد_يساوي(ف("planet brown lazy over eye radar"), ["r5", "l4", "p6"], "حالة 3")
تأكد_يساوي(ف("lazy yellow radar quick moon cloud"), ["r5", "l4"], "حالة 4")
تأكد_يساوي(ف("dog rocket kayak summer ocean ocean loop winter tree"), ["o5", "o5", "k5"], "حالة 5")
