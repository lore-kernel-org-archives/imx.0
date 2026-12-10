Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796871240;
	b=Ko3uv/A7gWrRTmFhdRhTY/Vxgf/xomYgfbb9vc4+COgJciz+5dGMmiT2JGKCdzYWAHN0
	 CQjvhVGOtRZUjN5mGns5/Z0zu/8bMnBfMxa1XfUt0x6uIHwabXsEVnrs7huass4D9/HSL
	 EIRqQU372hx1oQjn8QiJERO94Y4jsHa4bHxu+VDW7XuMsDurjBMgS61+3UmMKojRfdZfB
	 vrzApMh7eZR/shYdDiu6K9bCAlKZesqN11uHAqHhlVQD/IrncCFdKRPGiLjEF8vRYawge
	 xXTUXMrjf2wTlQLMiTGgj0hOAWehlyjdP5qo2K4hNBXKexMPbPfDUxBl9UrROxiXnEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871240;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Pk3XluSe/TBzLvhW9PGOLj7HFs5ALmT6vN9CAl2JyaE=;
	b=TkV3eptAFSZPpXS+UgfsCkvxS8hXrbn84DQcoCuaOy63Xb8bo6lnZxxYWMi0K6oK1iUY
	 Zje5KtRg466lKpf5ldOX4/ngkKYq5kSZtE+dJnUHQVHPJFa12aBbTJYhfCbisKM88Et8q
	 j7s9cAiNzU3tQl7tB7CsiV9kHuji0xOl/qhgKnq7I7eykn2vqtpn2tMwUcTCqXFhPdBfQ
	 rihqJ1nb5lBW48XQ7eVLpDtKSVDYyaZE7ElLQ1gDLV5efmIVmUEd07+tftfh10h1XSP0M
	 QmEDxQtZ3if8gI1nYriJXqAszaAhibiIoDwjADD2wQbJjJVBLKBfZ00IfG9Uklh7fMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=u+jZT0CI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.50
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012050.outbound.protection.outlook.com [52.101.66.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CED606A31D
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 02:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=u+jZT0CI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uD4QiU9q+ZPeNfv+5j72OuDwqB/w758n6GEh2nGFIsWFLxwLwA5l+g1Jwl0L+8r9jZeZFSG84lOr4yrdvthidwseNoljD8HtNYPb90N7D6fFLTpZa6KHjPkKvkTH4NIn0FK1i46WjtvrGhfENriI1tB/JRG3q3QTx188IO3Ds1TTVpvKNtZxVTge11WpPhXxViQai/riflr08rJTIq4P8QCiRpczK4x9tJtv4Vq/NZsNHFiPcELPGVeUpjYHrctBuyjA9zPp51hTzCMSk+Mnih3cU7VL72nzZPAcxTHly1eRko9OUVnMA5ZbppEVa1P0ugXd0Ert9gbcug7EmreKeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Pk3XluSe/TBzLvhW9PGOLj7HFs5ALmT6vN9CAl2JyaE=;
 b=prGNHkzwqKfMCKqe4J5P/zj5QECQnh6QJx72iy/wv9rs42Lrbho4AG4jHzN63sIv0j6EI1AwJBRa8E2716g4Pcws2kk2rQ1MJsP+OI5bEFIoynmbNkF58d15u4qxl0PiosEi9/UCB6iMbNHCGkBu003Nsea186h1eMF0tpX2V40hX7rFKxbTloGAKyzVYu9WVKz7Mf/bCczIkpjTQzraPl/CShI4Tlih0V488oM1JSNNdi3Vs9D7jQqzaauaxCefZ7iYBTCyoIGdD0ZO6iVN+5z3Y/PvT4uSkgMGVrbx3kzY3lk5YGAdG2MSzl1bmIcFgfmzleJQQL/+8Tcl57TmZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Pk3XluSe/TBzLvhW9PGOLj7HFs5ALmT6vN9CAl2JyaE=;
 b=u+jZT0CIck3ghyHjfLX32L9uCW8fvnuEuXbjVnThEOqUAh11QnWpKg5LyVKsTz99o6RxZ0OBe8fe+EMpXda43HTDlgIYiG2OzO0dHzOXv1GErv10h4tXZs3+Yll2OeSy5/T8MYu2/vmuL4CY3iFI/VbM5znre9uKG8J59MO72/p+hP3l1zPUR3QuxsmNnBtz17NsKUj7AuAi2bPJaNbfp2eqnc9NVa8YNXMJrePGq/CcAvKpjXhF+16g1Jfy1WxJsQzSaHjHbq6GSB4u3Ss+OUBBCvUNjXdbZMoPu0COyf/1r3uAyMJk5kBd0L0mhbRdTSkTYpmT7rQLsSQQMDE/Fg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA4PR04MB7694.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 02:53:55 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 02:53:55 +0000
Date: Wed, 9 Dec 2026 20:53:45 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shawn Guo <shawn.guo@linaro.org>,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux@yoavmoshe.com
Subject: Re: [PATCH v3 4/5] timer-imx-gpt: Allow 32K clock to be used as a
 clock source
Message-ID: <axoUOfm44WEhGAwr@SMW015318>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
 <20261209-imx6-idlestop-v3-4-802ae284208c@kemnade.info>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-imx6-idlestop-v3-4-802ae284208c@kemnade.info>
X-ClientProxiedBy: CPH1EPF00000544.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::650) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA4PR04MB7694:EE_
X-MS-PublicTrafficType: Email
client-request-id: b142e8df-7269-4ad1-a1ee-7493c81d1808
request-id: e64868c0-36d2-445d-6899-08df5668d456
X-MS-Office365-Filtering-Correlation-Id: e64868c0-36d2-445d-6899-08df5668d456
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|1800799024|23010399003|7416014|376014|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YVjpYhAbhgUQbFNeq1k+w73BiYWchjGQAoFbiZ/7wwodmbPR1KdkCbu19Qjf+sT2jlslJN8ZDgM9gqtVzTZnr+XFDjeza3bYw5AIrA7Lf5XNMy5v5s1iMib0Nk7QAMpB1E1DgdcyM3p9gJsc9xIoz7pliZtcgphrxbbtX0ll1P4ayG29fcpr5kVTWSODhD8xrTdbWr85B/Ok/sX9PApInYsJjzauua/L3L5lFCm6akqYxUaaHbKvwY5GehTxx1LPGImTHiqdhrCMuOSBNx/QhkIAY3YUBqBQAF/Nbd/AKTOyPXHtQjnDsFH8JrUIzciKG4BWj0jXTjpJnb4Onm1MM4W4NjK+lF3q734JU8PmU4tLc2vSSrz1StS0G1zrJJDvP9Sj03wdyCzipuK6hhiMcwrDEbsZO2iPjQxicBajOphQMT6Ja2y6Z17/bR/gI8GDVX6e4I/sE15yePYygJqnccKt0IYPaCC7Z1Q1bvmFL4K0sBwQ/4lvgm6TDzguWlCZAESrFhvipQlSKqhqDmMWgo0zlEzfbMm1GcFENVh0JerW7+kuDFHsG9SZO+YDzLmCMXeUaQs5hi7aH4ylkv3ZhGUpghY9bne7y3kTYeqyjkxHE4sGP6iIlKpE5e+vfVqr3KVxV1+QrEa5ji7boff5Ej5b5KvXksYu32PStVrqIDE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(1800799024)(23010399003)(7416014)(376014)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qYJ6nUoR1sseiE/Sh8ZKVR/ZNX25IvUwZlcPIj4opGnpgKA2HWg/EFaz7YgY?=
 =?us-ascii?Q?nu4m3YijWI7o4+5v/uvwmm7ssa84kyvaJ426hOO578Uyxx4TvE/a6XM+yuWv?=
 =?us-ascii?Q?ukIPlNPptI9mIZFJ93K7sryTEPWNXn+u87PIqHHk6HvcsGGb4wZbt7OMNLVQ?=
 =?us-ascii?Q?Xue61QmE3eig8cY7svpez5X2FWjg0jKrhWQ1D3KYQ4h0siPtNMl7kQ7C7/rS?=
 =?us-ascii?Q?y3ZiYLcX6cCKXSka4yW/DjAh3iepOskiksguac6xpjVaiewIOHCUIbcF8wx5?=
 =?us-ascii?Q?kFDWbQFBU3DQFnLcABEcS4IpzigwN3BdCRmIHtSC3c9T/arcoDdJYOI4sRsB?=
 =?us-ascii?Q?x7yoiOZa8wYZZtRlBZLh7C53cD9yj4ih4G/VenjTNJ5W1j5XjQe8BKeLv4tk?=
 =?us-ascii?Q?/+I2Aga83OSyXriC5yXUQ2Q94MY0aacvOKS51XRauxXTauvDQuNDXQnoPTl6?=
 =?us-ascii?Q?EhzRTG6N7zYu5RJ/lYRhXHNUW+dQkFiOKGG09FooiZ6BuXRuhv/F48eN4JN1?=
 =?us-ascii?Q?jTKDHLTLcO4VDkLVKbR4PzWSfuJssL/lPvULcS3/jpsJBoiRZufeaxOTD+ne?=
 =?us-ascii?Q?mVlsezu4RQHYZA1ehSuYnPeEDRJYlH0sSYxVh05sJ7mkmZICfASAxll70pdn?=
 =?us-ascii?Q?pSM+THG78Z60S0yUoEI+cPUZrrP8ljp1ly/PzBFsSjevAoaArPu7HJBodvnZ?=
 =?us-ascii?Q?p604VY6ZJQ/wSz9gTIZ5JKZBVZO9W0xY4hmSzDo/CBApJfXM0EsK7G7RXKSl?=
 =?us-ascii?Q?7sLBHwzPIDIYYEsBOatcdPaCm5A/4Pe+vzxwXX76lWAEy0zINACUOM/LlSog?=
 =?us-ascii?Q?5I2AGYtGHwg4rYT4W05X9ZluQIZbeduEGDt4mXqD9ixhbQikqvdYd5eqyF9F?=
 =?us-ascii?Q?5+na9mRkY8Au/+JsON8GqPPDo1qaZ/muddG8MmNv7LbNCxmPnNyZWyt/BTNv?=
 =?us-ascii?Q?luqP+hEaVuNzwTViMLVBkGg9VWVzbFsHsTlRYWKJf8P3eg8KIijZRdOzbAOv?=
 =?us-ascii?Q?Auz+bOeYVZw/jvvSJbP02vOH84M6tket6rH044hoozG76gYXMH5t8w/gJRcN?=
 =?us-ascii?Q?d6+Uj01uFnoxvJenmDVpcNmvOkiRkk/3PrJ3XfY5XA+Sin8tCZrxPVtaP7ov?=
 =?us-ascii?Q?fZD7an53FH2d7BJowylv+ld3mkri21y8TPkCiyYTD+/zgT9DbBt1cdsxjcnN?=
 =?us-ascii?Q?eB5yeyETP8Kpsb3dhpqRfAlj35ZhieYUnNmh3Ym2bfPquyiRDvRcrh8+MSWv?=
 =?us-ascii?Q?gy3F1F9Dbcvniy5OFsNFPylDSxz1NF9NgRDyr7XAFmseAo0Ri4EISNijHN35?=
 =?us-ascii?Q?xpou/ec3UYNQc8xWlqR+fDSqwpqMopIDpwIYlZTxUMhV5LV1OIBogOBThRnT?=
 =?us-ascii?Q?RhzdYxkVQ8BoZdDWfiCIDldOZUiQ+mNJXvzCL4khCjYwg2+yhYqjZWSw8FOG?=
 =?us-ascii?Q?If2Au6ZNhUekpKjuY6xfTpvNIVBhftoAx/8Y+glRcLvEynp3ZOQ7JSC1m2is?=
 =?us-ascii?Q?PzLlSaxC+r5+dv6rBLatzT7VAmYMSSrUCnHjAA9yT81i05Jo22eixvuUg0Ng?=
 =?us-ascii?Q?ougnOtjiFmtyOFYbsvOdOGO8ssRFj5t8fyh9y4A63QSom10uVA7iasPw0a6g?=
 =?us-ascii?Q?PAdxNzVTog+SEeo5GvpSCybApBFH1PINiCqZtSRJ4wX0IcY296DkikU26Xjh?=
 =?us-ascii?Q?YkKljejxHVF20sVITF0ChImoErIF+I/47o80OR8/a/GXwylbwiHL9zR8KfrZ?=
 =?us-ascii?Q?YVIE3NZX7+8nkh/OgBD/dEBUr/s+/n//fL/bPGVMiHOfrlgrnRAP?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e64868c0-36d2-445d-6899-08df5668d456
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 02:53:55.1321
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HzUP1Wkcilgq8DWFG0HN52uMdKRm3RgzauDvHWirjb3Pz2XXVl6cWpINR1yqx/ayR/nYV5xO4NegsLgqJ+CQ+64Pc9gHAEhzscjsP1jeFKSwH0wNSvZaX4bG4P8Xser1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7694

