# مثال 716953 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716953-words-hasa-tail-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown radar"), ["adar"], "حالة 2")
تأكد_يساوي(ف("fox over forest river summer"), [], "حالة 3")
تأكد_يساوي(ف("quick noon level silver eye jumps tree night"), [], "حالة 4")
تأكد_يساوي(ف("dog kayak lazy cloud data stone data"), ["azy", "ayak", "ata", "ata"], "حالة 5")
