#!/usr/bin/env lua
local base_char,keywords=128,{"and","break","do","else","elseif","end","false","for","function","if","in","local","nil","not","or","repeat","return","then","true","until","while",}; function prettify(code) return code:gsub("["..string.char(base_char).."-"..string.char(base_char+#keywords).."]", 
	function (c) return keywords[c:byte()-base_char]; end) end return assert(loadstring(prettify[===[å o=require"re"
module(...,package.seeall)
â repeat_string(t,e)
ë string.rep(t,e)
Ü
â gcd(e,t)
ï e~=0 É
e,t=(t%e),e
Ü
ë t
Ü
â first_difference_string(t,a)
å o
à e=1,string.len(t)É
ä e>string.len(a)è string.sub(t,1,e)~=string.sub(a,1,e)í
o=e
Ç
Ü
Ü
ë o
Ü
â set_property(e,a,t)
à o,e ã pairs(e)É
e[a]=t
Ü
Ü
â warn(t,e)
ä e Å e.cross_ref í
å e=e.cross_ref
print(e.file..':'..e.line..' ('..e.at..')  Warning: '..t)
Ñ
print("Warning: "..t)
Ü
Ü
â copy_array(t)
å e={}
à a=1,#t É
e[a]=t[a]
Ü
ë e
Ü
â copy_table(t)
å e={}
à t,a ã pairs(t)É
e[t]=a
Ü
ë e
Ü
â deepcopy(t)
å a=type(t)
å e
ä a=='table'í
e={}
à t,a ã next,t,ç É
e[t]=deepcopy(a)
Ü
Ñ
e=t
Ü
ë e
Ü
â time_execution(a,e)
e=e è 1
å t=os.clock()
à e=1,e É
a()
Ü
å t=os.clock()-t
ë t/e
Ü
â rtrim(t)
å e=#t
ï e>0 Å t:find("^%s",e)É e=e-1 Ü
ë t:sub(1,e)
Ü
â verbose_table_print(o,e,a)
a=a è{}
e=e è 0
ä type(o)=="table"í
à o,t ã pairs(o)É
io.write(string.rep(" ",e))
ä type(t)=="table"Å é a[t]í
a[t]=ì
io.write(string.format("[%s] => table\n",tostring(o)));
io.write(string.rep(" ",e+4))
io.write("(\n");
table_print(t,e+7,a)
io.write(string.rep(" ",e+4))
io.write(")\n");
Ñ
io.write(string.format("[%s] => %s\n",
tostring(o),tostring(t)))
Ü
Ü
Ñ
io.write(o.."\n")
Ü
Ü
â table_print(o,e,t)
ä o==ç í
io.write('nil\n')
ë
Ü
t=t è{}
e=e è 0
ä type(o)=="table"í
à o,a ã pairs(o)É
io.write(string.rep(" ",e))
ä type(a)=="table"Å é t[a]í
t[a]=ì
io.write(string.format("%s = \n",tostring(o)));
io.write(string.rep(" ",e+4))
io.write("{\n");
table_print(a,e+7,t)
io.write(string.rep(" ",e+4))
io.write("}\n");
Ñ
io.write(string.format("%s=%s\n",
tostring(o),tostring(a)))
Ü
Ü
Ñ
io.write(o.."\n")
Ü
Ü
â table_str(e,i,a)
ä e==ç í
ë('nil')
Ü
å t={}
å o=a è{}
å a=i è 0
ä type(e)=="table"í
table.insert(t,'{')
å a={}
à e,t ã pairs(e)É
table.insert(a,e)
Ü
table.sort(a)
à i,a ã ipairs(a)É
å e=e[a]
ä type(e)=="table"Å é o[e]í
o[e]=ì
table.insert(t,string.format("%s=%s,",tostring(a),table_str(e,0,o)))
Ñ
table.insert(t,string.format("%s=%s,",tostring(a),tostring(e)))
Ü
Ü
table.insert(t,'}')
ë table.concat(t)
Ñ
ë tostring(value)
Ü
Ü
â invert_table(t)
å e={}
à t,a ã pairs(t)É
e[a]=t
Ü
ë e
Ü
â append_table(e,t)
à a,t ã ipairs(t)É
table.insert(e,t)
Ü
ë e
Ü
â split(t,e)
å i={}
å s="(.-)"..e
å a=1
å o,n,e=t:find(s,1)
ï o É
ä o~=1 è e~=""í
table.insert(i,e)
Ü
a=n+1
o,n,e=t:find(s,a)
Ü
ä a<=#t í
e=t:sub(a)
table.insert(i,e)
Ü
ë i
Ü
â is_in(t,e)
à a,e ã ipairs(e)É
ä t==e í
ë ì
Ü
Ü
ë á
Ü
â find_first_match(t,a)
å e
à o,t ã ipairs(t)É
e=ì
à a,o ã pairs(a)É
ä é t[a]è t[a]~=o í
e=á
Ü
Ü
ä e í
ë o
Ü
Ü
ë ç
Ü
â swap(e,t,a)
å o,i=e[t],e[a]
e[a]=o
e[t]=i
Ü
å n={'c','d','e','f','g','a','b'}
å i=
{
c={0,0,0,0,0,0,0},
g={0,0,0,1,0,0,0},
d={1,0,0,1,0,0,0},
a={1,0,0,1,1,0,0},
e={1,1,0,1,1,0,0},
b={1,1,0,1,1,1,0},
fs={1,1,1,1,1,1,0},
cs={1,1,1,1,1,1,1},
f={0,0,0,0,0,0,-1},
bb={0,0,-1,0,0,0,-1},
eb={0,0,-1,0,0,-1,-1},
ab={0,-1,-1,0,0,-1,-1},
db={0,-1,-1,0,-1,-1,-1},
gb={-1,-1,-1,0,-1,-1,-1},
cb={-1,-1,-1,-1,-1,-1,-1},
as={0,0,-1,0,0,0,0},
ds={0,0,-1,0,0,-1,-1},
gs={0,-1,-1,0,0,-1,-1},
fs={-1,-1,-1,0,-1,-1,-1},
bs={-1,-1,-1,-1,-1,-1,-1},
}
å e={[0]='b','c','d','e','f','g','a','b'}
å s=invert_table(e)
â nth_note_of_key(a,t)
å a=s[a]
ë e[(a+t)%7]
Ü
å s={maj=0,min=3,mix=5,dor=10,phr=8,lyd=7,loc=1}
â get_major_key(e)
å t={0,2,4,5,7,9,11}
à a,e ã ipairs(i[e])É
å e=t[a]+e
ä e<0 í
e=e+12
Ü
ä e>12 í
e=e-12
Ü
t[a]=e
Ü
ë t
Ü
â get_major_keys()
å e={}
à t,a ã pairs(i)É
e[t]=get_major_key(t)
Ü
ë e
Ü
â compute_mode(t)
å e={}
å a=all_note_table()
à a,o ã pairs(a)É
å t=canonical_note_name((o+t)%12)
e[a]=t
Ü
ë e
Ü
å a=o.compile([[
    key <- ( {:none: ('none') :} / {:pipe: ('hp' / 'Hp' / 'HP' ) :} / (
        {:root: ([a-gA-G]) 'b'? '#'? :}  
        (%s * {:mode: (mode %S*):}) ? 
        (%s * {:accidentals: (accidentals):}) ?         
         ({:clef:  ((%s + <clef>) +) -> {}   :})  ?           
        )) -> {} 
    clef <-  (({:clef: clefs :}  / clef_def /  middle  / transpose / octave / stafflines / custom )  ) 
    custom <- ([^:] + ':' [^=] + '=' [%S] +)
    clef_def <- ('clef=' {:clef: <clefs> :} [0-9] ? ({:plus8: (  '+8' / '-8' ) :})  ? ) 
    clefs <- ('alto' / 'bass' / 'none' / 'perc' / 'tenor' / 'treble' )
    middle <- ('middle=' {:middle: <number> :})
    transpose <- (('transpose='/'t=')  {:transpose: <number> :}) 
    octave <- ('octave=' {:octave: <number> :}) 
    stafflines <- ('stafflines=' {:stafflines: <number> :})
    number <- ( ('+' / '-') ? [0-9]+)
    mode <- ( ({'maj'}) / ({'aeo'}) / ({'ion'}) / ({'mix'}) / ({'dor'}) / ({'phr'}) / ({'lyd'}) /
          ({'loc'}) /  ({'exp'}) / ({'min'}) / {'m'}) 
    accidentals <- ( accidental (%s+ accidental) * ) -> {} 
    accidental <- ( {('^^' / '__' / '_' / '^' / '=')} (duration)? {[a-g]}  ) -> {} 
    duration <- ( (({:num: ([1-9] +) :}) ? ({:slashes: ('/' +)  :})?  ({:den: ((  [1-9]+  ) ) :})?))  -> {}

]])
â parse_key(t)
k=t:lower()
å e=a:match(k)
ä é e í
e={none='none'}
Ü
ä e.pipe í
e=a:match(t)
Ü
å t={}
å a
ä e.accidentals í
à o,e ã ipairs(e.accidentals)É
a=canonicalise_accidental(e)
table.insert(t,{note=e[3],accidental=a})
Ü
Ü
e.accidentals=t
ä e.clef Å e.clef.plus8 í
ä e.clef.plus8=='-8'í
e.clef.octave=(e.clef.octave è 0)+1
Ñ
e.clef.octave=(e.clef.octave è 0)-1
Ü
e.clef.plus8=ç
Ü
ä e.clef Å e.clef.t í
e.clef.transpose=e.clef.t
e.clef.t=ç
Ü
ë e
Ü
â notes_in_key(e)
å t={}
å a=get_major_key('c')
å o=create_key_structure(e)
å e=1
à i,o ã pairs(o)É
t[(a[e]+o)%12]=1
e=e+1
Ü
ë t
Ü
â key_semitones(e)
å o=create_key_structure(e)
å t={}
å e=0
å i=get_major_key('c')
à n,a ã ipairs(n)É
e=i[n]+o[a]
table.insert(t,e)
Ü
ë t
Ü
â create_key_structure(e)
å t={}
à e,a ã pairs(i['c'])É
t[n[e]]=a
Ü
ä e.none í
ë t
Ü
ä e.pipe í
à e,a ã pairs(i['c'])É
t[n[e]]=a
Ü
t['c']=1
t['g']=1
ë t
Ñ
å a=e.root
a=a:gsub('#','s')
ä e.mode í
ä e.mode=='aeo'è e.mode=='m'í
e.mode='min'
Ü
ä e.mode=='ion'í
e.mode='maj'
Ü
å t=a
ä s[e.mode]í
å e=compute_mode(s[e.mode])
a=e[a]
Ü
Ü
à a,e ã pairs(i[a])É
t[n[a]]=e
Ü
ä e.accidentals í
à a,e ã pairs(e.accidentals)É
ä e.accidental.num==0 í
t[e.note]=0
Ñ
t[e.note]=e.accidental.num/e.accidental.den
Ü
Ü
Ü
Ü
ë t
Ü
â add_section(e,t)
t=t è 1
ä é e.context.in_variant í
table.insert(e.context.pattern_map,{section=e.opus,repeats=t,variants={}})
Ñ
table.insert(e.context.pattern_map[#e.context.pattern_map].variants,e.opus)
Ü
e.opus={}
Ü
â start_new_part(e,t)
add_section(e,1)
e.context.part_map[e.context.current_part]=e.context.pattern_map
e.context.pattern_map={}
e.context.current_part=t
e.context.in_variant=ç
e.opus={}
reset_timing(e)
Ü
å a=0
å i={}
â copy_if_needed(e)
ä i[e]í ë copy_table(e)Ü
i[e]=ì
ë e
Ü
â append_with_copy(a,t)
å e=#a+1
à o=1,#t É
a[e]=copy_if_needed(t[o])
e=e+1
Ü
Ü
â start_variant_part(e,t)
å o=t.variant_range
ä é e.in_variant_part í
e.context.parent_part=e.context.current_part
e.in_variant_part=ì
Ü
å t=e.context.parent_part..'.'..a
start_new_part(e,t)
a=a+1
ä é e.context.part_map[e.context.parent_part].variants í
e.context.part_map[e.context.parent_part].variants={}
Ü
à o,a ã ipairs(o)É
e.context.part_map[e.context.parent_part].variants[a]=t
Ü
Ü
â expand_patterns(e)
å t={}
à a,e ã ipairs(e)É
à a=1,e.repeats É
append_with_copy(t,e.section)
ä#e.variants>=a í
append_with_copy(t,e.variants[a])
Ü
Ü
Ü
ë t
Ü
â compose_parts(e)
start_new_part(e,ç)
å a={}
ä e.context.part_sequence í
e.stream={}
à t ã e.context.part_sequence:gmatch"."É
ä e.context.part_map[t]í
å o=expand_patterns(e.context.part_map[t])
append_with_copy(e.stream,o)
ä é a[t]í
a[t]=1
Ñ
a[t]=a[t]+1
Ü
å a=a[t]
ä e.context.part_map[t].variants Å e.context.part_map[t].variants[a]í
å t=e.context.part_map[t].variants[a]
o=expand_patterns(e.context.part_map[t])
append_with_copy(e.stream,o)
Ü
Ü
Ü
Ñ
e.stream=expand_patterns(e.context.part_map['default'])
Ü
Ü
â parse_lyrics(e)
e=e:gsub('\\\\-','`')
e=rtrim(e)
å t=[[
    lyrics <- ( %s* (({:syl: <syllable> / '-' :} ? {:br: <break> :}) -> {} *)  {:syl: (<syllable>)  :} -> {} %s*) -> {}
    break <- ( ( %s +)  / ('-')  )
    
    syllable <- ( ([^%s-] +) )        
    ]]
å e=o.match(e,t)
ä é e í
ë{}
Ü
å o={}
å t
å a
å n=1
à e,i ã ipairs(e)É
å e=i.syl
e=e:gsub('`','-')
t=1
à e ã e:gmatch"_"É
t=t+1
Ü
ä string.sub(e,-1)=='|'í
a='bar'
Ñ
a=t
Ü
e=e:gsub('|','')
e=e:gsub('_','')
e=e:gsub('~',' ')
table.insert(o,{syllable=e,advance=n,br=i.br})
n=a
Ü
ë o
Ü
â expand_lyrics(e)
å t={}
à a,e ã ipairs(e)É
ä tonumber(e.advance)í
à e=1,tonumber(e.advance-1)É
table.insert(t,{syllable=ç,advance='note'})
Ü
table.insert(t,{syllable=e.syllable,advance='note'})
Ü
ä e.advance=='bar'í
table.insert(t,{syllable=ç,advance='bar'})
table.insert(t,{syllable=e.syllable,advance='note'})
Ü
Ü
ë t
Ü
â merge_lyrics(e)
å t=1
å o
å i
å â n(a)
ï t<=#e É
å o=e[t].token
t=t+1
ä o==a.advance í ë e[t-1]Ü
Ü
ë ç
Ü
à a,e ã ipairs(e)É
ä e.token=='note'í
e.note.lyrics={}
Ü
ä e.token=='words'í
å s=expand_lyrics(e.lyrics è{})
ä o==a-1 í
t=i
Ñ
i=t
Ü
à a,t ã ipairs(s)É
e=n(t)
ä e Å e.token=='note'í
e.note=copy_table(e.note)
å t=t.syllable
ä t Å t~='*'Å t~='-'í add_lyric_note(e.note,t)Ü
Ü
Ü
o=a
ä t<a í t=a Ü
Ü
Ü
Ü
â insert_lyrics(a)
å e
å t={}
à o=1,#a É
e=a[o]
ä e.event=='note'í
ä e.note.lyrics í
e.note.lyrics.index=(e.note.lyrics.index è 0)+1
å e=e.note.lyrics[e.note.lyrics.index]
ä e í
t[#t+1]={event='lyric',syllable=e}
Ü
Ü
Ü
t[#t+1]=e
Ü
ë t
Ü
å s=
{
["+2"]={0,2,},
["+3"]={0,4,},
["+4"]={0,6,},
["+b3"]={0,3,},
["5"]={0,7,},
["b5"]={0,6,},
["6sus4(-5)"]={0,6,9,},
["aug"]={0,4,8,},
["dim"]={0,3,6,},
["dim5"]={0,4,6,},
["maj"]={0,4,7,},
["min"]={0,3,7,},
["m"]={0,3,7,},
["sus2"]={0,2,7,},
["sus2sus4(-5)"]={0,2,6,},
["sus4"]={0,6,7,},
["6"]={0,4,7,9,},
["6sus2"]={0,2,7,9,},
["6sus4"]={0,6,7,9,},
["7"]={0,4,7,10,},
["7#5"]={0,4,8,10,},
["7b5"]={0,4,6,10,},
["7sus2"]={0,2,7,10,},
["7sus4"]={0,6,7,10,},
["add2"]={0,2,4,7,},
["add4"]={0,4,6,7,},
["add9"]={0,4,7,14,},
["dim7"]={0,3,6,9,},
["dim7susb13"]={0,3,9,20,},
["madd2"]={0,2,3,7,},
["madd4"]={0,3,6,7,},
["madd9"]={0,3,7,14,},
["mmaj7"]={0,3,7,11,},
["m6"]={0,3,7,9,},
["m7"]={0,3,7,10,},
["m7#5"]={0,3,8,10,},
["m7b5"]={0,3,6,10,},
["minadd2"]={0,2,3,7,},
["minadd4"]={0,3,6,7,},
["minadd9"]={0,3,7,14,},
["minmaj7"]={0,3,7,11,},
["min6"]={0,3,7,9,},
["min7"]={0,3,7,10,},
["min7#5"]={0,3,8,10,},
["min7b5"]={0,3,6,10,},
["maj7"]={0,4,7,11,},
["maj7#5"]={0,4,8,11,},
["maj7b5"]={0,4,6,11,},
["maj7sus2"]={0,2,7,11,},
["maj7sus4"]={0,6,7,11,},
["sus2sus4"]={0,2,6,7,},
["6/7"]={0,4,7,9,10,},
["6add9"]={0,4,7,9,14,},
["7s5b9"]={0,4,8,10,13,},
["7s9"]={0,4,7,10,15,},
["7s9b5"]={0,4,6,10,15,},
["7/11"]={0,4,7,10,18,},
["7/13"]={0,4,7,10,21,},
["7add4"]={0,4,6,7,10,},
["7b9"]={0,4,7,10,13,},
["7b9b5"]={0,4,6,10,13,},
["7sus4/13"]={0,6,7,10,21,},
["9"]={0,4,7,10,14,},
["dim9"]={0,3,6,9,13},
["9s5"]={0,4,8,10,14,},
["9b5"]={0,4,6,10,14,},
["9sus4"]={0,7,10,14,18,},
["m maj9"]={0,3,7,11,14,},
["mmaj9"]={0,3,7,11,14,},
["m6/7"]={0,3,7,9,10,},
["m6/9"]={0,3,7,9,14,},
["m7/11"]={0,3,7,10,18,},
["m7add4"]={0,3,6,7,10,},
["m9"]={0,3,7,10,14,},
["m9/11"]={0,3,10,14,18,},
["m9b5"]={0,3,6,10,14,},
["min maj9"]={0,3,7,11,14,},
["minmaj9"]={0,3,7,11,14,},
["min6/7"]={0,3,7,9,10,},
["min6/9"]={0,3,7,9,14,},
["min7/11"]={0,3,7,10,18,},
["min7add4"]={0,3,6,7,10,},
["min9"]={0,3,7,10,14,},
["min9/11"]={0,3,10,14,18,},
["min9b5"]={0,3,6,10,14,},
["maj6/7"]={0,4,7,9,11,},
["maj7/11"]={0,4,7,11,18,},
["maj7/13"]={0,4,7,11,21,},
["maj9"]={0,4,7,11,14,},
["maj9s5"]={0,4,8,11,14,},
}
â apply_inversion(e,a,o)
å t={}
å a=get_note_number(a)
ä e í
ä tonumber(e)í
ä e<#o í
e=(o[tonumber(e)+1]+a)%12
Ñ
e=ç
Ü
Ñ
e=get_note_number(e)
Ü
Ü
à i,o ã ipairs(o)É
ä e Å e==(o+a)%12 í
table.insert(t,o+a-12)
e=ç
Ñ
table.insert(t,o+a)
Ü
Ü
ä e í
table.insert(t,e-12)
Ü
ë t
Ü
å a=o.compile([[
        chord <- ({:root: root :} ({:type: [^/%s] +:}) ? ('/' {:inversion: (<root>/[1-3]) :}) ?) -> {}
        root <- (([a-g] ('b' / '#') ?) / (<numeral>))
        numeral <- ('iii' / 'ii' / 'iv' / 'vii' / 'vi' / 'v' / 'i') 
    ]])
â parse_chord(e)
e=string.lower(e)
å e=a:match(e)
ä é e è é e.root í
ë ç
Ü
e.root=e.root:gsub('#','s')
å t
ä e.inversion í
ä tonumber(e.inversion)í
t=tonumber(e.inversion)
Ñ
t=canonical_note_name(get_note_number(e.inversion))
Ü
Ü
ë{chord_type=e.type è'maj',root=e.root,inversion=t,original_type=e.type}
Ü
å n={iii=3,ii=2,i=1,iv=4,v=5,vi=6,vii=7}
â get_chord_notes(t,h,r)
å e
å o,a
å i
å i
ä n[t.root]í
a=n[t.root]
i=key_semitones(r)
o=canonical_note_name(i[a])
ä a==2 è a==3 è a==6 í
e=t.original_type è'min'
ä e=='7'í e='m7'Ü
ä e=='9'í e='m9'Ü
Ö a==7 í
e=t.original_type è'dim'
ä e=='7'í e='dim7'Ü
ä e=='9'í e='dim9'Ü
Ñ
e=t.original_type è'maj'
Ü
Ñ
o=t.root
e=t.original_type è'maj'
Ü
å e=h[e]è s[e]
ä é e í ë ç Ü
å e=apply_inversion(t.inversion,o,e)
ë e
Ü
â transpose_chord(e,t)
e.root=transpose_note_name(e.root,t)
ä e.inversion í
e.inversion=transpose_note_name(e.inversion,t)
Ü
ë e
Ü
â is_chord(e)
ä parse_chord(e)í
ë ì
Ñ
ë á
Ü
Ü
â voice_chord(a,e)
å e=e è 5
å t=e*12
å e={}
table.sort(a)
à o,a ã ipairs(a)É
table.insert(e,a+t)
Ü
å a=a[1]
table.insert(e,a+t-12)
table.insert(e,a+t+12)
table.insert(e,a+t+24)
ë e
Ü
â test_chords()
å e={'Gm','G','F#min7','dM9','bbmin','Dmin/F','Cmaj/E','Cmaj/F'}
à t,e ã ipairs(e)É
print(e)
table_print(voice_chord(create_chord(e),5))
print()
Ü
Ü
â time_stream(n)
å a=0
å r=á
å s,h
å o=1
å l=1
å d=0
å e
å i=1
å t
à u=1,#n É
e=n[u]
t=e.event
e.t=a
e.metric_t=i
ä t=='bar'í
d=e.t
o=o+1
l=e.bar.meeasure
e.bar.play_measure=o
i=o
Ü
ä t=='overlay'í
a=d
Ü
å n=0
ä t=='rest'è t=='note'í
n=e.note.play_duration
ä é r í
a=a+n
i=i+e.note.play_bars
Ñ
ä n>s í
s=n
h=e.note.play_bars
Ü
Ü
Ü
e.duration=n
ä t=='chord_begin'í
r=ì
s=0
h=0
Ü
ä t=='chord_end'í
r=á
a=a+s
i=o+h
Ü
Ü
Ü
â get_note_stream(i,e)
å t={}
å a={}
å o=e è 1
à i,e ã ipairs(i)É
ä e.event=='note'í
ä é a[e.note.play_pitch]í
table.insert(t,{event='note_on',t=e.t,pitch=e.note.play_pitch,channel=o})
a[e.note.play_pitch]=ì
Ü
ä é e.note.tie í
table.insert(t,{event='note_off',t=e.t+e.duration-1,pitch=e.note.play_pitch,channel=o})
a[e.note.play_pitch]=á
Ü
Ü
Ü
ë t
Ü
â print_notes(t)
å e={}
à a,t ã ipairs(t)É
ä t.event=='note'í
table.insert(e,t.note.pitch.note)
Ü
ä t.event=='rest'í
table.insert(e,'~')
Ü
ä t.event=='bar'í
table.insert(e,'|')
Ü
ä t.event=='split_line'í
table.insert(e,'\n')
Ü
Ü
print(table.concat(e))
Ü
â print_lyrics_notes(e)
å t={}
à a,e ã ipairs(e)É
ä e.event=='lyric'í
table.insert(t,' "'..e.syllable..'" ')
Ü
ä e.event=='note'í
table.insert(t,e.note.pitch.note)
Ü
ä e.event=='rest'í
table.insert(t,'~')
Ü
ä e.event=='bar'í
table.insert(t,'|')
Ü
ä e.event=='split_line'í
table.insert(t,'\n')
Ü
Ü
print(table.concat(t))
Ü
â filter_event_stream(t,e)
å a={}
ä#t=={}í
ë{}
Ü
ä type(e)=='string'í
à o,t ã ipairs(t)É
ä t.event==e í
table.insert(a,t)
Ü
Ü
Ü
ä type(e)=='table'í
à o,t ã ipairs(t)É
à o,e ã ipairs(e)É
ä t.event==e í
table.insert(a,t)
Ü
Ü
Ü
Ü
ë a
Ü
â duration_stream(e)
ä#e==0 í
ë 0
Ü
å t=e[#e].t
ä e[#e].duration í
t=t+e[#e].duration
Ü
ë t
Ü
â start_time_stream(e)
ä#e==0 í
ë 0
Ü
ë e[1].t
Ü
â zero_time_stream(e)
ä#e=={}í
ë{}
Ü
å t=e[1].t
à a,a ã ipairs(e)É
e.t=e.t-t
Ü
Ü
â render_grace_notes(e)
å o={}
à e,t ã ipairs(e)É
ä t.event=='note'Å t.note.grace í
å e=t.note.grace.sequence
å a=0
à e,i ã ipairs(e)É
å e=i.play_duration/4
table.insert(o,{event='note',t=a+t.t,duration=e,note=i})
a=a+e
Ü
å e=t
e.duration=e.duration-a
ä e.duration<=0 í
e.duration=1
Ü
e.t=e.t+a
table.insert(o,e)
Ñ
table.insert(o,t)
Ü
Ü
ë o
Ü
â trim_event_stream(e,n,t,s)
ä#e=={}í
ë{}
Ü
å a={}
t=t è ç
s=s è duration_stream(e)
à o,e ã ipairs(e)É
å i=e.t
å o=e.t
ä e.event=='note'è e.event=='rest'í
o=e.t+e.duration
Ü
å i=(i>=t Å i<=s)
å o=(o>=t Å o<=s)
ä n=='any'í
ä i è o í
table.insert(a,e)
Ü
Ü
ä n=='starts'í
ä i í
table.insert(a,e)
Ü
Ü
ä n=='ends'í
ä o í
table.insert(a,e)
Ü
Ü
ä n=='within'í
ä i Å o í
table.insert(a,e)
Ü
Ü
ä n=='trim'í
ä i è o í
å e=deepcopy(e)
ä i Å é o í
e.duration=s-e.t
Ü
ä o Å é i í
e.duration=(e.t+e.duration)-t
e.t=t
Ü
table.insert(a,e)
Ü
Ü
Ü
ë a
Ü
â transpose_stream(e,t)
à a,e ã ipairs(e)É
ä e.event=='note'í
e.pitch=e.pitch+t
Ü
Ü
Ü
â time_stretch_stream(t,a)
à t,e ã ipairs(t)É
ä e.event.duration í
e.duration=e.duration*a
Ü
Ü
time_stream(t)
Ü
â note_stream_to_opus(e)
table.sort(e,â(t,e)ë t.t<e.t Ü)
å t=0
å o={}
å a
à i,e ã ipairs(e)É
a=(e.t-t)/1e3
table.insert(o,{e.event,a,e.channel è 1,e.pitch,e.velocity è 127})
t=e.t
Ü
ë o
Ü
â get_chord_stream(e,i)
å o={}
å t={}
å a
å n=channel è 1
i=i è 5
å s
à h,e ã ipairs(e)É
ä(e.event=='note'Å e.note.chord)è e.event=='chord'í
å h=e.note.chord è e.chord
a=e.t
à e,e ã ipairs(t)É
table.insert(o,{event='note_off',t=a,n})
t={}
Ü
s=voice_chord(get_chord_notes(h),i)
à i,e ã ipairs(s)É
table.insert(o,{event='note_on',t=a,pitch=e,n})
t[e]=ì
Ü
Ü
Ü
à e,e ã ipairs(t)É
table.insert(o,{event='note_off',t=a,channel=n})
t={}
Ü
ë o
Ü
â merge_streams(t)
å e={}
à a,t ã pairs(t)É
append_table(e,t)
Ü
table.sort(e,â(t,e)ë t.t<e.t Ü)
ë e
Ü
â stream_to_opus(a,e)
e=e è 41
å t=0
å a=get_note_stream(a,t)
å e={
1e3,
{
{'set_tempo',0,1e6},
{'patch_change',0,t,e},
},
}
append_table(e[2],note_stream_to_opus(a))
ë e
Ü
â song_to_opus(n,t)
t=t è{}
å a=0
å i={}
å e={1e3,
{
{'set_tempo',0,1e6},
{'patch_change',0,1,1},
},
}
å o=0
à a,i ã pairs(n.voices)É
ä t[a]í
table.insert(e[2],{'patch_change',0,a,t[a]})
Ñ
table.insert(e[2],{'patch_change',0,o,1})
Ü
o=o+1
Ü
à t,e ã pairs(n.voices)É
append_table(i,get_note_stream(e.stream,a))
a=a+1
Ü
append_table(e[2],note_stream_to_opus(i))
ë e
Ü
â make_midi_from_stream(a,e)
å t=require'MIDI'
å a=stream_to_opus(a)
å e=assert(io.open(e,'wb'))
e:write(t.opus2midi(a))
e:close()
Ü
â make_midi(e,o)
å a=require'MIDI'
å t=song_to_opus(e)
å e=assert(io.open(o,'wb'))
e:write(a.opus2midi(t))
e:close()
Ü
å e={
'C,,,','D,,,','E,,,','F,,,','G,,,','A,,,','B,,,',
'C,,','D,,','E,,','F,,','G,,','A,,','B,,',
'C,','D,','E,','F,','G,','A,','B,',
'C','D','E','F','G','A','B',
'c','d','e','f','g','a','b',
"c'","d'","e'","f'","g'","a'","b'",
"c''","d''","e''","f''","g''","a''","b''",
"c'''","d'''","e'''","f'''","g'''","a'''","b'''"
}
å a=invert_table(e)
â transpose_note(o,t)
ë e[a[o]+t]
Ü
â transpose_macro(a,t,e)
å a=a:gsub('n',t)
å e=e:gsub('([h-zH-Z])',â(e)
e=string.lower(e)
relative=string.byte(e)-string.byte('n')
ë transpose_note(t,relative)
Ü)
ë{lhs=a,rhs=e}
Ü
â apply_macros(t,e)
à a,t ã ipairs(t)É
e=e:gsub(t.lhs,t.rhs)
Ü
ë e
Ü
å e=o.compile([[
    macro <- (%s * ({:lhs: [^=%s] + :}) %s * '=' %s * ({:rhs: ([^%nl] *) :})) -> {} 
    ]])
â parse_macro(t)
å e=e:match(t)
ë e
Ü
å a={}
â apply_directive(t,e,o)
ä a[e]í
a[e].fn(t,e,o,a[e].user)
Ü
ä t.context í
t.context.directives[e]=t.context.directives[e]è{}
table.insert(t.context.directives[e],o)
Ü
Ü
â register_directive(t,e,i,o)
a[t]={fn=e,parse=i,user=o}
Ü
â inject_tokens(t,e)
à a,e ã ipairs(e)É
table.insert(t.token_stream,e)
Ü
Ü
â inject_events(t,e)
à a,e ã ipairs(e)É
table.insert(t.opus,e)
Ü
Ü
â parse_directive(e)
å t=[[
    directives <- (%s * ({:directive: %S+ :} ) %s+ ?  {:arguments: ( ({%S+} %s +) * {%S+}  )? -> {}  :} )  -> {}
    ]]
å e=o.match(e,t)
ä e Å a[e.directive]Å a[e.directive].parse í
ë ì,e
Ñ
ë á,e
Ü
Ü
å e={key='K'
,title='T'
,ref='X'
,area='A'
,book='B'
,composer='C'
,discography='D'
,extended='E'
,file='F'
,group='G'
,history='H'
,instruction='I'
,length='L'
,meter='M'
,macro='m'
,notes='N'
,origin='O'
,parts='P'
,tempo='Q'
,rhythm='R'
,remark='r'
,source='S'
,symbol_line='s'
,user='U'
,voice='V'
,words='w'
,end_words='W'
,transcriber='Z'
,continuation='+'
}
å n=invert_table(e)
å e=o.compile(
[[
    parts <- (part +) -> {}
    part <- ( ({element}  / ( '(' part + ')' ) )  {:repeat: [0-9]* :}) -> {}    
    element <- [A-Za-z]    
    ]])
â parse_parts(t)
å e=e:match(t)
ë e
Ü
å a=o.compile([[
    voice <- (({:id: [%S]+ :}) %s * {:specifiers: (<specifier> *) -> {} :}) -> {}
    specifier <- (%s * {:lhs: ([^=] +) :} + '=' {:rhs: [^%s]* :}) -> {} 
    ]])
â parse_voice(e)
å e=a:match(e)
ë e
Ü
â expand_parts(o)
å e=o['repeat']
å t
ä é e è e==''í
t=1
Ñ
t=e+0
Ü
å a=''
å e=''
å i,i
à a,t ã ipairs(o)É
ä type(t)=="string"í
e=e..t
Ñ
e=e..expand_parts(t)
Ü
Ü
à t=1,t É
a=a..e
Ü
ë a
Ü
â text_token(e,a,t)
ë{token='field_text',name=t,content=e}
Ü
â key_token(t,e)
e.parse.found_key=ì
ë{token='key',key=parse_key(t)}
Ü
â length_token(e,t)
ë{token='note_length',note_length=parse_length(e)}
Ü
â tempo_token(e,t)
å e=parse_tempo(e)
ä e í
ë{token='tempo',tempo=e}
Ü
Ü
â words_token(e,t)
å e=parse_lyrics(e)
t.parse.last_lyrics=e
ä e í
ë{token='words',lyrics=e}
Ü
Ü
â instruction_token(e,t)
å a,e=parse_directive(e)
ä e í
ä a Å é t.parse.no_expand í
apply_directive(t,e.directive,e.arguments)
Ñ
ë{token='instruction',directive=e}
Ü
Ü
Ü
â voice_token(t,a)
å e=parse_voice(t)
ä e í
ä a.parse.in_header í
ë{token='voice_def',voice=e}
Ñ
ë{token='voice_change',voice=parse_voice(t)}
Ü
Ü
Ü
â user_token(e,t)
ä t.parse.no_expand í
ë{token='field_text',name='user',content=e}
Ñ
å e=parse_macro(e)
ä e í
ä e.rhs=='!nil!'í
e.rhs=ç
Ü
t.parse.user_macros[e.lhs]=e.rhs
Ü
Ü
Ü
â parts_token(t,e)
ä e.parse.in_header í
å e=t:gsub('\\.','')
e=parse_parts(t)
ä e í
ë{token='parts',parts=e}
Ü
Ñ
å e=t:gsub('%s','')
e=e:gsub('\\.','')
e=string.sub(e,1,1)
ë{token='new_part',part=e}
Ü
Ü
â meter_token(e,t)
ë{token='meter',meter=parse_meter(e)}
Ü
â macro_token(e,t)
ä t.parse.no_expand í
ë{token='field_text',name='macro',content=e}
Ñ
å e=parse_macro(e)
ä o.find(e.lhs,"'n'")í
å a={'a','b','c','d','e','f','g'}
å o
à o,a ã ipairs(a)É
table.insert(t.parse.macros,transpose_macro(e.lhs,a,e.rhs))
table.insert(t.parse.macros,transpose_macro(e.lhs,string.upper(a),e.rhs))
Ü
Ñ
table.insert(t.parse.macros,e)
Ü
Ü
Ü
â symbol_line_token(t,e)
e.parse.last_symbol_line=parse_symbol_line(t)
ë{token='symbol_line',symbol_line=e.parse.last_symbol_line}
Ü
â continuation_token(t,e)
å a={'length','tempo','parts','meter','words','key','symbol_line','macro','user','voice','instruction'}
ä e.parse.last_field í
ä é is_in(e.parse.last_field,a)í
ë{token='append_field_text',name=e.parse.last_field,content=t}
Ü
ä e.parse.last_field=='words'í
å t=parse_lyrics(t)
à a,t ã ipairs(t)É
table.insert(e.parse.last_lyrics,t)
Ü
Ü
ä e.parse.last_field=='symbol_line'í
å t=parse_symbol_line(t)
à a,t ã ipairs(t)É
table.insert(e.parse.last_symbol_line,t)
Ü
Ü
Ü
Ü
å h={key=key_token
,title=text_token
,ref=text_token
,area=text_token
,book=text_token
,composer=text_token
,discography=text_token
,extended=text_token
,file=text_token
,group=text_token
,history=text_token
,instruction=instruction_token
,length=length_token
,meter=meter_token
,macro=macro_token
,notes=text_token
,origin=text_token
,parts=parts_token
,tempo=tempo_token
,rhythm=text_token
,remark=text_token
,source=text_token
,symbol_line=symbol_line_token
,user=user_token
,voice=voice_token
,words=words_token
,end_words=text_token
,transcriber=text_token
,continuation=continuation_token
}
â scan_metadata(t)
å e={}
å a
à o,t ã ipairs(split(t,'\n'))É
å o,t=t:match('^([%a\\+]):([^]:[|]?.*)')
ä o í
field_name=n[o]
ä field_name í
ä field_name=='continuation'Å a í
e[field_name][#e[field_name]]=e[field_name][#e[field_name]]..t
Ñ
e[field_name]=e[field_name]è{}
table.insert(e[field_name],t)
a=field_name
Ü
Ü
Ü
Ü
ë e
Ü
â parse_field(i,t,s,e)
å a,a,e
å o,a=i:match('^([%a\\+]):([^]:[|]?.*)')
ä é o í
ä t.parse.in_header í
ä t.parse.strict í
warn("Bare metadata line in header.")
Ü
e='continuation'
a=i
Ñ
ë
Ü
Ñ
e=n[o]
ä é e í ë Ü
Ü
å a=h[e](a,t,e)
ä a í
ä e~='continuation'í t.parse.last_field=e Ü
a.inline=s
a.is_field=ì
Ü
ë a
Ü
â parse_range_list(e)
å e=e
assert(#e>0,"Range could not be parsed in bar variant.")
å o={}
å a={}
å t
à i,e ã ipairs(e)É
ä#e==1 í
t=tonumber(e[1])
ä é a[t]í
table.insert(o,t)
a[t]=ì
Ü
Ü
ä#e==2 í
à e=e[1]+0,e[2]+0 É
ä é a[e]í
table.insert(o,e)
a[e]=ì
Ü
Ü
Ü
Ü
table.sort(o)
ë o
Ü
â parse_variant(e,t)
e.variant_range=parse_range_list(e.variant_range)
ë e
Ü
â parse_bar(a,e)
å e=a
ä e.mid_repeat í
e.end_reps=e.mid_repeat[2]-e.mid_repeat[1]
e.start_reps=e.mid_repeat[4]-e.mid_repeat[3]
Ö e.end_repeat í
e.end_reps=e.end_repeat[2]-e.end_repeat[1]
Ö e.thickthin è e.thinthick è e.double í
e.end_reps=0
e.end_repeat=ì
Ö e.start_repeat í
e.start_reps=e.start_repeat[2]-e.start_repeat[1]
Ö e.just_colons í
å t=e.just_colons[2]-e.just_colons[1]
assert(t%2==0,"Bad number of colons in :: repeat bar.")
e.start_reps=t/2
e.end_reps=t/2
e.mid_repeat=e.just_colons
e.just_colons=ç
Ü
å o={'mid_repeat','end_repeat','start_repeat','variant',
'plain','double','thickthin','thinthick'}
å t={}
à a=1,#o É
å a=o[a]
ä e[a]í
t.type=a
Ü
Ü
assert(t.type,"Bar parsed incorrectly.")
ä a.variant_range í
t.variant_range=parse_range_list(a.variant_range)
Ü
t.end_reps=e.end_reps
t.start_reps=e.start_reps
ë t
Ü
â compute_pitch(a,e)
å e=e.context
å t=a.pitch
ä a.rest è a.measure_rest è a.space í
ë ç
Ü
å o
ä e.key.none è e.propagate_accidentals=='not'í
o=t.accidental è{num=0,den=0}
Ñ
å a
ä e.propagate_accidentals=='octave'í
a=t.octave..t.note
Ñ
a=t.note
Ü
ä t.accidental í
e.accidental[a]=t.accidental
o=t.accidental
Ñ
o=e.accidental[a]
Ü
Ü
å t
t=midi_note_from_note(e.key_mapping,a,o)
t=t+e.global_transpose+e.voice_transpose
ë t
Ü
â compute_bar_length(e)
å t=e.context.note_length è e.context.default_note_length
ë(e.context.meter.num/e.context.meter.den)*t*e.context.timing.base_note_length*1e6
Ü
â compute_duration(i,a)
å e=a.context.timing
å o=i.duration
å n=a.context.meter
ä i.space í ë 0,0,0 Ü
å t=o.num/o.den
ä i.measure_rest í
å e=compute_bar_length(a)*t
ë e,t*n.num,t
Ü
å i=1
å s=1
å h=1
å r=1
ä e.prev_broken_note í
r=e.prev_broken_note
Ñ
r=1
Ü
ä o.broken í
i=math.pow(a.context.broken_ratio,math.abs(o.broken))
ä o.broken<0 í
s=1/i
h=1+1-(1/i)
Ñ
s=1+1-(1/i)
h=(1/i)
Ü
e.prev_broken_note=h
Ñ
e.prev_broken_note=1
Ü
å o=t*s*r*e.triplet_compress
t=o*e.base_note_length*1e6
å e=a.context.note_length è a.context.default_note_length
å e=o/e
å a=e*n.den/n.num
ë t,e,a
Ü
â expand_grace(e,a)
å o=deepcopy(e.context.timing)
e.context.timing.prev_broken_note=1
reset_triplet_state(e)
å t={}
à o,a ã ipairs(a)É
compile_note(a,e)
table.insert(t,a)
Ü
e.context.timing=o
ë t
Ü
â compile_note(e,t)
å n=compute_pitch(e,t)
å o,i,a=compute_duration(e,t)
ä e.grace í
e.grace.sequence=expand_grace(t,e.grace)
Ü
e.play_pitch=n
e.play_duration=o
e.play_notes=i
e.play_bars=a
e.play_bar_time=t.context.timing.bar_time
update_tuplet_state(t)
t.context.timing.bar_time=t.context.timing.bar_time+e.play_bars
ë e
Ü
â insert_note(e,t,a,o)
e=compile_note(e,t)
ä e.chord í
å e={event='chord',chord=e.chord,token_index=a}
e.chord.notes=get_chord_notes(e.chord,{},t.context.key)
t.opus[#t.opus+1]=e
Ü
ä e.text í
à o,e ã ipairs(e.text)É
å e={event='text',text=e,token_index=a}
t.opus[#t.opus+1]=e
Ü
Ü
ä e.play_pitch==ç í
ä e.play_duration>0 í
t.opus[#t.opus+1]={event='rest',note=e,token_index=a,abc=o}
Ü
Ñ
t.opus[#t.opus+1]={event='note',note=e,token_index=a,abc=o}
Ü
Ü
å s={key='K'
,title='T'
,ref='X'
,area='A'
,book='B'
,composer='C'
,discography='D'
,extended='E'
,file='F'
,group='G'
,history='H'
,instruction='I'
,length='L'
,meter='M'
,macro='m'
,notes='N'
,origin='O'
,parts='P'
,tempo='Q'
,rhythm='R'
,remark='r'
,source='S'
,symbolline='s'
,user='U'
,voice='V'
,words='w'
,end_words='W'
,transcriber='Z'
,continuation='+'
}
å h=invert_table({
['~']='!roll!',
['.']='!staccato!',
H='!fermata!',
L='!accent!',
M='!lowermordent!',
O='!coda!',
P='!uppermordent!',
S='!segno!',
T='!trill!',
u='!upbow!',
v='!downbow!'
}
)
â abc_meter(t)
å e=''
ä t.num==0 Å t.den==0 í
ë'M:none'
Ü
ä#t.emphasis==1 í
e=t.num
Ñ
å a=0
e='('
à o,t ã ipairs(t.emphasis)É
ä o~=1 í
e=e..(t-a)..'+'
a=t
Ü
Ü
e=e..(t.num-a)..')'
Ü
å e=string.format('M:%s/%s',e,t.den..'')
ë e
Ü
â abc_tempo(t)
å e=''
ä é t[1]í
e=''..t.tempo_rate
Ñ
à a,t ã ipairs(t)É
e=e..string.format('%s/%s ',t.num..'',t.den..'')
Ü
e=string.sub(e,1,-2)
e=e..'='..t.tempo_rate
Ü
ä t.name í
e=e..' "'..t.name..'"'
Ü
ë string.format('Q:%s',e)
Ü
â abc_key(e)
å t=''
å o=''
ä e.none í
ë'K:none'
Ü
ä e.pipe í
ë'K:'..e.pipe
Ü
å a=string.upper(string.sub(e.root,1,1))..string.sub(e.root,2,-1)
a=a:gsub('s','#')
ä e.mode í
a=a..e.mode
Ü
ä e.accidentals í
o=''
à t,e ã ipairs(e.accidentals)É
o=o..' '..abc_accidental(e.accidental)..e.note
Ü
Ü
ä e.clef í
t=' '
ä e.clef.clef í
t=t..e.clef.clef
Ü
à e,a ã pairs(e.clef)É
ä e~='clef'í
t=t..string.format(' %s=%s',e,a..'')
Ü
Ü
Ü
ë string.format('K:%s%s%s',a,o,t)
Ü
â abc_part_string(e)
å t=''
à a,e ã ipairs(e)É
ä type(e[1])=='string'í
t=t..e[1]
Ü
ä type(e[1])=='table'í
t=t..'('..abc_part_string(e)..')'
Ü
ä e['repeat']Å string.len(e['repeat'])>0 Å(0+e['repeat'])>1 í
t=t..e['repeat']
Ü
Ü
ë t
Ü
â abc_parts(e)
ë'P:'..abc_part_string(e)
Ü
â abc_note_length(e)
ë'L:1/'..e
Ü
â abc_lyrics(o)
å t={}
å e
à n,i ã ipairs(o)É
å a=i.syllable
a=a:gsub(' ','~')
a=a:gsub('-','\\-')
table.insert(t,a)
ä#o>n í
e=o[n+1].advance
Ñ
e=1
Ü
ä e í
ä e=='bar'í
table.insert(t,'|')
Ö e>1 í
à e=2,e É
table.insert(t,'_')
Ü
Ü
Ü
table.insert(t,i.br)
Ü
ë'w:'..table.concat(t)
Ü
â abc_voice(t)
å e='V:'..t.id
à a,t ã ipairs(t.specifiers)É
e=e..' '..t.lhs..'='..t.rhs
Ü
ë e
Ü
â abc_new_part(e)
ë'P:'..e
Ü
â abc_symbol_line(t)
å e={}
à a,t ã ipairs(t)É
ä t.type=='spacer'í
table.insert(e,'*')
Ö t.type=='bar'í
table.insert(e,'|')
Ö t.type=='decoration'í
table.insert(e,t.decoration)
Ö t.type=='chord_text'í
table.insert(e,t.chord_text)
Ü
table.insert(e,' ')
Ü
ë's:'..string.sub(table.concat(e),1,-2)
Ü
â abc_directive(e,a)
å o={'abc-charset','abc-version','abc-include','abc-creator'}
å t
ä é e í
ë''
Ü
ä is_in(e.directive,o)è a í
t='I:'..e.directive
Ñ
t='%%'..e.directive
Ü
à a,e ã ipairs(e.arguments)É
t=t..' '..e
Ü
ë t
Ü
â abc_field(e,a)
å t
ä e.token=='append_field_text'í
t='+'..':'..e.content
Ü
ä e.token=='field_text'í
t=s[e.name]..':'..e.content
Ü
ä e.token=='meter'í
t=abc_meter(e.meter)
Ü
ä e.token=='voice_def'è e.token=='voice_change'í
t=abc_voice(e.voice)
Ü
ä e.token=='key'í
t=abc_key(e.key)
Ü
ä e.token=='tempo'í
t=abc_tempo(e.tempo)
Ü
ä e.token=='instruction'í
t=abc_directive(e.directive,e.inline)
Ü
ä e.token=='parts'í
t=abc_parts(e.parts)
Ü
ä e.token=='new_part'í
t=abc_new_part(e.part)
Ü
ä e.token=='symbol_line'í
t=abc_symbol_line(e.symbol_line)
Ü
ä e.token=='words'í
t=abc_lyrics(e.lyrics)
Ü
ä e.token=='note_length'í
t=abc_note_length(e.note_length)
Ü
ä t í
ä a í
ë'['..t..']'
Ñ
ë t..'\n'
Ü
Ü
ë ç
Ü
â abc_triplet(e)
å t
å a={-1,3,2,3,-1,2,-1,3,-1}
t='('..e.p
å o=e.r Å e.r~=e.p
å a=e.q Å(a[e.p]~=e.q)
ä a è o í
t=t..':'
ä a í
t=t..e.q
Ü
Ü
ä o í
t=t..':'..e.r
Ü
ë t
Ü
â abc_accidental(e)
å t=''
ä e í
å e=e
ä e í
ä e.den==0 è e.num==0 í
t='='
Ö e.den==1 í
ä e.num==1 í
t='^'
Ö e.num==-1 í
t='_'
Ö e.num==2 í
t='^^'
Ö e.num==-2 í
t='__'
Ñ
ä e.num>0 í
t='^'..e.num
Ñ
t='_'..-e.num
Ü
Ü
Ñ
ä math.abs(e.num)~=1 í
ä e.num+0<0 í
t=-e.num
Ñ
t=e.num
Ü
Ü
ä tonumber(e.num)<0 í
t='_'..t..'/'..e.den
Ñ
t='^'..t..'/'..e.den
Ü
Ü
Ü
Ü
ë t
Ü
â abc_pitch(a)
å e=a.note
ä a.octave í
å t=a.octave
ä t<1 í
e=string.upper(a.note)
t=t+1
Ü
ä t>1 í
e=e..string.rep("'",t-1)
Ü
ä t<1 í
e=e..string.rep(',',1-t)
Ü
Ü
e=abc_accidental(a.accidental)..e
ë e
Ü
â abc_duration(e)
å t
ä e.num==1 Å e.den==1 í
t=''
Ö e.num~=1 Å e.den==1 í
t=e.num
Ö e.num==1 Å e.den~=1 í
t=string.format('/%d',e.den)
Ñ
t=string.format('%d/%d',e.num,e.den)
Ü
ä e.den==2 Å e.num==1 í
t='/'
Ü
ä e.broken<0 í
t=t..string.rep('<',-e.broken)
Ü
ä e.broken>0 í
t=t..string.rep('>',e.broken)
Ü
ë t
Ü
â abc_note_def(e)
å t=''
ä e.measure_rest í
ä e.duration.num==1 Å e.duration.den==1 í
ë'Z'
Ñ
ä e.duration.den==1 í
ë'Z'..e.duration.num
Ñ
ë'Z'..e.duration.den..'/'..e.duration.num
Ü
Ü
Ü
ä e.space í
ë'y'
Ü
ä e.rest í
t='z'
Ñ
t=abc_pitch(e.pitch)
Ü
t=t..abc_duration(e.duration)
ë t
Ü
â abc_chord(e)
å t=chord_case(e.root)
ä e.chord_type~='maj'í
t=t..string.lower(e.chord_type)
Ü
ä e.inversion í
t=t..'/'..chord_case(e.inversion)
Ü
ë string.format('"%s"',t)
Ü
â abc_decoration(t)
å e={}
à a,t ã ipairs(t)É
table.insert(e,h[string.lower(t)]è t)
Ü
ë table.concat(e)
Ü
â abc_note(t)
å e=''
ä t.grace í
e=e..'{'
ä t.grace.acciacatura í
e=e..'/'
Ü
à a,t ã ipairs(t.grace)É
e=e..abc_note_def(t)
Ü
e=e..'}'
Ü
ä t.chord í
e=e..abc_chord(t.chord)
Ü
ä t.text í
e=e..abc_text(t.text)
Ü
ä t.decoration í
e=e..abc_decoration(t.decoration)
Ü
e=e..abc_note_def(t)
ä t.tie í
e=e..'-'
Ü
ë e
Ü
â abc_text_element(e)
ë'"'..(e.position è'')..e.text..'"'
Ü
â abc_text(e)
text_table={}
à t,e ã ipairs(e)É
table.insert(text_table,abc_text_element(e))
Ü
ë table.concat(text_table)
Ü
â abc_bar(e)
å t=''
å a={plain='|',double='||',thickthin='[|',thinthick='|]'}
à a,o ã pairs(a)É
ä e.type==a í
t=o
Ü
Ü
ä e.type=='start_repeat'í
t='|'..repeat_string(':',e.start_reps)
Ü
ä e.type=='end_repeat'í
t=repeat_string(':',e.end_reps)..'|'
Ü
ä e.type=='mid_repeat'í
t=repeat_string(':',e.end_reps)..'|'..repeat_string(':',e.start_reps)
Ü
ä e.variant_range í
à a,e ã ipairs(e.variant_range)É
t=t..e..','
Ü
t=string.sub(t,1,-2)
Ü
ë t
Ü
â abc_variant(t)
å e='['
à a,t ã ipairs(t.variant_range)É
e=e..t..','
Ü
e=string.sub(e,1,-2)
ë e
Ü
å a={split=' ',split_line='\n',continue_line='\\\n',chord_begin='[',chord_end=']',slur_end=')',slur_begin='('}
â abc_note_element(e)
å t=a[e.token]
ä t í ë t Ü
ä e.token=='chord'Å e.chord í
ë abc_chord(e.chord)
Ü
ä e.token=='overlay'í
ë string.rep('&',e.bars)
Ü
ä e.token=='text'í
ë abc_text_element(e.text)
Ü
ä e.token=='triplet'í
ë abc_triplet(e.triplet)
Ü
ä e.token=='note'í
ë abc_note(e.note)
Ü
ä e.token=='bar'í
ë abc_bar(e.bar)
Ü
ä e.token=='variant'í
ë abc_variant(e.variant)
Ü
ë ç
Ü
â abc_element(e)
ë abc_note_element(e)è abc_field(e,e.inline)
Ü
â emit_abc(t)
å e={}
à a,t ã ipairs(t)É
table.insert(e,abc_element(t))
Ü
ë rtrim(table.concat(e))
Ü
â abc_from_songs(a,t)
å e={}
ä t í
table.insert(e,'%abc-2.1\n')
table.insert(e,'%%abc-creator '..t..'\n')
Ü
à a,t ã ipairs(a)É
table.insert(e,emit_abc(t.token_stream))
table.insert(e,'\n\n')
Ü
ë table.concat(e)
Ü
å r={c=0,d=2,e=4,f=5,g=7,a=9,b=11}
â diatonic_transpose_note(n,e,s,i,o,a)
å e=(get_semitone(n,o,a)%12+e)
å n=0
ä e<0 í
n=math.floor((e/12))
Ü
ä e>11 í
n=math.floor(((e)/12))
Ü
e=e%12
å a,o
ä i[e]í
o=i[e]
a=ç
Ñ
o=i[(e+1)%12]
t=s[o]
ä é t è t==-1 í
o=i[(e-1)%12]
t=s[o]
ä t==0 í a={num=1,den=1}Ü
ä t==-1 í a={num=0,den=0}Ü
ä t==1 í a={num=2,den=1}Ü
Ñ
ä t==0 í a={num=-1,den=1}Ü
ä t==1 í a={num=0,den=0}Ü
Ü
Ü
ë o,a,n
Ü
â diatonic_transpose(e,a)
å o,s
å t,i
å h={}
à i,e ã ipairs(e)É
ä e.token=='key'í
s=create_key_structure(e.key)
e.key.root=transpose_note_name(e.key.root,a)
o=e.key
t=create_key_structure(o)
à a,e ã pairs(r)É
å e=e+t[a]
e=e%12
h[e]=a
Ü
Ü
ä e.token=='chord'í
e.chord=transpose_chord(e.chord,a)
Ü
ä e.token=='note'Å t í
å o,i,n
ä e.note.chord í
e.note.chord=transpose_chord(e.note.chord,a%12)
Ü
ä e.note.pitch í
o,i,n=diatonic_transpose_note(s,a,t,h,e.note.pitch.note,e.note.pitch.accidental)
e.note.pitch.note=o
e.note.pitch.accidental=i
e.note.pitch.octave=e.note.pitch.octave+n
Ü
ä e.note.grace í
à r,e ã ipairs(e.note.grace)É
o,i,n=diatonic_transpose_note(s,a,t,h,e.pitch.note,e.pitch.accidental)
e.pitch.note=o
e.pitch.accidental=i
e.pitch.octave=e.pitch.octave+n
Ü
Ü
Ü
Ü
Ü
â swap_or_insert(e,t,o,i)
å t=find_first_match(e,t)
å a
ä é t í
table.insert(e,o,i)
Ñ
a=e[t]
table.remove(e,t)
table.insert(e,o,a)
Ü
Ü
â validate_token_stream(e)
swap_or_insert(e,{token='field_text',name='ref'},1,{token='field_text',name='ref',content='1',is_field=ì})
swap_or_insert(e,{token='field_text',name='title'},2,{token='field_text',name='title',content='untitled',is_field=ì})
å t=1
à e,a ã ipairs(e)É
ä é a.is_field í
Ç
Ü
t=e
Ü
ä t>#e í
t=#e
Ü
å a=find_first_match(e,{token='key'})
ä é a í
table.insert(e,t+1,{token='key',key={root='c'}})
Ñ
å o=e[a]
table.remove(e,a)
a=find_first_match(e,{token='key'})
table.insert(e,t,o)
Ü
ë e
Ü
â header_end_index(e)
à e,t ã ipairs(e)É
ä é t.is_field í ë e Ü
Ü
ë#e+1
Ü
â update_triplet_ratio(t)
å e=1
à o,a ã ipairs(t.context.timing.triplet_state)É
e=e/a.ratio
Ü
t.context.timing.triplet_compress=e
Ü
â push_triplet(e,o,t,a)
table.insert(e.context.timing.triplet_state,{count=a,ratio=o/t})
update_triplet_ratio(e)
Ü
â reset_triplet_state(e)
e.context.timing.triplet_state={}
update_triplet_ratio(e)
Ü
â update_tuplet_state(t)
å a={}
å e=t.context.timing.triplet_state
à o=1,#e É
å e=e[o]
e.count=e.count-1
ä e.count>0 í
table.insert(a,e)
Ü
Ü
t.context.timing.triplet_state=a
update_triplet_ratio(t)
Ü
â apply_triplet(a,t)
å o,e,i
ä t.q=='n'í
ä is_compound_time(a)í
e=3
Ñ
e=2
Ü
Ñ
e=t.q
Ü
o=t.p
i=t.r
push_triplet(a,o,e,i)
Ü
â parse_triplet(e,t)
å i,t,a,o
a=-1
o=-1
ä#e==1 í
t=e[1]+0
Ü
ä#e==2 í
t=e[1]+0
a=e[2]+0
Ü
ä#e==3 í
t=e[1]+0
ä e[2]Å string.len(e[2])>0 í
a=e[2]+0
Ü
ä e[3]Å string.len(e[3])>0 í
o=e[3]+0
Ü
Ü
ä o==-1 í
o=t
Ü
å e={-1,3,2,3,'n',2,'n',3,'n'}
ä a==-1 í
a=e[t]
Ü
ë{p=t,q=a,r=o}
Ü
å t={c=0,d=2,e=4,f=5,g=7,a=9,b=11}
â get_semitone(a,o,e)
å t=t[o]
ä e í
ä e.den==0 í
e=0
Ñ
e=e.num/e.den
Ü
t=t+e
Ñ
ä a í
t=t+a[o]
Ü
Ü
ë t
Ü
â midi_note_from_note(a,t,e)
e=t.pitch.accidental è e
å e=get_semitone(a,t.pitch.note,e)
ë e+60+(t.pitch.octave è 0)*12
Ü
å t={
c=0,
cb=11,
cs=1,
d=2,
db=1,
ds=3,
e=4,
eb=3,
es=5,
f=5,
fb=4,
fs=6,
g=7,
gb=6,
gs=8,
a=9,
ab=8,
as=10,
b=11,
bb=10,
bs=12
}
â all_note_table()
ë t
Ü
å e={
c=0,
cb=11,
cs=1,
d=2,
db=1,
e=4,
eb=3,
f=5,
fs=6,
g=7,
gb=6,
a=9,
ab=8,
b=11,
bb=10
}
å a=invert_table(e)
â midi_to_frequency(t,e)
e=e è 440
ë e*math.pow(2,(t-69)/12)
Ü
â transpose_note_name(e,t)
ë canonical_note_name((get_note_number(e)+t)%12)
Ü
â get_note_number(e)
å e=t[string.lower(e:gsub('#','s'))]
assert(e,"Tried to get note number of "..(e è'<nil>'))
ë e
Ü
â canonical_note_name(e)
ë a[e%12]
Ü
â chord_case(e)
ë string.upper(string.sub(e,1,1))..string.sub(e,2,-1):gsub('s','#')
Ü
â printable_note_name(e)
å e=a[e%12]
ë chord_case(e)
Ü
â get_bpm_from_tempo(a)
å e=0
à a,t ã ipairs(a)É
e=e+(t.num/t.den)
Ü
å e=60/(e*a.tempo_rate)
ë e
Ü
â update_timing(e)
å a=0
å o=e.context.note_length è e.context.default_note_length
å t=e.context.timing
a=get_bpm_from_tempo(e.context.tempo)
t.base_note_length=a/o
t.grace_note_length=a/(e.context.grace_length.den/e.context.grace_length.num)
ä e.context.meter.num==0 í
t.bar_length=a*1e6
Ñ
t.bar_length=compute_bar_length(e)
Ü
table.insert(e.opus,{event='timing_change',timing={base_note_length=t.base_note_length*1e6,bar_length=t.bar_length,
beats_in_bar=e.context.meter.num,note_length=o,beat_length=t.bar_length/e.context.meter.num}})
Ü
â is_compound_time(e)
å e=e.context.meter
ä e í
ä e.den==8 Å(e.num==6 è e.num==9 è e.num==12)í
ë ì
Ü
Ü
ë á
Ü
â apply_repeats(t,e)
ä e.type=='start_repeat'í
add_section(t,1)
Ü
ä e.type=='mid_repeat'è e.type=='end_repeat'è e.type=='double'è e.type=='thickthin'è e.type=='thinthick'í
add_section(t,e.end_reps+1)
ä e.variant_range í
t.context.in_variant=e.variant_range[1]
Ñ
t.context.in_variant=ç
Ü
Ü
Ü
â apply_key(t,e)
ä e.clef í
ä e.clef.octave í
t.context.global_transpose=12*e.clef.octave
Ñ
t.context.global_transpose=0
Ü
ä e.clef.transpose í
t.context.global_transpose=t.context.global_transpose+e.clef.transpose
Ü
Ü
t.context.key_mapping=create_key_structure(e)
Ü
â finalise_song(e)
compose_parts(e)
e.opus=ç
e.stream=insert_lyrics(e.stream)
time_stream(e.stream)
Ü
â apply_voice_specifiers(e)
e.context.voice_transpose=0
å a=e.context.voice_specifiers.transpose è e.context.voice_specifiers.t è 0
å t=(e.context.voice_specifiers.octave)è 0
ä e.context.voice_specifiers.clef í
å e=e.context.voice_specifiers.clef
ä string.len(e)>2 Å string.sub(e,-2)=='+8'í t=t+1 Ü
ä string.len(e)>2 Å string.sub(e,-2)=='-8'í t=t-1 Ü
Ü
e.context.voice_transpose=12*t+a
Ü
â reset_timing(t)
t.context.timing={}
å e=t.context.timing
e.triplet_state={}
e.triplet_compress=1
e.prev_broken_note=1
e.bar_time=0
update_timing(t)
Ü
â reset_bar_time(t,e)
ä e.context.bar_warnings è e.context.strict í
ä e.context.timing.bar_time>1 í
warn('Overfull bar',t)
Ü
ä e.context.timing.bar_time<1 í
warn('Underfull bar',t)
Ü
Ü
e.context.timing.bar_time=0
Ü
â start_new_voice(e,t,a)
ä e.context Å e.context.voice í
finalise_song(e)
e.voices[e.context.voice]={stream=e.stream,context=e.context}
Ü
e.context.voice_specifiers={}
ä e.voice_specifiers[t]í
à a,t ã pairs(e.voice_specifiers[t])É
e.context.voice_specifiers[t.lhs]=t.rhs
Ü
Ü
ä a í
à a,t ã pairs(a)É
e.context.voice_specifiers[t.lhs]=t.rhs
Ü
Ü
apply_voice_specifiers(e)
e.context.current_part='default'
e.context.part_map={}
e.context.pattern_map={}
e.context.voice=t
e.opus={}
reset_timing(e)
Ü
â precompile_token_stream(e,t,a)
å t={context=t è get_default_context(),opus={}}
reset_timing(t)
merge_lyrics(e)
ä a í
merge_symbol_line(e)
Ü
à a=1,#e É
å e=e[a]
ä e.token=='note'í
compile_note(e.note,t)
Ü
ä e.token=='triplet'í
apply_triplet(t,e.triplet)
Ü
ä e.token=='bar'í
reset_bar_time(e,t)
t.context.accidental={}
Ü
ä e.token=='note_length'í
t.context.note_length=e.note_length
update_timing(t)
Ü
ä e.token=='tempo'í
t.context.tempo=e.tempo
update_timing(t)
Ü
ä e.token=='meter'í
t.context.meter=e.meter
update_timing(t)
Ü
ä e.token=='chord'í
e.chord.notes=get_chord_notes(e.chord,{},t.context.key)
Ü
ä e.token=='key'í
t.context.key=e.key
apply_key(t,t.context.key)
Ü
Ü
Ü
â expand_token_stream(t)
å e
å a
å o=t.context
å h=insert_note
å i=t.opus
å i=copy_array(t.token_stream)
merge_symbol_line(i)
merge_lyrics(i)
å s
à n=1,#i É
e=i[n]
a=e.token
ä o.write_abc_events í
s=abc_element(e)
Ü
å i
ä a=='note'í
h(e.note,t,n,s)
Ñ
i=copy_table(e)
i.event=i.token
i.token=ç
i.token_index=n
i.abc=s
t.opus[#t.opus+1]=i
ä a=='chord'í
e.chord.notes=get_chord_notes(e.chord,{},o.key)
Ö a=='triplet'í
apply_triplet(t,e.triplet)
Ö a=='bar'í
reset_bar_time(e,t)
apply_repeats(t,e.bar)
o.accidental={}
Ö a=='variant'í
start_variant_part(t,e.variant)
Ö a=='field_text'í
ä t.metadata[e.name]í
table.insert(t.metadata[e.name],e.content)
Ñ
t.metadata[e.name]={e.content}
Ü
Ö a=='append_field_text'í
å a
ä t.metadata[e.name]í
a=t.metadata[e.name][#t.metadata[e.name]]
a=a..' '..e.content
t.metadata[e.name][#t.metadata[e.name]]=a
Ñ
ä t.context.strict í
warn("Continuing a field with +: that doesn't exist.")
Ü
Ü
Ö a=='voice_change'í
start_new_voice(t,e.voice.id,e.voice.specifiers)
Ö a=='voice_def'í
t.voice_specifiers[e.voice.id]=e.voice.specifiers
Ö a=='instruction'í
ä e.directive í
apply_directive(t,e.directive.directive,e.directive.arguments)
Ü
Ö a=='note_length'í
o.note_length=e.note_length
update_timing(t)
Ö a=='tempo'í
o.tempo=e.tempo
update_timing(t)
t.metadata.tempo=string.sub(abc_tempo(e.tempo),3)
Ö a=='parts'í
o.part_structure=e.parts
o.part_sequence=expand_parts(o.part_structure)
Ö a=='new_part'í
ä o.part_structure í
t.in_variant_part=ç
start_new_part(t,e.part)
Ü
Ö a=='meter'í
o.meter=e.meter
update_timing(t)
t.metadata.meter=string.sub(abc_meter(e.meter),3)
å e=t.context.meter.num/t.context.meter.num
ä e>=.75 í
o.default_note_length=8
Ñ
o.default_note_length=16
Ü
Ö a=='key'í
o.key=e.key
apply_key(t,o.key)
t.metadata.key=string.sub(abc_key(e.key),3)
ä é t.header_metadata í
t.header_metadata=deepcopy(t.metadata)
t.header_context=deepcopy(o)
Ü
Ü
Ü
Ü
Ü
â compile_token_stream(e,t,a)
e.default_context=t è get_default_context()
e.context=e.default_context
e.voices={}
e.voice_specifiers={}
e.metadata=a è{}
start_new_voice(e,'default')
expand_token_stream(e)
start_new_voice(e,ç)
e.stream=ç
Ü
å e=[[
elements <- (
                (
                    {}                  -- Cross reference (position capture)
                    <element>           -- Each tune body element
                )  
            +) -> {}

element <- (  
    {:field: field :}  /                -- Field e.g [X:title] 
    {:top_note: <complete_note>:}  /    -- A note definition 'A/2>'
    {:overlay: '&'+ :} /                -- Bar overlay symbol '&'
    {:bar: <bar> :}   /                 -- Bar symbol  '[|'  
    {:variant: <variant> :} /           -- Part variant
    {:free_text: free :} /              -- Chords or annonations "Dm7" or ">Some text"
    {:triplet: triplet :} /             -- Triplet definition '(3 abc'
    {:slur_begin: '(' :} /              -- Start of a slur group '(abc...' 
    {:slur_end: ')' :} /                -- End of a slur group '...ded)'
    {:chord_begin: '[' :} /             -- Start of chord group '[CEG...'
    {:chord_end: ']' :} /               -- End of chord group '...eg]'
    {:s: %s+ :}  /                      -- Space (splits beams in notes)
    {:continuation: '\' :} /            -- End of line continuation character
    '`' /                               -- backquote (ignored)
    comment  /                           -- comment line '% this is a comment' (ignored)
    {:linebreak_maybe: [$] :}             -- possible newline
    ) -> {}
    
    
comment <- ('%' .*)                     -- % followed by anything is a comment

free <- ( '"' 
         {:text: [^"]* :}               -- Free text within quotes 
         '"' 
        ) -> {}
        
bar <- (    (
                {:mid_repeat: <mid_repeat> :} /  
                {:end_repeat: <end_repeat> :}  / 
                {:start_repeat: <start_repeat> :} / 
                {:double: <double> :} /
                {:thickthin: <thickthin> :} / 
                {:thinthick: <thinthick> :} /  
                {:plain: <plain> :} / 
                {:just_colons: <just_colons> :} 
            )
            {:variant_range: (<range_set>) :} ?     -- Optional variant indicator
            ) -> {}        
            
mid_repeat <- (                         -- Mid repeat ::|::
                                        -- Note the position captures capture the number of colons
                {} <colons> {} (<plain>+) {} <colons>{}     
              ) -> {}
              
start_repeat <- (                       -- Start repeat |:
                (<thickthin> / <double> / <plain> ) {} <colons> {}      
                ) -> {}
                
end_repeat <- (                         -- End repeat :|
                {} <colons> {} 
                (<thinthick> / <double> / <plain> )
              ) -> {}
              
just_colons <- (
                {} ':' <colons>  {}     -- Two or more colons (alternative mid repeat form)
                ) -> {}
                
plain <- '|'                       -- Plain bar
thickthin <- (  '[' + '|' + )      -- Thick thin bar
thinthick <- ('|' + ']' + )        -- Thin thick bar
double <- ('|' ('[' / ']') * '|')  -- Double bar        
colons <- (':' +)                  -- colons
        
variant <- (
     '['                               -- A part variant (e.g. '| [4 a bc | [5 d e f')
    {:variant_range: <range_set> :}     -- Followed by a numerical range 
           )   -> {}
        
range_set <- (
                (<range>) (',' <range>) *       -- List of range elements
            ) -> {}
            
range <- (  
        <range_id> / <number>    -- Range or number
        ) -> {}
        
range_id <- (                    -- Range indicator 2-3
            <number> '-' <number>
            )
            
number <- ({ [0-9]+ }) 
         
complete_note <- (
                -- A full note definition
                ({:grace: (grace)  :}) ?  -- Grace notes as a sequence in braces {df} 
                ({:chord: (chord +)->{}  :}) ?  -- Chord or text annotation "Cm7"
                ({:decoration: ({decoration} +)->{} :}) ?  -- Sequence of decorations
                (
                    (
                        {:pitch: (note) :} /        -- Pitch of the note if a note
                        {:rest: (rest) :} /         -- or a rest
                        {:space: (space) :}/        -- or a "y" space
                        {:measure_rest: <measure_rest> :}   -- or a measure rest
                    ) 
                    {:duration: (duration)  :}?     -- Duration, as a fraction
                    {:broken: (<broken>)  :}?)      -- Broken rhythm symbols '>'
                    (%s * {:tie: '-'  :}) ?       -- Any following tie symbol A2-|A3
                ) -> {} 
                
triplet <- (
            '('                         -- Begins with a bracker 
            {[0-9]+}                    -- Followed by a number
            (':' {[0-9]+ ?}             -- Optionally followed by a number ':' or just ':' 
                (':' {[0-9]+} ? )       -- Followed by a number
                ?) 
            ? ) 
            -> {}
            
grace <- (                              -- Grace note definition
        '{'                             -- Begins with open brace
        {:acciacatura: '/' :} ?         -- Optional slash at start to distingush acciatacura
        full_note + '}'                 -- Then a sequence of notes
        ) -> {}
        

chord <- (
        ["]                             -- Quoted string  
        {([^"] *)}                      
        ["]
    )
full_note <- (                          -- Note, as appears in a grace note 
                (
                    {:pitch: (note) :} /     -- Pitch 
                    {:rest: (rest) :} /      -- Or rest
                    {:space: (space) :}/     -- Or space
                    {:measure_rest: <measure_rest> :}  -- Or measure rest
                ) 
                {:duration: (duration)  :}?     -- Optional duration, as a fraction 
                {:broken: (<broken>)  :}?       -- Broken note specifier
            ) -> {}

rest <- ( 'z' / 'x' )                  -- z or x for a rest
space <- 'y'                           -- y for invisible no-duration rest

measure_rest <- (
                ('Z' / 'X')            -- Measure rest
                ) -> {}

broken <- ( 
            ('<' +) /                 -- sequence of '<' 
            ('>' +)                   -- or '>' for broken notes
          )
          
note <- (                           -- note with a pitch
            (                       -- Optional accidental
            {:accidental: (
                           {accidental} -- Accidental symbol
                           duration ?   -- Fraction for microtonal accidentals 
                          ) -> {}  :}
            )? 
            
            {:note:  ([a-g]/[A-G]) :}   -- Note pitch
            {:octave: (octave)  :} ?    -- Octave specifier
        ) -> {}
        
decoration <- (                         -- Note decorations
                ('!' ([^!] *) '!') /    -- !xyz! style    
                ('+' ([^+] *) '+') /    -- +xyz+ style
                ([h-wH-W] / '~' / '.')              -- or a predefined decoration
                )
                
octave <- (
    ( ['] / ',') +                  -- Octave specifier; any sequence of ' or ,
    )
    
accidental <- ( 
    ('^^' /  '__' /  '^' / '_' / '=') -- Accidental symbol
    ) 
    
duration <- (                       -- Fraction pattern for durations
            {:num: [0-9] + :} ?     -- Numerator (optional)
            {:slashes: '/' +  :} ?  -- A sequence of slashes (optional) e.g. to recognise A//
            {:den: [0-9]+  :} ?     -- Denominator (optional)
            )  -> {}
            
field <- (                          -- Inline field [T:title]
            '['                     -- Open brackets
            {:contents:         
                [a-zA-Z]            -- One letter tag of the field
                ':'                 -- Colon
                [^]%nl] +           -- Everything until ] (nb %nl never matches -- just to avoid introducing double ])
            :}
            ']'                     -- Close brackets
        ) -> {}        
]]
å t=o.compile(e)
â abc_body_parser(e)
ë t:match(e)
Ü
â parse_free_text(e)
å o={'^','_','@','<','>'}
å a,t
ä string.len(e)>1 Å is_in(string.sub(e,1,1),o)í
a=string.sub(e,1,1)
t=string.sub(e,2)
Ñ
t=e
Ü
ë{position=a,text=t}
Ü
â parse_token_sequence(i,a)
å n=a.token_stream
å o=ç
å t
å e
à s=1,#i É
e=i[s]
t=ç
ä type(e)=='number'í
ä a.parse.cross_ref í
o={at=e,line=a.parse.line,tune_line=a.parse.tune_line,tune=a.parse.tune,file=a.parse.filename}
Ü
Ñ
ä e.top_note í
å e=parse_note(e.top_note,a.parse.user_macros)
t={token='note',note=e}
Ö e.free_text í
å a=parse_chord(e.free_text.text)
ä a í
t={token='chord',chord=a}
Ñ
t={token='text',text=parse_free_text(e.free_text.text)}
Ü
Ö e.field í
t=parse_field(e.field.contents,a,ì)
Ö e.triplet í
t={token='triplet',triplet=parse_triplet(e.triplet,a)}
Ö e.overlay í
t={token='overlay',bars=string.len(e.overlay)}
Ö e.s í
t={token='split'}
Ö e.linebreak í
t={token='split_line'}
Ö e.continue_line í
t={token='continue_line'}
Ö e.bar í
å e=parse_bar(e.bar)
a.parse.measure=a.parse.measure+1
e.measure=a.parse.measure
t={token='bar',bar=e}
Ö e.variant í
t={token='variant',variant=parse_variant(e.variant)}
Ö e.chord_begin í
t={token='chord_begin'}
Ö e.chord_end í
t={token='chord_end'}
Ö e.slur_begin í
t={token='slur_begin'}
Ö e.slur_end í
t={token='slur_end'}
Ö e.linebreak_maybe í
ä a.parse.linebreaks.dollar è a.parse.linebreaks.exclamation í
t={token='split_line'}
Ü
Ü
ä t í
t.cross_ref=o
n[#n+1]=t
Ü
Ü
Ü
Ü
â expand_macros(a,e)
å t
ä string.len(e)==0 í ë''Ü
t=apply_macros(a.parse.macros,e)
ë t
Ü
å i=o.compile("[a-zA-Z+] ':' .*")
â parse_abc_line(t,e)
t=t:gsub('^[%s]*','')
t=t:gsub("^%%%%","I:")
å a
ä e.parse.in_header è i:match(t)í
a=parse_field(t,e)
ä a í
ä e.parse.cross_ref í
a.cross_ref={at=1,line=e.parse.line,tune_line=e.parse.tune_line,tune=e.parse.tune,file=e.parse.filename}
Ü
e.token_stream[#e.token_stream+1]=a
Ü
ä e.parse.found_key Å e.parse.in_header í
e.parse.in_header=á
Ü
Ü
ä é a Å é e.parse.in_header í
å a
ä e.parse.linebreaks.exclamation í
t=t:gsub('!','$')
Ü
ä é e.parse.no_expand Å(#e.parse.macros>0)í
t=expand_macros(e,t)
Ü
a=abc_body_parser(t)
ä a í
e.parse.has_notes=ì
ä e.parse.linebreaks.eol í
ä é a[#a].continuation í
table.insert(a,{linebreak=''})
Ñ
table.insert(a,{continue_line=''})
Ü
Ü
parse_token_sequence(a,e)
Ü
Ü
Ü
å t=o.compile([[
lines <- (%nl* ({[^%nl]+} %nl*)+) -> {}
]])
â parse_abc_string(e,a)
å t=t:match(a)
ä t í
à a=1,#t É
e.parse.tune_line=a
å o,i=pcall(parse_abc_line,t[a],e)
ä é o í
warn('Parse error reading line '..t[a]..'\n'..i)
Ü
e.parse.line=e.parse.line+1
Ü
Ü
Ü
â default_user_macros()
ë
{
['~']='!roll!',
['.']='!staccato!',
H='!fermata!',
L='!accent!',
M='!lowermordent!',
O='!coda!',
P='!uppermordent!',
S='!segno!',
T='!trill!',
u='!upbow!',
v='!downbow!'
}
Ü
â parse_abc(o,e,a)
å t={}
t.token_stream={}
e=e è{}
ä a==ç í
a=ì
Ü
t.parse={in_header=a,
has_notes=á,
macros={},
user_macros=default_user_macros(),
measure=e.measure è 1,
no_expand=e.no_expand è á,
cross_ref=(e.cross_ref è á)è e.strict,
line=e.line è 1,
tune=e.tune è 1,
linebreaks={eol=ì},
strict=e.strict è á,
filename=e.filename è'fragment',
}
parse_abc_string(t,o)
ë t
Ü
â compile_abc(e,t)
song=parse_abc(e,t)
compile_token_stream(song,get_default_context(),{})
ë song
Ü
â get_default_context()
ë{
tempo={tempo_rate=120,[1]={num=1,den=8}},
use_parts=á,
meter={num=4,den=4},
key={root='C',mode='maj',clef={}},
key_mapping={c=0,d=0,e=0,f=0,g=0,a=0,b=0},
global_transpose=0,
voice_transpose=0,
grace_length={num=1,den=32},
propagate_accidentals='pitch',
accidental={},
directives={},
broken_ratio=2,
default_note_length=8,
write_abc_events=á
}
Ü
å i=o.compile([[
     abc_tunes <- (section (break+ section) * last_line ?) -> {}
     break <- (([ ] * %nl)  )
     section <- { (line +)  }
     line <- ( ([^%nl] +  %nl) )
     last_line <- ( ([^%nl]+) )
    ]]
)
â parse_and_compile(t,e,i,a)
å o,e=pcall(parse_abc,t,e)
ä é o í
warn("Could not parse tune beginning: "..string.sub(t,1,64))
warn(e)
ë ç
Ü
å o,a=pcall(compile_token_stream,e,i,a)
ä é o í
warn("Could not compile tune beginning: "..string.sub(t,1,64))
warn(a)
ë ç
Ü
ë e
Ü
â songbook_block_iterator(e,t)
e=e..'\n'
ë coroutine.wrap(
â()
å e=i:match(e)
ä é e è#e==0 í
ë
Ü
à t,e ã ipairs(e)É
ä e:gmatch('\n[a-zA-Z]:')í
coroutine.yield(e)
Ü
Ü
Ü)
Ü
â parse_abc_coroutine(t,e)
e=e è{}
e.line=1
e.tune=1
å h=songbook_block_iterator(t,e)
å i={}
å o=get_default_context()
o.strict=e.strict
å t
t=h()
ä é t í
ë
Ü
å a=parse_and_compile(t,e,o,i)
ä a Å é a.parse.has_notes í
i=a.metadata
o=a.context
Ñ
i={}
o=get_default_context()
Ü
coroutine.yield(a)
å s=2
å n
ä a í
n=a.parse.line
Ü
t=h()
ï t É
e.tune=s
e.line=n
å e=parse_and_compile(t,e,deepcopy(o),deepcopy(i))
coroutine.yield(e)
t=h()
n=e.parse.line
s=s+1
Ü
Ü
â parse_abc_song_iterator(e,t)
ë coroutine.wrap(â()parse_abc_coroutine(e,t)Ü)
Ü
â parse_abc_multisong(t,a)
å e={}
à t ã parse_abc_song_iterator(t,a)É
table.insert(e,t)
Ü
ë e
Ü
â parse_abc_file(t,e)
å a=io.open(t,'r')
assert(a,"Could not open file "..t)
å a=a:read('*a')
e=e è{}
e.filename=t
ë parse_abc_multisong(a,e)
Ü
â parse_abc_fragment(t,e)
e=e è{}
å e=parse_abc(t,e,e.in_header è á)
ë e.token_stream
Ü
â compile_tokens(e,t)
t=t è get_default_context()
å e={token_stream=e}
compile_token_stream(e,t,{})
ä#e.voices>1 í
å t={}
à t,e ã pairs(e.voices)É
voice_streams[t]={stream=e.stream,context=e.context}
Ü
ë voice_streams
Ñ
ë e.voices['default'].stream,e.voices['default'].context
Ü
Ü
å h={
name="abclua",
parse_abc_multisong=parse_abc_multisong,
parse_abc=parse_abc,
parse_abc_fragment=parse_abc_fragment,
compile_tokens=compile_tokens,
parse_abc_file=parse_abc_file,
print_notes=print_notes,
print_lyrics_notes=print_lyrics_notes,
emit_abc=emit_abc,
song_to_opus=song_to_opus,
stream_to_opus=stream_to_opus,
make_midi=make_midi,
make_midi_from_stream=make_midi_from_stream,
trim_event_stream=trim_event_stream,
render_grace_notes=render_grace_notes,
register_directive=register_directive,
abc_from_songs=abc_from_songs,
diatonic_transpose=diatonic_transpose,
get_note_stream=get_note_stream,
get_chord_stream=get_chord_stream,
midi_note_from_note=midi_note_from_note,
abc_element=abc_element,
validate_token_stream=validate_token_stream,
filter_event_stream=filter_event_stream,
get_note_number=get_note_number,
get_bpm_from_tempo=get_bpm_from_tempo,
printable_note_name=printable_note_name,
precompile_token_stream=precompile_token_stream,
parse_abc_song_iterator=parse_abc_song_iterator,
scan_metadata=scan_metadata,
compile_abc=compile_abc,
songbook_block_iterator=songbook_block_iterator,
version=.2,
}
å n={
['<']=-1,
['<<']=-2,
['<<<']=-3,
['<<<<']=-4,
['<<<<<']=-5,
['<<<<<<']=-6,
['>']=1,
['>>']=2,
['>>>']=3,
['>>>>']=4,
['>>>>>']=5,
['>>>>>>']=6,
}
å â i(e,o)
ä e.slashes Å é e.den í
å t=1
å a=string.len(e.slashes)
t=math.pow(2,a)
e.den=t
Ü
e.num=e.num è 1
e.den=e.den è 1
e.slashes=ç
e.broken=n[o]è 0
Ü
â canonicalise_accidental(e)
å a=e[1]
å t=e[2]
å e
å e={num=1,den=1}
ä t Å(t.num è t.slashes)í
i(t)
e=t
Ü
å e={
['^']={num=e.num,den=e.den},
['^^']={num=2*e.num,den=e.den},
['_']={num=-e.num,den=e.den},
['__']={num=-2*e.num,den=e.den},
['=']={num=0,den=0}}
ë e[a]
Ü
â add_chord_or_annotation_note(e,t)
å a=parse_chord(t)
ä a í
e.chord=a
Ñ
e.text=e.text è{}
table.insert(e.text,parse_free_text(t))
Ü
Ü
â add_decoration_note(e,t)
e.decoration=e.decoration è{}
table.insert(e.decoration,t)
Ü
â add_lyric_note(e,t)
e.lyrics=e.lyrics è{}
table.insert(e.lyrics,t)
Ü
å â n(a)
i(a.duration,a.broken)
å e=a.pitch
ä e í
å t=0
ä e.octave í
à e ã e.octave:gmatch"."É
ä e=="'"í
t=t+1
Ü
ä e==','í
t=t-1
Ü
Ü
Ü
ä e.note==string.lower(e.note)í
t=t+1
Ü
e.note=string.lower(e.note)
e.octave=t
ä e.accidental í
e.accidental=canonicalise_accidental(e.accidental)
Ü
Ü
å e=a.chord
a.chord=ç
ä e í
à t,e ã ipairs(e)É
add_chord_or_annotation_note(a,e)
Ü
Ü
ë a
Ü
â parse_note(e,a)
ä e.decoration í
à o,t ã ipairs(e.decoration)É
ä string.sub(t,1,1)=='+'í
e.decoration[o]='!'..string.sub(t,2,-2)..'!'
Ü
ä t:match('^[h-wH-W.~]$')í
ä a[t]í
ä string.sub(a[t],1,1)=='"'í
table.insert(e.chord,a[t])
Ñ
e.decoration[o]=a[t]
Ü
Ü
Ü
Ü
Ü
n(e)
ä e.grace í
à t,e ã ipairs(e.grace)É
n(e)
Ü
Ü
ë e
Ü
å a=o.compile([[
tempo <- (

    (["] {:name: [^"]* :} ["] %s *) ?
    ( 
    (  (  (div (%s + div) *)  )  %s * '=' %s * {:tempo_rate: number:} )  /
    (  'C=' {:tempo_rate: number:} ) /
    (  {:tempo_rate: number :} ) 
    ) ?
    (%s + ["] {:name: [^"]* :} ["] %s *) ?
) -> {}

div <- ({:num: number:} %s * '/' %s * {:den: number:}) -> {}
number <- ( [0-9] + )
]])
å t={
larghissimo=40,
moderato=104,
adagissimo=44,
allegro=120,
allegretto=112,
lentissimo=48,
largo=56,
vivace=168,
adagio=59,
vivo=180,
lento=62,
presto=192,
larghetto=66,
allegrissimo=208,
adagietto=76,
vivacissimo=220,
andante=88,
prestissimo=240,
andantino=96
}
â parse_tempo(e)
å e=a:match(e)
ä e Å e.name Å é e.tempo_rate í
ä t[string.lower(e.name)]í
e.tempo_rate=t[string.lower(e.name)]
e[1]={num=1,den=4}
Ü
Ü
ä é e.tempo_rate í
e={tempo_rate=120,[1]={num=1,den=8}}
Ü
ë e
Ü
å t=o.compile("('1' ('/' {[0-9] +}) ?) -> {}")
â parse_length(e)
å e=t:match(e)
ä e Å e[1]í
ë e[1]+0
Ñ
ë 1
Ü
Ü
â get_simplified_meter(e)
ä e.common í
ë{num=4,den=4,emphasis={0}}
Ü
ä e.cut í
ë{num=2,den=2,emphasis={0}}
Ü
ä e.none í
ë{num=0,den=0,emphasis={0}}
Ü
å t=0
å a={}
à o,e ã ipairs(e.num)É
table.insert(a,t)
t=t+e
Ü
ë{num=t,den=e.den,emphasis=a}
Ü
å t=o.compile([[
    meter <- (fraction / cut / common / none) 
    common <- ({:common: 'C' :}) -> {}
    cut <- ({:cut: 'C|' :}) -> {}
    none <- ({:none: 'none' :})  -> {}    
    fraction <- ({:num: complex :} %s * '/' %s * {:den: [0-9]+ :}) -> {}    
    complex <- ( '(' ? ((number + '+') * number) ->{} ')' ? )
    number <- {([0-9]+)}     
    ]])
â parse_meter(e)
å e=t:match(e)
ä é e í
e={none='none'}
Ü
ë get_simplified_meter(e)
Ü
å a=o.compile([[ 
    length <- ({:num: (number) :} '/' {:den: (number) :}) -> {}
    number <- ([0-9]+)
    ]])
â directive_set_grace_note_length(t,o,e)
ä e[1]í
å e=a:match(e[1])
ä e í
t.context.grace_note_length={num=e.num,den=e.den}
Ü
Ü
update_timing(t)
Ü
â directive_abc_include(e,a,t)
å t=t[1]
ä t í
å a=io.open(t,'r')
e.includes=e.includes è{}
ä e.includes[t]í
ë
Ü
e.includes[t]=t
ä a í
å t=a:read('*a')
ä t í
parse_abc_string(e,t)
Ü
Ü
Ü
Ü
â directive_broken_ratio(t,a,e)
å a=e[2]
å e=e[3]è 1
t.context.broken_ratio=a/e
Ü
â directive_propagate_accidentals(e,a,t)
e.context.propagate_accidentals=t[1]
Ü
â directive_enable_bar_warnings(e,t,t)
e.context.bar_warnings=ì
Ü
â directive_set_bar_number(e,a,t)
e.parse.measure=tonumber(t[1])
Ü
â directive_linebreak(e,a,t)
ä#t==1 Å t[1]:lower()=='<none>'í
e.parse.linebreaks={}
ë
Ü
e.parse.linebreaks={}
à a,t ã ipairs(t)É
å t=t:lower()
ä t=='<eol>'í e.parse.linebreaks.eol=ì Ü
ä t=='$'í e.parse.linebreaks.dollar=ì Ü
ä t=='!'í e.parse.linebreaks.exclamation=ì Ü
Ü
Ü
register_directive('enable-bar-warnings',directive_enable_bar_warnings)
register_directive('gracenote',directive_set_grace_note_length)
register_directive('abc-include',directive_abc_include,ì)
register_directive('linebreak',directive_linebreak,ì)
register_directive('broken-ratio',directive_broken_ratio)
register_directive('propagate-accidentals',directive_propagate_accidentals)
register_directive('setbarnb',directive_set_bar_number,ì)
register_directive('measurefirst',directive_set_bar_number,ì)
â parse_symbol_line(e)
å t=split(e,'%s')
å a={}
å e,o
à o,t ã ipairs(t)É
e=ç
ä t=='|'í e={type='bar',advance='bar'}Ü
ä t=='*'í e={type='spacer',advance='note'}Ü
ä t:match('![^!]+!')í e={type='decoration',decoration=t,advance='note'}Ü
ä t:match('"[^"]+"')í e={type='chord_text',chord_text=t,advance='note'}Ü
ä e í
table.insert(a,e)
Ü
Ü
ë a
Ü
â merge_symbol_line(t)
å e=1
å o
å i
å â n(o)
ï e<=#t É
å a=t[e].token
e=e+1
ä a==o.advance í ë t[e-1]Ü
Ü
ë ç
Ü
à a,t ã ipairs(t)É
ä t.token=='symbol_line'í
å s=t.symbol_line è{}
ä o==a-1 í
e=i
Ñ
i=e
Ü
à a,e ã ipairs(s)É
t=n(e)
ä t Å t.token=='note'í
t.note=copy_table(t.note)
ä e.type=='decoration'í add_decoration_note(t.note,e.decoration)Ü
ä e.type=='chord_text'í add_chord_or_annotation_note(t.note,string.sub(e.chord_text,2,-2))Ü
Ü
Ü
o=a
ä e<a í e=a Ü
Ü
Ü
Ü
ë h]===], '@abclua_small.lua'))()