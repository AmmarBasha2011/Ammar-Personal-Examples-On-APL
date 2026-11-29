# مثال 980770 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980770-words-nothe-stars-revorder.apl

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
    لو w != "the":
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon"), ["*noon*"], "حالة 2")
تأكد_يساوي(ف("eye river eye kayak"), ["*kayak*", "*eye*", "*river*", "*eye*"], "حالة 3")
تأكد_يساوي(ف("code level noon ocean rocket"), ["*rocket*", "*ocean*", "*noon*", "*level*", "*code*"], "حالة 4")
تأكد_يساوي(ف("item garden banana loop banana bridge"), ["*bridge*", "*banana*", "*loop*", "*banana*", "*garden*", "*item*"], "حالة 5")
