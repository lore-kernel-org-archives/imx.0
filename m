Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142238;
	b=eBrDs5eI9QoprQXBEqO4SUT4gCc8CI8btBYrm4xpuH8/8sdCivbFYNg2fiz9Y13EZ63m
	 oV1Erp2DQaacTtU90q3hd+GvEMG/0cUfgxO7fzFpj2VxhhIuQcmJz1iT6CDl6OLla05ox
	 DaVKDMPQ9d5s36u7GO/K9/jiedFfNB39TOK9nxAi7+AzkGCjXGUOgqiq7rtQ1cKc/KvWL
	 vHGzA3Y3vNSnA9+uxNgde82UNfQ40xuIkYVd4DFohqMQEsFTlUZtaEHxLMb2FD21A38xV
	 Y6UlS9lBMUR+kFFVj6s0lILszomGsiT52Mk0q96X5/0Kdsl9nxw0EIwF2le+CuYdszw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142238;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=9pfWn107UGHFr8qo8ZvCqONddlTtqq90gdJFl6mkTwU=;
	b=UhwmnkBSy1hiAOZmysxEoTckv5YVonWjBdg1ywwqIbthobT01Z3ymPpi8Gi/99PGoBaj
	 aAtRDX4XYc8bDQWhdZZQOWNpuCvnwSph95quzqa9py6gc6cOOPyXWa4CHlrg3e6secrAg
	 AsMx6pfFA4RvOu1BfPsKnL/5Eot5dv9UN3r0td2n84Tz84rV26D9KX3vLHPqVV7tCxR2q
	 YCLDc6WHFDGettqclT/o4o8B+xeY/HPZhC3LGGPKAgdSKkR3wp/A3XCi0PO6S+f2S4kdr
	 38gayB9fNPamHxMBO4Habjo7a0CCEFhhJJUxlJghYWlH8XDWxOrZMlur6eojbWkLsLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=icAAhMxw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.26
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013026.outbound.protection.outlook.com [40.107.159.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FD6606A339
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 16:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FD6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=icAAhMxw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pPBiYRIkGsB5M6OBajZ3LdfceEImVy4oilTnMhhW5DQidfvEozXQNKAjBCKoKy8jtF2NJc6TOYtlwt7PGQxy641ssXnaJTXGunpz/T3T+6tdBJsR3vkBvrid2GXpvhMWerq6+dHV2XfB1IYqgfBnuDbzCKJBL2P5pmq8QPOleeTl2o0znS+vCJtV+tCuI/VOVsoH0kYmeQmTILwNQ1HfHhhX4EeHlRSW+GRnI7GBdAdzHO1fogrFNbC54BJOVqXXczJDSGZMDJfLtxnTxlDEiWHYba8OG7TeV64iF6zhcVp7GkmeRogD5CXUfUbqK7b0/SGDvuZ736clVvirafcaVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9pfWn107UGHFr8qo8ZvCqONddlTtqq90gdJFl6mkTwU=;
 b=RT3PYnnq/oXtr2bc/22OxWmgFseIuQc1ynefAHnnie83cDyMHCOtqq+cDvaxwCDwSqZi9dAZpmFbGj2+sv1wWQQl2qrZIvxX6HcJEPP4X9OSMVt8t8QdBhOdZRf9cttkzaLz2LzEJXdQIk6FIxobwcfu8bJPThbb5waqykvAfK9h3EUY85sr4wHUxoLdpVhtV7ip6cq6C956pocczHW1Yg9w+wZdcg6R1dZxlX/KYcbZfMbL0OBcDgnrJElCcW6l69g7iy5iajB65iIT+K5V8/BgIGZSe4QmWbSAZZQwjAZufD/HmMRNInbqx+bDl4C43A+NG2bn0HE7kv47SiiJfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9pfWn107UGHFr8qo8ZvCqONddlTtqq90gdJFl6mkTwU=;
 b=icAAhMxwaUbxtIeNU1liC1wq69vluWUu9HYgRPPoO9A8x99T/hv5wy9D36VBKXoHZSlX9VnDNXLOgEiazt4CuIErxnFsecfgRhzBdpfm2D8Osa0L5o4v0LuebnvKlNuHFYwimUPYW7R/uGVE2h/HG8EzDJraX19wWwuvUmYu0IacF41U3MOvSLokwWLND7T/sLr8Oo23w4fZFrJWfZ3V2AiLmK/ipu71Le8/p6mhR3CG9POD+U2PQJ8H0M/7MnkBP5SVsM8dorLaEBgs8WTQIOpIag8+dLjV/IYIh3REGeIoDykZCluaGfi6ttk6URqvxFZXb8qsR1lE0+0givKcew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB254394.eurprd04.prod.outlook.com (2603:10a6:150:411::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 16:23:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:23:53 +0000
Date: Tue, 1 Dec 2026 10:23:47 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] nvmem: imx-ocotp: Propagate clock setup errors from probe
Message-ID: <aw70k3bHO7DQGbgG@SMW015318>
References: <179598034049.2.7027133837868788777.pattern-ext-112.17@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179598034049.2.7027133837868788777.pattern-ext-112.17@gmail.com>
X-ClientProxiedBy: CPAP307CA0012.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB254394:EE_
X-MS-Office365-Filtering-Correlation-Id: 873fdf3a-83f6-4b8c-8478-08df4fc77dc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|376014|22082099003|56012099006|10067099003|260925021311599003|260925022911599003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|260925021911599003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	CwW2FqsXcTOmULjO8fwcp/6f7bz4+CXf+gfbrWdQ0X4PYUFRc4Rhx3VoHMFaHkRLJpBOQqfEZ79urkl1WNb1z4ZwRveGaaRLa/LbfB9gHp/fiqa3mKQGzemNBIQXvx+sPGfOzfcLTC/xE6Qjv4bmI+0xQbxJGqxqaLpTBJgC+v9/SoxXonyAvC/eNvbNQDsBC7pKxfFTBZ8DrTJcv6mAHmB34D22OfRnJuVaee+kPouDJb9x/j0EHTDQTC2GDa/WcXftMoJQBR0U/vWsEctk6TYRpVjclsG/MxHX3JJhcv1h/S2VxDHmxEoRFbLxhmI+ecM/9Vs1wwOV8DSI0rtmlND8A7jnuIu/ErwnesRJzwwlj/MfaEmX9Abshz7SlqMlhjnpfkoe52Wa+F27caLr5bElXBjZVV8m5UsTPDMskseovKvdrThdL3UPqOAQmVhnPScyLySHSSuXf8Ej1N2r+DlL3dMbx3lsG2vRGKBSqyJYiVmHY5tYY2AFYz40j7i2vz1qFPL3GXVbjPyOjqtxCwUUNwp4xfjbN3t4UzvXoAkw+XLcMJ0quloCZVjiNOELnJK+7vAj0EKdtEmvEqJ52g2Ot+kUFwYMc4ebsPSROekVu+moLi9UPd4e2O5igIY5B2Ok1TsP1n/t7Iwn3C5LLo9kJ3lVlVgZOgoMURD/yCs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(22082099003)(56012099006)(10067099003)(260925021311599003)(260925022911599003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(260925021911599003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?61RzWU+BIKuEFz8ygHs6RLna8g/O2OnlEVfcpY0Oi/dlGLVCvPs6t4+7ApvY?=
 =?us-ascii?Q?dAutlSUXe1NpgbZIhSKSfDTRUxx0lkOVrST9N8f8mUyn9VBDekbAq0ZPydMi?=
 =?us-ascii?Q?M8qymlQUfNOsqpQxTNL4dbanD2OQNGMSzvlQoDZ8Bh5dkR76X8oaGWDvsYVu?=
 =?us-ascii?Q?5i2znG8dzArFCX/aJ+XkoegQdrnYe7E8cNj6V5ovGGyrS25Du8l7Ga8M9dFM?=
 =?us-ascii?Q?weqjKK59y+bakyUTc8wXpHhGBvBG29p7ezWFGLiNQQD1nCswlO0f/VsSAYuF?=
 =?us-ascii?Q?tmOCKhgsFYmee3k7rE7puJIJpnMGzpVljlgEcYtFwOHqkZSrlIW7kPxe2ijf?=
 =?us-ascii?Q?qYpyOn6B2Bdd78wAm5yibi5cxUGG3Dn9Z2HB8XYprLheoth7C3iJtEIY1LsM?=
 =?us-ascii?Q?TvXG6FExF4hG6k4t+PWixmBUQi+7TY31hFQThpzFL3WLpsLdaBlZXFMx8cWP?=
 =?us-ascii?Q?V8jiLPJzziuXwWed84bZdjFZqTwD1sBFPsjhuyEf6EweUoN5nkFIEGpc5dlj?=
 =?us-ascii?Q?v9Geytv6QEWC5e99HjaopuxL9uyA0Pzff21/lpeLo9D7Fu3cnRpv6ZMrE4aQ?=
 =?us-ascii?Q?Al5V7ZeuDA5JxAKAoB1EvTPfqmLF2UKU0JDJvbJrZLVQRo1PXOwr9AXBur9d?=
 =?us-ascii?Q?UiYRL9j1KXnaTysJ4L2iqwva/7Fzhz7/qKZ4nnKWcWYLcj5DpEiNgRuLUnne?=
 =?us-ascii?Q?vIvKLd3POADNjdG2FadB2pGKQQHvyIYvUs2zUPEkF856vh64NETZogRaAUtO?=
 =?us-ascii?Q?j997QnS4O47U64eUmHLYKmD0pZZncIuhpWH6RBRLCbcaeY41EahZ1PeBxBG9?=
 =?us-ascii?Q?pqGD4H1XdKbIdDwCs+0Fa/ilRWuhM0qQk6hvGqrOxegwyrG+5bB2I+BZBrxj?=
 =?us-ascii?Q?/N+3BsG5tI/Vy2Svstcb+cHJnbm6sn2s8ovZQpVaDVPwxx3RBTsJNPYAtE7q?=
 =?us-ascii?Q?AHYjXBz3W4bf1W9Bf6cUht8hcLmM8lKqnNsM47VkQmsvXC1NPIbCvJcwaMM6?=
 =?us-ascii?Q?2SG+6IeJynBUr2cq851KSfg5G3KthPQTWLJQAgYJvXCUnbQDzShQsE1zk+y9?=
 =?us-ascii?Q?Vm1vUzwZdyjPfXnm/t38Os8sFOsFPfdzbTdSKAJ1ubIBnH4Unq1EYVuh8GHN?=
 =?us-ascii?Q?C6sPlr/UJ3CNlPzO41x/6jLN5L6R2YT28ERrmr0jUK1Bqz+WzBv6Z8biBIiR?=
 =?us-ascii?Q?08OY5hl7VG8Rqfp1iX8dLwQvtKha2n8VWtJjgYp7R2uHsuQ2gCiWGFAzPKY+?=
 =?us-ascii?Q?gv39/B3Li68K95blAHTAkfi2Z26jm2UBZo0irfdhs+c0rjBcbWr5KeXDgARm?=
 =?us-ascii?Q?MWkcxiQxTFOCrj9IulTSccKEEkbq09jaj8k2XdUItRm3trFUycw21VPmp/hn?=
 =?us-ascii?Q?IcJER6bu1FUAroM6wkkqjScShIMfiizdkyHd3gqon5xai6Rzmcn90YRsqZHN?=
 =?us-ascii?Q?+nGl6LWPACt/LcsmaoPnYxYqreHdtw6Vc3DZZEVyyI3ZvprDdvbFzg/EbHm1?=
 =?us-ascii?Q?RV+4tC2Eu8AhwCLl+3AXO4sBn1D3xaFMGUKWXDCk/67Eg8TWUDtEMwQwdJts?=
 =?us-ascii?Q?Xryk1JaH11WhV96NUW6npEl7Z2MJyaZiiDhcLGhk7JSQXCe+QMAtS50aWKPU?=
 =?us-ascii?Q?pNz7STcGtEjEOXUydI17yxiHpjbrgbzNi8qX8awHI7u2kJki7cCEGBo/rySC?=
 =?us-ascii?Q?KK90pbw/r15fDtsFfWABNg7qc44NPjS5xUvTXfleT6DF6Q9/Q4VN0aiqxsHr?=
 =?us-ascii?Q?3XwgQsIznfEsao6VK08rKWQHeOJ/ZgguYfXwqip7xbMCtQJOcQ9y?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 873fdf3a-83f6-4b8c-8478-08df4fc77dc6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:23:53.9297
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 25QGI7bhtKvESWW6B9g4LwuKU37ixXn+fNSmrjaPfEAv57pZiQ9E6Q7ArjfMF1++MlIN1/lvKK5To3y8sVPCxkZSlYCSyYTlU0hXhE2xqBeATx/sC001EzRKI+j7Pe/k
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB254394

On Sun, Nov 29, 2026 at 07:25:33PM +0000, Jiawen Liu wrote:
> [You don't often get email from liu1298662399@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> imx_ocotp_probe() ignores the return value of clk_prepare_enable().
> On i.MX6SL, preparing the OCOTP clock can propagate a PLL2 lock timeout
> if PLL2 is selected and the shared clock chain is unprepared. The clock
> provider can still publish the OCOTP gate if registration of the critical
> MMDC IPG gate fails to prepare that chain.
>
> Probe then accesses the OCOTP registers without acquiring the clock,
> attempts an unmatched clk_disable_unprepare(), and can report success
> if NVMEM registration succeeds.
>
> Return the original clock error before clearing the OCOTP status or
> registering NVMEM. On success, release the clock after clearing the
> status, before registering NVMEM.
>
> Verified the probe and devres paths
> by source inspection, ran git diff --check and checkpatch.pl, and built
> imx-ocotp.o with Clang 19 using the ARM imx_v6_v7_defconfig.
> Runtime and hardware reproduction were not performed.

Simple said "Build test only".

Frank

>
> Fixes: c33c585f1b3a ("nvmem: imx-ocotp: reset error status on probe")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/nvmem/imx-ocotp.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/nvmem/imx-ocotp.c b/drivers/nvmem/imx-ocotp.c
> index 55e07fd919a21..ecc085bb39e31 100644
> --- a/drivers/nvmem/imx-ocotp.c
> +++ b/drivers/nvmem/imx-ocotp.c
> @@ -598,6 +598,7 @@ static int imx_ocotp_probe(struct platform_device *pdev)
>         struct device *dev = &pdev->dev;
>         struct ocotp_priv *priv;
>         struct nvmem_device *nvmem;
> +       int ret;
>
>         priv = devm_kzalloc_obj(dev, *priv);
>         if (!priv)
> @@ -622,7 +623,10 @@ static int imx_ocotp_probe(struct platform_device *pdev)
>
>         priv->config = &imx_ocotp_nvmem_config;
>
> -       clk_prepare_enable(priv->clk);
> +       ret = clk_prepare_enable(priv->clk);
> +       if (ret)
> +               return ret;
> +
>         imx_ocotp_clr_err_if_set(priv);
>         clk_disable_unprepare(priv->clk);
>
> --
> 2.34.1
>
