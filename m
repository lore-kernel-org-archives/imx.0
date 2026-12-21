Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797833249;
	b=x3V24Dnn0SqXhNGItp0WYZoGqPbJOfo1HFFDFBqzEHf+g7dk68OLa0X8TBqkmOW78L5u
	 e/+JX7qpMC3mJr2Flr54mP70/soOVALylK6R5Yh77XgoN8nrV8KyBngF4XLINaK712Did
	 JbvjXOvV9mUlnW/OmAFVQNI7IgMY1wnkmUZ0Xst3RX9jwsz6XNa64riy8ciuum20UvrNW
	 Ibdv/o1CmFXqlYi7zPC0mOOtZe655lxxrcJldNIktqaZWOzxHSijLWUz80EmRgxKlaBWi
	 DVAVLpqI3orwEBcnpmryTAU+E6NnuwR6VQC22sUSNLhueItg9ewASbSz2uvE5LKCtZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833249;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=D9wRrnjS99qkH7LT4lDa4JegbV+aiTP2gNQ+c3lEAPk=;
	b=sRQvv6BhR0OrwX+/2jqiBnPJc2GgrUHmHcE7vST/YHiZ85RSRvm0wd2yXZXO7l1vKJyE
	 P8/eYk+WTmXDiT6GJvugCF08ntsVzu8nPOaYmk7aZicF87RicROuXsGnG+/nHxuBvFdsj
	 XmmV1/UazlaB2hsPr3bP/GAsISCf80jQsHoGBtplbzdk+25yblmmNSg+UzDSbBJ/fKiOC
	 uOm9rRXtziNqDqdtiO380+6V/u4T/XbQs+djcIFdnS1p/NLO5r/TWnt0ZQjztcQ/sX4zI
	 CU6pJWGCh8KkCltnO55SM29HTR32LwCM3YMe0eFlHtR159tS768srkhra6AuVAOoveg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=BeoRc7gF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.51
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013051.outbound.protection.outlook.com [52.101.72.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B7A606A31A
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 06:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=BeoRc7gF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oDmaX9Qd2TzHfrXZykvXf0b+9Ph6SaMdTGZC3jxfsEzHxylISu2PoK2CfbbTcLQ9i2cXwmAJWCmuc2K/pNtdMQAfCjUO07HmunJedylRWNEQ7QqIRVO0KjAWuuGUgaP+LjMkK3sv1ERjACKmkKcn07Y0BJpd7Gr7HlimsKKTcLsWpE9rgiq4VH3XGIQoqg81r25P4w9GWwl6lFaU/BJ1OJm+h94NXh4jKWpcqqM/QWHQ8ESiT+TH44wAJUj71ODumdIOq7ZD1AgiQhMpEchauM7E79pnBtsxJcnllK9Bjt0VcUNXfeTbms64HMQH52DSaJVjmkCjc9xnBMoqw1rGUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D9wRrnjS99qkH7LT4lDa4JegbV+aiTP2gNQ+c3lEAPk=;
 b=LVCB7BMSHiSV9cFU+bn7eQbFD2Mz9/QzeX0IyQDSQ1AymcwjDMEFK76mHFkiCSfRQ7GZCNXAOG3OR4x9HoQekGx1tBcASFPPap5L32ypXw7qObRGMERVapXmviz3a/yb5DJi14GEOhNAXaeE8PcV7oa1j3zX4dggvk0WVz7G2tXMIdY6YykeeMXORMPQ929KJC7R0RaoED/A1k6JA7lAVwflUxy7XjGMm1LbFnSlMS+QwSvEiVOVHARDJBOHYLmIOFV3nA6h2uYOMjTXBNAYFzu5aj6Jnixt7EJxSCyUEdTd5vYcxC1/o25ztPjH9xyUQdspryMNpm8kWZl84gKGSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D9wRrnjS99qkH7LT4lDa4JegbV+aiTP2gNQ+c3lEAPk=;
 b=BeoRc7gFEmv+xNo4O0fIg4BgQLdD8Qi3ml2ucWeemfdvnD2MpAw0M9Yy5VmKPlmyGPKlpf2Lvr1bADyCWq8VNetj6TVl+7u/IjLsklBxB+pMd26sBNtTV34vbgXkpSx16lS6kNVXLOJZxjLUQhFjQCqXbR5Zkn5GrT3WYuKnYFjl1wkESoY43wa9ks/Tg+LM2Jmuwh7Em/4KoWBX5obLGqZbhTGrRj9+2stLdJjZ4exfbAStDk1/zBxER1Eqf/5WpiObyUjl7tW+F+3xPSXR5x0/azk+JwyMzlfgha1oBUfBf4BgF6r/QMUpKIeUML5xFQByDflyHjO83V6+ijsHMg==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by DB9PR04MB8124.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 06:07:25 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 06:07:25 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Yaohan Li <shunsheng1218@gmail.com>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S.Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li
	<frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran
	<richardcochran@gmail.com>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Topic: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Index: AQHdjFFFKlGt7PbA/0q2mGR9VSH4z7di4uSagAPkTqA=
Date: Mon, 21 Dec 2026 06:07:25 +0000
Message-ID:
 <AS4PR04MB9338186FE9722C04EA90955088592@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
 <20261215050030.1809001-3-shunsheng1218@gmail.com> =?utf-8?q?=3CAS4PR04MB93?=
 =?utf-8?q?38C478CB31467ECF2BA42D885C2=40AS4PR04MB9338=2Eeurprd04=2Eprod=2Eo?=
 =?utf-8?q?utlook=2Ecom=3E?=
 <179760483511.3690002.1318216410657160393@gmail.com>
In-Reply-To: <179760483511.3690002.1318216410657160393@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|DB9PR04MB8124:EE_
x-ms-publictraffictype: Email
client-request-id: 26e34a32-0851-4007-a1ea-f395227f843a
request-id: 57a58537-3f63-4842-64e1-08df5f28af6d
x-ms-office365-filtering-correlation-id: 57a58537-3f63-4842-64e1-08df5f28af6d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|366016|7416014|376014|1800799024|23010399003|4143699003|38070700021|56012099006|11063799006|18002099003|22082099003|6133799003|3023799007|10067099003|261021121427099003|261022105027099003|261022075727099003|261022113327099003|261009220027099003|261021123027099003|261009223027099003|261009221727099003|261009221227099003|261009223327099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003;
x-microsoft-antispam-message-info:
 b/SSg6OiDGb5BAAaqblaGqKzdKWSmhND7nzzqPti6jPdF84lF4MQ59kkH3EoOL6I/INnklzyWIY5HhGLB37AM7I01+9a32SMJBxtkpAX1Fdiy7vYc6JosG1RoNGBnma4BfI4utXSb12KaBvgMWv2Y8e6vSvezyeqNJXSYcYVnLMZFSm6XNgwH7U0n7wHMR0//1LsmZqNsrkHeoh4ACrVBkvt6+RkzxCyFIiwbHro9vG0QhL7NtxgnTmYbDUBruTmEOB/DEd+1d0i7lBwh9q8L9UjpYP6CjGHGsAJQT4DS5fX07h9YGsiclavrB3fDPQcOICKMLie2oBOy2FweaOiEbkydeOwg4eX3l/4IKLQRHIeIvJBrnjlk2Qm7edWgzPufhgx23M27DDkc19BXb+73K65EcqoEBWYdGOPqDr1Je8/U633mWG9pLkPgB1hxfvgAgB6HNWnbkjq30rIRuPhzJodTFRwvKXzpEdiEOElTdXC5xp58gMCH5zbRCdiIK4dMvNnySghEGV4CJ6drmLXJgu9IC6uhdqaZAaMq90K8f8DKPuIcyCDZyQrisXiYLh6onC13mR2qo2DHzGdWK4TZBMe2EE6agF7iUsHQsql5nm8vqmH1iBSs2jIpQOaar+hAxVNlc4Jy3o8zbHTLc6+Yew1Z2f58t+lxm53QPIB52QU86P8DKCgM0/XsKXJxb6pd4IMu6C9D7Fx4/RLw0+3K1ghUEnEjeRREhKGsjLTF2M=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(7416014)(376014)(1800799024)(23010399003)(4143699003)(38070700021)(56012099006)(11063799006)(18002099003)(22082099003)(6133799003)(3023799007)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022113327099003)(261009220027099003)(261021123027099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009223327099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?8MrTVR7Rl/DPeJkuYsLkUFzEqDBUqvA7lwyAYeE+G3V8JFF2eWNipZPw8AJb?=
 =?us-ascii?Q?Ur1rx5QeGBC3cOotCq0U0/p5PYlq50tonQVy9456kObRaGg7ejUIPOnEAN45?=
 =?us-ascii?Q?1UFWk035i5sf0QLqv9RZJjFQcO2Ie1cS2otHjMJk7210hKszVu9lSxne/+bd?=
 =?us-ascii?Q?ElPDiA3SQs7uUPNT6yAoPd8Amkx7brfl4tXBUOsMSLLoWGWcGwUzC81fr+ji?=
 =?us-ascii?Q?gCDqG6JLIa52pW5CTqqE9WIZbeqogE6iBOl2PkYNEcALqF3Ma6MpW/FKGam7?=
 =?us-ascii?Q?esqSP0OhOC+aM9x+G6NLvaQcpbD34YHk6Bps6Zt/4SGZBfumfusHVT+9yzqq?=
 =?us-ascii?Q?lAMS5BuH0ZccVYYAUyAurAXSLPXjOq82Wic5vnnbz4kCioOCh/PCToNgVpAN?=
 =?us-ascii?Q?Ys6QUG+sISNiVUgnDzSntfe1LntuAI7ETIqUYb57fdNeim7cPwWNIE2UnE/f?=
 =?us-ascii?Q?mkcFuk9MhPwaPj4w9TwzLIFktBnMCJGNWYDFV6q35lvChrhNaOnX0QWipAKR?=
 =?us-ascii?Q?BNDtO3ai5VjCpYR6wxHUWD1XDU4HPOpZQ7Ki1ySmAk7s0/GoRsKzWH0TA2pz?=
 =?us-ascii?Q?1ggQy0q59roloElemPgZ155nsUOKYpG2mbjHhXhz25autzNkyptX8EMjNMHQ?=
 =?us-ascii?Q?LtnzdPjf8OeWs6dA2aUdlBIfodNBrmUXMEQXngHXY6rdj/Q2gK5mr4ErzgaW?=
 =?us-ascii?Q?I7Vky+Hn1Z+e3Et40Sp8uOoA3sMSrc6jOFegkTWyLq6Y+0ERqOO6AQCs6pT6?=
 =?us-ascii?Q?+si0RVUnqxc7MBTVltVom5HO+lmu5glMHoTzSN4x5Yv8kOTnGoKNure1At0u?=
 =?us-ascii?Q?UvgOYoHVPek0mCOzWvDuv+XRJa/lPNTafr4BysO4ZY5FQnMmrhk8g4/cU1Do?=
 =?us-ascii?Q?F2rSwUka2N2nrBiO1rodxg2l8RpCeqf3eGHWCBrtOIf4DmkWrLRo6XK6j9Bm?=
 =?us-ascii?Q?XRILq6lqpsP+mq9GzkPpsYKu7CwyTaK1x+opRmlhHsVmGc9cGeBhncr+sIDW?=
 =?us-ascii?Q?3igWvVbRsjG1EdTXyJLeMe1+yNWUAmRyqV1mKCWwyQhlqk9wAEmNE4LAHbuH?=
 =?us-ascii?Q?hzUMv/xVW/NwepYHw8296pw6BOgHJNuXpG52qWL9SSt8HT/01YmJhAh7Roq6?=
 =?us-ascii?Q?N6kuYMny0v5NTDi8rnfwlVlzvTf2+Vokvti6JBGjcBp+/2LQ65d92+Djm9SN?=
 =?us-ascii?Q?2ibn7MXdkGGKv8hiXYqkj7zY8aaChDB9VOrHqshZFguZoT8EzdcBEP+Jqg19?=
 =?us-ascii?Q?5GWSDVR2DE2OBkbXVLD9MDdEO/jR0QzwZ3/CX3iBT3oyuG+/I71XQp6cak85?=
 =?us-ascii?Q?o/0bixc6wnZ+aCus1VKfisW2UMVbp8TSiPpvo1ZnLi8V31hYJm80ZkPuO/6d?=
 =?us-ascii?Q?9CLO8H4WsFcAEUpwsnBMLlmE/99UBvwP/p6WBMDzDvR/bqiLwx/1M7mOIwmi?=
 =?us-ascii?Q?RTnm6QwlsLvmO85SfQsvGlpFTsvarEoGG+9UvHCulXR5vBCL7w0BAKAGwIvO?=
 =?us-ascii?Q?IK5IGns1rONzLiI8QodUtGtlkeSs96GVt2c3VO6fwIzWouNLyQhRzWFpKZKy?=
 =?us-ascii?Q?Ju5e1nCdjxyfg4YjITxIaxUMHIo7J6wsReMLTaLVPXllqxcxf4eHlFfLWrlQ?=
 =?us-ascii?Q?keoAqOZVoOqoMCgzXHZwa+vQ8LOjbv65hYlkmDAqANk7JapW615LwdZ3PCXC?=
 =?us-ascii?Q?s39jzFBQxN81X8wVOjao1HjgiW5OzJE90opdmyzz+VCXevRu?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9338.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57a58537-3f63-4842-64e1-08df5f28af6d
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 06:07:25.6308
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 25CXYGs0+/UU35Co/63BPPpwhJ7mDwVOv6QfgWouhnlcrjA0U2V7txpk8fgkH7qYXZUHTHK9wJX9BFZpfvfeMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8124

> > Is this correct? Should it be "fep-> pps_enable "?

Do not delete the entire context related to the question. Otherwise, the
reviewer will have to refer back to the previous email to verify the detail=
s.

>=20
> The !perout_enable check is intentional. If a PEROUT enable call drops
> tmreg_lock before calling fec_ptp_pps_perout(), a concurrent disable can
> clear perout_enable without enabling PPS. At that point both flags are
> zero. Checking pps_enable alone would let the late PEROUT call program
> the channel again; checking !perout_enable rejects it.

Yes, you are right. I overlooked this point, thanks.

>=20
> This helper services PTP_CLK_REQ_PEROUT despite its name. I will add a
> short comment explaining the cancellation check.
>=20
> > fec_ptp_init() is only called in fec_probe(), at this point, there are
> > no concurrency issues. Using spin_lock is pointless here.
> >
> > In addition, I do not understand why introduce a new flag ptp_present
> > here. It seems to be unnecessary.
>=20
> I will remove the lock around the initial true assignment, which is
> before PHC publication. I plan to keep the registration-error reset
> synchronized: cdev_device_add(), called by posix_clock_register(),
> explicitly permits cdev callbacks even if registration fails, so
> "registration returned an error" alone does not prove no concurrency.

Agreed.

>=20
> The state flag serves two purposes in this design:
> - Probe unwind can call fec_ptp_clock_off() after clk_ipg is disabled,
>   including before PTP initialization and after fec_ptp_stop(). It
>   must skip channel MMIO and must not cancel an uninitialized timer.
> - On removal, fec_ptp_stop() precedes unregister_netdev(). Marking PTP
>   inactive under tmreg_lock prevents late PEROUT enables and PPS
>   re-enablement from fec_ptp_restore_state().
>=20
> It is local channel/cleanup state, not a reference to the ptp_clock
> object. I will clarify that distinction in the comment and commit
> message, and retain the existing ptp_clock pointer handling.

That would be great, thanks.

>=20
> > to here, I think this code block could be removed.
>=20
> Agreed that there should not be two cleanup stages. Rather than keep
> both sides of ptp_clock_unregister(), I propose blocking new enables
> under tmreg_lock first, then disarming and draining before unregister:
>=20
>         cancel_delayed_work_sync(&fep->time_keep);
>=20
>         spin_lock_irqsave(&fep->tmreg_lock, flags);
>         fep->ptp_present =3D false;
>         fep->perout_enable =3D false;
>         fep->pps_enable =3D 0;
>         fep->ptp_saved_state.pps_enable =3D 0;
>         if (fep->ptp_clk_on)
>                 fec_ptp_disarm_tcsr(fep, fep->pps_channel);
>         spin_unlock_irqrestore(&fep->tmreg_lock, flags);
>=20
>         hrtimer_cancel(&fep->perout_timer);
>         if (fep->ptp_clock)
>                 ptp_clock_unregister(fep->ptp_clock);
>=20
> The PEROUT enable path checks ptp_present and starts perout_timer under
> the same lock. Thus an enable either precedes this state transition
> and is drained, or observes inactive state and cannot start the timer.
> A late direct PEROUT call observes perout_enable =3D=3D false, and the PP=
S
> restore path is rejected by the enable-time ptp_present check.
>=20
> This removes the duplicate pre-unregister disable calls and the
> post-unregister cleanup block. It also handles active PEROUT, which

Make sense, this will be more concise.

> ptp_disable_all_events() does not disable for FEC.
>=20
> This is limited to channel state and PEROUT timer cleanup; the existing
> PHC/IRQ object-lifetime synchronization issues noted in v4 remain a
> separate topic. I am not claiming that this change resolves them.

Okay, that is another issue, and it should be addressed by a separate
patch. No need to fix it in this series.

