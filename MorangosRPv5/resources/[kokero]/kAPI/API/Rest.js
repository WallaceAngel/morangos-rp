var express = require('express');
kRP = require("../kRP");

module.exports = {
    async run(main) {
        var app = express();
        app.use(express.json())
        app.all('/vRPcreative*', function (req, res) {
            (async () => {
                try {
                    const token = "REPLACE_ME"
                    if (token != req.body.token) {
                        res.status(401).json({ error: true, msg: "Token inválido!" });
                        return;
                    }
                    if (req.body.event.name == "giveItem") {
                        res.status(200).json(await kRP.inventory.generateItem(req.body.event));
                        return;
                    }
                    if (req.body.event.name == "inventory") {
                        res.status(200).json(await kRP.inventory.userInventory(req.body.event));
                        return;
                    }
                    if (req.body.event.name == "getBackpack") {
                        res.status(200).json(await kRP.inventory.getBackpack(req.body.event));
                        return;
                    }
                    if (req.body.event.name == "gems") {
                        res.status(200).json(await kRP.money.getGems(req.body.event));
                        return;
                    }
                    if (req.body.event.name == "addgems") {
                        res.status(200).json(await kRP.money.addGems(req.body.event));
                        return;
                    }
                    if (req.body.event.name == "delgems") {
                        res.status(200).json(await kRP.money.delGems(req.body.event));
                        return;
                    }
                    if (req.body.event.name == "bank") {
                        res.status(200).json(await kRP.money.getBank(req.body.event));
                        return;
                    }
                    if (req.body.event.name == "addbank") {
                        res.status(200).json(await kRP.money.addBank(req.body.event));
                        return;
                    }
                    if (req.body.event.name == "delbank") {
                        res.status(200).json(await kRP.money.delBank(req.body.event));
                        return;
                    }
                    if (req.body.event.name == "fines") {
                        res.status(200).json(await kRP.money.getFines(req.body.event));
                        return;
                    }
                    if (req.body.event.name == "addfines") {
                        res.status(200).json(await kRP.money.addFines(req.body.event));
                        return;
                    }
                    if (req.body.event.name == "delfines") {
                        res.status(200).json(await kRP.money.delFines(req.body.event));
                        return;
                    }
                    if (req.body.event.name == "group") {
                        res.status(200).json(await kRP.group.group(req.body.event));
                        return
                    }
                    if (req.body.event.name == "ungroup") {
                        res.status(200).json(await kRP.group.ungroup(req.body.event));
                        return;
                    }
                }
                finally {
                    return;
                }
            }
            )()

        });

        app.use(function (req, res, next) {
            res.status(404).redirect(307, 'http://www.juranda.pr.gov.br/');
        });

        app.listen(5000, function () {

        });
    }

}