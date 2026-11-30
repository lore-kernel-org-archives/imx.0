Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052702;
	b=pLi108CKrH0e7esM0QOGYmVj5p70OPFK66fKAXmwNPO4goyY9/ebfsmo0FJ1nIwo49Fw
	 zfEkJmRGcWwW+PQaoDljlzinbAc04FNalG5V3YNShkY6jmig9qtUHD1QxT1zaX62+IguC
	 86xecbJeZPuNS6rRWdjzEJcV8n73qAWza7ryz2NHuHLXzMH95qQ/mNgGFMtTf7R691uj5
	 iMSPVbLZFci8NL4TqteCMAzF/1boGMzLZVqmIrx2xx9lLDZ+/AQque4DDgFYk5YX6pWmG
	 B5a9MvLVWSO0MJd7s9ggkOK/hfHaSfU+J6JmVuXkMNqhoNOLoYKrWK0V0N9aIMJnsVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052702;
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
	bh=UUgmUCn5swDzfVAGoTIAWy919qH5ed8D11znJNnx8j8=;
	b=li3TjBlUEjBpUOhXezKwN53DDzMLgyf2lC9hPDEPn8FFdDjQ1ca3xE1H8QsFsCBmGJNq
	 Wkf2jL+c/GWdD4aaTkVdcT7P6mVtzfwHfr6ey+Nt956eqaM4brGLvyQoYk5VFlC0vHK4Q
	 lRJcn8VeCXX5wo1XOaRA/dIaPQHVzbrkxZyfomMhrJ5dLF5U5U532BG8TpzsFnKQuCDCv
	 Px9gLNYqHx3mQaRWW0NtSUlrbl20cONAzRbKx3qJpcsKE4pc71T1raYSiCWpyzg+8IecF
	 SZcjsHHJP1dwLBqYNq+Pu5Vw5WuldbPfeN4WXbHlCHexR5uHUF822l0fbdon4TuENJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wSJwp4vp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.22
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013022.outbound.protection.outlook.com [40.107.162.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07723606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 15:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07723606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wSJwp4vp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DfR6POIeGPq2WeZPKP5inMylfApAjKDWcLlKYi5DfHLikMyQn5p9+RV+dHT8mgdh+3ih4YcbgkzwGj9sehicsqanlxzG3xMZHomzmTMxu2b9lYbRLzi3CexphGCDGWV2h97e9+/JnUU05/E2/jjkgZIfYxMlq5ncHtpkKAzBo/XdHfcEAOgoN/AY60WORFlU8exTbOtPAOsnt5qIw8xnSJNZa/Fyalsux97wmxzeSYGlQab7eNlcTk8fv3NToyWKjgfNhR8iV/5YPTRlrLVYHTWiM3keV3VMWI1L60AJBsLm348ZdEUNrHQIhRav54yFipi2JHgqOC2Ouy58Ps7Scw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UUgmUCn5swDzfVAGoTIAWy919qH5ed8D11znJNnx8j8=;
 b=rP/zeXyXueKv9DKLheeieaV8li1XTPt8yt1e7CDBWRL9KKJka+mr3liud0g1o4+BRnEx3cSaXGXuewgwba3vKydFxa6YpRUQYVazRhOkkcCb/hayM26bnJvLtNp+HqSJcKG5wqedLuBH/MuyHf3S5tZzl52DfBQy5QQAYJBNd+eELAtf+SMQKHn1GKMQT+bYSA0ZASKl+F5O6mX0Z13EZtvX5ppegIYPAXxSl7N+rkt4iMGinJSpuZlbkcbfW6PkGZYiC07iHz5g3gFQskZNa9AB0vZnSObjpjHROoCcCrRPg/e9Guu22ImZhBe2gmkmwfqM9fg1jxoImrGYXIu29A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UUgmUCn5swDzfVAGoTIAWy919qH5ed8D11znJNnx8j8=;
 b=wSJwp4vppSxhB8EWp7C577iX2z2BacRHWsfxh9n4fy7acVXCUFT3Jsbbg7VuYsaJl44hIWYw5CsTCEP9FDIgqykuVeqftjg3P7NAFkgZGMAlRRpp45H1WC9R9+Zg6hRsq+sXZm0vFq5KMkmGqkIPOtZEARVH56gRuUOVYffrK+bvIdIH7mDsA+/1jSRVrkcCeYFflWP76A3h4ZqqQgygwa4rvEi7f0gv+ZCqfFXwtnWVruyTSfsDQSlngxOuNaYL0U0Xfawf80wpFp8C+VdeRSdcG0nIwcW9053uklJ+pHA259XE6LMfAc8nNp/8S7o+CjQDKaQDy6kUqo0BNeGfVg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21) by GVXPR04MB12291.eurprd04.prod.outlook.com
 (2603:10a6:150:31a::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 15:31:37 +0000
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06]) by AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:31:37 +0000
Date: Mon, 30 Nov 2026 09:31:31 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: p.zabel@pengutronix.de, Frank.Li@nxp.com, s.hauer@pengutronix.de,
	kernel@pengutronix.de, festevam@gmail.com,
	linux-kernel@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] reset: imx8mp-audiomix: select REGMAP_MMIO
