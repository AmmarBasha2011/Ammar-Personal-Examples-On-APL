# مثال 981102 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981102-words-manyv-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden bridge"), ["BRIDGE", "GARDEN"], "حالة 2")
تأكد_يساوي(ف("light jumps data pencil summer"), ["DATA", "PENCIL", "SUMMER"], "حالة 3")
تأكد_يساوي(ف("quick eye rocket river radar banana quick orange"), ["BANANA", "EYE", "ORANGE", "QUICK", "QUICK", "RADAR", "RIVER", "ROCKET"], "حالة 4")
تأكد_يساوي(ف("the stone cloud loop the light window"), ["CLOUD", "LOOP", "STONE", "WINDOW"], "حالة 5")
