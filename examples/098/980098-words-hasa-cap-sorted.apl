# مثال 980098 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980098-words-hasa-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange cloud stone"), ["Orange"], "حالة 2")
تأكد_يساوي(ف("forest rocket silver river kayak"), ["Kayak"], "حالة 3")
تأكد_يساوي(ف("tree moon fox night bridge"), [], "حالة 4")
تأكد_يساوي(ف("night radar forest tree level pencil jumps banana"), ["Banana", "Radar"], "حالة 5")
