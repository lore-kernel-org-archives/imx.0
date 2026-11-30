Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796006701;
	b=OVU7xWokJnCHcR4y4Zic3iKeWLqxgR4fuL1U00pXgpKteSb5qj9V2TejYXFAscOCl4RR
	 PqlpCKuvZqLL1dIbHzN0CwiJoSikRK7ZN6Xq6MobZgqucTs5Zy7SzloCUvnPf4luCDRpK
	 kR9beZn4NAAoWvbf/KvGDVL7eZs6ZyuqQu1bxK4qt99pqUD+vpmrovBRfZ++E3vZp4KNE
	 RU/gfNVOfLzQuaNOpBSuXxTRh2xJ5cm8bUO387rMxKj1c4Curco4RzogGRXcekDPO/TuN
	 gfftTsmAwra16DU6r4F+vUHZrOZe2ICFKpZamvCqU2UHTa7OKoOtMsQg2131ih03sVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006701;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=qbTSnjGTuoiviM4xNFwOaw+fTJYCqc23WL7Dd5UQQ1Y=;
	b=jKMAYVsmnh4HHnqzEJbSo+yZKEHeGMDgcYy634/WQtWgA7SIo611NAK6KEko5vkAZEyy
	 810jVQm8xT5BGYMiPYuQ+bwaNj6jCNddmHSstqSfnX/rQvP5CB6n9emXj5vGBTjH2UDFL
	 jIweKIQQqTR/+eXnxcMdoWHCUthqMNlSwg+b+pcbWsYMUW2dnfmwgqlUblqr8/M4QoV4z
	 kYPDEmJIQdaQHTl3ZjkEhNiJC2lj9KSaa33EoBrxZp3hvpmYSM27+8U0rS1KKsFhekEJ8
	 tZmW0JM5o7Dar+4WxObbcjBv0D3O04f1ZRXa9kkd1+Wv7AtuXlv5jEE0yleo23A+eQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VUx9xZ4l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.2
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013002.outbound.protection.outlook.com [40.107.162.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CC8606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 02:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CC8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VUx9xZ4l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xxY2h6U88KbLl/PeUPsFZsJ0HK3QerE93xMR44PfOfV9kf0AO0X1ijYQL93D0mgtfKbF7vDyfz3VKE4Ol4tTaJYbIAACzppYaEfUlVC0ArQubh0k0WTY1OWPRUh+GJFg3FcQnvYAAMqIryrwlfYji2h29jLIp6jyDUfZhNdeCWAldtcxrHGUcna0A7u57Kqcl7/2MgXjRPIP3nzcyiCkEdC1aqjRqz3KrZNRbnWXBNx+rzd1T4wdw31l7gHsvmrauElBfGSVFNFT+cVKkumKh8IQa3pJwOmJxje+Bv1d8ItBWs2ZWWGbs9SE103OBPJlCiohA/nj/UZNSnBcSeu7SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qbTSnjGTuoiviM4xNFwOaw+fTJYCqc23WL7Dd5UQQ1Y=;
 b=te/cISa+L/+5utkd9AG4aHsx6t+3HvfogkrrcJ2ooW5KBOwPhyyhheLxGrZAzrvJrZ6eI0txOWoDtiTUoRsqbXFfG5jQrbMBfWn7mzoTcwhTP1fXQPv7snLSOI3+mzKZENTfg+623g7A+SZDpkR0XwapY1wS/+4LCzJeIC95GX+ejYDHwbsL4UVQhbFONqQngncXroIcM8EDc2o5VxU04RXuzKL7BzhpFhi8fkJBceLMwgzQ8nMyVjCWmzseeLGJkGD0NWHEzS7xdOfpXmSkUFJuPYtApAA1GHYJyXBBaP1Au0uAxgp3HfBAPDD6xb4SQJWN1oHaLI2PIXYN+1/7rQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qbTSnjGTuoiviM4xNFwOaw+fTJYCqc23WL7Dd5UQQ1Y=;
 b=VUx9xZ4lU91p/ebFNzUeV+5r5IThlarh8qbS/dpNe3tlMrUW1dDC9afngzc0vXFdMsYa+CDgLUkTmNfzPHOGwSQHnusrhL3H9aqvXJnGfQ1yyZggFzm0+hF9RD+RxMU++5Eq+u9lUmyn8bCbd9s9AKFMZ+a1Iyi/tLwmVtfxcI/2mtytEQahQEZuGnJlcAz9Enh0vZwnehzaZOUNi5iyBE2J8iyYvi2Nuv5iIoLXpc2udhf63VUwC5Qg7xb9cDCo9ZFPlmFOSb4MWPDGR6pCrZZLJ2WYsDEvHhtJzB41FcjDXc+ln2s+B2NcJkfQPuiwjQ4WJ5BOQDCWppf47zhNtg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by MI7PR04MB196864.eurprd04.prod.outlook.com (2603:10a6:290:10c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 02:44:57 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:44:57 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] nvmem: imx-ocotp: Propagate clock setup errors from probe
Date: Mon, 30 Nov 2026 10:41:46 +0800
Message-ID: <20261130024147.109215-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <179598034049.2.7027133837868788777.pattern-ext-112.17@gmail.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0007.apcprd06.prod.outlook.com
 (2603:1096:4:186::9) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|MI7PR04MB196864:EE_
X-MS-Office365-Filtering-Correlation-Id: 6be4247f-9754-4772-34ff-08df4e8beb8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|376014|261009223027099003|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|11063799006|261102123227099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	oLS7qzSMsFGEFvArcTgBQYdNpGEfTiWTvX7hEVVuw9vqmgiXa/z6Wo/s2em1q14hCO/bSktTN1JVeENDwzUSOSsntc/z/JsfZ/N69ZtzfstqgDeH1hkh2TSJBybi4k/3O1Cq7vkmDfzYOcx7iz7LfJ2aeYk54RGwifOB8ET2OXfXjnVtB864oQgiZ5EqujbGklXkWUDPKK/GOskoLsORDeJQmU5ztEGs1+zTyuv3NnYmIvOWTjW6WA6/XUZ1fZOeXZnZRNvVvsJvRPM4+Rq2EstDCPGe0Oi48QcmWb9KgF5xhTwBLIxOkhkX9p6smGI3S4zyPgY9dq9Lh9ssVmUomhJumubQfqBKGibZTurRXsqna9XwrPrbomeX1/rqlgAmcnx0KRocFlMSPcVqjHLaOkwkLmwBzpt6H+A0xIcd6GJWftd3hjl8jWX74AZ+iO6zRlskDTmf5mMHBFzEKRaVYpvAVUQFOxyifIpf4pzLypkM9zVVqr889zAOgoQsHrQeGKYilUI+HG/s4rl7WMqlz7QHMP6W1OIJMJblqBODyTi+sRe7doxzTMNeHOo3+eR5wp3nOXtlkec+VZYr+KNYqzTV1pCicclTq0smzwtryz7CWIW4bEGIR8yQwCxb48ZCnn7A/M+8WwDuSOs+ciFq0f4ZddgTsYusYeSAfSLznz8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(376014)(261009223027099003)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(11063799006)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hqTsXh/m9hMaJwNQd4CS6Z2PgOEZfxdxqtCaodk4DPpjCCd0ug/KrFboUy4T?=
 =?us-ascii?Q?cMe4oe+g0utkel4dvyKpg4lxVqS9BLzT2fOdK54c2B82nU+uwjT3EFMVjaH0?=
 =?us-ascii?Q?J9Fb5l7QE52goidvg7GDY1GE1DRvfw8cFzwjDhWuIDq18FEBPZZapGkCc2Cg?=
 =?us-ascii?Q?/zXBcyuSFxtKu9ky2BpWU/E6HdvGHh8SW+P9vT2/Jijd7dEigA4C4wAgqh/k?=
 =?us-ascii?Q?klGwu7RScBYtcmMWgHGb001h2Cb6enJ0Iyzsx74YLQukaO4ou2bruIrd7vuH?=
 =?us-ascii?Q?NNxzSByMSv5oOARjroasejyA+hR3yuuNLH/7PLpJWv/ZWTv9mnZo090GM4Lv?=
 =?us-ascii?Q?is9DrsYCZgTVhQitSVNzG5mDssAd/YwfS72xHg7M2YG5tY6gqvstA8tZb06L?=
 =?us-ascii?Q?P71czu8Dej5mXZHUFTYueIpRRfSuelH2cXULaIx8jd5/FHSF++VX4iexVW+g?=
 =?us-ascii?Q?iAomLAC7C5fvo0bQBYOczBZqZA+iCPvMCtJ8RqshmV02M3GirF/Go9bURFVU?=
 =?us-ascii?Q?cpx0krdrdml7kHNuSSWYEyTemNfY5HkBdSXez772aJEtm+G7aEW32ysIvDFM?=
 =?us-ascii?Q?KCdZXUsQEZ3D3psJop180MnAMXZsfM7Q1yp3YqDUnMz2XSvli6g0L73E3zBC?=
 =?us-ascii?Q?3xfcWphzgTnAX4sF3Xmx9gE7cdvfYNHiqsiEdT97nabU4xgEDpZodjC6bAth?=
 =?us-ascii?Q?z5y7MV1QstbuKsR1iwmLo8V7gXOfSQp4fpVPzYc5AYDrxQv2UiQzHa58oSSO?=
 =?us-ascii?Q?IetP9lBsMJr2tomELmXutsRSU8GVp5rKK6kwHRhmNyvKs2eqUxJrLcwqMr6o?=
 =?us-ascii?Q?jKQX8mbImtxTwpomKCsnqTIcsBHMh/UK2r56a6aEYaUi4aHjLx+UThrYxmib?=
 =?us-ascii?Q?CZWiDNNfXMa08Zce/A6YyIZb0IW2nx2STzacD/I92iTnHQnHOdjh1JoRMexl?=
 =?us-ascii?Q?kvtHeJ7wPWVVELeAWDta+I1vScbGsvd8HkwNhmwTZJDBDpRF2/jvLd6Bre4G?=
 =?us-ascii?Q?6TDaD8bAG83Zrj3StLLCtOIivZaw+crbmHNzgcaBtOA9rHIJiNyh8GII8TNo?=
 =?us-ascii?Q?pUHG+ojmHnw7GLQu39fKAt6TG253Olhz1IdCe+c6az9gOzwXA4T5b+nYneki?=
 =?us-ascii?Q?fW8CVqkn/VDOP/cHndCrswplOxEbwoO+85JEQ1FjyCEaasmJFXe5//8NjT1K?=
 =?us-ascii?Q?G+f7W9Zpxb1pUrLH6ox17ZcvyBJFltdsBH40IHPYOPk2sVGzwmoJ1AhxgSpL?=
 =?us-ascii?Q?yT0Anc/warl3bz7gQKzkXDVQ4vuQBNTVYdrgYi6/x6SAuVNu1Ea1UDLhzZVv?=
 =?us-ascii?Q?u7GiT1gPbJiOjmNJ3Y1TEsqfFNQ7rzshKpovtYd74TViHDvShLguucUOW76n?=
 =?us-ascii?Q?cbdBcgvrERnrJuCz219xDikAIZGGDORzlyMRZVQMjA4eMkv9ibRyqtbMBSaN?=
 =?us-ascii?Q?CtrDH7CFFRKXHELfIUati2/+2TZ4smPW/6o6Vd1MHlhZs9TEdfHf/NmeUEaK?=
 =?us-ascii?Q?RropfQ8GFvQ+07QVY8MCOwze/IyMpVrTGkb3o2Zi93INdlJw4f7uVLZ6pGnu?=
 =?us-ascii?Q?HObllQnDko7cKDDYhl6XEUmBS8d90JzIioIgwCaen7/HJBTe02fiqkmhOXk3?=
 =?us-ascii?Q?CFFbWhgK2zeo8JYGxq2fo8PjUrKT/oT6NoiNunAGr9TzTXzNUKTziA9hqBm9?=
 =?us-ascii?Q?eE2DX90jJq8EWGAXHOaLUQMOK685yrKBp7llXnbYcNEg5VKSoLEHn7mHNRUc?=
 =?us-ascii?Q?ZyGYzNpqZiOt5fOPnskL7qeFexR9GFbgq4tn0Dbs2Qs5Y+26ihX0?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6be4247f-9754-4772-34ff-08df4e8beb8c
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:44:57.3411
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RYK+I7MOSYnUr0+XVApnjEHTjox6H827w7whR+vOtkdQdrwwIWfA1f6SfJi2cDEWAiQjjFEcGRF55rV4NwkeckLFCSswznm2rBU/LLkzSiXI+s0i9FCgd6Ax/KpOtHSv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB196864

On Sun, 29 Nov 2026 19:25:33 +0000 Jiawen Liu <liu1298662399@gmail.com> wrote:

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
>  	struct device *dev = &pdev->dev;
>  	struct ocotp_priv *priv;
>  	struct nvmem_device *nvmem;
> +	int ret;
>  
>  	priv = devm_kzalloc_obj(dev, *priv);
>  	if (!priv)
> @@ -622,7 +623,10 @@ static int imx_ocotp_probe(struct platform_device *pdev)
>  
>  	priv->config = &imx_ocotp_nvmem_config;
>  
> -	clk_prepare_enable(priv->clk);
> +	ret = clk_prepare_enable(priv->clk);
> +	if (ret)
> +		return ret;
> +
>  	imx_ocotp_clr_err_if_set(priv);
>  	clk_disable_unprepare(priv->clk);

Reviewed-by: Peng Fan <peng.fan@nxp.com>
