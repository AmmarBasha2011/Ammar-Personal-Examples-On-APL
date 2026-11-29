# مثال 453978 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453978-words-hasa-stars-revorder.apl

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
تأكد_يساوي(ف("loop brown"), [], "حالة 2")
تأكد_يساوي(ف("list star jumps star"), ["*star*", "*star*"], "حالة 3")
تأكد_يساوي(ف("cloud level bridge list cloud stone forest"), [], "حالة 4")
تأكد_يساوي(ف("fox cloud data yellow item pencil night night bridge"), ["*data*"], "حالة 5")
