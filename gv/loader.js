/* Shared G-code loader for the viewers.
   GVData.get(model,key): reads the real G-code from data/results/ (the same files that are in the repository);
   if that is not possible (e.g. the host does not serve .gcode), falls back to the pre-converted copy in gv/*.js.
   GVData.fromText(text): parse any G-code text (used by the "Open G-code" buttons).
   Result: { info:{n,o,bb,ext,trv,ntrv}, d:Int16Array (3 deltas per move, 0.01 mm), fl:Uint8Array (1 = extruding) } */
(function(){
  const TOK=/([XYZE])(-?\d*\.?\d+)/g;
  function parse(text){
    let started=false,x=null,y=null,z=null,ext=0,trv=0,ntrv=0,prevT=false;
    const pts=[],fl=[];
    const lines=text.split('\n');
    for(let li=0;li<lines.length;li++){
      const ln=lines[li];
      if(!started){ if(ln.startsWith('G21')) started=true; continue; }
      if(ln.indexOf('MACHINE_END_GCODE_START')>=0||ln.startsWith('G1 X65 Y245')) break;
      if(!(ln.startsWith('G0 ')||ln.startsWith('G1 '))) continue;
      const s=ln.split(';')[0], v={}; let m; TOK.lastIndex=0;
      while((m=TOK.exec(s))) v[m[1]]=parseFloat(m[2]);
      const nx=v.X!==undefined?v.X:x, ny=v.Y!==undefined?v.Y:y, nz=v.Z!==undefined?v.Z:z;
      if(x===null){
        if(v.X!==undefined&&v.Y!==undefined&&nz!==null){x=nx;y=ny;z=nz;pts.push([x,y,z]);}
        else if(v.Z!==undefined) z=nz;
        continue;
      }
      if(nx===x&&ny===y&&nz===z) continue;
      const e=(v.E||0)>0, dd=Math.hypot(nx-x,ny-y,nz-z);
      if(e){ext+=dd;prevT=false;} else {trv+=dd; if(!prevT) ntrv++; prevT=true;}
      pts.push([nx,ny,nz]); fl.push(e?1:0); x=nx;y=ny;z=nz;
    }
    if(pts.length<2) throw new Error('no print moves found in this G-code');
    const q=a=>Math.round(a*100), n=fl.length, d=new Int16Array(3*n);
    let bb=[1e9,1e9,1e9,-1e9,-1e9,-1e9];
    for(const p of pts) for(let k=0;k<3;k++){ if(p[k]<bb[k]) bb[k]=p[k]; if(p[k]>bb[k+3]) bb[k+3]=p[k]; }
    for(let i=0;i<n;i++) for(let k=0;k<3;k++) d[3*i+k]=q(pts[i+1][k])-q(pts[i][k]);
    return {info:{n,o:[q(pts[0][0]),q(pts[0][1]),q(pts[0][2])],bb,ext:Math.round(ext*10)/10,trv:Math.round(trv*10)/10,ntrv},d,fl:Uint8Array.from(fl)};
  }
  function loadJS(name){ return new Promise((res,rej)=>{ const G=(window.GV=window.GV||{}); if(G[name]) return res();
    const e=document.createElement('script'); e.src='gv/'+name+'.js'; e.onload=res; e.onerror=()=>rej(new Error('failed to load '+name)); document.head.appendChild(e); }); }
  async function baked(m,key){
    await loadJS('manifest'); const k=m+'_'+key; await loadJS(k);
    const info=window.GV.manifest[m][key], raw=atob(window.GV[k]), u8=new Uint8Array(raw.length);
    for(let q=0;q<raw.length;q++) u8[q]=raw.charCodeAt(q);
    return {info,d:new Int16Array(u8.buffer,0,3*info.n),fl:new Uint8Array(u8.buffer,6*info.n,info.n)};
  }
  const cache={};
  window.GVData={
    paths:(m,key)=>key==='lbl'?'data/results/Bambu%20Result/'+m+'_Bambu_GlobalInfill_W1.gcode':'data/results/Ours/'+m+'_Ours_W1.gcode',
    parse, fromText:parse,
    async get(m,key){
      const k=m+'_'+key; if(cache[k]) return cache[k];
      let r; try{ const resp=await fetch(this.paths(m,key)); if(!resp.ok) throw new Error('HTTP '+resp.status); r=parse(await resp.text()); r.source='gcode'; }
      catch(e){ r=await baked(m,key); r.source='converted copy'; }
      return cache[k]=r;
    }
  };
})();
