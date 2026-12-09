Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796802875;
	b=phnFvZkfqEvwIXbYuiCnXptKYNCHCeQnucWAo3KLodQoA0ChvySvaxViXa2BpW+E6bnz
	 6jsDP1CKF3dLuzXOR+9Ac8GHiGW6+lCAUuqEJAG1Az2Az1Nc5utQk3WmEyx8I5CafjVgK
	 RtkZFd+qqHZ6U9ZkHCsYaCsGLjkNzXq3re6nKkCl/+2ws2D0MRXd5HbNBi26d5/QFxCuf
	 duefFyJQwkrPIQpAh2EeNT2tu3YbzUNOnpa5BclD/ghYuv+fYpYU0MswYrGfQcqPKHbMS
	 lp01VnESDyMZO/leY15HE13TrF+w59Qa/wxPuAgB/ovA3NxlIub6SaQ1AzbaJTZV6BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802875;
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
	bh=hQkwEje80y/W7+Thn+wBrv51CsxaC9nfbFsMG0BxiZs=;
	b=ACJPixrc66JGKttZJe1LyYyxgtEvVT5cJ+j99LkHf1y03jODykMjPzDuNtotstdeGiWr
	 f9z34bbcdOmYq4soEwb9/hc0xmeR7m1/nMBZOIFLTxuk3xWbrNAq3EMnOFL3tDEn3bejW
	 Z1L33T37iLrOvBjUFEQDSXzVKjrQWq41MWNkkDnzm1D2jwVXG9RUfbaSl0pYZ2O31H7FA
	 puPmlLwu48GZ2hAbty2d3iPMumTzSIYVQ2O5QJgreJ/aQoZH2Vqlyz+AaSgG2IWt/mQOg
	 u1JCoBUpy50mYQ6dTtURiBK3nAjJDjvIljS9V3hgsypTUsWM6dYGAw39pjsKsJlIyzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=XeDzVI52;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.66
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011066.outbound.protection.outlook.com [40.107.130.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD941606A32D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 07:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD941606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=XeDzVI52
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FLQm5nVN7s8FT+hndG4QEbVGykUuVmxdc4kKlv0KthP1f11r47x+p2ypV3wuVg1HLXhpJ4zjlV3u/uu82U30A/xAj9ux0hi/f4Xc/+sC36TXsz/sSV+gDwxMixlCEZqOrRE6DlC3naZCP2yf8s0DNAenJsFZ8JHbbxZuDON4eV1dDld928X5hsvm9Qw6nPAoYCMYRvHW8uOk+V9powRxlwcbXJ23SXWJLsH6+tf0On1hhtOGa4u7hi8Dtfp3AUE8H0zI23r/LaONx3B+NVKEhgIGR+wnnJXiuhsHIcgRr7FY2ue6YXdKrTD0zaiREHjCAAo8qK6+zntOh1SkSdxlLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hQkwEje80y/W7+Thn+wBrv51CsxaC9nfbFsMG0BxiZs=;
 b=mJq7tV3KbqyLXBF5aHyyeOsEfUNg4Lh1BeNWtZBQi4IepClG26UgfgildyE2K1zs5Gupj+K9Vq7TtRoxSppVAQVbAzL92k6bLicxYo7mdNnJiyJKO2E1hblQXmb1BpXB9BUMiaVoDzX6mc5OPfdeWfkwvYFOYBJkStKLgZOVEx0F584hXUvbTZZqRDVrST0hr35XMUZVoTgrjdpaBvhmZPoN2o0qRa69jvA7YSyIWiuG2X9IQUUjX4G0tkaRYFyxj/Bj0t1EPbmXO7k1ghFtDiI6XXi3G+Le8huJsxTCjhjYx7792x84bMZEVLtrMQnuk/+WzzoKDejGkRK2crYzUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hQkwEje80y/W7+Thn+wBrv51CsxaC9nfbFsMG0BxiZs=;
 b=XeDzVI52gXvda0ECsQ30YgNKsZvd02PzVIwEKDsaxqA7F3heiQdboh3wEUWYLL9o+267mXcJ658AQi1L9hylTcuzrvyCI6EyxtE7lLeEWQsfwFL2AnMuARX+Jcg+jNrZ/Oqg1bSfxLilQ0s35y9m/R/canXZ2RsPoaiRH2THGLs/OG1shAy4ne1p0Zh7NymdSVEKIRSuWV+mBW/Y1hwZTNYMp2tskgpp25iwUIre/QpVYuTGAYa0KietTVYAZz1fi5kDZ5Qmcezh48vjPk7FHB09sjiXkkgPgGENo+z1g0g2J2aB/i32FR7BBrpHXI0LrirDcgemfl4zDhVl5KI/Dg==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by GVXPR04MB12158.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 07:54:28 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 07:54:28 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Yaohan Li <shunsheng1218@gmail.com>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li
	<frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran
	<richardcochran@gmail.com>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Topic: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Index: AQHdhkED4IWTSVtABUaF0vAO11bu/LdUCsdIgAAsKfA=
Date: Wed, 9 Dec 2026 07:54:28 +0000
Message-ID:
 <AS4PR04MB93388C602C9956393B26A6BB88552@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
 <20261207114906.2893788-3-shunsheng1218@gmail.com> =?utf-8?q?=3CAS4PR04MB93?=
 =?utf-8?q?38FAA812F9E34DE6F4266588562=40AS4PR04MB9338=2Eeurprd04=2Eprod=2Eo?=
 =?utf-8?q?utlook=2Ecom=3E?=
 <179678615615.1325423.16450675304608741878@gmail.com>
In-Reply-To: <179678615615.1325423.16450675304608741878@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|GVXPR04MB12158:EE_
x-ms-publictraffictype: Email
client-request-id: db1b17ae-dccc-4c62-8d5e-a57cd09254ac
request-id: eda172e8-7a53-47b0-7d82-08df55c9a6dc
x-ms-office365-filtering-correlation-id: eda172e8-7a53-47b0-7d82-08df55c9a6dc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|376014|7416014|18002099003|22082099003|38070700021|10067099003|56012099006|261026135527099003|261026121527099003|261021133027099003|261021135927099003|261021130227099003|261026140227099003|261026130827099003|261028144727099003|261022075727099003|261021121427099003|261022115727099003|261022105027099003|261021123027099003|261022113327099003|261102123227099003|261009221227099003|261009223027099003|6133799003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 RohyT+vIqHoKiR+ocmoQiV00gmShAGiTEhdoR5bwkRPBjKbEpA97xw+A8XtUSJwJduKo4Yg++CFK6/HvFDdeTBH4aHlSIrtGmDXZVSjk8VdibQFZNFXLvXMqXJM280GER2d/s+cF6Hq/fli9Hd4L1crmf5UaheL0BCMNm+7RchrGz2I4RIG+3LT2uKFbtNJMUKgLvcvGNt9uPsKrzmAguDVXD0WUmN9zD/b1D/6mt/xS2dfQpjXfhqZrO7SmV4uSKwzbzNAKCv5zFWQaIhtSnfY6LbOY31IuVFXZC3qMciadwuKNed+ERPE+48faAzYmzcYfIawHhrx6zi0ZzdrYCMIyiOkqQ47IvBe02alZ0mOQ4XMTPvOibLMZVFVaaXjSNpUeXQHt4dmT6n0u7Cle7ISZD8SUU9E4fAnpruj8HMpl/Z5cqk3E/z/CGpxiXDCPP5vMNKpk0lKPsywrHQfuXDHYfc9z5z56I1BdMfNZXoFWG+qdW2qac5I7HFoL55ukfJr6npq1T0NxpzftfahB22aUx8Ez7FI2nBc0v8kDCk+XEFGsIQsLBDba4uNLLis4OGcL1xTMpJGULuducsAnlSpq4Mwb4eNwib/PdUEfGcAl/HWze/hLVSF/nWu/3N7s4vdySIaXjA7f8rcBXFLMzFcAU314x6dUqvN7r1Y0Wlk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261026135527099003)(261026121527099003)(261021133027099003)(261021135927099003)(261021130227099003)(261026140227099003)(261026130827099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022115727099003)(261022105027099003)(261021123027099003)(261022113327099003)(261102123227099003)(261009221227099003)(261009223027099003)(6133799003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?oc5t4UDziAVX7+uMQN36jCuBcXiN5NGcW1QBlJ0u9Iv2Sl6S4wnQ6skseqB/?=
 =?us-ascii?Q?3pBLHyYlQfz6B1aW4rX9kg0c1V+l7brH9FVrzxRuC22fN18D5xKOgowUhfkf?=
 =?us-ascii?Q?fD3XCEUPrByx3uLkwGx86vjK7muIooFkfUDfBZRE2qy0dI4l1gx3C+9Oy2BH?=
 =?us-ascii?Q?Fmb9gvBTdCY/mjpFsdmltcQwJltC3raka4b5pc4NE0BJZ85c///JdqosJlHp?=
 =?us-ascii?Q?GZgYwhj4AQLfWnlrFEd8pvAX56fBCG/PvruqdBbhW3uMrfEe+XGZguofe37O?=
 =?us-ascii?Q?tzw9yhPXFRx6fhyNzq4AmR6nGpWOlMG5jkddPzu4S4SE7dTJOchoCjhzdYek?=
 =?us-ascii?Q?vOA6nDFoIWPf+P37hq5CxSULnxOjbuRp0QSNGJlEF2c+RiVPsC/rSSN9XDwc?=
 =?us-ascii?Q?Yaxv2zEqPxkI1tKYVFdX/rfu8Jt+m2H0O81iGsDaTgwW/yQ5TOD7HsJslmlM?=
 =?us-ascii?Q?YWED6Tx96ZvRRZIGZR/lsSsbdGCgw/NdNAV9092bvScUdfSwyt+Jx+5FE7fq?=
 =?us-ascii?Q?QNWQPbQHEYdjBIGNrvMIgWCMXTyzUY70ibDh48jPhpnGnLH8qq9Zulu0MVvW?=
 =?us-ascii?Q?zu4HLz6NiHWnfEsJ5cxF/vycSphKIHFB2a6An+bo0jGJVndaOuNUupK4vGOn?=
 =?us-ascii?Q?DQTpLH3cRMJeDYnI5yO4dK/H2HPQaRyHXYoOwc/HPmIkMeuH7ILIuOcZQ/Lc?=
 =?us-ascii?Q?GP2ExuURJ5JMpDBiKJ7HrVFVqX/RN0zo0+tp/MBT03Yj1IE6aK48Np5Wn25z?=
 =?us-ascii?Q?vq3aopuBeYrWR+Mp7CNZj8+kofPEt7rUvtNF0GNQSQDC9vruptgPeobXEXap?=
 =?us-ascii?Q?CNngEjVDWXfnMsuH8IwA0ctyCKtrxk+kibN/A6HIe8Tt365GN/gXZQ8nLOzL?=
 =?us-ascii?Q?bu7RYgr5bGP3faVwuV+wlUlCWSU4bMHCNV4vqN760jf6kY12mnd+93nzos5n?=
 =?us-ascii?Q?BgRhl37oP7FAR4uivrLzNaWN+OaAXLlYZYFxiYFxQYBv7O6lQh6tNwNb3jBy?=
 =?us-ascii?Q?HOftoVi7caU/6kjmUTOg9DZZ7z1JixaWCY1Nmb9h/DQZUfMqRpEal0CKQKIx?=
 =?us-ascii?Q?zl8K9nI71f9SXbVFSiECDxU/AXKFLBjdA1ecqpVXihifZvaDytASnAb1A5Wi?=
 =?us-ascii?Q?PgV6oLhRtsOkeRRbb3ZtodgpNw6UQY3/TMf0qUahmdUgpUo5F1mI8f+gabt5?=
 =?us-ascii?Q?QXwu7H7ACZpRZqzr/8Eh8UbZ/HVY+Bv2RpWQaTwPpq1Grc7Q1P3IoSF1TbgL?=
 =?us-ascii?Q?nK3itbwTC2BBOUWSKFBTcXZGs+PnHuIpytbYyxexWOGyqgKCWe7TqOvjhHdJ?=
 =?us-ascii?Q?3fP3VhnF7Qls4RyxisojjgeB0UibCQBsaIKrG2xu1uRjVvxwbNRh/Ane+gOu?=
 =?us-ascii?Q?+WbYkkkGE+epEIX58yoYVM7SWWr+qlpPwF0/FjjnggpB0M9C14KRX13Qm4h4?=
 =?us-ascii?Q?VIxc6eV5GuH/d5OYOUHfPCNLABvR1/1ADBZr72Qhy7XbrU5d6nLSUgtCD/uw?=
 =?us-ascii?Q?hAf83uj73/z4fPLE6CL0iEw3EUSsbmzgMSa0+m5q39uqcbE+mw9KgEKBm0tG?=
 =?us-ascii?Q?mU04z8GudSY1tsA47kot11JzhQMe8hy1gLW/xj0x8Lso99/oMyfzi/dyjHsn?=
 =?us-ascii?Q?RzQ3/PRnYVbBzwQyH8MVFKBzqmwLDcjo3S4nV5rzjiE6aPk18zjIGj+BzlKo?=
 =?us-ascii?Q?0dUoKKjhCftxEg+VAVYMOx0TOiV9UaOeCuc3PCNtiPYV/ZSu?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: eda172e8-7a53-47b0-7d82-08df55c9a6dc
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 07:54:28.5616
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: woBP8TYcEZ2WYhHxhT2VZNsahZhCe6ApaLlKHvG1ZkbKhQCawmO+8ZGctUVcblJgWxqcb+tgk0aAEVK6EXJfgg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB12158

> In v3 I will use the existing unlock label in fec_ptp_enable() (patch 1/3=
)
> and switch fec_pps_interrupt() to spin_lock()/spin_unlock() (patch 2/3).
> Regarding the IRQ_HANDLED return in fec_pps_interrupt(), v2 already
> releases tmreg_lock right before "if (pps_enable)" (and before returning
> IRQ_NONE); I'll make that unlock flow clearer in v3.

Sorry, I misread the code, it would be great to make it clearer, for exampl=
e,
by using a goto statement.

>
> For fec_ptp_pps_disable(), the first check avoids canceling perout_timer
> when the request is already disallowed, while the second handles clock or

It is pointless, there is still a window to modify ptp_clk_on or pps_enable
after the check and before the timer is cancelled.

> PPS state changes during hrtimer_cancel().  Before changing clock-off
> PEROUT disable to always return 0, could you confirm whether writing 0 to
> FEC_ECNTRL on FEC_QUIRK_HAS_MULTI_QUEUES parts (e.g.
> i.MX6SX/i.MX8MQ)
> guarantees that the FEC_TCSR compare-channel configuration is cleared or
> disabled?  If so, skipping the MMIO write and returning 0 makes complete
> sense.

Writing 0 to FEC_ECNTRL only disable some MAC functionalities, it does not
reset the hardware. I think the best solution is that we need to clear FEC_=
TCSR
when the ptp_clk is disabled.

>
> Separately, Sashiko's review on 2/3 (<sashiko-outbox-256326@kernel.org>,
> https://lore.k/
> ernel.org%2Fall%2Fsashiko-outbox-
> 256326%40kernel.org%2F&data=3D05%7C02%7Cwei.fang%40nxp.com%7C5f3
> 3776aa11645e28d3408df55a2c59f%7C686ea1d3bc2b4c6fa92cd99c5c3016
> 35%7C0%7C0%7C639323829721882495%7CUnknown%7CTWFpbGZsb3d8
> eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOI
> joiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DwLnyzTENeRVv5
> M12tbv2tshMJjXBukzgDPu9QaNqHpU%3D&reserved=3D0) raised a
> level-triggered PPS IRQ storm concern: during fec_enet_close() (and
> fec_suspend()), fec_stop() can re-arm FEC_TCSR via fec_ptp_restore_state(=
)
> right before fec_enet_clk_enable(ndev, false) clears fep->ptp_clk_on.  On
> dual-FEC SoCs sharing clk_ptp (such as i.MX6SX), the closed interface's
> compare timer may still assert FEC_TCSR.TF if the shared PTP clock remain=
s
> running and the channel is not fully disarmed, leaving the level-high PPS
> IRQ line active while fec_pps_interrupt() returns IRQ_NONE.
>
> Before preparing v3 and extending my QEMU tests to model a persistently
> asserted level-triggered IRQ, which direction would you prefer:
> 1) Managing the PPS IRQ lifecycle across PTP clock gating and restore
>    (handling probe, open/close, and suspend/resume balance), or
> 2) Explicitly disarming FEC_TCSR before clearing fep->ptp_clk_on while
>    preserving the requested PPS state in ptp_saved_state for restore on
>    reopen/resume?

I think the second solution is more simple, low risk.

>
> I will hold v3 until we align on these two points.

