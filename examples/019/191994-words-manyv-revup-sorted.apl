# مثال 191994 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191994-words-manyv-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye eye level"), ["EYE", "EYE", "LEVEL"], "حالة 2")
تأكد_يساوي(ف("lazy quick the ocean"), ["KCIUQ", "NAECO"], "حالة 3")
تأكد_يساوي(ف("level jumps item radar river"), ["LEVEL", "METI", "RADAR", "REVIR"], "حالة 4")
تأكد_يساوي(ف("dog pencil list market brown ocean"), ["LICNEP", "NAECO", "TEKRAM"], "حالة 5")
