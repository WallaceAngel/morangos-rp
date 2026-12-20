const main = {}
main.Rest = require("./API/Rest");
main.Prepares = require("./kRP/Modules/Prepares");

setTimeout(() => {
    main.Rest.run(main)
}, 500);

process.on('unhandledRejection', (reason, p) => {
    console.log(reason, p)
  });
  
  process.on("uncaughtException", (err, origin) => {
    console.log(err, origin)
  })
  
  process.on('uncaughtExceptionMonitor', (err, origin) => {
    console.log(err, origin)
  });