Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440666;
	b=Hb81oMCgr3yVb3TEJ8rNwQGGy06n+0ZCt+dH2hPo8eFLNHH4OOaeR+o29LqsqgMI4Y9z
	 R8eNvERxmv4TKOR7CeEX71N+SbnTWEkuT6uXq88Kvgl+rpwppl0vhryuV+eaa8OQ0XRKZ
	 u8mzObVA9UoWVpcXKurIOKIvq655J15fEGkQgziXyZ2o8OpheMkd6Kglxnhx94B3Y1ObV
	 pX2BmJ5i5RxshA/Tw5IhBE29QAh/iMxx7JPdjdHJ1lVZxwFi/Z2+sFTgOEULtbKunBPO2
	 QxlN+0XmELTFv/dRQ/4VgeKW7f6AiO5aNud1NrZShKAVt4WqFEdmLYlF5TNrHcR0z4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440666;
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
	bh=gjtxwA7B3b9h3fmE40oZftL2QwTWP63Obl7X6qQAS8c=;
	b=4mcafdIHMrm0LP1PL3jxAHhbSjEl+S8pMsiDCWg4voVNwa0Jt3tKs+/PE98SseZqZrAV
	 dDy8st1qBSIfmsVoBfeVphj+KTqQmFYyHtErrNuGxZA8D/Y+5JcLd/OysV+1HLAAnoxXM
	 bCPbrk+Alw1gxZJPrV+sRBPcEQKQh1HVIUo0dEGAwi23sCVSLUCAxRJT0KdmaAgZcIwbx
	 MSmXBJRii8hemzCLIbmzYa0jxAPrXTWuiSa+7lhjg+73xixm6U1JmzsebIfwytbX5NN64
	 7KHPIu/oNuefiZ/fa8jDadZi2PiZ/papNlg9U0xo3Qir7eBONla2kU0IlgOCxGdC6xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=variscite.com;
	spf=pass smtp.mailfrom=variscite.com;
	dkim=pass header.d=variscite.com header.i=@variscite.com header.a=rsa-sha256 header.s=selector2 header.b=K1ykieXs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.129
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021129.outbound.protection.outlook.com [52.101.65.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBA8606A320
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 17:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBA8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=variscite.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=variscite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=variscite.com header.i=@variscite.com header.a=rsa-sha256 header.s=selector2 header.b=K1ykieXs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JEVvbU3/LCDfw/TgPV6l6b8MvVo6wmKE/SKNzX3lVKn1yjfr4la4JlLmyKXgfrUIcOJOlZMWbRycXOWPgtoghkQbu3hguhncrr7EQGPX2paqOy25A123gZtCrDAfCQ0isZ9d2VmgtqgfwQptQ3TSoYCWZ/pKM2DZ06zYInf3+fUMtx/n7HbV7z5424pvMlSuGwGe7sD/IIiQZQkHT9/1ryzDEn5JCGkpS0GdI0wuxQGtMsPwERUmb5c0zqOJN4ej6HydnCsS6WH2n1PhxxH885Zy4KrHEXyTZqLF08MPtyOnh6vatQvzb6N1AG6ip4cmmlPxOvau27T93RbL2OLe6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gjtxwA7B3b9h3fmE40oZftL2QwTWP63Obl7X6qQAS8c=;
 b=W0Jvbg5pFPTsXlVGcstpQXI7HQe63nuX85FQHkJUGUtiL3Fz1sQRanivpw2vain7txSnV6HlDZAiGDY/8Xg0+0vIxkhe9Lqr+DquPKxUqAq9WlZgvSrbI+D+cGpJF/0obHc/CQDkFEgZYzXVQZ8q8h+w5XY+OaA/JjXCMGj7oG0NZKE+twvUK5x0UId3qzQcnziKPKoG7HIz6rpaLVyw76HrX0eBnAVRUc4r6w1IkQVwr6LHSptDyRwlRmuPi1E4gZv4PbL/HkbAuSFzMRjbrcNrplkG4DLUfS1qh8MivKM4o4TmZFnKHs0kjiJco25jEfUpdr2OiUWtG1Yd+QLTYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=variscite.com; dmarc=pass action=none
 header.from=variscite.com; dkim=pass header.d=variscite.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=variscite.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gjtxwA7B3b9h3fmE40oZftL2QwTWP63Obl7X6qQAS8c=;
 b=K1ykieXsTihkt74zQA3o3/27vGmogi/as5k3p5WgLTq1y3otATpOOkpSW+Ho4tS8pY0T1IGBK8XE65nTjp82rSAgGMc+t1ZFnP8Xm8eSTRa4ylZmfuFhXbMQ5YIYhd0UnLs2Co/t+EVG3fS56+swfS86CeqjwAyM6nLcRbhzaUoLCT7fbO2BYAa9iahBVtLA2I+ylm4X/j4lkiW/qdyzHLfH3lFY/0e5ba6PZ2iyu2lTr+RPJ5bNQzuamsYX+O1bO8Xc7DHwYpn9S5eohnOpx/++J1xMrDyOFsvOWZfj4koaU6kL71fWS2eux+V3ZfAT2H2KOmREZC+UEbwDryYx8w==
Received: from AM6PR08MB5256.eurprd08.prod.outlook.com (2603:10a6:20b:e7::32)
 by VE1PR08MB5824.eurprd08.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 17:04:19 +0000
Received: from AM6PR08MB5256.eurprd08.prod.outlook.com
 ([fe80::5caf:2af8:a051:9b55]) by AM6PR08MB5256.eurprd08.prod.outlook.com
 ([fe80::5caf:2af8:a051:9b55%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 17:04:19 +0000
From: Stefano Radaelli <stefano.r@variscite.com>
To: Fabio Estevam <festevam@gmail.com>, "Peng Fan (OSS)"
	<peng.fan@oss.nxp.com>
CC: "Frank.Li@nxp.com" <Frank.Li@nxp.com>, "robh@kernel.org"
	<robh@kernel.org>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
	"conor+dt@kernel.org" <conor+dt@kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock select
 as <1>
Thread-Topic: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock
 select as <1>
Thread-Index: AQHdiYLt/COPcK+fukazTceuv5bRPrdZGCaAgANt6ACAADo4m4ADK0ry
Date: Wed, 16 Dec 2026 17:04:18 +0000
Message-ID:
 <AM6PR08MB52569F1E5C70324B3C67E9A7E95E2@AM6PR08MB5256.eurprd08.prod.outlook.com>
References: <20261211151831.898287-1-festevam@gmail.com>
 <20261212084842.1569261-1-peng.fan@oss.nxp.com>
 <CAOMZO5Ae==w4TtAEfy97VfuH_p3=VXKO_sgrQCnzMzn1nO-0XQ@mail.gmail.com>
 <AM6PR08MB52561FD638B0F554BBAE9260E9502@AM6PR08MB5256.eurprd08.prod.outlook.com>
In-Reply-To:
 <AM6PR08MB52561FD638B0F554BBAE9260E9502@AM6PR08MB5256.eurprd08.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=variscite.com;
x-ms-traffictypediagnostic: AM6PR08MB5256:EE_|VE1PR08MB5824:EE_
x-ms-publictraffictype: Email
client-request-id: 1297f395-b309-4624-b25c-4b49c6ed2cdc
request-id: 6a7b187c-dd79-4ef3-e828-08df5b969f98
x-ms-office365-filtering-correlation-id: 6a7b187c-dd79-4ef3-e828-08df5b969f98
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261009223027099003|261021123027099003|261102123227099003|261021121427099003|261022075727099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 1LKPOfbo1ckoSSJFeyQeOxT0apVRpJzrY9XCpW6oYuWz/JDUnUPpfq0mladYJVAkl309I3uL6suRND+l7umHkbnPbbTNx59rm4hN12iYpq7oPPSp5wZnewsNoU3LvgX+SQXpiR7B90TNT/atBCqHWC8RuDIIQnm+gHaRH2YfDvCu3q4Hh5UKm8Sxn9/iPjixRq8GzG1HqhGdezRkwCmWCQbK1UWm9qLZVGLdGKjrOLKtg3J32XaTMKtNoKNcLGnLKoVIEpcAsra+PAFcVdfLnQKxVl3VMUTw+OOxll3QtwsJun345p54kf8DWdTjvhqwL4exFReBgb2wn7N40p7BiXF4iyB1rfPK/wQkzvaX1ZH56T+q0eYT5bQvksmwmSBsz3JQNcjz3My/rbZzvjKLKVc1BHByNCxB+riRbeRl8y2hRSO2ogFtQtKIEIL5W4RhQNTzpArp6aILyP16qSFnVpiaerTRv6iVD9kCuA918/JVaPkpTv6OtT4TiD98bdMRZjBiqu0ZttAQ8fDwNeu7taeweBV7zrRFSQJvRUw/RuaOGl4ZzlbJQdYNyBtp5j0AkeOWH76ZcRE2WHXGiux2U9JbB9BRqB7aQt9I8/f37+ob5zoyAZaZ78F3oLU3+zatnrJ4vdPFIDqCysCkf7ZzZybZCz8eG9HosNcugfN0RjM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?ebLC4qdwJ6FkHp23AIuYaY22wxm2WX4h1+FrQGdkQt38dJ1qv3LBLMC4?=
 =?Windows-1252?Q?Q0COwdEouNv74Pvf7fLyzSx4/9wH5j1ILy3+zpoTT/TOi5AWtBj8XpSH?=
 =?Windows-1252?Q?/LGnnwkPV7N5PA7CFmzYCZ5yIB4oWk2qbsEWn2RSUVIXN8YbBaV5zRr7?=
 =?Windows-1252?Q?g3bVMOPnSoY0nVCdkLbTFgmGunph9IgVSlmnXRg7Jm7rLLAu5pE0zagZ?=
 =?Windows-1252?Q?OTDnvD95+iQZ7FZcbCgbb2StHpLvpG429QPmJAu+JuZLxDkZdF32urAg?=
 =?Windows-1252?Q?KhpxIFr3PWU64p1BXxMRwCq3cAO0qo+zk6rGshzzuguWdO7NBXdJv0kT?=
 =?Windows-1252?Q?2bqlvNkIwyBTQfj8aNkWjKhAnGBK/q2tg+pT+KmXewlPqgduG6Hl3AiT?=
 =?Windows-1252?Q?hJMAwoka4AaYy/0WxNY5L3mgVGOg2/80ETtaAyikP3CcoNLH/4fzepGK?=
 =?Windows-1252?Q?wE17t9HHASdkBW2X5oStsxFCh3YTsWubEN2CVpwitXN9jNIkfRaTu/zs?=
 =?Windows-1252?Q?6OPxAEyE5lYdua8pzCNFMutHd7RybXcrPLk84FwLpXwVtS09mnhCRs63?=
 =?Windows-1252?Q?NP+w67kKYvpQ/FGxq8Dm2lv+Gc8b+kXjGKaTYmieHgjwQLHc+NDfrhYr?=
 =?Windows-1252?Q?2zyBayPYVCM14V9riaaVu9xbVXPE0R0YalqGlVg+5QBMIUjfpOHxtvuo?=
 =?Windows-1252?Q?YHrywXw41Knv8Kq5k5opUrtKGSquxQaAgX6NBtZKaFz7d5v9L7FcMRuf?=
 =?Windows-1252?Q?KydvK4r9/pakzbCHrKVAxrYQNnl24UEBxWx/PlNAStn258coYwZ2N5WK?=
 =?Windows-1252?Q?kXp4Cl33OBDeTzOO5tXsjYa0Ynsj8Jr0OGqJhX8XjITXzm1VkoUuMFts?=
 =?Windows-1252?Q?gUs2e2EU6Px88jO23dZnDQTHyNFcmi/WovHIG4zTp77MpLoZXyQLtwfP?=
 =?Windows-1252?Q?jxI329iOCCxV+3nAtkn4UfZvMZR2DUntBKsofczdarI5UaQbAmGLMLgk?=
 =?Windows-1252?Q?wWO79FzoXSDdsuAWH/A2FmKYMFV7cAD/sPtWPkM4knITTBDKfeFZhrWi?=
 =?Windows-1252?Q?nmHfESQmL9wPTeO3/76h03q5Z8321E49+7Oa/7GdvDzneyZI3X909KtX?=
 =?Windows-1252?Q?OY+7qgx+oV2VpYlyTBaT8ZOt28FOpYTc/D+SuxieQxdDnUbW/mG6XpxC?=
 =?Windows-1252?Q?K6L6jH5+XFd0P10j9PpfXc2BZDc0REwQtEdat2qbmNmcSO/JD7tPFZuZ?=
 =?Windows-1252?Q?25hFct7f1On9C/HeiQPSl1It63nhEW4ovMe19u0YAW9MRyfgiKg6hCHD?=
 =?Windows-1252?Q?4KUESjCHxEdd8OU1jNYBOK3YbK5VluhHPSA6EQ2GehOiFoYypE8Vb2wk?=
 =?Windows-1252?Q?OrbAlIv3iqgoCUZ/u07jLw2vJm2O5DgihGE0BbaFeEAOJ2FQTAN/e41y?=
 =?Windows-1252?Q?VNfgZZyzoH78OUa+aG7JrW66m7iJXJ09+Vm9UPSuZOS9U8YcGF0b7krA?=
 =?Windows-1252?Q?wI54KR3SBQe5Cmmjf6fO3csCicBKKut5tTwXslZa3KV3kR1LLvE2v3Jb?=
 =?Windows-1252?Q?7QrbiAovSdBhez4b92G9bJJkiqJf5jv/11ZeWHslVsPHiZawKKp9foCU?=
 =?Windows-1252?Q?zb/25BSyeIY8ETNiG1EP3iQYAhZmEsHFp6tEHCzrbaB5BQLKqE99EqB8?=
 =?Windows-1252?Q?gDGz9tI1BKB/paeIBYLg8mS5y/NmJTdY3TEu6sj1Kw7JJ9Rxg5Z1mjJm?=
 =?Windows-1252?Q?2NASrBB272PXEGi7Ny/ytHYN0eeZ88yHRecQPfRyRxPQW0bd07t9Qnnm?=
 =?Windows-1252?Q?MxLR6ijRJheotnD5Jx3zZTte8BJGw3HJoUkDayWMvEziBf/m4OC+gsAV?=
 =?Windows-1252?Q?xJfll3NZkGXLGQ=3D=3D?=
Content-Type: text/plain; charset="Windows-1252"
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
X-OriginatorOrg: variscite.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM6PR08MB5256.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a7b187c-dd79-4ef3-e828-08df5b969f98
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 17:04:18.9859
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 399ae6ac-38f4-4ef0-94a8-440b0ad581de
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MRIR1dTTypYYcw+z63bXMTOjRSqMOJqgGfX2Lw3qgKeG0p7/tMdV6QvsbepxrohZsQOCGRf+ExrcMWgAUEUbUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB5824

Hi Peng, Hi Fabio,=0A=
=0A=
> Sorry for the delayed reply. I=92m checking with our hardware team to=0A=
> confirm how the PHY reference clock is wired on both ENET1 and ENET2.=0A=
> I=92ll follow up here as soon as I have an update.=0A=
=0A=
We have completed our hardware tests and I can confirm that both PHYs=0A=
receive a 50 MHz reference clock from the SoC.=0A=
=0A=
We removed the micrel,rmii-reference-clock-select-25-mhz property and=0A=
the 25 MHz fixed clock, using the corresponding SoC reference clocks=0A=
instead. Both Ethernet interfaces worked correctly at 100 Mbps full=0A=
duplex.=0A=
=0A=
We are about to submit v7 of our series extending Variscite i.MX6UL=0A=
support [1] and will include these changes as well. Feel free to drop=0A=
this patch in favor of the upcoming series.=0A=
=0A=
Thanks for pointing this out!=0A=
=0A=
[1] https://patchwork.kernel.org/project/imx/list/?series=3D1234801=0A=
=0A=
Best regards,=0A=
Stefano=
