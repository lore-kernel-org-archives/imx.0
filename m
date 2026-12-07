Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658019;
	b=mbiEIGQX6gMGMfWVGhVNWlXky+A707bhqk3JC09IIa8VA3b/eBw7xfenrM/4ZEXT5H5s
	 rbuLYVLWTusx2KqdOKxQYDYcxEXZPqS9ETm9zOrIeHqCJT5FZAvHdP+9dN/3I9Jd80OOc
	 juIzyUSbAQHVEoiMnEPwTss7IGopL0GYuWPc2Qk+tpV5KTM0u9PFxNKRDi+WR/zHI9d2K
	 E+0mX611Bb0CBIbcIc9tUSzkfT6o/p3sXucdTR3TALtbD+pGG6LaqKnsa+xZ8LxMvMKoy
	 q2p4RbHSJBSPgsDyNOmXGIbw/vRXbFFTh+8fS3e0GjHGVpTuyzI4Oiw7ilipZ+lMh+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658019;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=6SSskTDmggRsnS+vvxRS6ZgBoz1Jva9vDC6eZW06G/Q=;
	b=4E0Skg+Im6Ju1QzvhRF4HFdLx6drazqfNA39jxdCgbysVWeUzsExr/n5m/HBLuJB64yn
	 NyfnNPvwabwgZG2pfC1nBlvIve4FWwLyj6NhJx90Y0wixzboNN5OTHXFV3LGryqRs2J46
	 SVffo5R3NzkOkClXpRSOLkYoqHOanZNqpNxULq7ehYOasy1a12sA8428C2XtRCa84zEfr
	 uiJkUVBYlBI/2Ligc5W+JLrBIE/YydwLj4VTIKm+aLUewbtZfiLqSE3xRKZECmmk+EH48
	 ACV1mziZ9Z4gIjoBwomYJN35nlU89wddbZAERBfe0L5+6a9lzCGH9tjoRvJI1kBNgqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ckxg0pam;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.71
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013071.outbound.protection.outlook.com [40.107.162.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDAF606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 15:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ckxg0pam
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YP26P+ProUmyOC/+CWsRFcZmJeXtSyOnaUrh4+6zxLGV3CgAjGKP86Kf6Wkg1Mc2l8YGTsQfNxUbMiIRr3qfpzLNyMa2Xce47Eu4XjHptGxnrXrS3XcYHF0KYHrFzARq0TzSegk4rZuWp0eL1rEI+l0yo2rrRyKRLk6OUN1uPGX7it+yCPQ65nYCWwg6nIlpjRBE3s9Y9Sc2QM53jDuZjOjVJf6jLZyvo0o1NHmQjS00DG17k/Ye12WprTQbbGoAwVmKNVs9w+94idtZAGUuet/t6y7Ba5RZUqlwNnauHXZq5fG+bnhYngvoRy7PvrIVCUFP+4qzFxo1TTNJ4QcjVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6SSskTDmggRsnS+vvxRS6ZgBoz1Jva9vDC6eZW06G/Q=;
 b=wA6Ciw3gyZKOT4RM7GHA/Ie/Yux5FqTKDNsMA+hmFzAvVHXaQ/h66G8oC/kLAYFU1JSWL13rk4t2/n4fE6yNQndha/r2OOmkAFMgjmRLrcdlhf5fsEawVLD0Mr8I/E2qKKXYgRxOspwxppgqU/0RCWBr5kAmme5ah/LkRkAiVtaPiB1+7wkvylanxe8Ge9l4e+xiUe8GvwjuCMtC1eRapgvbMrBg7X+zwxr2pJlT9bFI7o0KZC44NPhn6v29G+AFWu2q4ilH1Bxt5+cjmBsK08QhYZ+XuIuhEZFBFIN5lDSAf4NrnZM0tuEC9bKVu3AEjMKWBRRbRryON6y4gVjLTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6SSskTDmggRsnS+vvxRS6ZgBoz1Jva9vDC6eZW06G/Q=;
 b=Ckxg0pam5EEcUVDERM3WnE/X6khOKcSniT19OTQFVkDDJcfwbyDRb5EXZzxwIVi4hFBHke9ayxul2DfhJCoNop4Xtv3b16VgCohVqPOwUfumPcGqlVPzChWpX9/isNT/HscUaAm8zSSr+nycDGnDy5c04FQcjdBAYnA7nip70g1iRikvOSS2csvInJS6vaAb5eES9Vma4muBpJ5uOlf+SKBB/Og4+QMGXY215B6WgqUrEzRxErdEdW+cKdjrPdvxXLiMtHyOlYlqqgc9ZgIdyTsHnWb28HUVjQKWm4x3iQk15DS5Xf/vSgVmakvZWH4+MV4iNUkIctzkGUCaHNPOkg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA6PR04MB11986.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 15:40:14 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:40:13 +0000
Date: Mon, 7 Dec 2026 09:40:03 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-bsp@toradex.com,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: dts: imx7-colibri: fix UART_A CTS/RTS SODIMM pin
 comments
Message-ID: <axbTU2Emyb7dJFzs@SMW015318>
References: <20261207141340.300206-1-francesco@dolcini.it>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207141340.300206-1-francesco@dolcini.it>
X-ClientProxiedBy: PH0PR07CA0095.namprd07.prod.outlook.com
 (2603:10b6:510:4::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA6PR04MB11986:EE_
X-MS-PublicTrafficType: Email
client-request-id: 22c4a3a4-ff59-4ec1-8061-532a6bc29a8f
request-id: 29bd9a74-35e8-4f4e-07c1-08df5478629a
X-MS-Office365-Filtering-Correlation-Id: 29bd9a74-35e8-4f4e-07c1-08df5478629a
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|19092799006|366016|23010399003|10067099003|56012099006|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	yuOMqbXvl2j0vPOVn4IRob6WEx1/7hwN0SDf9JQKnlIKfmHv7pPwr/EW1N4dCQcQE6q5VUv+1aQf/YK8w17qe7dhJXCxS3V4B2PZNWKyxmJY/jEYlu8AG5A0ZSQo+d+qDqscX0H2XnjUkHtrMEVS3X6n4jd0O+NlHHtygrnLUBLt1e0AA2piQi9MABQKU/5eb2Gz5c14IhWGx5jZGcH2FiY9OtrB7ra/0U/1jVtT3muJPspkDmWPSrAtDIUksm7QkmX6LWkwOi7+krUKMQ/mu6p2Zp/Lqxz7G58GcI2rl965qWkq9T44GMlCeGpP4abQWzQ9r3z4K4RYHqclXbuVPqj7EvofeVXs2XZFL7yO1rHYgFqmH/0FelPqEm59Pzb03FrRVJyN1VEEypnMqqC0svAKy+C1NQpzeT4TjPr8VS6mup6o/wFngjnsrBemf87TG139sncE2pNfhIYweM6GK3MMEjUD6EDR4qVRjdUib5W+IGkDBld2X7/WCVyq2yBVeFUN00JfVXSbghp6jsE/GiZl6SWBIQDBx1X8XFDYpjIFR8WQ39MyGOWqx9f3iosQgsxMTFJkCw4/Sss29uQghGW07j2/GlM2j6h3Ay/zYhQcM1PpBTIrh7CxpRIaBTsqJd0+75cy6ii+bpGCqFMtgw+LEsxJ7yTuYRegs3WYANc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(19092799006)(366016)(23010399003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?g5OcA8h3yMNaznGqM1an0X4eTst7grj+WA3EsEzRJz14h/zvyVtPMZvIx3Yv?=
 =?us-ascii?Q?sC4txdBLvC+PidYwitppR2m0FtNmf65lBw+JKyIsdOmm8KCnzrk+fAhOx8kf?=
 =?us-ascii?Q?ynACDmu9wnb08RmK4nHj7OVbnpaPIEs9JEUOeC1fPyNSI2KFdvUgef/Skkwf?=
 =?us-ascii?Q?cjG91jbhUqx60wh9xuIxn7JI82VLcNZ866/Ugj7y/BJntg3o/NPqqrNdQKAR?=
 =?us-ascii?Q?PwWaO+1gOYfiKEBvOUrvnZM7EDhJiK2ySKYPezWsClisM+oz/56rvLTIsjz0?=
 =?us-ascii?Q?5cEY9jJ+uwLGLA+GgBZBSURwNYwSLKjPeTPgZ9+uOX59NgjDxUpm9om9k5UV?=
 =?us-ascii?Q?P0BctQqNhrmfnbMn8MBLmqToVYUtn9lKYxG46NG7LP5mhrIgooNITtlmI72G?=
 =?us-ascii?Q?EgCwWf7QopmSchk2utrL3w96ZRj9mb7oU5MLOTx5JhaE5bVsYsS0GAIx/6Bc?=
 =?us-ascii?Q?ZUxuRyfyzzqvcqao705Of/nFuBSbaRELenoj7hm1na2rPu1i94P5LdNT+vkS?=
 =?us-ascii?Q?28UTFZpmUdqihn30CnYwaaILN3/4MxGE3BqLeol+TE10GShgTILOjlffYCj1?=
 =?us-ascii?Q?xA3ZwDEfh6yScixl8oOQjk43zOLGOu8hmYXq+1yWDJym9OT9kThxhisGCDdb?=
 =?us-ascii?Q?XOxS5bNhgI0oNjZIrjViep6p2Yx1hyeg7Qw0O3ivg99S4WdcdOQuQ8AHKwGY?=
 =?us-ascii?Q?Vk3r4qxflf6qxDhZahPNpzapeOxn+GHPKfZXfwMrpSgv9Ka9AClKKA/zSB9Q?=
 =?us-ascii?Q?RgjBDzIUg2kh4g2NTQJCiMOyKwpwrxwCNiUj4CcJ3rpgtxe8NU0pM6neQHfv?=
 =?us-ascii?Q?bMmsFGwdlx+3DTPMULfEtJgGUYCraFFiwJACeU9acrhA+z7oAMSfTC5IJJCz?=
 =?us-ascii?Q?KoD2ubru8OJo6+z2hgnY+W6287CoH/inYPQOGmB1gUQQXe8/pmWdoxHK6tD6?=
 =?us-ascii?Q?5MZXajZryGVkY3aYhCYn5qoARxk1LlhHGtbefipoj+V+HNAPwfNAMJJcRHgs?=
 =?us-ascii?Q?yYPxBFAJPHTwJVUQ0ANLA9+eD73E1mLI02uzDWEPW6DFa2vLyiEda03WNnJI?=
 =?us-ascii?Q?VwvyyC2S+parGhJk51V6YxCHnhdlprpCSqGG09/u/6+t6oScaTv/X4NjpqYC?=
 =?us-ascii?Q?ILupMTwLWFxRm1ik/8oIqTH7y27reu/nOKgXs2oS2q8Uc3G1lEoyJtzbyTev?=
 =?us-ascii?Q?5uQIUD+RekzxPzAVHXcz6ZjEbqKrAeQ+uiYdmdK40X5grUvLDuW/38QcPWqw?=
 =?us-ascii?Q?bNyLhcbpkh7q4gSylpTyN9pSbTaNM/n5zB+uxn9Lon7YcxjZfu86iW53OiUd?=
 =?us-ascii?Q?uw8FarF5hfSvuDSuVIVz9Gx+0WKr9ah/evkD6Kfbo3Sy6moP/cuApUXUcK5H?=
 =?us-ascii?Q?dAfxsK/Zjb9VGsXSlAHuCOaJdAjkwEBqX+v8XdwgYjfTu/RIQpDt5oLkcdTI?=
 =?us-ascii?Q?i+n5dIXDYN5YilhrZ9p145NjHBpemXin6DSx5Azp5vAgTUZtvqqx/BIVtqhn?=
 =?us-ascii?Q?o8PcJTI/hblFzmC3GHgmv+aCFCDOoleTKKXekaPbL0H3jL99CARgpxGImyPY?=
 =?us-ascii?Q?7mhWf/Qr23+gxTjlTQ+Uod4PqhwuYV1Pys6uqCJgo4GlgqieaCa9ipMGB9DT?=
 =?us-ascii?Q?IYHLKUFx2FzyrAq0nqrOZkC2RC42Ida2fyWDyM9wNt1Kl9XOHpQONMvOmXdp?=
 =?us-ascii?Q?BwmN8dcS3AoZSbvHvsgeJMdhEsvbpxIC3Kb5EOh1WJ+Q1F1Y51JsWFt8spe/?=
 =?us-ascii?Q?j0AETEMPPWNex/ln/lKewXDn5dPPscpGsm91AfscWB48dbt4tIup?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29bd9a74-35e8-4f4e-07c1-08df5478629a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:40:13.9179
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6rO78d1RjYyCM43GAjiXjXSeBEbn/l0T/oy1NDKMVU5rWUZL3OWVKe0QR/mXPcB3TKZirMzA+qchi6/f/ozqH1We1woDzavICK/wMeiz2LdpGMbli2asE9KRF1aaCW6Y
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR04MB11986

On Mon, Dec 07, 2026 at 03:13:38PM +0100, Francesco Dolcini wrote:
> From: Francesco Dolcini <francesco.dolcini@toradex.com>
>
> The pinctrl_uart1 comments have SODIMM 25 and SODIMM 27 swapped.
>
> UART_A RTS is on SODIMM 27, connected to ball D8 (SAI2_TXC, muxed as
> UART1_DTE_CTS, which is the output in DTE mode). UART_A CTS is on SODIMM
> 25, connected to ball D9 (SAI2_TXFS, muxed as UART1_DTE_RTS). The gpio6
> gpio-line-names already match this.
>
> Fixes: 12c8aa9b8d41 ("ARM: dts: imx7-colibri: add clarifying comments")

I think it needn't fixes tag because it is not user visiual issue.

Frank

> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
> ---
>  arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi b/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi
> index bd66745312a0..ad192d6701aa 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi
> @@ -943,8 +943,8 @@ MX7D_PAD_GPIO1_IO11__PWM4_OUT		0x79 /* SODIMM 67 */
>
>  	pinctrl_uart1: uart1grp {
>  		fsl,pins = <
> -			MX7D_PAD_SAI2_TX_BCLK__UART1_DTE_CTS	0x79 /* SODIMM 25 */
> -			MX7D_PAD_SAI2_TX_SYNC__UART1_DTE_RTS	0x79 /* SODIMM 27 */
> +			MX7D_PAD_SAI2_TX_BCLK__UART1_DTE_CTS	0x79 /* SODIMM 27 */
> +			MX7D_PAD_SAI2_TX_SYNC__UART1_DTE_RTS	0x79 /* SODIMM 25 */
>  			MX7D_PAD_UART1_RX_DATA__UART1_DTE_TX	0x79 /* SODIMM 35 */
>  			MX7D_PAD_UART1_TX_DATA__UART1_DTE_RX	0x79 /* SODIMM 33 */
>  		>;
> --
> 2.47.3
>
>
