const places=[["Rancho do Léo", "Mantiqueira • Venda Nova", "R$ 62,90 (referência)", "Pizza e churrasco", "pizza"], ["Tudo na Brasa", "Castelo", "A consultar", "Pizza e churrasco", "pizza2"], ["Boi na Brasa", "Mantiqueira • Venda Nova", "R$ 79,90 (referência)", "Churrasco", "carne"], ["Casarão de Minas", "Pampulha", "A consultar", "Pizza", "pizza2"], ["Sal e Brasa", "Pampulha", "A consultar", "Churrasco", "carne2"], ["Pizzaria Guarani", "Região Norte", "A consultar", "Pizza", "pizza"], ["Stelio’s", "Região Norte", "A consultar", "Pizza e churrasco", "pizza2"], ["Pizzaiolo", "Cidade Nova", "A consultar", "Pizza e churrasco", "pizza"], ["Baby Beef", "Cidade Nova", "A consultar", "Churrasco", "carne"], ["Rosa de Saron", "Santa Luzia", "A consultar", "Pizza", "pizza2"], ["Pizza 12 Palmital", "Santa Luzia", "A consultar", "Pizza", "pizza"], ["Villa do Príncipe", "Barro Preto", "A consultar", "Pizza e churrasco", "pizza"], ["Mustache", "Lourdes", "R$ 79,90 (referência)", "Pizza", "pizza"], ["Bar da Esquina", "Centro", "A consultar", "Pizza", "pizza"], ["Donna Margherita", "Funcionários", "A consultar", "Pizza", "pizza"], ["Albuquerque", "Savassi", "A consultar", "Pizza", "pizza"]];
const dates=['08/12/2026 • Terça','09/12/2026 • Quarta','10/12/2026 • Quinta','15/12/2026 • Terça','16/12/2026 • Quarta','17/12/2026 • Quinta','14/12/2026 • Segunda','18/12/2026 • Sexta'],hours=['18h','19h','20h','21h'];
const $=id=>document.getElementById(id);let votes=[];
async function rpc(fn, body = {}) {
    const c = window.ANTHOR;
    if (!c?.url?.startsWith('https://') || !c.key || c.key.includes('COLE')) throw Error('Configure o Supabase em config.js.');
    const headers = {apikey: c.key, 'Content-Type': 'application/json'};
    if (c.key.startsWith('eyJ')) headers.Authorization = 'Bearer ' + c.key;
    const r = await fetch(c.url.replace(/\/$/, '') + '/rest/v1/rpc/' + fn, {method:'POST', headers, body:JSON.stringify(body)});
    const raw = await r.text();
    let data = null;
    if (raw.trim()) {
        try { data = JSON.parse(raw); } catch { throw Error('Resposta inválida do Supabase (HTTP ' + r.status + ').'); }
    }
    if (!r.ok) throw Error(data?.message || 'Erro HTTP ' + r.status);
    return data;
}
const regions=['Venda Nova','Histórico','Venda Nova','Pampulha','Pampulha','Norte','Norte','Cidade Nova','Cidade Nova','Santa Luzia','Santa Luzia','Centro','Centro','Centro','Centro','Centro'];
const illustrations={"carne": "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 640 400\"><rect width=\"640\" height=\"400\" fill=\"#e4e9df\"/><text x=\"320\" y=\"220\" font-size=\"110\" text-anchor=\"middle\"></text><text x=\"320\" y=\"300\" font-family=\"sans-serif\" font-size=\"24\" fill=\"#143e31\" text-anchor=\"middle\">Foto indisponível</text></svg>", "carne2": "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 640 400\"><rect width=\"640\" height=\"400\" fill=\"#e4e9df\"/><text x=\"320\" y=\"220\" font-size=\"110\" text-anchor=\"middle\"></text><text x=\"320\" y=\"300\" font-family=\"sans-serif\" font-size=\"24\" fill=\"#143e31\" text-anchor=\"middle\">Foto indisponível</text></svg>", "pizza": "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 640 400\"><rect width=\"640\" height=\"400\" fill=\"#e4e9df\"/><text x=\"320\" y=\"220\" font-size=\"110\" text-anchor=\"middle\"></text><text x=\"320\" y=\"300\" font-family=\"sans-serif\" font-size=\"24\" fill=\"#143e31\" text-anchor=\"middle\">Foto indisponível</text></svg>", "pizza2": "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 640 400\"><rect width=\"640\" height=\"400\" fill=\"#e4e9df\"/><text x=\"320\" y=\"220\" font-size=\"110\" text-anchor=\"middle\"></text><text x=\"320\" y=\"300\" font-family=\"sans-serif\" font-size=\"24\" fill=\"#143e31\" text-anchor=\"middle\">Foto indisponível</text></svg>"};
const photos={"7": "https://img02.restaurantguru.com/c7de-Restaurant-Pizzaiolo-Cidade-Nova-design.jpg", "11": "https://img05.restaurantguru.com/r73b-Villa-do-Principe-exterior.jpg", "12": "https://portalbelohorizonte.com.br/sites/default/files/arquivos/comer-e-beber/2020-03/mustinsta66.png", "13": "https://portalbelohorizonte.com.br/sites/default/files/arquivos/comer-e-beber/2019-11/12509139_978469262237094_5898782729369205094_n_0.jpg", "14": "https://img02.restaurantguru.com/c869-Donna-Margherita-Belo-Horizonte-design.jpg"};
const order=[7,8,11,12,13,14,15];
const addresses={"7": "Rua Alberto Cintra, 379 – Cidade Nova", "8": "Av. Cristiano Machado, 4000 – União", "11": "Rua dos Guajajaras, 1436 – Barro Preto", "12": "Rua Rio de Janeiro, 1270 – Lourdes", "13": "Rua Sergipe, 146 – Centro", "14": "Av. Carandaí, 840 – Funcionários", "15": "Rua Antônio de Albuquerque, 798 – Savassi (a confirmar)"};
const prices={"7": "R$ 79,90 (qua/qui) • R$ 89,90 (sex)", "8": "R$ 109,90 (seg–sex)", "11": "Valor a consultar", "12": "Valor a consultar", "13": "Valor a consultar", "14": "R$ 84,80 (referência)", "15": "Valor a consultar"};
const notes={"7": "Rodízio das 19h às 23h, quarta a sexta nas datas da enquete.", "8": "Preço divulgado no cardápio oficial; confirmar para a data.", "11": "Rodízio noturno de pizza e churrasco não confirmado.", "12": "Rodízio de pizza divulgado anteriormente; confirmar preço e funcionamento.", "13": "Rodízio divulgado anteriormente; confirmar funcionamento.", "14": "Preço de referência do Prime Gourmet; confirmar condições.", "15": "Endereço e rodízio ainda não confirmados."};
const sources={"7": "https://www.pizzaiolocidadenova.com.br/", "8": "https://www.babybeefbh.com.br/cardapio/", "12": "https://bhaz.com.br/guia-bhaz/rodizio-de-pizza-em-bh/", "13": "https://bhaz.com.br/guia-bhaz/rodizio-de-pizza-em-bh/", "14": "https://site.primegourmetclub.com.br/mg/NRG1w3VzdXfK"};
const mapLink=(p,i)=>'https://www.google.com/maps/search/?api=1&query='+encodeURIComponent(p[0]+' '+addresses[i]+' Belo Horizonte MG');
$('places').innerHTML=order.map(i=>{const p=places[i];return `<article class="restaurant" data-region="${regions[i]}" data-kind="${p[3].toLowerCase()}"><div class="photo"><img src="${photos[i]||'data:image/svg+xml,'+encodeURIComponent(illustrations[p[4]])}" loading="lazy" referrerpolicy="no-referrer" alt="${photos[i]?'Imagem de referência do restaurante':'Foto indisponível'}" onerror="this.onerror=null;this.src='${'data:image/svg+xml,'+encodeURIComponent(illustrations[p[4]]).replace(/'/g,'%27')}';this.alt='Foto indisponível'"><a class="photo-source" href="${mapLink(p,i)}" target="_blank" rel="noopener">Ver fotos e local ↗</a>${!photos[i]?'<small style="position:absolute;bottom:4px;left:6px;background:#fff;color:#222;padding:3px">Foto indisponível</small>':''}</div><div class="info"><small>${regions[i]}</small><strong>${p[0]}</strong><small>${p[1]}</small><small>📍 ${addresses[i]}</small><div class="price">${prices[i]}</div><small>Valor por pessoa • ${p[3]}</small><small>${notes[i]}</small>${sources[i]?`<small><a href="${sources[i]}" target="_blank" rel="noopener">Consultar fonte do rodízio ↗</a></small>`:""}<fieldset class="card-dates"><legend>Escolha o dia da confraternização</legend><div class="card-date-grid">${[6,3,4,5,7].map((d,j)=>`<label class="card-day"><input type="radio" name="date-${i}" value="${d}" aria-label="${p[0]}, ${dates[d]}"><span>${["SEG","TER","QUA","QUI","SEX"][j]}</span><b>${14+j}/12</b></label>`).join('')}</div></fieldset><fieldset class="card-dates"><legend>Escolha o horário</legend><div class="card-hour-grid">${hours.map((h,j)=>`<label class="card-day"><input type="radio" name="hour-${i}" value="${j}" aria-label="${p[0]}, ${h}"><b>${h}</b></label>`).join('')}</div></fieldset><button type="button" class="card-vote" data-place="${i}">Votar neste local ✓</button><p class="card-message" role="status"></p></div></article>`}).join('');
function filter(){const region=$('region').value,kind=$('kind').value;let count=0;document.querySelectorAll('#places article').forEach(el=>{el.hidden=!( (!region||el.dataset.region===region)&&(!kind||el.dataset.kind.includes(kind)));if(!el.hidden)count++});$('count').textContent=count+' opções visíveis';}
$('region').onchange=filter;$('kind').onchange=filter;filter();
function show(results){$('vote').hidden=results;$('results').hidden=!results;$('voteTab').classList.toggle('active',!results);$('resultTab').classList.toggle('active',results);if(results)renderResults()}
$('voteTab').onclick=()=>show(false);$('resultTab').onclick=()=>show(true);
let sending=false;
$('vote').onsubmit=e=>e.preventDefault();
$('places').addEventListener('click',async e=>{
 const btn=e.target.closest('.card-vote'); if(!btn||sending)return;
 const card=btn.closest('article'), place=Number(btn.dataset.place), msg=card.querySelector('.card-message');
 const name=$('name').value.trim(), dateInput=card.querySelector(`input[name="date-${place}"]:checked`), hourInput=card.querySelector(`input[name="hour-${place}"]:checked`);
 msg.textContent='';
 if(name.length<2){msg.textContent='Informe seu nome completo no início da página.';$('name').focus();return;}
 if(!dateInput||!hourInput){msg.textContent='Escolha a data e o horário neste card.';return;}
 const date=Number(dateInput.value),hour=Number(hourInput.value);
 if(!order.includes(place)||![6,3,4,5,7].includes(date)||!Number.isInteger(hour)||hour<0||hour>=hours.length)return;
 sending=true; const buttons=[...document.querySelectorAll('.card-vote')];buttons.forEach(b=>b.disabled=true);btn.textContent='Enviando...';
 try{await rpc('anthor_vote',{p_name:name,p_place:place,p_date:date,p_hour:hour});$('vote').reset();filter();msg.textContent='';show(true);showVoteSuccess();}
 catch(err){msg.textContent=err.message.includes('duplicate key')?'Este nome já votou.':err.message;}
 finally{sending=false;buttons.forEach(b=>b.disabled=false);btn.textContent='Votar neste local ✓';}
});
async function renderResults(){const el=$('results');el.textContent='Carregando resultados...';try{votes=await rpc('anthor_results');if(!Array.isArray(votes))throw Error('A consulta anthor_results não retornou uma lista. Verifique a função no SQL Editor.');const allTotal=votes.reduce((a,v)=>a+Number(v.n),0);votes=votes.filter(v=>order.includes(Number(v.place)));const total=votes.reduce((a,v)=>a+Number(v.n),0);const group=(title,items,k)=>`<h2>${title}</h2>`+items.map((v,i)=>{if(k==='place'&&!order.includes(i))return '';const n=votes.filter(x=>Number(x[k])===i).reduce((a,x)=>a+Number(x.n),0),p=total?Math.round(n/total*100):0;return `<div class="result"><strong>${v}</strong><div>${n} voto(s) · ${p}%</div><div class="bar"><div class="fill" style="width:${p}%"></div></div></div>`}).join('');el.innerHTML=`<h2>Resultados da enquete</h2><div class="result"><strong>${total} participante(s) nas opções atuais</strong><div>${allTotal-total} voto(s) em locais retirados, preservados no banco.</div></div>`+group('Restaurantes',places.map((p,i)=>p[0]+(i===1?' (histórico)':'')),'place')+group('Datas',dates.map((d,i)=>i<3?d+' (histórico)':d),'date')+group('Horários',hours,'hour')+'<button id="refresh">Atualizar resultados</button>';$('refresh').onclick=renderResults}catch(err){el.textContent=err?.message || String(err) || 'Erro ao consultar resultados.';console.error(err)}}


