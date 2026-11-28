import json,sys
# summarize claude stream-json: init model, tool calls in order (short), tool results (short), final result
p=sys.argv[1]; W=int(sys.argv[2]) if len(sys.argv)>2 else 200
for line in open(p):
    try: d=json.loads(line)
    except: continue
    t=d.get('type')
    if t=='system' and d.get('subtype')=='init':
        print('INIT model=',d.get('model'),'version=',d.get('claude_code_version'),'skills=',len(d.get('skills',[])),'tools=',len(d.get('tools',[])),'plugins=',d.get('plugins'))
    elif t=='assistant':
        for c in d['message'].get('content',[]):
            if c.get('type')=='tool_use':
                print('TOOL',c['name'],json.dumps(c['input'])[:W])
            elif c.get('type')=='text':
                print('TEXT',c['text'][:W].replace('\n',' | '))
    elif t=='user':
        cont=d['message'].get('content')
        if isinstance(cont,list):
            for c in cont:
                if c.get('type')=='tool_result':
                    r=c.get('content'); r=r if isinstance(r,str) else json.dumps(r)
                    print('  RESULT',r[:W].replace('\n',' | '))
    elif t=='result':
        print('RESULT_FINAL subtype=',d.get('subtype'),'models=',list((d.get('modelUsage') or {}).keys()),'cost=',d.get('total_cost_usd'))
        print('FINAL_TEXT:\n'+str(d.get('result')))
