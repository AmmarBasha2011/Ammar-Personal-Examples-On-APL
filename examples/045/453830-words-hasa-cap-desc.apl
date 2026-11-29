# مثال 453830 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453830-words-hasa-cap-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer"), [], "حالة 2")
تأكد_يساوي(ف("lazy lazy banana rocket light purple"), ["Lazy", "Lazy", "Banana"], "حالة 3")
تأكد_يساوي(ف("pencil data brown apple market bridge"), ["Market", "Data", "Apple"], "حالة 4")
تأكد_يساوي(ف("orange level level jumps winter yellow forest code star"), ["Star", "Orange"], "حالة 5")