On Wed, Dec 09, 2026 at 09:53:50PM +0100, Andreas Kemnade wrote:
> To avoid depending on PLL infrastructure for timekeeping, prepare for
> using the 32K clock by configuring the clock source accordingly.
>
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> ---
>  drivers/clocksource/timer-imx-gpt.c | 31 ++++++++++++++++++++++++++-----
>  1 file changed, 26 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/clocksource/timer-imx-gpt.c b/drivers/clocksource/timer-imx-gpt.c
> index 9637bc3551eb3..c0629e87cba5b 100644
> --- a/drivers/clocksource/timer-imx-gpt.c
> +++ b/drivers/clocksource/timer-imx-gpt.c
> @@ -31,6 +31,11 @@ enum imx_gpt_type {
>  	GPT_TYPE_IMX6DL,	/* i.MX6DL/SX/SL */
>  };
>
> +enum imx_gpt_clksrc {
> +	GPT_SRC_PER,
> +	GPT_SRC_32K
> +};
> +
>  /* defines common for all i.MX */
>  #define MXC_TCTL		0x00
>  #define MXC_TCTL_TEN		(1 << 0) /* Enable module */
> @@ -50,8 +55,10 @@ enum imx_gpt_type {
>
>  /* MX31, MX35, MX25, MX5, MX6 */
>  #define V2_TCTL_WAITEN		(1 << 3) /* Wait enable mode */
> +#define V2_TCTL_STOPEN		(1 << 5) /* Stop enable mode */
>  #define V2_TCTL_CLK_IPG		(1 << 6)
>  #define V2_TCTL_CLK_PER		(2 << 6)
> +#define V2_TCTL_CLK_32K		(4 << 6)
>  #define V2_TCTL_CLK_OSC_DIV8	(5 << 6)
>  #define V2_TCTL_FRR		(1 << 9)
>  #define V2_TCTL_24MEN		(1 << 10)
> @@ -71,6 +78,7 @@ struct imx_timer {
>  	struct clk *clk_per;
>  	struct clk *clk_ipg;
>  	const struct imx_gpt_data *gpt;
> +	enum imx_gpt_clksrc clksrc;
>  	struct clock_event_device ced;
>  };
>
> @@ -272,6 +280,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
>  {
>  	struct clock_event_device *ced = &imxtm->ced;
>  	int ret;
> +	unsigned long rate = clk_get_rate(imxtm->clk_per);
>
>  	ced->name = "mxc_timer1";
>  	ced->features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNIRQ;
> @@ -288,8 +297,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
>  	if (ret)
>  		return ret;
>
> -	clockevents_config_and_register(ced, clk_get_rate(imxtm->clk_per),
> -					0xff, 0xfffffffe);
> +	clockevents_config_and_register(ced, rate, rate < 1000000 ? 3 : 0xff, 0xfffffffe);
>
>  	return 0;
>  }
> @@ -320,14 +328,19 @@ static void imx6dl_gpt_setup_tctl(struct imx_timer *imxtm)
>  	u32 tctl_val;
>
>  	tctl_val = V2_TCTL_FRR | V2_TCTL_WAITEN | MXC_TCTL_TEN;
> -	if (clk_get_rate(imxtm->clk_per) == V2_TIMER_RATE_OSC_DIV8) {
> +	if (clk_get_rate(imxtm->clk_per) == V2_TIMER_RATE_OSC_DIV8)  {
>  		tctl_val |= V2_TCTL_CLK_OSC_DIV8;
>  		/* 24 / 8 = 3 MHz */
>  		writel_relaxed(7 << V2_TPRER_PRE24M, imxtm->base + MXC_TPRER);
>  		tctl_val |= V2_TCTL_24MEN;
> -	} else {
> +	} else if (imxtm->clksrc == GPT_SRC_32K)

Need { } for "else if" above if have {}

Frank

> +		/*
> +		 * if powered by that always on clock, it is feasible to let
> +		 * it run in stop mode, too, allowing lower idle states
> +		 */
> +		tctl_val |= V2_TCTL_CLK_32K | V2_TCTL_STOPEN;
> +	else
>  		tctl_val |= V2_TCTL_CLK_PER;
> -	}
>
>  	writel_relaxed(tctl_val, imxtm->base + MXC_TCTL);
>  }
> @@ -457,6 +470,14 @@ static int __init mxc_timer_init_dt(struct device_node *np,  enum imx_gpt_type t
>  	if (IS_ERR(imxtm->clk_per))
>  		imxtm->clk_per = of_clk_get_by_name(np, "per");
>
> +	if (!IS_ERR(imxtm->clk_per)) {
> +		imxtm->clksrc = GPT_SRC_PER;
> +	} else {
> +		imxtm->clk_per = of_clk_get_by_name(np, "32k");
> +		if (!IS_ERR(imxtm->clk_per))
> +			imxtm->clksrc = GPT_SRC_32K;
> +	}
> +
>  	imxtm->type = type;
>
>  	ret = _mxc_timer_init(imxtm);
>
> --
> 2.47.3
>
>
