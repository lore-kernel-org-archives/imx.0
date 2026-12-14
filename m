Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797231953;
	b=gt52Z6VBBC18n6KId3iU3J7+wXPAGaqweADpfuSXO50Wm6q3WbSTvnp5Hcsd5esAp0GK
	 L6eHRJCPRhbGbaOZL3eydFhtXFH3d6+JibEWTQgXHN+RIte6xJEB6gSXCf/QsxspYbFc9
	 PSj4Mq75wF9TFfAuQ31nSZFOdRmp8zwe25RKyIY/ghKglIN4WXFDhjr0aEPoKsQyIeJFT
	 YCld/dax+XiSxjh1ZK1rNiT/Wio/30igBZnPccFWo3UgNQZ0vRPs+BFEQSSyU0aR501GT
	 Z42JlxL9nhihj7kpP/4Jt6J0JJfeoi9Z4J9TVqVJKqccrdLT7RTyTkgYatAovaYGCig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231953;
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
	bh=aejY/EuS6vRcUavnW+DzUYIE0yf3d9d3gVWyuC8dYoo=;
	b=0TcdRoX/9pd/qBQt7JsktPN/YTPyhdpcF+ApRY6EXvXmwO2BgSC6ZXQ1YMYSGJHDnmMu
	 EhxdKri+cJ6/A53+aOqh9p98RAUOJLUUxiK3YtN91MZz+ZAZCnwUVVPiWujZHLUa146T1
	 uO2Wz8Aos2fkLJb2gxJCMRNiVFscFRJvCbdIdfndj7hSajHjrHH8vXaIfitZNW3uvCXFS
	 gj2RshZvagkQxtLtYtBgr6zOa7WsA5J6o9MKQdZWJgNJZAb96D0/5bx3mZsmAyk5PKhvq
	 i+cLc7AqpM9LzN9D6X08OzFN//LRfFBIQPsi66XdYAk48DQIt1R3p/S5+aqNFrSFMdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JpAhJwsa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.39
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013039.outbound.protection.outlook.com [40.107.159.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D58E606A32C
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 07:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D58E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JpAhJwsa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=diRyitR20tljjP+hz+sy3FQTZKV3eHebBJOydmo83F5/FM4LNysHDwvCGkmx2D14/VZcOPArm+tC9Ee9jb3nSrIQ5C/nCSqDZ8c2zdfwwLOvSL1HxLM4mDKRBRdKF8olrb99VQTc7N1I4a28tBFf/dzMOGDkRQzXO+woTUfXzndtp85NBgETwrkk7atgFJpckGggcVG5ppgu/GF1uubKDu18hOI/Xj3QeJbaF/ydeRkDkGsXJnceguJI3fFSRRL2jF7s5K8D0h+ESHS4cyk03ZeQj5Gb3zCoobmw93p/cCsaEof81qjtWsaSXNCbNpMbV1V6m8Bq+HwtnZ2Rj8G2Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aejY/EuS6vRcUavnW+DzUYIE0yf3d9d3gVWyuC8dYoo=;
 b=jTB7QoiOx6p0R21OqZ8nWP/65clRXFJBMUbEWIdE3UHMsmzgl0x7arydz7Y/WJZoUdd0R7vT4lZ7jXdw6lIynfc4L/vrMQWAA/nPdnBBaaLZWEL7wCkplUzVEF/McmMrNKZS9tj8SZLCYI3VUKiWzDTEBSuhOxDZvUoBJX0A4/M3LzTDjnYD0rVHSoC84vSSPrfASle6idxWUpslfcjja0RCd2VRxRuldsG8Z7BBeIuo9eZsMAHT6x48NbVOIQnGYZfdh67dkvzOcNZZdGpUTkECu6LwsNNyONngL84Mt97YZ19elNaoUeg9RL80fqjQsxnL4XW4pAH/mtZcn+50tQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aejY/EuS6vRcUavnW+DzUYIE0yf3d9d3gVWyuC8dYoo=;
 b=JpAhJwsagruj3syZDm2CebCJ9aJ6d9tIAganv83JWEDWBX9N9hrZ5Vx6rp9lshwGKM4g5gD8Efa1fE7SaGWWDX9GazoB4zKrfeHc20a+iTt+6zWXcVnX9S4nd37xWcjx1hLUpWz4Q0vgC3ZZXwDFj9qpmWtx8CJS15dZW7fA2EPOYfWJmfy2tkgvf7GLDmkh9FJfvF7VejznDHQzX+C+uE6K6FnUBE5ulOfixN3zrhyc8i3VOhqacMURRHZNE3jm9B+rLuB1ddMhy3c3KhXruF17dDrWDW+v5N8tfxLJUArUFk3JKO29JK4KQo5fq5tmsK+BjIPAEBMnKUF8fCmJmg==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by DBBPR04MB7868.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 07:05:48 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 07:05:48 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Yaohan Li <shunsheng1218@gmail.com>, "sashiko-bot@kernel.org"
	<sashiko-bot@kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li
	<frank.li@nxp.com>, Frank Li <Frank.Li@kernel.org>, Shenwei Wang
	<shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Topic: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Index: AQHdiG0WqZdqUmOJwEOGOsLn4G1NW7dXW7SAgAGU1wCAAyRAsA==
Date: Mon, 14 Dec 2026 07:05:48 +0000
Message-ID:
 <AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com>
 <20261210060936.3482778-3-shunsheng1218@gmail.com>
 <sashiko-outbox-262634@kernel.org>
 <179705635064.412186.6531354615323492317@gmail.com>
In-Reply-To: <179705635064.412186.6531354615323492317@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|DBBPR04MB7868:EE_
x-ms-publictraffictype: Email
client-request-id: d3038de2-25ec-4996-8517-20d7c20bfd7b
request-id: c2720858-165c-49a5-936d-08df59b0ae42
x-ms-office365-filtering-correlation-id: c2720858-165c-49a5-936d-08df59b0ae42
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|7416014|1800799024|11063799006|56012099006|5023799004|4143699003|261009223027099003|6133799003|38070700021|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 yx9PWLZTuL59nSHMqW7pBFXsE9pxH6Pnh3DctGVHsTRcDMPrJe+T760d7XMGqx66D5qp9IO4x9f477DIIP9H7LrPahqzjiSNXw+dEf2quECdn8jiK6wMrCm/pnpn6iDjVDNVc8iQbj3c98Is8EDNS4mvu1CE35W3w3aVkcz6Z3g81mxnrzhsie3AJ/ysce1XsVTC430jU7sZO5Z9wq3g2R07fwkKiDcQlgyEZAavLyHS/UNDhf4xA3CyfNQRC8/O+v64O+3qe+ZjjGjpiau78JBcBiFNyOiwrMuFCjwYZCnXBl3DcHazRwkWqOVnKgMSfBv6Kup+UbsvB3UOUlxdCCTCA83WwGnSPFxKAuJbKD8zhyOBK9e//5Qgh+TFUsQFUpVltKHvayNu41wsDBZyA4Z6qmQflWst8iM/kOfch8o2YNx099d9bcGhMQ3JV1w6lYQFaLcoMtUq0he2OAKoehvei3EH3JuqIw6nrfern+JHX8Q499jkl0aEM4LhhMxeT5pCpby0UrsMJVw55tmFJTRx3gDtI6s+ACLZ894FBlBIlfM8VpTiGSOe7R9UJXdgm2uhkKYwRA9W4my42/3HGV9uPbYCz4ADLTlRdn3JraQJMycPdVm+tyIAhciK3G9t9PqlIfUzaWp7wEamvwG6CGQ00ObKXzOdwXyzVE7eRNk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(7416014)(1800799024)(11063799006)(56012099006)(5023799004)(4143699003)(261009223027099003)(6133799003)(38070700021)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Pzoztm6zbQebppWgI2QqXgd3JgljW+3bZn0YUuaxVzCrB6rIjp1mmUlHz9Cz?=
 =?us-ascii?Q?gXqjCxQfU4s6B5SsCxAmaiX61ufMZKGh0o1k4wTSjYwD80bNWcPbleLO98mv?=
 =?us-ascii?Q?HgmDR7EhB28vQD6RitgvtKXOSqQZdUjYD9R2PvnB1Ja31EfRqTxTxWTNDmwu?=
 =?us-ascii?Q?QNhjDFjDVb2oSpuYELlDmv3JpY61LKr0/+23h41UDQJ+s/Pt+LbjENjgsRG7?=
 =?us-ascii?Q?Waigwmo74HuIiInNzxT/dpAwgw/5cBzt+9znbrEEqvOENyuUbsLWcfQvXwiQ?=
 =?us-ascii?Q?DT8jydamLGNvoIOlWsh8WgarcMEK8VBfEiDBMA2aZxR9ZEmUNOmhLqRws3S2?=
 =?us-ascii?Q?yprGPzpWBI4/MJ6Oe2OTeF6z9QhAk0dpl4kluISRr+XFMJv5P/Y3IY8+4AcF?=
 =?us-ascii?Q?ONQ2HDoYFZn1g3VqaUNBVCpalHya2yZYKEjEyzNyhnj2Vi6zY2n5SyLW7PJB?=
 =?us-ascii?Q?lPS2khQ1aD9dKKqhx8MRI0cGnf9dRy+BvyLuWtf4bJabFGFaZj9j2izFf9Z+?=
 =?us-ascii?Q?6+O1a98k+DGy9a25NAxPR7162dLH6fWs6GygNaYUdiYgV/zfnBHvg02aBBtu?=
 =?us-ascii?Q?QXhDryLt2642BjdkDxVtaaT5k1OiFRsWDvRgLKYTIH7+Xhv5rPTkU1DmxMA4?=
 =?us-ascii?Q?vHR0z9gJ7+fA19s4UYrvReALIDoWNc9+XjPgG5pSQYcpUdt7BO6PMUG1ZAfr?=
 =?us-ascii?Q?7JskmncAvDYtx/1uZPQyjxxTpxxnaOp66DAYeLtkiwDu2YOd3FRiFtDBT//C?=
 =?us-ascii?Q?oX9/dfr1908HjkPc9NRfBvgU6RD52k8OhBmrlfUp2qaCg/8LBrpCjZfExGhs?=
 =?us-ascii?Q?qMmngQqyc3Kq5P6Px9Q0OEfOx7S7+wnegps9z0HtCIXI5oEOmraeZDxbQAAr?=
 =?us-ascii?Q?UmxMIqJjZukMatFgtbcooZsGgEU7QN5+j+EuIgQlNRARfCYkWzY2S+ILXBR7?=
 =?us-ascii?Q?6d4xLbwWAQqfr+zrRLTIQxDQkLDhHIMpD10FDtEmDQllbHgYi6HVidBXoT5m?=
 =?us-ascii?Q?4dHSVs8jl2I2WU6ngjZcmwUod+qbJLy/u7EG6db8XDaxnVLJb8HzuttcbO09?=
 =?us-ascii?Q?ZnEF2vtAiPo5WuED3Fnc0jegpSs+86OkvvQmCxHfAxsEWt7GlSmQCN0x8gWc?=
 =?us-ascii?Q?Gm96nD0Wi8zSL1hIZylOQtWuCZwRB1uNnqPo0iWPjBgiqGbIxMtcyEWOH5vU?=
 =?us-ascii?Q?HSRf8sAIqTH2BPNQsWgbgPelFN6bP8TDsuWx/odI40G9Jl/PpI4AwHLw1eXX?=
 =?us-ascii?Q?D8uS0cqMsawo2nnUNyoxNvpKJg8cEA4Ty6RoKkuWA++H725d3ze2s1FHSgbd?=
 =?us-ascii?Q?7V0TzFVQspiJkksEHCXB/fg1ZPv9x8fdKOwSqX78rOEazAHA18klAhAe1apF?=
 =?us-ascii?Q?L1tU28fnNCLWdG2l1yzFmQTtI2xoiGEideA/OyxHqedvKfST8NNaCdy9c3HF?=
 =?us-ascii?Q?Z4TD4uxLuhM/L5eF/I5ERNFVQ1EuCbwORsO0kNfq6LRSViUxHrgy8B9/kHCX?=
 =?us-ascii?Q?EAMFrxwPlTH4786lC/KgSzqdN2x3X2pzK4VlFVcmdEhe+lO9tBvKi2GwCcj+?=
 =?us-ascii?Q?6GDjA1z1DXwXUIO/HaO8cIn352YacBaHe57YmIZOn2WjCn2vKmDHI+kJk8Aa?=
 =?us-ascii?Q?VrAXQwu6BA3cvSoe2UJiAf2j+nQOSZoLogXVsgTvjeRhDXNonGSMq7CUSZGn?=
 =?us-ascii?Q?pE5u/aeGjM0KYNHkYZcMvGYUw1ULgHf3XVAXSPXZsi2SpK4S?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c2720858-165c-49a5-936d-08df59b0ae42
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 07:05:48.2340
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: i7PsKpjjXDC9Y5ifZY6G460rdpkKokgg2tfnvtfLL6SM0ZtjOS0n1HC/SJ9dck8pKAbAJm4N/6A7IeaESdffZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7868

> 2. [Medium] WoL suspend ordering:
>    In fec_suspend(), fec_enet_stop_mode(fep, true) runs before
>    fec_enet_clk_enable(ndev, false), so doing FEC_TCSR MMIO inside
>    fec_enet_clk_enable() touches registers after IPG_STOP is asserted.
>    Wei, could you confirm whether calling fec_ptp_clock_off() after
>    fec_stop() and before fec_enet_stop_mode(fep, true) is safe on i.MX
>    SoCs when FEC_ECR_SLEEP is set (noting fec_stop() already touches
>    FEC_ATIME/FEC_TCSR after fec_ctrl_reset()), or whether PPS restore
>    should also be skipped during WoL suspend?

I think this is a false positive, the stop mode is related to WOL, it does
not mean the registers cannot be accessed. You can refer to the patch
where stop mode was first introduced. In that initial patch, you could
see that some register access operations still occurred even after stop
mode was set.

https://github.com/nxp-imx/linux-imx/commit/70f96bd563cdbf0b7df2d6a5eb4c9fe=
0006c1bf2#diff-56c5e1f258ad907c2a262432b95e74f7c8d0dfa4dfac1e2d29f6312ec843=
4d6aR1232

>=20
> 3. [Medium] FEC_TCSR cross-clock-domain sync:
>    A single writel(FEC_T_TF_MASK) + readl() may not guarantee TF/TIE/TMOD=
E
>    have cleared across the IPG/1588 clock domains.  Wei, is a bounded
>    read_poll_timeout_atomic() loop (re-writing FEC_T_TF_MASK until
>    TF|TIE|TMODE|TDRE read back 0) the right approach here, and what
>    timeout bound and failure handling would you recommend for i.MX6/7/8
>    if polling ever times out?

I don't think it will cause a timeout; otherwise, it would be a hardware
issue. Normally, updating the registers only takes a few cycles. See the
description for TMODE field:

Updating the Timer Mode field takes a few cycles to register because it
is synchronized to the 1588 clock. The version of Timer Mode returned
on a read is from the 1588 clock domain. When changing Timer Mode,
always disable the channel and read this register to verify the channel
is disabled first.

We don't need to introduce dead code that will not happen in order to
avoid Sashiko reporting some issues. You just need to respond to
Sashiko's comments reasonably.

>=20
> I will also address the stable dependency metadata raised on v2 (marking
> patch 1/3 for stable and documenting the dependency above "---" in patch
> 2/3) in v4 once these details are confirmed.

Please wait patiently for netdev sashiko's review results before sending ou=
t
a new version.

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210060936.3482778-=
1-shunsheng1218%40gmail.com


