Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633873;
	b=P1XFgEX7PyVZ1cBC/KiOmEIMCZ03rMkvBOLknVBxm1I1yiI6xHYKyIub6ZYVd9VkrsYf
	 nhrvEk78hHLixGvNBbGNU/S3tmZQiPKmYLMe7RTb4CLC84qL4LjowMfujWGtprF9Y7BaE
	 flaEI9AR/v5/XqKE8htYmzHQVT2BSldgTaHPoyagHvbwhfK8CV/zgAcB9d/9WgoIPccl8
	 /Kp3YF2WUGMwrbxnZa9+fFjyWQC9BfwNT2203LUctm98IJILpcskzxIMEq3p11uXr4dPK
	 3B/hXrXOQBOziaZSxZxE9TbKazZWGb2KXOPN5KLPQXRYjfMSYny7A4CpUzLEViCK3UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633873;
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
	bh=6R7Yh6r75HW1mXL/2F4OJerahL8oWBvbFUH9zJb0Jgw=;
	b=HNThlF/U2iNpnYkENKTexKePP6/RtNbnp+4sOE+3lzYOnoqkdg6zg4XrZBjAMb4iTuin
	 x+3epkUGRUsNCeq/bnELo0foVJnd3k6fSUMxzu5nBhpXu6V+igRTs7anj35gJG9rsRjfg
	 a2126mSXAqMZQgU4FPMwF4ZRIQbItF50IwZdAHNuOtNGzexWwC8jXXs6Kg6u9RMo83DIK
	 PrUpeC6M1+PrLa2v0ZuHVsGHCxetupbEFrRFQtFjGC0QgaB+802kfgXY85Qgj9ch7BBwT
	 2NygfuhdnG9GW4agwNcoqzw+tbxlBzcr86h79j9a6tgVe+0Sl7lZC3s3qONS5phQfvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=VsZ1bmDv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.12
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013012.outbound.protection.outlook.com [40.107.159.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CEC606A31F
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 08:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=VsZ1bmDv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=us6cNBVhSBCRwJl9db/w4I8kEBx7eaRd6P9JFL6v8u7OTRd3Q5u9slzX23c8GmJI4WUVRIVX0weBu4jrNNW22BoHmRswr6RAcoplE0uo6UWStpO76SjG4vzvfwGCx0ezGDaeyJWsJfQBaPUDj2XV5Ogaln6ddr2oaLrt28Cvp/pR5ZIHIt6oGaj0BBaAgZcoqmVFpTvTHyMHiDR12hswRbtlJPLCCywz9ycvE55xzXSSyfVj03E4IopG19mPCEpTtJzc8jgKpGR7LMnEo4iarHtOdTSM8MzchxAGGxVlK74cV27uRgM6+s/tlxBAt5A1ONkE7pxyxW05GWmaxgD5mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6R7Yh6r75HW1mXL/2F4OJerahL8oWBvbFUH9zJb0Jgw=;
 b=YiyJC0fweGqFVx7lPxiYJxDv3YjbGbkxTD3/QO4mrHt8j5XcEUBsLroGqL4jXAfX8/WUDkbTV4n8FEpE8Wd1e8YMXCd6JiGF1X8ujGGwS4zvUac08yVEuKsqIcXWSy7pDbkPtNZp0P5sJ0BXSLSSoF79ugagN+aOIIGFtAivrQhsxa3WgWegrI3EG1zcQySCh8K/92cuW+R3+9C0dHJObdcMy/y1LfFOENtAAK2eJitA/vTSBYrZ1HIS9E2Q1ppfRW2+gseijxULPHP2guCgsQeeSSHCA+0JBxoW/RpAGGOMoPM8766rKa3UrJXdSiNew3zJrm24I+EVIHXNDoHGEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6R7Yh6r75HW1mXL/2F4OJerahL8oWBvbFUH9zJb0Jgw=;
 b=VsZ1bmDv3xgPOOa/jw1vZxkUctYo7w3jVK+Hi7n50dJjdYMqmlYfGIOpPmVCjDMdsCVWiPSbR3yGgVlhpFx0zojdD4H/SYmKJosV4UdrDFAwTQMqtBsFZhluDln+fS+5UmdW/xkAuzbGvkgakPK9LNwYuo/uHEjK9m6t5Lcx7CO3mDrg/W9wtfG+3zF7zOSs8tjTX14112BeOV600xk6oYVKupiRk3JEbCuCQHQluPVME5aIdJ1YBPOy7wC/Tioq9sMqGaZMhjJxk7sWgZM5vZH8vNey3TFd/Wmd2tg5jsx6eZG2j9OJSwPXThFY8dn1C7+EaX3tUOj+7G5el2elxQ==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by DB8PR04MB6890.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 08:57:48 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:57:48 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Yaohan Li <shunsheng1218@gmail.com>
CC: Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard
 Cochran <richardcochran@gmail.com>, "imx@lists.linux.dev"
	<imx@lists.linux.dev>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
Subject: RE: [PATCH net 1/2] net: fec: ptp: guard PPS enable and adjfine when
 PTP clock is disabled
Thread-Topic: [PATCH net 1/2] net: fec: ptp: guard PPS enable and adjfine when
 PTP clock is disabled
Thread-Index: AQHdhhjIG5Gi5X9z6kaNMgMBOMC36bdRQXVg
Date: Mon, 7 Dec 2026 08:57:48 +0000
Message-ID:
 <AS4PR04MB9338FA575C86EB22B071D85588572@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
 <20261207070110.2593457-2-shunsheng1218@gmail.com>
In-Reply-To: <20261207070110.2593457-2-shunsheng1218@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|DB8PR04MB6890:EE_
x-ms-publictraffictype: Email
client-request-id: 036cd30a-f0a1-4cca-a8a2-fdab6897aea8
request-id: 70b807ea-af9e-4469-62a6-08df54402aec
x-ms-office365-filtering-correlation-id: 70b807ea-af9e-4469-62a6-08df54402aec
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|19092799006|7416014|23010399003|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021123027099003|261021121427099003|3023799007|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 DzkAEdr66tP1iI3PGio+Ofz9hEJzXRQQHa6LOg7/0kM752j8i0p/nCclyBLumw05ImXOU4T6R2fiKTOQegTe3oPnwxc+EC8dhV6xVewEuszoJFFGv7NHMZ3BlORratNRlV+0gxu/K7XFdx3lyTlH5BdrH0Kq7eFBdD7YOftjTT6sFllebmIb0IObK/kmKhsrudo6kX+e7PZB2fRQJkbM5nb65A/rv0yEGbMAVFvIUzrOBDBF6PtOjacLUB3PPQhPk1VYx3/Z4dC/Ey9rmMgb6L2B4vsaEwe2sz9RLq+ELcp+t4faM5CRv+lXurxISEro63BrRRsUsuJVa3XDKTnY3dJHDF40tPSKC1d47o+4nv1yoULih9VR/Mtc9xF7JwrSjzl1iZd+EOOYiPb/kZkNa/xz1u2iCxob/gUEczz5cAoUS+FuNZJykRHlTJWPfmCWkF9BVyf+A2u80MahU6mg3OiLwtM+5gHdmbrdlX55DryAubmVqvCqw/+vLh/qmny9aOEd4Oeg4lwse7DBwiFWe9cbPsb/LYjIqx6N3IdQBjGYMTfNpk/a/WpHEXtNfm8PPKNZoPEXArr13BDvfrHon6g4txHJc97exSJDe/6ZYMqT5TLrK7vmHW6ZIO7YQrmxfZB/2oUApzROBaT4ijEcmw6Cluie6pPbzS7iAYMts7UoXJgLoMDptEOUUf1lmgbY9C0+a5kiqmTbFBjusWNWBQ==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(7416014)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?lSNpXDCfGM2+9c8itlSZ5kTAC0QneRlajpKB4qmIPDrVZxSKeIc0/nxSm/Lc?=
 =?us-ascii?Q?t5y4t8HMn2xHSDRf0hnQ8FO0pH3vs7QZAjGNylzFMAXSxns73BCh0NvH251y?=
 =?us-ascii?Q?0gcf57+0/H5C6tCzaT6hyrNCqhqDM152P16lcf2dTbPa0FAL5icYothZ1dyF?=
 =?us-ascii?Q?QheNOaHSwtblND4Qq/J6pAuMIdzMAyfb3wqP4MuO7k1y6gajVtwwvz3cy5Ku?=
 =?us-ascii?Q?tfbpLQX5q0qFgfZjvdeyaIm9G7gPogNV2bGh9GbqafbF8dVFvKjgiMoPGb/4?=
 =?us-ascii?Q?fgxf8Xr8OEDc7zxyvIHgNeeTZFK3SUNcKQsShzrKSODEeqdbR+KzvJ27pdgb?=
 =?us-ascii?Q?8cO82mzdWKoswgijG98MxKE0xH7lC5WYEzsybhkp9ZIE2b+1Oqq/MMufN+Cr?=
 =?us-ascii?Q?icYYdGZxHve/twvchJyrppLNCddqlO9TKm3daTGHvROmmsIvNR5SUv5hnEYA?=
 =?us-ascii?Q?Hp5TeipOdApE4g0yuspZ/2pCW7URxN/0AdPEE1PWJBD/mbSAvO+2FVMMOfai?=
 =?us-ascii?Q?lCO0Zxr0kP0F9tscBsDdIX/q62eSRpwahdpPBTGoWbKsWv3toVfiKGaxAcUC?=
 =?us-ascii?Q?ThGpG46kxKLFfM5C3UiF4NfLoJAdYFJCykyzLqNheDl3bVASm/3hKJeEBPCm?=
 =?us-ascii?Q?874ZT1l7GlSo/cKDLXjMSifuuX3YFhWVNnn3rTSPDoDWzchtYXhpoeJUPJj8?=
 =?us-ascii?Q?wz4zsOdBr6cL1gF93S6BZuZS+Tve8GgYSCKD1sAPi5pvjb3/rMpkXRb5Ny29?=
 =?us-ascii?Q?1av8pEKs5fhevMRkvIytUqyGBuU3FOZrfPfQx/i8VpFdapnHTwM2ANQaldeq?=
 =?us-ascii?Q?UF9Y8GwUYH6A9vT8+93xry7hiYhereU8vV70yjvBVOcZW7YqJmejzy70Acgd?=
 =?us-ascii?Q?pxdCXhYHEv4EMmZwS7nZMSVOKJnsRwxsF2MOoYWpNIV6slAz/xtxn8bIZXpB?=
 =?us-ascii?Q?6eiFHb2cPshjXV6AGGZFnvZAGyyuGYm+WbJyPXn5krhMMS1lVD0HWh8jXCRS?=
 =?us-ascii?Q?wnqgdUF1DNUAOWCCrlnOjyLJQEx4iIxMr2QULpHGbr0lVTelGtmnBCkhEt+b?=
 =?us-ascii?Q?YGytjWQ78KB6l7VJZDRHTIY9NgcqM78Hj5Qu2u3+4OoIGcGdGWBUB754m69v?=
 =?us-ascii?Q?IWkBH/AmIQAswwbrl8e8I42muw9lZtpvlYmqp2G2n7dtw5g4MBMdH79DQC9x?=
 =?us-ascii?Q?F+2UpFCl/sA12XAqKS3fQ6sTLsyPYGSOMQMoCalgdUc+7N0Yu8Vz7gHlkAPB?=
 =?us-ascii?Q?pgSo2qkbdHS9q+o+dKkJ8dWolcbz5QDMDSDcGqO1F6G/X/e/psopoYDcARq0?=
 =?us-ascii?Q?L0Rn+2Hs3+9qOJlybznmuMqYTPPmnMf8T/FM8KP76PkuKQUlMhk28OSpXsj2?=
 =?us-ascii?Q?KXO1cBI3lbGTpRItduxEuiTIuayJBjSbtAHog6n69beUB/YhUhoize99vyeX?=
 =?us-ascii?Q?LpwW+rrAGdz7Mj//baCXrIUBCpwGPj8bWSJ6N70y+9UWUiONjIig3MMbd71z?=
 =?us-ascii?Q?S8DXLtZeYst+O2abFynqocXo5OrtZJvlCB236oHoflCQ/ptd0SnU/KjN76Z1?=
 =?us-ascii?Q?Gh+1gvcMrOBq6Gm/TY1HUM/EAceGABktXzrvCc2rkn161gVMyyfGh0241SjC?=
 =?us-ascii?Q?z+Lr6t/p6Y/Cp5gikcvhVCy8ulhyVDrmsoedmruFLMjJRyYuZfIOuasyeBKz?=
 =?us-ascii?Q?8XTNtd3IPvXMUJvnSHmiq080GhvPLNbMyfRlMVFLjZUXN6B+?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 70b807ea-af9e-4469-62a6-08df54402aec
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 08:57:48.4527
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nxeuXRp3GCZjmASkLUx8X1uNFgW9XfFehhbnbfgW0/zMJQiq3fgfymsqCXu8vh9a9kLNxHuWJodIMEexd3wsXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6890

> When the interface is down, fec_enet_clk_enable() clears fep->ptp_clk_on
> and gates the PTP clock before runtime PM gates the IPG and AHB clocks.
> Accessing ENET/PTP registers while these clocks are off can hang i.MX6SX =
and
> i.MX8MQ systems, as noted in commit 91c0d987a978 ("net: fec: ptp:
> avoid register access when ipg clock is disabled") and commit 6a4d7234ae9=
a
> ("net: fec: ptp: avoid register access when ipg clock is disabled").
>=20
> fec_ptp_adjfine() and the PTP_CLK_REQ_PPS branch of fec_ptp_enable() stil=
l
> touch PTP registers without taking fep->ptp_clk_mutex or checking
> fep->ptp_clk_on (and fec_ptp_enable_pps() polls FEC_TCSR with interrupts
> disabled).
>=20
> Guard both callbacks with fep->ptp_clk_mutex and fep->ptp_clk_on,
> matching fec_ptp_gettime(), fec_ptp_settime(), and PTP_CLK_REQ_PEROUT.
>=20
> Fixes: 6605b730c061 ("FEC: Add time stamping code and a PTP hardware
> clock")
> Fixes: 278d24047891 ("net: fec: ptp: Enable PPS output based on ptp clock=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
> ---
> Compile-tested with W=3D1 on net (x86_64 and arm64).  No physical i.MX FE=
C
> hardware is available; verified in x86_64 QEMU (KASAN + lockdep) using
> fec_ptp.c with mock MMIO and /dev/ptp0 ioctls (unpatched writes
> FEC_TCSR/FEC_ATIME_* while ptp_clk_on is false; patched returns -
> EOPNOTSUPP/-EINVAL with zero MMIO writes, including stop/reopen and
> concurrent clock toggling).
> Assisted by AI (Claude/Gemini); all code and testing reviewed by the auth=
or.
>=20
>  drivers/net/ethernet/freescale/fec_ptp.c | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c
> b/drivers/net/ethernet/freescale/fec_ptp.c
> index 0574a1a187020..22a24c67c5607 100644
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c
> @@ -395,6 +395,12 @@ static int fec_ptp_adjfine(struct ptp_clock_info *pt=
p,
> long scaled_ppm)
>         else
>                 corr_ns =3D fep->ptp_inc + corr_inc;
>=20
> +       mutex_lock(&fep->ptp_clk_mutex);
> +       if (!fep->ptp_clk_on) {
> +               mutex_unlock(&fep->ptp_clk_mutex);
> +               return -EINVAL;
> +       }
> +
>         spin_lock_irqsave(&fep->tmreg_lock, flags);
>=20
>         tmp =3D readl(fep->hwp + FEC_ATIME_INC) & FEC_T_INC_MASK; @@ -
> 406,6 +412,7 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, lo=
ng
> scaled_ppm)
>         timecounter_read(&fep->tc);
>=20
>         spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +       mutex_unlock(&fep->ptp_clk_mutex);
>=20
>         return 0;
>  }
> @@ -533,9 +540,15 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp=
,
>         int ret =3D 0;
>=20
>         if (rq->type =3D=3D PTP_CLK_REQ_PPS) {
> -               fep->reload_period =3D PPS_OUPUT_RELOAD_PERIOD;
> +               mutex_lock(&fep->ptp_clk_mutex);
> +               if (!fep->ptp_clk_on) {
> +                       mutex_unlock(&fep->ptp_clk_mutex);
> +                       return -EOPNOTSUPP;
> +               }
>=20
> +               fep->reload_period =3D PPS_OUPUT_RELOAD_PERIOD;
>                 ret =3D fec_ptp_enable_pps(fep, on);
> +               mutex_unlock(&fep->ptp_clk_mutex);
>=20
>                 return ret;
>         } else if (rq->type =3D=3D PTP_CLK_REQ_PEROUT) {
> --
> 2.34.1

fec_pps_interrupt() and fec_ptp_pps_perout() have the same problem.
Could you fix the issue in these two functions based on this series?

These two functions cannot use mutexes, so I suggest removing all
ptp_clk_mutex from the driver and replacing them with tmreg_lock,
as it is a spin_lock.

clk_prepare_enable(fep->clk_ptp) and clk_disable_unprepare(fep->clk_ptp)
do not require lock protection because fec_enet_clk_enable() does not have
concurrency issues when it is called within fec_probe(). When called by oth=
er
functions (such as fec_enet_open/close() and fec_suspend/resume()), it is
protected by the generic RTNL lock.

