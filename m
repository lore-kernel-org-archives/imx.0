Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797565258;
	b=rHltr/o6jWodXlE7wg6ikYExTmtvUtVrYOJ3aibZMnvzUZ1kqs2x6BJNqYWI+El5lGSQ
	 35cfLqd/obE15MpN4kV9dO2W6qrmMnaV5pvuZMtg2QYDmpxZE0Q24Q/riUzsElNgUy/t9
	 qnNBjP4FcD/Rg4v6UOfBQqQJNzkkpnshDPkEtbk131az5plAmBtcifN0wXSlLwLol8JDh
	 ztskxSJv/t/SzLur2g1B2p/dVk3ra0yzklbW1z40A5IiBxs4d9L8K8+KEHJCK/j/Ezolq
	 apdKO1sibMN+46kszjKrayHdaqXKJthIkmJQpxRSnEeVE96JwLUPZR+frsiUmQkRAGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565258;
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
	bh=VnLbRiIHWUjKYlbHV8n/D3jPY2ytXk2XWvAjCo68FDE=;
	b=gggU9epGxmk2JXLPQsZ0sowV4oMfGiE6FthqC5VhI6g89D/jdBJGBNXP6AKxWTmjVhpf
	 WJ6wgHKeEFaoOBMV3KXsKD7cptwkFWnHMQDM1hj4kqC67125ONwj2EfWFVO8NGvZfKECH
	 jcF624katvf4WhaBtJUshlreI0NWCLkSvZS3E5yRP/20xynHmQN/0vXULs0B3Wa8svryR
	 geS4La/DNMwkk1qBqYUQkcEqXSlcjhkHIxBcnz5pNQpwjBnuDDMdpZRmJo5te6gDkp1pX
	 ltIYEXnM96an7AaCrVZC5pNfSJS9aCMTS2QfjeL4Aa2pgUEjmSMz+eIDJLpqeXqZuFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b="hfU/Xx17";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.26
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013026.outbound.protection.outlook.com [52.101.72.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD5F606A32C
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 03:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD5F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hfU/Xx17
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dHpYDJhpdDchQd5IEZiq6HMf6zw2E092McDhhWqgW8fen68/lL9YtyanV3AVvB+CRc1ztV6uRGAUzCIiDT6lt1/+E3Es5cjiv5aYYi8Pguyhj0G8kE4Na5Hoxu0yQQEuXElIoqWiNSQ5HUk+6mY4kr01YfvK0PmHjFk2f3DHRL+XTF9TcD5hUBOvT0yxNEEJD6kx1NvVUh97Z+GyF96YVEcfKPm/i7T/acjBrlJHN6AeMzcHzsUBj6B8fnP2hK1ZEr21aNgdbMOQGCgL5bAIMSzSy56Yv9dRuj6Z9s7XoaTN92Ibx7KKpZ+Qin02rWX2nl9Dxg1RKDlS6twdJ/0hZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VnLbRiIHWUjKYlbHV8n/D3jPY2ytXk2XWvAjCo68FDE=;
 b=IARYIawnbBHTUzCCup/WhFcsl4xSAQK5KAhxTsi52YsoHELAILK+YA+HhcG9leQc++dASjuSPFN4xdX0FbM4rJxIdKasQX8uiDiLWWJfTtHoVwgD5eYu0mCupYYqDTOa4hGU70wGijNFUZ+3/MUJnSlMVmajnPIiBFBMH0k0eVzHJQxaFX6ltcT7FBN94GLuO0rwLIeZ90MhW+fVqrFLmHdfax2V6rvKQ0BSCQquSHqggPinoO/t5WxAppSafNgp3gahTGgDS7hCFaw0MsAxsSMMo8vuqh8bBWb5Oio05o3ilCFCWUZaWbLbunfIBpKsDhJcHamREuYXz+uN1DIVlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VnLbRiIHWUjKYlbHV8n/D3jPY2ytXk2XWvAjCo68FDE=;
 b=hfU/Xx17kn+IjcUgRfmwmT8VkrP0d5mNV4EcTgO/Ko1Lbr6DHx2FkfGX3UDxN9AAPlbxuoXQ6YGSWsQUrXfQcWp2D46Ev8jLIzYiw1MkJBCtimM/WGbhJ+jHeuSguWsxA+Kob59v0XBKel5T3c0y5leqUpQdX1wUnEiWpbS4BJQFMHveAyqYy+537F+eBjZryUX75ZMiketE1Wp6daRBUiKFWiusOhSO1sEUs/1jiSDcg41n234tHWtQN8K4/8MS/UXQaT9w8e7wTl4u4KNos3zInzATADPQIl8SewUOhQBiBWEhxMBWIIjZAuYVKyqqcH2fmVKyLmjEuBNjdtS9SA==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by VI6PPF1E8D3D852.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:40:53 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 03:40:53 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Yaohan Li <shunsheng1218@gmail.com>, "sashiko-bot@kernel.org"
	<sashiko-bot@kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li
	<frank.li@nxp.com>, "Frank.Li@kernel.org" <Frank.Li@kernel.org>, Shenwei Wang
	<shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Topic: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Index: AQHdjFFFKlGt7PbA/0q2mGR9VSH4z7dfHEWAgAFdF4CAAajUYA==
Date: Fri, 18 Dec 2026 03:40:53 +0000
Message-ID:
 <AS4PR04MB93387593534DAA34F27A1FB0885C2@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
 <20261215050030.1809001-3-shunsheng1218@gmail.com>
 <sashiko-outbox-272125@kernel.org>
 <179747223111.1071602.5972796294387759059@gmail.com>
In-Reply-To: <179747223111.1071602.5972796294387759059@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|VI6PPF1E8D3D852:EE_
x-ms-publictraffictype: Email
client-request-id: f77738f3-500b-4c0f-b42c-adb0d23aea61
request-id: 532b3d50-0e75-4f71-c7de-08df5cb8b77c
x-ms-office365-filtering-correlation-id: 532b3d50-0e75-4f71-c7de-08df5cb8b77c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|19092799006|366016|261021123027099003|22082099003|18002099003|38070700021|10067099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info:
 oogpPdm8QnoqbUvNFxDzggTCFg/hNyYrYRS1XhYAC/lkYW4PQXB4OmFTDdf33i4RdmsKTNH7zaWugqTZFgkzunZn06xS0qOkBxoxKEzlYFkNsYEIYB2q1t5PDf3Wj1pzg5/NiUAD+9q+Kb+RT95oDLx+qFTiVf5x1/kiOtqi07n17Lqd8GFw97L2VrG8G1DYOqslHw6ZhpF/9+p5aFVvuo/XZLrX5+Q0654WswrsK9U4Y3dG83tmZHZjUaqeJvRF/fubsIWKYi/KjxVCYp/UjTIelJGntwUrGB3FQbABULUJXKuaedNERfQfAUjD+RyZQvQnIZP6voyZs7jT/H0mlIgKR7w9uhckwLcwq0Sg5cBVfiQpD03DM63u5UMr68r/MHc+Xt3oJ3NRipfF+5OLTsNkXAVubAXH7EDr/ZjERHplA8s9II4xB+nuOG2V3KUZL1deUlDrMtWVwKgipW7qIzqsbKRDpZ+9RgpwfzJPkbwDXtKTyqK41tyMl3xMjt6Nfhhw84uFLwzCj+33hDXpqHFLULq0Bd6PyynZjMFDV8URCdYcoZh8ToZkFk5v/Jdnww1XPYTqgAPpVtspc8sR/K4xjcpbymtViLKCmxMqM7VIIoGvYixk9h+KvDUv6sy7Bz6cnUXFdWkbFG4nzJBEP6UNcXpcyGhRVL5hBB8G5J4V5RDcRnYOEFXMEfRT5bC4ZARi4w9ij93pbmtSryb8ZkjdQDGyOIlzr+3Jr5hZwps=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(19092799006)(366016)(261021123027099003)(22082099003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?8XQHkVyW+efpbPkJ+bATDrPqhN7P1X4v/W0F11o5KvsWp7Y3y3rkv93gc8ph?=
 =?us-ascii?Q?v2ntXgGAK6kS2eoXoU5TZDqs/UwhQ7ih8dMuxbk2dT0g8aDWPsGKPq6ungm8?=
 =?us-ascii?Q?/5yyRKmYV3beKgAy3CfV8ASUMhF655d+yHK6MJWIwtVqM8/DA2pvtXe4StND?=
 =?us-ascii?Q?j7murnMzAoUP+ULNIT9/zHkorjMr+wOqpp4dl5T7x6cSPrpwBcEsrsjOmPtI?=
 =?us-ascii?Q?aTljeDKYG8/dsxxesFu6UxgLkaoLtNMepLMH5eJmcWtysgTUpqECwpoie2Jz?=
 =?us-ascii?Q?0ANLMy/4JxkBbB0Z1xT0uX2ihyQdyco0qB24LN76/yAK58qOOaMyZWU26uqt?=
 =?us-ascii?Q?qLUYi1TFxUNM8jbjKg9klKcx22HuTAGW7ovqLEqXXQzH3avdfOfnMXFgDqZH?=
 =?us-ascii?Q?LRkwwtAFmmbXIUr/ElJe+kxKNEnJgq8xv80tey+bIK0bg6+L16fzRVQFoOiT?=
 =?us-ascii?Q?4jyVqLX8TgviL0NgPhipBraT+Lf7wGOK0IgCACRbOJEjML+XwiVSLamC+WS+?=
 =?us-ascii?Q?6mNeyw+ExvgaAxliYxBKefGLVf3cK2OIeuxsSYS6Qict5suRq3rfhwPxzhfR?=
 =?us-ascii?Q?ASvxB17q5Aw/bTqJ32s1Ak05r46VK0T3MbmAl67UaYnyWRJLW+EF4IUWLcji?=
 =?us-ascii?Q?RGrCPNQMfBDZVsfXnZndsurktA1tsn8O/3jBR5IsBAJc5yKp0s6B6eJCuViJ?=
 =?us-ascii?Q?3C+e3BRl7p9r+bdOvV1K8G4nWjnLycSGOD93AX4VmSPi4b/owLFjSZLxjGmo?=
 =?us-ascii?Q?AbG7otpcD/AmKBoApuh2//KkmHWiSc8+3JsFqfm6m6AuBr9Hco35YS6vBJww?=
 =?us-ascii?Q?LKy9naIWuc0lgWMvUndOzp8E6T53Qddy7LThXbm/F/GzeNn9FhkuIRvQE3l2?=
 =?us-ascii?Q?FBZvF/v9PUlE/LlGNsEKrxzaetaHjGK9BVgLbtypaNfz3Kv2a5JfVxe9R1K5?=
 =?us-ascii?Q?xvA+yF0QtDsI/rMWwIppGHn4F2jHsvjBAeJ3GQrmEPA/DzxqbgyyNVuLfalc?=
 =?us-ascii?Q?25ZtKhHbG0v4s2ORBKxYdtY/FtRLfd5KVwSmm5piCINX1L6BwEp7Rf1X/faS?=
 =?us-ascii?Q?XClb6b5mjq12HUZYi5FTUSABzZtDTDGIW0dWvSTJfZp5UKyh2WxEKf00NZVW?=
 =?us-ascii?Q?i979M+2MKWwPHk+0eZ06a+PD3/Iur7v4Ky8Ts7EqbJGSGyJQxLZOTGb5/Nb4?=
 =?us-ascii?Q?4UtFgSNiw3I8UFYXIWt1Idf72m0+0Bjv/V3kG+t5AvrNa8jiRodHGp7BXOmw?=
 =?us-ascii?Q?l9QADlexwwuZKAv3ORgeJ8rYq/Xbqb2iFGDYyLw85d7ooXMXvi7ByJeGUu5q?=
 =?us-ascii?Q?u0BMIrP2UM4yY9jErD2SvwcJ8XSKcmg2SIMpSABcRMqhXaiDKeAsPyQY03dU?=
 =?us-ascii?Q?WT7FUAnEiRgor+L5n7BA0VYmcwNEtW51m5KfQm1muSoUAEBFHBPhJLx7bg6D?=
 =?us-ascii?Q?S8o2arH/2Iti/6DZfNA4g0jFvswYQCcudy7Zl+sjIHMd1OzCYir8Bm4+hh4A?=
 =?us-ascii?Q?5rb/N7nTksby4girVA38SJq9vSyjb45Peofyywm7KxoaDh57fa4beHqbDH+O?=
 =?us-ascii?Q?ge0w3pwc1NCNVV1HvRMpAiLu9npBXYZloLMYjemURZGtOth2xe/2QgbRxOiy?=
 =?us-ascii?Q?ZabxJIvJNga+eiC9B88gswJijGY7gpGffms2Xtt8dS88iCTiN0n58b2/nfxZ?=
 =?us-ascii?Q?sIVmHRKvuPxW0SuXmKh+Nvi5aK839NYoh6X7y8j/++acuqXL?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 532b3d50-0e75-4f71-c7de-08df5cb8b77c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 03:40:53.1798
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ge5ONm4nFDaNoPqbPMp/9D9mIM3Ae1wQN4SoMEDdjQnykvAAe7uogr5phb1rBPPUIx1D+MA0G1dH8S5zk8HX1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPF1E8D3D852

> On Wed, Dec 16, 2026 at 05:01:05AM +0000, sashiko-bot@kernel.org wrote:
> > [Severity: Medium]
> > Can acquiring fep->tmreg_lock in fec_pps_interrupt() introduce lock
> > contention and hardirq latency when hardware timestamping is active
> > alongside PPS or PEROUT?
> >
> > fec_pps_interrupt() now holds fep->tmreg_lock across the cross-clock-
> domain
> > FEC_TCSR write/readback polling loop. That same lock is taken on every
> > received packet in fec_build_skb() -> fec_enet_hwtstamp() whenever RX
> > hardware timestamping is enabled, and held across udelay(1) in
> > fec_ptp_read() on FEC_QUIRK_BUG_CAPTURE SoCs.
>=20
> Thanks for the review.
>=20
> Some additional contention on tmreg_lock is possible.  The per-packet
> timestamp conversion uses timecounter_cyc2time() without reading the
> hardware counter, while the TCSR readback loop already exists in
> fec_pps_interrupt().
>=20
> The shared lock is intended to serialize PTP register accesses with
> clock gating.  I don't have i.MX hardware to quantify the additional
> contention.
>=20
> Wei, do you think this warrants a separate channel lock, or is the
> current locking scheme acceptable?

I think the impact is minor, usually, the perout period is not in the
microsecond range; furthermore, the loop duration within
fec_pps_interrupt() spans only a few cycles-on the order of
nanoseconds.

There is no need to add another lock and complicate the logic further,
unless we actually run into issues down the line.


