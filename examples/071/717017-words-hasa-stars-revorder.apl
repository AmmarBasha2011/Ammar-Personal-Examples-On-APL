# مثال 717017 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717017-words-hasa-stars-revorder.apl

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
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree cloud banana"), ["*banana*"], "حالة 2")
تأكد_يساوي(ف("pencil loop apple tree data apple"), ["*apple*", "*data*", "*apple*"], "حالة 3")
تأكد_يساوي(ف("fox lazy banana cloud banana planet loop quick"), ["*planet*", "*banana*", "*banana*", "*lazy*"], "حالة 4")
تأكد_يساوي(ف("radar kayak apple light data level night radar"), ["*radar*", "*data*", "*apple*", "*kayak*", "*radar*"], "حالة 5")
