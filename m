Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507419;
	b=wJLnZyllMt+e73bZF2XpimXm8arhnxUgxoUJWPpLdE5Aub11k1gDlq0GvPZYLY/DXL+k
	 0tbBR5s/Jrbl1OJb/VnddjRgjtObGelznk9mdm9Z2TcrGzpSgzpnOlOy2nsghbTM8EnNS
	 +qf93/9Ez2VocmRLGHEHvANpLALO1QsgHM/Vc47T61cUpccvlqAt8aU/r2+3xdwD3wxoU
	 xCzWxTgx8sdXnDaAJMggfAbLWL0Y25IqUI92+Drs93XLF2INS+dnMnw1tAtbonuHP1sKe
	 5SnDuOZv7APKC2jO4MPfxr5fv4r9fcYHijy3ukMK/hVWufihSnXOPnhktSnFgjyBwWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507419;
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
	bh=GOSdRUJYenANe5K/TUPmjqBBsFUIHDdgbimmIKplgJ8=;
	b=jVtR0t3T51W1tK0uBVuvnYkrUeq0Rj3CMg4bb8Z48HaZJjGsOgJRsijmrH+qocWSo3kQ
	 BgrLjT8msLeiLsh/sXg+6gv7aQt0CrqVFB+4VBChvdKg3RaMdxYdpoxLRBiy3oheapvti
	 cdrm0scL33xtvzlQxvmlUpYoFUd+Qjqt+x7UGN2zJP8OSTMgH4CUpsu3hCQoeuH9qAh9g
	 w1d+JBw58hdO643oHR1OXk6qAlmO3TYCqkZ1rH4V0iEUhH6n8OJFK+tuJNBl24K3+1sYu
	 1au3ueL+HtdSHaZ8aVfCrVKKgAW9zzpvmx3WPF0OR8jxub3o5FMt80l8MOgCTcmE/yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=TONfo3re;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.65
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010065.outbound.protection.outlook.com [52.101.84.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8957C606A31D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 11:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8957C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=TONfo3re
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mkqcmusvkWLN/czSxQ4PwncOpcLu3J90BA70v9h+aElKnp6Mng3fxTxWU0mxkT1+ipUxIf0DPodKoAVax3Cvp56zgQ/NCeaWLtUaP4XYbvmS+3/ZG+kkQjScn3afN9KPFh1VYbT4uweBdJ+RrBIqwcaeP3urfNiT5LT/o30Y6tPGnccXmaXlvh+unTrINcfS6IHyVXfmx7ZiMcfhYgCktfoURw2OkeyqWDZ+XtDXm5L4An139IgGDvE/fmk3LFeBBKQVrzPjmSZW1fEkmjqipDFSsvlpQTZSr9ZfU8aPPD8nUH8r6ccz7eDqVEINJIusMPy2duvs0M6Ygd+c+gccdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GOSdRUJYenANe5K/TUPmjqBBsFUIHDdgbimmIKplgJ8=;
 b=aYWydhg8q7hHIJYSQySsHvEyhApklCYn9C5sohtEvDy4SuR7h6zI+f3qnYIl3y3n+Akd0YswMo69Jh+up5z473Q6DEfwTfL/q1wrdk96+m1Bydu432y6H+QIK5msIYG21z5orlvN34CaQhDoFX5PrvVwIVJsfM5VVMktGgkz07iKkb9fOXiFgqA+fT4AzQG2d+mMdnQKZ/sAx5CbXJ2vM+7WXZVd8ZfZa1eaebcLwXeaPpTQPznOVElhxVShPo8IRqRwMyd5j2dKAkGwYrY+kS1ji22qftaNtBg3MWYBFfcpzCmGvAuwcSrVF0NoDNQkgmJVJcOV6DqjGX+LSshxIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GOSdRUJYenANe5K/TUPmjqBBsFUIHDdgbimmIKplgJ8=;
 b=TONfo3reoSGGZVNhLj5FfugOs8CaVcnxOvOhUcJ6iGS4iYuhybs79VugJ4drvvCg58EttZHu0yZhgN9mUkFrP0GL0Lk6xSKQxy+Q/RiHcFJe+Ls2/FJERt0WTj0wy7//DnFPXvYVem5uuGF1/KvjYwb7E2Mnfoes3/V0+mmR7TFW3M5avvnQsROGr2F1q0nRgNxAZ68wrqDfXbi0XdjLYe9cEnxkpB9mohR6BuQhDXA6M5B9+ahHWQGa2K+mtblpxAjgOF3CU3AppKy1Q1oNlAEfyxywf9zJQ6icfY3ynHabETNx+BocS/BKaLWMhbkbvNh3DYQmQG31ezvghvF0JA==
Received: from GV2PR04MB11740.eurprd04.prod.outlook.com
 (2603:10a6:150:2cd::13) by DB5PR04MB12179.eurprd04.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 11:36:55 +0000
Received: from GV2PR04MB11740.eurprd04.prod.outlook.com
 ([fe80::ca5f:7e1c:a67a:a490]) by GV2PR04MB11740.eurprd04.prod.outlook.com
 ([fe80::ca5f:7e1c:a67a:a490%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 11:36:54 +0000
From: Claudiu Manoil <claudiu.manoil@nxp.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, dl-S32 <S32@nxp.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>, Wei Fang <wei.fang@nxp.com>, Clark
 Wang <xiaoning.wang@nxp.com>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>
Subject: RE: [PATCH net-next] net: enetc: Add VF workaround for erratum
 ERR053454
Thread-Topic: [PATCH net-next] net: enetc: Add VF workaround for erratum
 ERR053454
Thread-Index: AQHdhylCHmPr+JPqeUGQnkJVoWjU9LdZtNkAgAdtebA=
Date: Thu, 17 Dec 2026 11:36:54 +0000
Message-ID:
 <GV2PR04MB117406922724CEB1505958613965D2@GV2PR04MB11740.eurprd04.prod.outlook.com>
References: <20261208153150.2635334-1-claudiu.manoil@nxp.com>
 <179709796290.3148.616566864195111354@kernel.org>
In-Reply-To: <179709796290.3148.616566864195111354@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: GV2PR04MB11740:EE_|DB5PR04MB12179:EE_
x-ms-publictraffictype: Email
client-request-id: 8c4aa6f7-cbfe-4973-bfd1-18d02e2afbc1
request-id: b5d1d553-7d98-4377-4fb4-08df5c320ce0
x-ms-office365-filtering-correlation-id: b5d1d553-7d98-4377-4fb4-08df5c320ce0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|19092799006|22082099003|38070700021|18002099003|10067099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|4143699003|56012099006|5023799004|11063799006|3023799007;
x-microsoft-antispam-message-info:
 tuiMjVan1xE4BZU7Am/t2iKFSRKrAeB3mWzv2jsIPEk/u3fwRLVNm/oZ/ZSSVChMRRDxjgmDxRKgYO7QRuecTccp2anoUhri8yGSkWE1xqe9iwUvDIGu7VNacBN/4yKiXqm+Kyo/kMDoolfji0h9ye8x3tpNrZWVcgnqKhkvxYzspogfKzRFFqwUvZlpnlz9b9tz5Cwb7XQzBLO8pa4ZCOlumGnN7jAFxM+eR2/iKeRviMGgCqvZlnjChjt1GMSjnHBjt8EsWf8JthAzlGBlqhQXg55FYocnEBxOvu9Lqbjxs9c1wcgNC3sq5u8/SV1iwJRO6oMGh+bFfy/gFdRveixQYZaTMtuF4J2reHoEBac8uL+a8OpUEgcG8bzbWjnAPZJgyuG1DCbOsKpTaFeyOqNmR5TY0/TIvnvuSYdow1/DJQN7fEI3fBEaltqn5zFZa9ljQa1BKvUeNYzl8CoY17W/ZW9C4tnpJ1knPb0L6kqf2Xc4lq8Mkq9IFz+ris8acEvx0ZxuXpUDVyQl4gs3A2Q9kKNNVzQqmHhQyJ0OfUvXPPXUpD42YDvjfhPHtNQoxjVDmDM+Divg2Jw35u6TnkqH9UI2H+2+zCcj7SRQVpY4mxC6ePfKLvzBr4AdZkFvVEjMXqvwvGvjUGlxawEzxEfzLbJDtFJcF2BUcTArvvYuyriCGp63w+ONxz4MYmkzoDRUn5qC2ZBITHZR74e+5yPo2sRheBmVPakgmFW5du0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(19092799006)(22082099003)(38070700021)(18002099003)(10067099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(4143699003)(56012099006)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?22VdY6Q0iv6pxWa7gf8KH0nhO7otqMnFzsViXC+WhJHWZ95OuzKWa9Lp9WcI?=
 =?us-ascii?Q?to+4gEWSPJYz3EvsNQdsGvoZdbFL3Px2BPao3sa8mMQJuphRTErBIqxyGORX?=
 =?us-ascii?Q?SDZkQShUoxqs4yh6IRWSVnj37SyvmEy0QlnjAuk0eY8k6G1kfIUfi3AZUYgl?=
 =?us-ascii?Q?lt+spy+oliZ8CxpN4nt/rer1aPZ+TkHgmUzKLuJcB5qt/SMU0MffxWAasHj4?=
 =?us-ascii?Q?uWcuBhOaVs/bj9R8+ixjLSff3lHm0IR3YRZEEDZHOSQsYlLedtEr3td6nRFh?=
 =?us-ascii?Q?GuluokvOzlIjNVfw80EPXsL3BRc+KpOOS/LeN1VrgixSL62aoqoh1IQmotay?=
 =?us-ascii?Q?Lzpqs9hU38AZHqVVIoRiEyGzBnIKhadvju5koKa+ZHcNbWSn2fyTqQPoEuya?=
 =?us-ascii?Q?1SmJA2Pvf/KSW068TdnDqEe4Bqbtu2KS1LxnsM8FdCjZmYw1jx1J4VvlOygt?=
 =?us-ascii?Q?20h1zBx64oft1+/jojQPvKZgseNuFPOmCZ48fKrnu1o4VTjQus/rY3NC7i25?=
 =?us-ascii?Q?Cw+XYAXhiKg5T1tjTHAgihupjQUQdD7t0WJrZnWeKEwE5sUy6vCJEDHOTCUs?=
 =?us-ascii?Q?KjxVyaFjoeJamixu8A7IoNFssmYUig/VJpwYtXjwN9CLrYPMHyJN2Gy67IjW?=
 =?us-ascii?Q?eR8nKFNgEJGGJFiBk2fVcxA5yJtIpIMm4HXbfYR+oq0G1QHSp6TMcc7IO2Xh?=
 =?us-ascii?Q?omOJM+BFgH52ZEQJYM0aE62jIoXOv2ng03Hy1ty3n3pSzjzzApQ1qLax0Gqj?=
 =?us-ascii?Q?o91c96rtEdFRHASKjVwMGkkCXgdA8nxF0F4zn6u/ofDdDsCI6WF3uhDBWzEX?=
 =?us-ascii?Q?3pvmClfJuZho0J7zkEzS+FBYJKohQm5zHRc1vAj4gjsRXBPIOVg5Lzr8Kwif?=
 =?us-ascii?Q?lYgSfE7T/adu9V6XIdpmoLELvfmkWaPEzGglLrwyZzsqSoGlmAGPJDNJu/f4?=
 =?us-ascii?Q?QANmWtjCqqeIoh0TqkPwsjnWPH4zwEyNVAzFRN2MoVc/fSrbeCiEvkFycqbx?=
 =?us-ascii?Q?smAaiLje0Ds43kih/4EKYGc9vfUF99+VLJV5cAoJtTJjZbIs5JwzNULjE3xt?=
 =?us-ascii?Q?8rOPr9wP5Fp6IjxNFJ8Y01Rhml8cfiWw145RjNRy2P2GsnbqCNdMep16jOAG?=
 =?us-ascii?Q?vVZhR2X2g3fo54J+FGXcU/YQNJX5HOkMsv23FeugFoF3mPBTl389sgcRpfOo?=
 =?us-ascii?Q?RO/r/IKqP3ek2uX/ThA5umLiFS3UAt2eJqxDVtBH2HdP7trBciFL0+JkuWZ4?=
 =?us-ascii?Q?NRrA4sJr35CCLAs1qOLZ0wqeuXwgcjjo48X1bLNRSuwL+08ZjDUzv62L4mLT?=
 =?us-ascii?Q?kdxdpJoEup0GAE070qWPseIiedNPV+i+HOIJXHADQQBJk0InA5rj4tKqf9uM?=
 =?us-ascii?Q?PdgFt6xUZy0G7ttNZJ2d70bVqFEhb0TS+ARbjG20pLwW7e7Ue1SMCrAx7kmK?=
 =?us-ascii?Q?nlGZCUIvtRLXmPY1caLRHImSckiZ0ZhXATexqIvcIpR7HQuSFRM5gTjlGU1P?=
 =?us-ascii?Q?q1p3DQQwE6FWed9mgovgNQPpFtmp6hNkabXmclnac4BlJOM4pX+LE/oAFEJo?=
 =?us-ascii?Q?eTbp/D30XARaGgvDyuH3aMTeFU68qh72fi7FOBAvfBA9/jRgUrEFnbEclPs4?=
 =?us-ascii?Q?4mfs+qn/cX8/cJS3ZQj6lYfIKCe2w39NM99POeFRueQxzIa1Bbpqg7i+n+2A?=
 =?us-ascii?Q?gp8D0Pp4SkSFVd21rptvo95FTkZTk+NiMPqGF6kcr+lXcS/0YPaUMIXVoVFi?=
 =?us-ascii?Q?ua0axdglug=3D=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB11740.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b5d1d553-7d98-4377-4fb4-08df5c320ce0
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 11:36:54.3878
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +7bxLMQ+TTqjLRGZ/AnRD6Vk2c0Mhe2rS0jMhfGRSPTpS4UUZCY0wuQ2Dvl9IfcwbM4Fupop7NWpZRUPcpqOmA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR04MB12179

From: netdev-bot+sashiko@kernel.org <netdev-bot+sashiko@kernel.org>
Sent: Saturday, December 12, 2026 7:53 PM
> To: Claudiu Manoil <claudiu.manoil@nxp.com>
[...]
> Subject: Re: [PATCH net-next] net: enetc: Add VF workaround for erratum
> ERR053454
>=20
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
>=20
> Critical: 0 * High: 2 * Medium: 2 * Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The ERR053454 workaround trusts whatever SIBCAR holds when
>   enetc_pci_probe() runs.
> - [High] For every ENETC v4 VF (i.MX95/i.MX94 as well as S32N7), the
>   patch drops the FLR that used to run first in enetc_pci_probe().
> - [Medium] The patch reads only SIBCAR (ENETC_SICAR0) before the FLR.
> - [Medium] The patch does the VSI FLR in enetc_pci_probe() but returns
>   without writing SIBCAR/SICCAR back.
> - [Low] Commit 24579bb24660 ("net: enetc: Enable probing of version 4.4
>   devices") added the ENETC_REV_4_4 / NXP_ENETC_VF_DEV_ID entry...
>=20
> --
>=20
> net: enetc: Add VF workaround for erratum ERR053454
>=20
> This patch works around erratum ERR053454 on ENETC v4 VFs. On these VFs
> a VSI FLR loads SIBCAR/SICCAR with the register map reset values instead =
of
> the IERB values. For v4 VFs, enetc_pci_probe() now skips the initial FLR,
> saves SIBCAR and then issues the FLR. enetc_configure_si() later writes t=
he
> saved value to both SIBCAR and SICCAR.
>=20
[...]
>=20
> [Severity: Medium]
> Only SIBCAR is read before the FLR, and that value is written into SICCAR
> here. Is EaCAR guaranteed to match EaBCAR on v4?
>=20
> The commit message describes the workaround as:
>=20
>   read SIBCAR/SICCAR before the VSI FLR and write the values back after i=
t
>=20
> and justifies the shortcut with:
>=20
>   since the driver uses the same attributes for buffers and for the CBDR
>=20
> That holds for v1, where enetc_configure_si() and enetc_setup_cbdr() both
> write ENETC_SICAR_RD_COHERENT | ENETC_SICAR_WR_COHERENT. On v4
> the driver never programs these attributes. They appear to come from
> firmware, and I couldn't find any EaBCAR/EaCAR programming in
> drivers/net/ethernet/freescale/enetc.
>=20
> If firmware sets EaCAR differently from EaBCAR, the CBDR/NTMP commands
> would run with the wrong SICCAR value. That starts with the RSS table set=
up
> later in enetc_configure_si(). Could ENETC_SICAR2 also be read before the
> FLR and restored on its own?
>=20

To date, SIBCAR and SICCAR must have the same attribute values, so there is
no legitimate issue programming them with the same value.
However, I'm preparing v2 where this concern should no longer arise (see be=
low).

> >  	}
> >
> >  	/* enable SI */
> > @@ -3717,12 +3721,18 @@ static void enetc_detect_errata(struct enetc_si=
 *si)
> >
> >  int enetc_pci_probe(struct pci_dev *pdev, const char *name, int sizeof=
_priv)
> >  {
> > +	bool is_enetc4_vf =3D false;
> >  	struct enetc_si *si, *p;
> >  	struct enetc_hw *hw;
> >  	size_t alloc_size;
> >  	int err, len;
> >
> > -	pcie_flr(pdev);
> > +	if (pdev->revision =3D=3D ENETC_REV4 && pdev->device =3D=3D NXP_ENETC=
_VF_DEV_ID)
> > +		is_enetc4_vf =3D true;
> > +
> > +	if (!is_enetc4_vf)
> > +		pcie_flr(pdev);
> > +
>=20
> [Severity: High]
> The early FLR is now skipped for all v4 VFs, including i.MX95/i.MX94 as
> well as S32N7. These VFs are reset only after bus mastering has been
> enabled:
>=20
> enetc_pci_probe()
>     pci_enable_device_mem(pdev);
>     ...
>     pci_set_master(pdev);
>     kzalloc() / ioremap()
>     enetc_rd(hw, ENETC_SICAR0);
>     pci_save_state(pdev);
>     pcie_flr(pdev);    <- waits for pending transactions first
>=20
> Can a VF with stale ring state DMA into memory during this window?
>=20
> None of the enetc drivers has a .shutdown callback. On kexec,
> pci_device_shutdown() therefore only calls pci_clear_master(), and the SI
> enable, ring enables and BD ring base addresses stay programmed.
>=20
> Take a v4 VF passed through to a guest that then kexecs. The host does no=
t
> reset the VF, and the guest has no PF that could reset it. The new kernel=
's
> probe sets bus mastering again.
>=20
> Until pcie_flr() completes, the VF could write received frames into the o=
ld
> kernel's RX buffer addresses or fetch stale TX BDs. Those addresses are
> valid in the guest's IOMMU domain, so nothing would block the writes.
>=20
> Before this patch the FLR ran before pci_set_master(). Could that order b=
e
> kept for v4 VFs, for example by enabling bus mastering only after the FLR=
?
>=20

Preparing v2, where the erratum is implemented as a PCIe reset quirk for th=
e
VF.

>=20
> > @@ -3779,8 +3789,26 @@ int enetc_pci_probe(struct pci_dev *pdev, const
> char *name, int sizeof_priv)
> >
> >  	enetc_detect_errata(si);
> >
> > +	if (is_enetc4_vf) {
> > +		si->cache_attr =3D enetc_rd(hw, ENETC_SICAR0);
>=20
> [Severity: High]
> Is SIBCAR guaranteed to still hold the IERB value here? The commit messag=
e
> says it:
>=20
>   still holds the IERB-programmed value at that point
>=20
> That seems to be true only if no VSI FLR has happened since the PF create=
d
> the VF. Several paths look like they can leave SIBCAR at its reset value
> before this read.
>=20
> First, the new err_flr path below frees si without writing the saved valu=
e
> back.
>=20
> Second, enetc_vf_probe() can fail after enetc_pci_probe() returns but
> before enetc_configure_si() runs. This happens if enetc_get_driver_data()=
,
> alloc_etherdev_mqs(), si->ops->setup_cbdr() or enetc_alloc_si_resources()
> fails:
>=20
> enetc_vf_probe()
>     enetc_pci_probe()          <- FLR, SIBCAR/SICCAR now at reset values
>     ...                        <- one of the steps above fails
>     enetc_pci_remove(pdev);    <- si->cache_attr freed, nothing restored
>=20
> Third, other code can reset the VF. vfio-pci resets the function on open,
> via pci_try_reset_function() in vfio_pci_core_enable(), and again on clos=
e.
> The sysfs reset attribute and AER/DPC recovery also reset it.
>=20
> In each case the next probe would save the register map reset value and s=
et
> ENETC_ERR_VF_CACHE_ATTR. enetc_configure_si() would then write that
> reset
> value back to SIBCAR and SICCAR with no warning.
>=20
> For VF passthrough on S32N7, the host's vfio-pci reset runs before the
> guest's enetc_vf probe. Does the workaround have any effect in that case?
>=20
[...]

Ok, preparing v2, where the erratum is implemented as a PCIe reset quirk fo=
r
the VF. This should cover the vfio-pci reset case.

>=20
> > +		si->errata |=3D ENETC_ERR_VF_CACHE_ATTR;
> > +
> > +		/* The FLR clears the PCI config space, so save and restore
> > +		 * it around the reset, as the PCI core does.
> > +		 */
> > +		pci_save_state(pdev);
> > +		err =3D pcie_flr(pdev);
> > +		pci_restore_state(pdev);
>=20
> [Severity: Medium]
> The FLR happens here, but SIBCAR/SICCAR are not written back until
> enetc_configure_si(). In between, enetc_vf_probe() already does DMA while
> the registers hold the post-FLR reset values:
>=20
> enetc_vf_probe()
>     enetc_pci_probe()                   <- FLR, nothing restored
>     enetc_vf_get_revision()
>         enetc_vf_get_ip_minor_revision()
>             dma_alloc_coherent()
>             enetc_msg_vsi_send()        <- message fetched by DMA
>     si->ops->setup_cbdr()
>         ntmp_init_cbdr()                <- sets NETC_CBDR_MR_EN
>     enetc_configure_si()                <- SICAR0/SICAR2 restored here
>=20
> On S32N7, could the mailbox fetch with the wrong attributes make the PSI
> read stale data and fail the request?
>=20

False, the PSI-VSI mailbox is controlled by the SIMCAR register (offset 0x4=
4),
that is SICAR1, which is not affected by this erratum. So, the cache attrib=
utes
for the mailbox are configured correctly at this stage and the mailbox is
functional (not affected by this erratum).

[...]

pw-bot: cr
