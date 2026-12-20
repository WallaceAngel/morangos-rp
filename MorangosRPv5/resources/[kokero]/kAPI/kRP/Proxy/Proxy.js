module.exports = {
    getInterface: function (name) {
      const e = {};
      on(name + ':composeDiscord:proxy_res', (g, h) => {
        if (e[g]) {
          e[g](...h), delete e[g];
        }
      });
      const f = {
        '_ids': 0x1
      };
      return new Proxy(f, {
        get: function (g, h) {
          if (g[h]) return g[h]; else return g[h] = (...j) => {
            if (h.startsWith('_')) return emit(name + ':proxy', h.substring(1), j, 'composeDiscord', -1), Promise.resolve(); else {
              const l = ++g._ids;
              return new Promise((m, n) => {
                e[l] = m, emit(name + ':proxy', h, j, 'composeDiscord', l), setTimeout(() => {
                  e[l] && n(new Error('Proxy took too long to resolve ' + h)), delete e[l];
                }, 32500);
              });
            }
          };
        },
  
        set: function (g, h, i) {
          return g[h] = i, true;
        }
  
      });
    },
  
    bindInterface: function (name, itable) {
      on(name + ':proxy', async (e, f, g, h) => {
        const i = itable[e];
  
        if (i && i.call) {
          const k = pn(await i(...f));
  
          if (h >= 0) {
            emit(name + ':' + g + ':proxy_res', h, k);
          }
        } else console.error('Field "' + e + '" does not exists on interface "' + name + '"');
      });
    }
}