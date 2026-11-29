# مثال 981277 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981277-words-manyv-stars-sorted.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange yellow"), ["*orange*", "*yellow*"], "حالة 2")
تأكد_يساوي(ف("code pencil tent the"), ["*code*", "*pencil*"], "حالة 3")
تأكد_يساوي(ف("loop over cloud silver pencil"), ["*cloud*", "*loop*", "*over*", "*pencil*", "*silver*"], "حالة 4")
تأكد_يساوي(ف("kayak pencil eye loop banana stone"), ["*banana*", "*eye*", "*kayak*", "*loop*", "*pencil*", "*stone*"], "حالة 5")