// Modal de confirmação: exibido somente após sucesso do Supabase.
function showVoteSuccess() {
    let modal = document.getElementById('voteSuccessModal');
    if (!modal) {
        const style = document.createElement('style');
        style.textContent = `
            #voteSuccessModal { border:0; border-radius:22px; padding:30px 24px;
                width:min(390px, calc(100% - 32px)); box-sizing:border-box;
                background:#fff; color:#20332b; text-align:center;
                box-shadow:0 20px 70px #0004; font-family:system-ui,sans-serif; }
            #voteSuccessModal::backdrop { background:rgba(12,30,22,.65); }
            #voteSuccessModal .success-icon { display:grid; place-items:center;
                margin:0 auto 18px; width:76px; height:76px; border-radius:50%;
                background:#e3f5e9; color:#247447; font-size:44px; font-weight:bold; }
            #voteSuccessModal h2 { margin:0 0 12px; font-size:24px; }
            #voteSuccessModal p { line-height:1.6; margin:0 0 12px; }
            #voteSuccessModal button { width:100%; border:0; border-radius:10px;
                background:#24543b; color:white; padding:15px; font:inherit;
                font-weight:700; cursor:pointer; margin-top:12px; }
        `;
        document.head.appendChild(style);
        modal = document.createElement('dialog');
        modal.id = 'voteSuccessModal';
        modal.setAttribute('aria-labelledby', 'voteSuccessTitle');
        modal.setAttribute('aria-describedby', 'voteSuccessDescription');
        modal.innerHTML = `<div class="success-icon" aria-hidden="true">✓</div>
            <h2 id="voteSuccessTitle">Voto computado com sucesso!</h2>
            <p id="voteSuccessDescription">Seu voto foi registrado corretamente. Obrigado pela participação!</p>
            <p>🎄 Amigos Anthor</p>
            <button type="button" autofocus>Ver resultados</button>`;
        document.body.appendChild(modal);
        modal.querySelector('button').onclick = () => modal.close();
    }
    if (!modal.open) modal.showModal();
}

function compartilharWhatsApp() {
 const url = 'https://roneibh.github.io/amigos-anthor/';
 const mensagem = '🎄 *AMIGOS ANTHOR 2026*\nEscolha o restaurante, a data e o horário da nossa confraternização!\n\n' + url;
 window.open('https://wa.me/?text=' + encodeURIComponent(mensagem), '_blank', 'noopener,noreferrer');
}
document.getElementById('shareWhatsApp').addEventListener('click', compartilharWhatsApp);