Message-ID: <aw2W0xoKmCyzOeRc@SMW015318>
References: <20261130131906.82444-1-hppiscas@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130131906.82444-1-hppiscas@163.com>
X-ClientProxiedBy: CPAP307CA0007.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::12) To AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21)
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
X-MS-TrafficTypeDiagnostic: AMBPR04MB12445:EE_|GVXPR04MB12291:EE_
X-MS-Office365-Filtering-Correlation-Id: 7399d1ec-fabc-4709-d705-08df4ef7060a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|366016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	r7ASyxgnL2C+3bGMGaT9e+qKOTUNhaGoqTEwScTbd/6+Fz29kw021JdPeOENdl2E9GOR9uatKQYdU3jf4Znpo4g5lOnUosRucpCP87SyTl/CRnxlaFqW1W+8zR0gglDm6M6jL6kqDsQi2JMSs4dZaagM2kOmQh7W6qzBHe9T+PqCnXgb4Dp6tkqJgWovLpZ5OgnQEmFzPL8OTQbEl7bVrKiBAIOBRhnOpga4SZA8xQlbMDQ4sklk8h1naYJ9uLgJftaAQd09SQPVjWZiRND66WUIdnKB14d8YYVYoKIYaIEtbcUi6BWtZQQOtrKfCswtkJBNFGRsOs+jTIUcwQ8GH0v3Muk5L7sNj4HWd+I/yrcp0kpbLlgBziFBemiAZG4GSfCbX9Lg9Iyly75UfwlV1rySimMGb+9BRiWNnSmAIViKZ9YdMIlYC4Enhw2AK0LYqQ9/VEsltxDzCzvnj6JlpHXdiFPscCN69jilVYFNQkMwUTLJrG+wvWZb8qa05chOdS03oQHZdyLYookLdU1y1Cdc49JGHR3Mff7Qejzpi34iSwt8/nAjJ8vWSTLW9432odPVPNyQhABYvCdXgxKnW2AXQyT4oU9zk2H0QaALdBC8wXGIWHq6uSNp18QAgjQbzgGd4tUAokvXZtTa5Uw3YOcmoqXot+dF1hE5OHrjnUs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMBPR04MB12445.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?msuGFAq7We8zIC2x8nxGFSdyVEDaFTuKEjbs1Lea0R6OL5pboA+Q+UQU2psf?=
 =?us-ascii?Q?L5n8HMFsebsaZRlvKsMuSPlyFKX4MVLO58Tkx8sFRbDh5HNxribKZw2hUOmo?=
 =?us-ascii?Q?cwU6doyZLguUDt8JOXzyoapzGFxX2bjY5tQgAvrWqLZy4NNHpNvX1LmlrnOu?=
 =?us-ascii?Q?z+hYlb9aSLu9llmyQXkVeieo/UjlmLmhb6MKgr/DofDYzRBWAfr7oxlQJwFs?=
 =?us-ascii?Q?RAaY+51kcO11VM2Y+hClLzJ3BaAn+r8JXFFeg5e1BHXfSJsON/9VcgPn5fnQ?=
 =?us-ascii?Q?GmPRoOXqqhY7V35DSiOG4USvQuc6ehBjot20akQzt6d6I2JGErXJ70TL3Ugi?=
 =?us-ascii?Q?Rjao0GyBk+hOpmZHOCPN4PMZp1X1eIkxDA80YO74ax89xmifocPEmzqA6pvb?=
 =?us-ascii?Q?jfwFgo8JqhDvLxZmNtZ/vZpKdUhncjRzsaGURKh/FzzQckZe1pUmsD56ImLo?=
 =?us-ascii?Q?tycYZO4q1dd/76PR9bqZo+Rs9zpgIgnJePLKRA81L5zysZM11JnWAV/mx4/1?=
 =?us-ascii?Q?koB16bMY8QpNAeXb6FyIQoFzfzOqrv1int5NMrNzOvrOTSidGJcsP5Iow/M2?=
 =?us-ascii?Q?+0MFtPX8S6ik6lN0Hew00Q0nlby3wu+4vlwQ0veXfHk92Uv0cJPt8nl6CSnm?=
 =?us-ascii?Q?m6ryeF+tptSkj5aO95KP3ovS42EB/BpOL8i33p7P3vG8SKN8XvmR8K3dGsZw?=
 =?us-ascii?Q?YL2IbFXqvTA01AsXkdpCx6rCz5VV/1v+0x+YcwBoKUzhiLUoaZ5bzAxIIblp?=
 =?us-ascii?Q?SNusWmJXFetfd1RE4muL1uVPmHYXwYBdsDQv7xU0TOpodbkx2FfzBblrpbno?=
 =?us-ascii?Q?QuwdUGAM3cCbUnRyirHRWk3ylkLs/Un2bQHcBs9v8p6t0ApcffaryhCl4WkX?=
 =?us-ascii?Q?8HN1prebla0139+r0jp/o/EID6RpsE8AG+bg7XziO8Y7VFpul77fg51X3KmM?=
 =?us-ascii?Q?HqZHO9mNdaoWJcNmSSQqlZAmQYAJFbAyV0a5Lx5XGZZ1X9GFvnWEZNBwilBZ?=
 =?us-ascii?Q?L1meehFbKv2glUYosnW21uPzlMMN4/5so5bGiBjXgQSN3FUdSXreg8ypyhgb?=
 =?us-ascii?Q?FLZlqpe6B6aJ+EzMIRl8zcObkgXgaT+Jt0+vWVmExGtkY1BclgKrryw8DQGR?=
 =?us-ascii?Q?2yjFot0T4nrodohHk2DrDNFvxeKoXpIWjVvNacJO6xmNxaUY/Ht+saIP5Ydq?=
 =?us-ascii?Q?d6oecSxUtjUlEUM+/J42ktjfCUx95D6bl72/vbNkGi5qh1x1peL7FvrLD9lv?=
 =?us-ascii?Q?8LFU2qeLBbsRSS0OS0lAHnloXJ8dScht62qT2VQbmwWyu/30VHk5y4X0RIru?=
 =?us-ascii?Q?HFenZLSVfwUgrwA1ft8iXeWNqEuq1fcXBpcoWpp/hk91t/1xJKbZ17QCHxVG?=
 =?us-ascii?Q?Imz0m7jWY+8AXzgn6RrCfklVWCa2Tra/n7hv6tIimOne7i4BZJcogrj1Bz6G?=
 =?us-ascii?Q?h79QUM0ALM7NFn0KGt8h+l8hMzuAklLqa3TBlvmxPgWjv0aMdmDdsYVFLTih?=
 =?us-ascii?Q?GD3tM9Qfd5WG/g+6KUlwVjScGfBKFl+5sx8cIPrQmJXjWDKHCrkWbQ0e+HmS?=
 =?us-ascii?Q?EKWyo4aAkW9mjb4wuWRRDk12HIH/SfZTu1NphCL2SDtrRnuMbQnvVuMleUI2?=
 =?us-ascii?Q?XnfjkVEujRCoN6rwheDPWUXVYmIV5s5wBEXE++zK5l4PQwvJt4S7AmFZ0Zd6?=
 =?us-ascii?Q?srPa6p7BH0Q4BMh1SaiXw1euZ/LolGJOqOju+YzoRFQbgOqd7L/w4N275sq4?=
 =?us-ascii?Q?yfrv3AeBQI8g7v2TPP3Qcc7YLZ2amL8uOGLGWOcpvy5No1c0xagx?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7399d1ec-fabc-4709-d705-08df4ef7060a
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB12445.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:31:37.7478
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TtwkXrh7FQyDFiNHP04Mx5EIwCHDGhh/2Yv2UuCgZrFD9SS0rfL2scQURhGhlmU0FsiZEsXUsgT8l5HQZPIHw998jeTYXoTwy2+OL1IlbL14IVlYhJgMIZ4m8WS3v7+T
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB12291

On Mon, Nov 30, 2026 at 09:19:06PM +0800, Pengpeng Hou wrote:
> [You don't often get email from hppiscas@163.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> reset-imx8mp-audiomix.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but RESET_IMX8MP_AUDIOMIX does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 6d6818abec26 ("reset: imx8mp-audiomix: Switch to using regmap API")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>


> AI assistance: gpt 5 (patch preparation and review).
>
>  drivers/reset/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index eda9c69..1fe8bde 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -156,6 +156,7 @@ config RESET_IMX8MP_AUDIOMIX
>         depends on ARCH_MXC || COMPILE_TEST
>         select AUXILIARY_BUS
>         default CLK_IMX8MP
> +       select REGMAP_MMIO
>         help
>           This enables the reset controller driver for i.MX8MP AudioMix
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>
>
