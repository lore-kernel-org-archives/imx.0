Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797920793;
	b=BYpfVc2MGlQxg6y5XJGr41tPdcfEi1xr/DzxFFHDlmw+uHvXqlULKVI5RIShbOxPxp1r
	 UtdeFcCrOc8+g8u7ANl5sHUCF9Y1MA2rDoHJIWrDr5qHGJe3UbG0CVSaCU5zRW5ATOxkf
	 UVdeM2/NS2QrJHUB/eLl/JQwaviyv2eV+CzPo6orIhoXFYlPeMcHzwaum8OH8CIwVlbap
	 NjlNguZCH8w3+DeG64sp9hMFvFrwU85QNCZuM8n+Qu07ivbrZACp/LrxIHOC58PhFv35Y
	 IP19BmEBy5QXsIaXYKGwF/VeifxfuGe9UlMAdbOUf9Ru8khARTv05keYX3AJyB0l0aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920793;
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
	bh=ZEKhDFoLCPclJFF+efJxW9GlJ0IqH9BLma0CDgpiF1Q=;
	b=KNNOYaW/2wbD/pMT8rDO22RuJLECx1oi/ptTumKkR3fA680atZII2y1cGDPUMJXxcC4M
	 Nbv4rwpU7zgSL3YYtLadH6Tv041YL2DnkKT8K/6f9cy/juxuWsvaxp2APpbYtF0h5azau
	 qZpTNMWAVqnE/JzKHfpBtIQkEckOWiOA9jLHFC5YIbZfmQE41G/n0gZ54wXt0xyZTvWZa
	 chXRWG9WKgdVFX5ryeuUci0RVVnHQhsnRp5nosxtqHu6zSLzygp9YSgIqa3brCRXKIwht
	 TUGhn0F5eaan2fg4sD61d8rkRm5TMCslv7/j75Y0PKF9vTlAyzA2iakOZvaxC+YLhNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Toti3QpW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.7
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011007.outbound.protection.outlook.com [40.107.130.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C83606A333
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 06:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C83606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Toti3QpW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iCmF2d4v+SBxJuSBp9817WRnqMYe9liDuX+OI57RG9EWdeHZFwc7uEQiZbqi9t94cC9TJd0U99Qef5UJJgFESsA1kqGXG+iTmugEHcxPMUtI4Aya7my2w/8rFxMRuDqj/eKZlfLMlzyv/l3X5AMOI3TOW6ONmZ2B8lg7l8H1l+CgybRRukgDIIvZaqExydi59aPhN754GXtVwjJH/VHifqOBbxZDjt9OYbGaK4FXeFYFhXtLhEt2yzOa2qwjN+tTj2rQy+jrWAfrSFPP9aB11CS3ufNgF18o760GvomOVN9fh7ho8LSbI2+vv3wckZ4R1Q42DXbdmQp/KBdBWVN40A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZEKhDFoLCPclJFF+efJxW9GlJ0IqH9BLma0CDgpiF1Q=;
 b=OmShrqZm44PVws/iShXt5B9ht2JjcFi94tmZtoXfjnlMpxwIB2iiXuVzx6Izs6F+B1d4SwqAtvtv3o+6neJ4+M96HBBn5SMDuAdZYV1GLMf3h1WvM1cbV/172FFvGswKIZ8oks/i+uB3tIofbCvH6R9xrDs8xV48Ov7mD0PVXeHX2jYSO1h1jjatRCnLDXaArzCvIcIEotKwuSVjXzfBiSYnB/kRa75+vxp7uF5dpFnvhF6otnAjIoAO5vxhrHEvMHBK9QMJYiz76uIHBdNWTapfsG7txlYFUqdeCOw4/Ft4s5ey0+68MXaScPmnEtxSHtDdjhGmNqooBhG1N5RlcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZEKhDFoLCPclJFF+efJxW9GlJ0IqH9BLma0CDgpiF1Q=;
 b=Toti3QpWnMwaEgND5QP+Ntce/HqKtZLUyMg4qiFCOPFFVtpWVmctST4c4Sl49TJP1v/ODorTHpM3FL62rpcxsXmiNhE2c5WwbSOdRw2JjmEwN1Yr/OJbOp4rohpJkr2w2YLd80z+ucg/b+c25ix0C8k5jVE9WRhKdZ9Mz2Tpvmcpt10rQq4iXQO61MCepFUNRH/03d5/EisbQ81HHhiZPv1QCJ3xsgGLzU/xjiZiyVi8BB7p8fRrYy+FmshUaXKM6gJ56Qe4IgVk4W9kLpaOnLHtDNR/0xRg81pwpjL3GoD/5I9vG/ybELW34N8jFzkdhsoLN6RDGzdMZL6C6Y6CaA==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by MI9PR04MB994741.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:26:29 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:26:29 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Yaohan Li <shunsheng1218@gmail.com>, Frank Li <frank.li@nxp.com>, Shenwei
 Wang <shenwei.wang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Richard Cochran
	<richardcochran@gmail.com>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net v5 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Topic: [PATCH net v5 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Index: AQHdkbeyAicebZ5SJ0qjwV8hq4hcVLdolvgw
Date: Tue, 22 Dec 2026 06:26:29 +0000
Message-ID:
 <AS4PR04MB933889F596EC2C41450FBD598858A@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261222015624.1526804-1-shunsheng1218@gmail.com>
 <20261222015624.1526804-3-shunsheng1218@gmail.com>
In-Reply-To: <20261222015624.1526804-3-shunsheng1218@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|MI9PR04MB994741:EE_
x-ms-publictraffictype: Email
client-request-id: d4139af5-efff-4e36-905a-feca10469465
request-id: e04d78db-3e0c-4df9-fa8d-08df5ff483cc
x-ms-office365-filtering-correlation-id: e04d78db-3e0c-4df9-fa8d-08df5ff483cc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|19092799006|23010399003|376014|7416014|6133799003|38070700021|18002099003|22082099003|261009223027099003|10067099003|3023799007|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261022075727099003|261028144727099003|261026140227099003|5023799004|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info:
 B/MpalAC034mmxF/LY8lPGp6NfIftrS828zf5EM+vJbkcxpUEcYyAARbi2QZ6slSKeMtbG1t6DmERGxHciMVae3FycHGMEd18oxEoaeEmRLIVl3kSYcGfH3/+Yu456ud+hzvtzszYWqUsPwGMlJRc4J02wAKaaaA0Kcp3P7flg2JRl2tahgGcS7uQtbrR9hqNY/PugOH9zagBeIKkV8lxfYqEg43NOgDakxAN2I/8tBnRl9yLhVGFwDWYpBIcAvZ3PoCnYBqny2kGezBgteK7wz1HqupjQ9cj//fu1qw9GnwBbqnoUL+myMLV717ptTWlCPKLi2kYvShTrT5j1q9wtZA62at8TEpntTN3BmNVKtnNIvi0ry6xxy6pw/L+fU6IpOG11CprRB1x6cmn59mq+VdJpm2cfVfLFAfnOePS/WZY7RcTeW6wz1Bz0shFqPhGyhD2+XTozHZvT6n7f+mTGuTVmPBcotZ6GJguaDV5PHzHMuprayl2l14pKsbUmwtr3nm6A5qDGYvZkAywoYk3Jx6FgZiCIISjJJ9WhmB9rtVkcTnhaJzCUOaxDqiofL00E0BP3dGHuOIHt9HNAJ1RIGpNJDg4N+JoCIkc1ANIVfdHd47wLXx79Sy8NxtRmPxtGARU9x1iqT8K4TfyeLeFwVVkqRVJ5KL1Kx7P86bMA/3SpZMYbZ0gbrcmsb22D9R/X2AQQ6R2YIgUQtq04eHxD11lNtEz9rI1Z38cHHQB/U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(19092799006)(23010399003)(376014)(7416014)(6133799003)(38070700021)(18002099003)(22082099003)(261009223027099003)(10067099003)(3023799007)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261028144727099003)(261026140227099003)(5023799004)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?s2yPy9quL7lt95eIrIwJxAJXdJzmE694xTI5W2Ik+Ixbi89YUbq2lejOqoww?=
 =?us-ascii?Q?27RwN8D6QrgWCjwgqi4g8O9GT4jlDm5aNQ6QbbZAsMXTYg7qn+xdKkvlhIWw?=
 =?us-ascii?Q?2Lgq26YkI/x62tpmQYSQ/YnWVEOg7coEjISeINnki99DXAnXeyAr5U1WxSGR?=
 =?us-ascii?Q?u3MLkC/La6g1TJBQQ+DUH2r4MOS9tJDxjj3hBw7TrCF/tum+fCblBnjNohor?=
 =?us-ascii?Q?h9VtmLkEdO6sK5PhWyPe66Z5VC1iqOluYW85pRZ9e3SRN5u2pPVQyMhcA0NR?=
 =?us-ascii?Q?dgwhRHtcF19M6LWBRk2i+33EkHn4D9uX0owNcG9XZPVwfqij3gDncIgWGO0H?=
 =?us-ascii?Q?odjXwwgDdElWQ3OxEuj5MDxVimnOn3r3CVgs6tBfLximp1YM62rja3pzZBiK?=
 =?us-ascii?Q?NSVulcZwSKiFVMp450lsik6BOaTw9TcFYfPum32awkKaJ8dcOmR7N9mSy2Jm?=
 =?us-ascii?Q?XGeCFUhX2kfQCIYu/npZ5dxIAVZy5P8HiFzUVxDORkTkpUNJhf6R9DQRX1Ys?=
 =?us-ascii?Q?LRkFD9xsiB5ViuZ9x0vSOqH91yYRILJB/QqjlnJK9awNsiQdOfMwyy9kCrwp?=
 =?us-ascii?Q?la58t3DghHDeMD09+LEvAOMSQNIWd2MHIOQJkURpW8WgT4+u3VVkmdbeumDe?=
 =?us-ascii?Q?xHHUuRoU2bPSP/5Q2QkPy3IjCt5Uf5DvnpEosblD4EFTDfyKiRN++mjx3vZt?=
 =?us-ascii?Q?gHwNfjU5ClBvvgQ1nvTWUiVJZb+o3b48NKSrZITEDwz/ej+Ib9UPHu4XeUVO?=
 =?us-ascii?Q?UBPKvRn/8lMAY4hogPl8jyVzITTQYK+UVy5Emewtk21Zq4aKEKXXckVjRgOU?=
 =?us-ascii?Q?0mAGVzCOBRicfO43Ew1CCIlLNb4aG3C6i9NfohAKAa54PsU4g7xKP5WvcY8v?=
 =?us-ascii?Q?9IObbkTq+O1Jw9pa4MOKj7+zH8twisFv9Q9K7mlKVG9YZT3Oi6TlYdE0Larh?=
 =?us-ascii?Q?pyFTI/xlUcFbRv+ovIo5Fm7eZXG6xsPWROY5gVwCVkEjJ7xosZCUHFUMHb/M?=
 =?us-ascii?Q?SEi6oB8ftsBeQBqlXFUhcPvZSc/CBtUJtozOR91VHNRM+/taCWeezbyCA4pM?=
 =?us-ascii?Q?nngqlxKJuL9IeEiDkYidJgf5rhhtTnJcwxzrht5s4CmQxoIKvfjJ1gUsp4qS?=
 =?us-ascii?Q?sVJzaxBKRzm3lYuAcb681jXOEiXj417KuyOmQCwyQFHyEIdFQs5UNElIkFt+?=
 =?us-ascii?Q?lJ2obUBYnOhSKceqHtfYg/scDnYXaVnDFK2PtHho1SGXfHtHRMgPLTdJbMM0?=
 =?us-ascii?Q?zVuDdwJb/4c+XgdEv7Ys/DrV+GDneeOrzZ8AY1i8SEao2qzIkoApswuRhb5s?=
 =?us-ascii?Q?9rxLdhZAONdd8vQrb7WbHX21LGwXp6mFK3rqPPe2zsbjQqdVXANkFgRR9Oxn?=
 =?us-ascii?Q?u2Lb40XTP/KSlZHMfRO1uB9shGR4GIETN03chxUOX23qg9FU1qW0/inKnovR?=
 =?us-ascii?Q?kWsFuzNSuV2GBfKxk48W0BUe412ZJJKIt6XXSSt8qOPZZHe0tqWkOaq7HhxF?=
 =?us-ascii?Q?JloFg0Wp/8PeyLUen7ild54iW9CUcHEQH5MLBZ0ugjHlB4jhEZWehiVrz3KK?=
 =?us-ascii?Q?uBSWB/lKrYY4twVKIpj/ggolUkBmFMPKItMHIoOJJ5Z1lolC3BCLyzYfxWDq?=
 =?us-ascii?Q?Cnx1UsE1C/l1gusvAYJWIPhj0fObxi1LJj7+tH7BqN4QRc25OyGAvN+mjk7u?=
 =?us-ascii?Q?0kmgC83E/Jz/MjTR+pU+nCZENmV60wKxp6UzdagXdJI+E/Lu?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e04d78db-3e0c-4df9-fa8d-08df5ff483cc
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:26:29.7270
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tLVohenUDwtvlRKfKFITt20xjTHSTeyFm7b1AOCx8IYvedwZY2Z9/pnsyKLu35b30AJfQzkU0G1GhZwW6OVSqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB994741

> When the interface is down, fec_enet_clk_enable() gates clk_ptp before
> runtime PM gates clk_ipg and clk_ahb.  Accessing ENET/PTP registers while
> these clocks are off can hang i.MX6SX and i.MX8MQ systems, as noted in
> commit 91c0d987a978 ("net: fec: ptp: avoid register access when ipg clock
> is disabled") and commit 6a4d7234ae9a ("net: fec: ptp: avoid register
> access when ipg clock is disabled").
>=20
> Five paths still access PTP registers without checking fep->ptp_clk_on:
> fec_ptp_adjfine(), fec_ptp_enable_pps(), fec_ptp_pps_perout(),
> fec_ptp_pps_disable(), and fec_pps_interrupt().
>=20
> In addition, fec_stop() re-arms FEC_TCSR via fec_ptp_restore_state()
> when PPS is enabled, and writing 0 to FEC_ECNTRL on
> FEC_QUIRK_HAS_MULTI_QUEUES parts does not reset FEC_TCSR.  On dual-
> FEC
> SoCs sharing clk_ptp (such as i.MX6SX), closing one interface while the
> other stays up leaves the shared PTP counter running, so an armed
> FEC_TCSR can keep asserting the level-triggered PPS IRQ while
> fec_pps_interrupt() returns IRQ_NONE.
>=20
> Add fec_ptp_clock_off() and call it from fec_enet_clk_enable(ndev, false)
> before disabling clk_ptp:
> - Track local channel/cleanup state with fep->ptp_present.  Initialize it
>   before PHC publication, keep registration-error and stop transitions
>   synchronized, and reject new PPS/PEROUT enables after stop.  The flag
>   also keeps probe unwind MMIO-free after clk_ipg is disabled and prevent=
s
>   fec_ptp_restore_state() from re-enabling PPS after fec_ptp_stop().
> - Write FEC_T_TF_MASK and poll only FEC_T_TMODE_MASK to verify channel
>   disable across the 1588 clock domain (TIE updates immediately), clear
>   perout_enable and ptp_clk_on before gating clk_ptp while preserving the
>   requested PPS state for reopen/resume, and cancel perout_timer outside
>   the spinlock.
> - Start perout_timer under tmreg_lock.  In both fec_ptp_stop() and the
>   ptp_clock_register() error path, call fec_ptp_stop_outputs() to close
>   channel admission, clear PPS/PEROUT state, and disarm FEC_TCSR under
>   tmreg_lock, then cancel perout_timer before unregistering the PHC (or
>   unwinding probe).  Keep ptp_clock pointer handling unchanged; broader
>   PHC/IRQ object lifetime remains separate.
>=20
> Guard all five PTP paths under fep->tmreg_lock when !fep->ptp_clk_on:
> - fec_ptp_adjfine(): return -EINVAL.
> - fec_ptp_enable_pps(): reject PPS enable requests with -EOPNOTSUPP when
>   the PTP clock is disabled or the local PTP output state is inactive;
>   on disable while clock-off, clear fep->pps_enable and
>   fep->ptp_saved_state.pps_enable without MMIO and return 0, preserving
>   the existing PPS disable semantics.
> - fec_ptp_pps_perout(): clear fep->perout_enable and return -EOPNOTSUPP
>   when !fep->ptp_clk_on or !fep->perout_enable (a concurrent disable can
>   clear perout_enable while pps_enable is also 0).
> - fec_ptp_pps_disable(): cancel perout_timer, and if fep->perout_enable
>   was set, clear it and write FEC_TCSR only when fep->ptp_clk_on is set.
> - fec_pps_interrupt(): return IRQ_NONE when !fep->ptp_clk_on and call
>   ptp_clock_event() after dropping fep->tmreg_lock.
>=20
> This commit depends on the preceding tmreg_lock conversion ("net: fec:
> ptp: replace ptp_clk_mutex with tmreg_lock"), which is also tagged for
> stable backporting.
>=20
> The initial fec_ptp_adjfine(), fec_ptp_enable_pps(), and
> fec_ptp_pps_disable() issues were found by source inspection with
> AI-assisted analysis.  Wei Fang pointed out fec_pps_interrupt() and
> fec_ptp_pps_perout() and clarified the i.MX WoL stop-mode and FEC_TCSR
> behavior, and Sashiko flagged the shared-clk_ptp level-IRQ, delayed
> perout_timer, clock-off PPS disable, removal PEROUT cleanup, and TCSR
> readback cases.
>=20
> Fixes: 6605b730c061 ("FEC: Add time stamping code and a PTP hardware
> clock")
> Fixes: 278d24047891 ("net: fec: ptp: Enable PPS output based on ptp clock=
")
> Fixes: 4ad1ceec05e4 ("net: fec: Let fec_ptp have its own interrupt routin=
e")
> Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of
> PPS")
> Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT
> simultaneously")

Reviewed-by: Wei Fang <wei.fang@nxp.com>

