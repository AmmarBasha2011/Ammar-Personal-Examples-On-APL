# مثال 981223 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981223-words-manyv-sortw-sorted.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy level rocket"), ["cekort", "eellv"], "حالة 2")
تأكد_يساوي(ف("kayak yellow code pencil forest banana"), ["aaabnn", "aakky", "cdeo", "ceilnp", "eforst", "ellowy"], "حالة 3")
تأكد_يساوي(ف("quick yellow level brown market ocean moon"), ["aceno", "aekmrt", "cikqu", "eellv", "ellowy", "mnoo"], "حالة 4")
تأكد_يساوي(ف("cloud night planet yellow eye stone winter"), ["aelnpt", "cdlou", "eey", "einrtw", "ellowy", "enost"], "حالة 5")
