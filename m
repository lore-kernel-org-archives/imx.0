Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346419;
	b=cK2oVgMuBEZcnO1/f0GG4gKl9i7rpUJMwrr5csPPZ6t3xrw4BoUlFGOgDfStjDlMh8Dv
	 /Frb4B/g8eOPTmdXxKFTIfahdtFgJXe0GZ/g2gN/Sl35vbI1l/uXI8CM1DTqjw6FpWMcU
	 76HF1r5w2slP3tXagMGvLOh6goXhPB6l8IE0p1CxqateEhZfAkz2rSE4oGskCWDQh/o8P
	 MXeNzM9KolyNe61JpTHVM2IRGG0JJS2d2osAMiIyHIxUW1D3Q/yWIUZvicXiVWcEXbyJL
	 /h7+Z3CveChO5nPJVn0pPQDke2k6T2LIHJiH//y2nM+PAsx4qyl7Omx0FHjP7E3zf5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346419;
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
	bh=o6DbUBcV7WqKE6JcpHNGIVffTtSrUcnraGw4Ii5beXQ=;
	b=IRS9T/rLcEahEpKXjwh2jzMojJeZjbHlUy0uYVpqfmf9wNqkvgY8XtndBoznUs0Vdkh9
	 db5+nJvk2Fqn0i7SzrBwWGTJXaV/g5uU0e/P/3QXjh1sfIPnY9KSqICLwd/GvrmDfiyto
	 a+AmHfnRoso/7Bu5nhUH79O1A6blnbt4ZCoRuPhBaxsV8ADm3mZ+M1pZXiEbllml6L8om
	 nyUURRjb5i2TUipCEb46VyOnKYuNidRPQ43tf5+s62zvu5PZqhHko2wJon5xNARJVYNGY
	 dcAbuHLW6kZHyGkaLaFpkX6bExTCEplUX7gAeMPqTaE6yU11fGEkuj+pEqVjFiVn7HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fW6KsmPB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.9
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013009.outbound.protection.outlook.com [52.101.72.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0BC606A31F
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 14:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fW6KsmPB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w6+2A4kVfz0TFL8+LI3sFMJNI3i/jyhUxWV1zO1r1sYSCFZP1PNEfx7E8uUmfJ7S28tO1UfhCLcL/7fGr+JQpC3AK/O81AiCtsKsx+IPwGmfqHFiyNr/WuqYLeSmhC43YNNv9Fj73WDjlJbnFFkYekOOcAweL4pBeX8Km29r2zGG9jbDKXpZ6+Hyqcp2D4xsjT6nymaMi6rc4e9j8lhHW3TTJHP0LaEShsKeu2zr1JgMXXs9WCxBaz7suWQnsYbHW1buzvGuVDHPl2nP8a49iAZKXyuqpICpVD5CrOdTuldK8KBUwTEKetJsev7x8GtbpjybLo7s+PLnQBltV+mRKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o6DbUBcV7WqKE6JcpHNGIVffTtSrUcnraGw4Ii5beXQ=;
 b=Pmh4TrY1fcsRj1Q5jvx6i2tRMLZqd7DxAkbg4mU6tsyQ/GiJYNC8RqfsaLEiNnBsTZfLfn8DwCTNdf//8mg1wnvXnodlFd16ThF7r0J5iWRvG97bHB1EqDqaCFOn2wIqPTZXMjnNTgYBqzq8JuJuNK5IGvY9b2hsFC6oF6rXe0rdtUAYvRmjq/kvPfAhm9bZsZRyFmGVVnyiSJA1N0TCuPDM7INQWe6gpXGVNh3wPWdRlOUObu8wWTJpbv+nXxfgU61s9pqAhh8Z0wxAPHBNnNvWLtkTFAS2DKwIxGV2AAeMqiGGD97lnwRvPAdtUY5Aon8sDBXM4E7TdnelNMoW8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o6DbUBcV7WqKE6JcpHNGIVffTtSrUcnraGw4Ii5beXQ=;
 b=fW6KsmPBH2MscPNZjQxPcTgDGB5eNoOKTPPF6rtNCybJ45gMp/4O5FyfNdP+b2VqmS9JKK58M23R6Uywbphl19RAx5YFKBDtUhHRmxBp/IzfZh6g67kXajD0lY4Lg3Yp3l8speA45tiDn2eWpVkKUhoJC0J7TxXVYL9hKOex26uSellWPm6Yjm2MrY5usW2yhVOfXzhsLp9id6laCsdTy7RLS7Az566qx4Kn6Y+lJWIrNUsLZkQf682lNF/R9SkiD2rVdhodQZK4t2EqNHeFlJbrE4lKgiNJ3nwdX0p8F/vru+oVj9Gy5Jx/1z+9ol02gVd0zdWfstl6hkZcey0ImQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAWPR04MB10005.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 14:53:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 14:53:32 +0000
Date: Tue, 15 Dec 2026 08:53:22 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com, linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] watchdog: imx2_wdt: Use dev_err_probe() for the
 clock lookup
Message-ID: <ayFUYtw6xEltGioH@SMW015318>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
 <20261215125024.2253228-2-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215125024.2253228-2-stefan.ghetu@nxp.com>
X-ClientProxiedBy: PH7PR02CA0019.namprd02.prod.outlook.com
 (2603:10b6:510:33d::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAWPR04MB10005:EE_
X-MS-PublicTrafficType: Email
client-request-id: 426a9ec1-2c98-41ff-80bc-be2278341ac4
request-id: f7fe89eb-e4a7-4d85-c9ab-08df5abb304b
X-MS-Office365-Filtering-Correlation-Id: f7fe89eb-e4a7-4d85-c9ab-08df5abb304b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|7416014|1800799024|56012099006|11063799006|4143699003|261009223027099003|18002099003|22082099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	LU64zSr18hEwkt/f+gnQVULbwTRh+X7i7X/0vxJIfoLtyejVUqJ5s4352ebQxoLOGPkZL5jPYmkXLGVtwhcpzA1kJ47MQMYefGWATYRovMa01em13tsdS4ewzKixwp4swaMS6gibgInRwvPu8YQ5Zssh29e6hi2tKjKWNtjztrucR2e0UKaSqGbjlG9BIma+xI/Xh+0pir5CTa/ro/uRwHYxlEGWt6xY9UR0jVenoTMAcwr1nzl/z/Ev5YYPF5nko6wgltJ2mekO8YFw+84mZVEdL2mC8g1oYBK2TdaGLVamwtlTEYM8wCTqOZJFC14FZj8sjhIJa5BWfeSz/p31oDT+NhwRF+rfNudv99dQQvKiG6ZsVn+vq9m9NhXym1EHDDHP4MlmeXed+DBC0EdyWftAeL4zozB/HF+ZjkrqpUqyKiInbk9zmVo14zgBa1wWoZURf+VKcNkskNJ5XV/DPp7qxOhTT3LZkW1mKyazusH32GolFofY3qpmCIvRF5Cbev9s67kUv4t4JoQD4KuN4F49XEKzL/yGelY4FRqg37eGdaEJlV4zw4sCffC5y0L8XU3B1lH65UyeIvn3ZpEvDePX/p4OfSEOQl+vJTQ+Mne8V8adGmLthDNcQQ18BuU2FWySKWYprPyOm2qgUk7urZEHArUUUA/Uj9Yl3KH5v8o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YgJXZM02B6aYkoEGFiBel6TgQobm+qua9fL6VkmJXNKYhuS4v/cXDYsOhiBY?=
 =?us-ascii?Q?22qziV+HNdF4w8B9DCr4VxLFLEYM9F0WTloqxeAIryywSRXD/JrSDXtCb+zh?=
 =?us-ascii?Q?3KtpDxqgAnPosYhu3iY8G8vV3DPfOUpvyvSicGMv8aLWI7aUY7Sb/3pBtK0e?=
 =?us-ascii?Q?N6wnaycJiMNkOO3T3pXyKZ2hjCBXBG/YBpPb5U3EkraztVMfMTIwt2wprDpi?=
 =?us-ascii?Q?iUlbnbN4DfY127fzjTC2QjleB2oPG92rro1nHWvhPbkorTGl7bfYY092wePo?=
 =?us-ascii?Q?zjul/anX5bgaH2fQwFTx/5ELK8kU9XP/d6jSwQLWB4jIEznCL7UAh8eaZz9n?=
 =?us-ascii?Q?+3RhkVCIfBwMovp2hch6a6GIJr7RalbNlm15VF50pps0HE02eBlPCtCRwo9d?=
 =?us-ascii?Q?eeTt21/tZlhRCt8ivC+VtVsE6YuNk38ZgVqkuwGbdd1fvaFZxr3tZsUNu+M5?=
 =?us-ascii?Q?gFdMuvjx2WZJF1GkM3B4vfEo4OLCi8H9FrvLGVXJwyBqygkkV2/tVXsDi1sr?=
 =?us-ascii?Q?9qUtqhwLWxBQ8fdtenFWEgGid6VlNip9xwmiEc62WfiJzxkGtdzNccxKTDRY?=
 =?us-ascii?Q?BiIdKsuC36C6bMCSE/fMp/HoOpFEwY76UUmT553ZtOYHVmbgG027MXEqDW4D?=
 =?us-ascii?Q?Y6ro5qGD5//rC6lyvfbffpy456UocrVoyHaPK0ki48c/qkD2oA5aWzKjf67i?=
 =?us-ascii?Q?ZMo/oDBXU2a1oSOzxVGrWyi75yPIdQzo80GyKqGbcD28658Eid3Hsu0YeWs6?=
 =?us-ascii?Q?FIiVXZyxBa53qZscMT5W2PxsVLGxItyGlgjEb0D8FGXRbyPkx8F5k0ZCpRS5?=
 =?us-ascii?Q?k5J20rlRNQWzRUzJ6YX9583vOfyidOApbJSBvCzrRmNokRO4hsJNlr+MbVPP?=
 =?us-ascii?Q?71Lqaekf3F0syCoCz57BUUxQSZ34gaA05j2W6MCG3tXCPELGO3ZIP7M9QUYs?=
 =?us-ascii?Q?28zFlQuxOYLIdPGRkyWIb4khA9ewuyksumJRbEltXvtCwWQ2bGvB1Dep15Bi?=
 =?us-ascii?Q?P2Ot/KuN7uuA89+3yIsdir78YjikvYI/5AY9W+9J43c//gEuK9i5IhP/N0q1?=
 =?us-ascii?Q?2azxaU7HZuhK1IJ3XvlTe8Sej8tg3XabHGjtEYw5u08AuqnxbuzsA7rPEJdj?=
 =?us-ascii?Q?8PNMnrg4eoMJcLc+DBSjAfiWlfSAZsk4WDrfRv/Lext6yOzguG3GfQjNprc/?=
 =?us-ascii?Q?LTC7Bmg89JgXGnd+DYbQAqCLPmtDIpOJRXKsYt0vF7rE8qrk5gzFJBD2h2V/?=
 =?us-ascii?Q?s7jIPxYN+gzXUJ9ThPGxJFDI7g7UkVKXB3gS4ijJieGEn1w7FNasAj+MYTGv?=
 =?us-ascii?Q?9OtDNfsMeeYObRU09taNp/rF5vl2d/MmF+UR8u95emiFpvDVAQNZU6o4OyCX?=
 =?us-ascii?Q?gzd1AB20GrnQHudVhdFDSl0oE/pePCo5/6T3RbBoHA1Vv+UJpNlGkf1dpF9W?=
 =?us-ascii?Q?2auJBDuWlbIKWUt4b0Uj950CXvHI43wpVZxKB2MZFF8svnM/Qt4xbAG3EuTw?=
 =?us-ascii?Q?XpSpqIppWosUcQTtOqc6vfA4pAvEpyl4tMJ5S3BwZfgWAMgQP8U1U3jBWQqc?=
 =?us-ascii?Q?+k+kyUgGW22PBzWxCqGVtmSE19YB8gNDERbBGlBD4RUVuDxY8tD626pHzBJP?=
 =?us-ascii?Q?iKpYIUT4HZdIoPCFvEJ8gs3kGW4OH2iHG0G/1hg3AnWl6Qea3LzW0r1D2kr7?=
 =?us-ascii?Q?hZU90alBGYGpOxWj9UTL9WoaSaa6lnpBd1c7/PU5TxtYgSkzWbp0u/bWHXuX?=
 =?us-ascii?Q?6CNmFYU8DMLGS0gXbHuOkbyuEvE6cDGskTqDR/EkRfYZe8r3mBrG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7fe89eb-e4a7-4d85-c9ab-08df5abb304b
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:53:32.7669
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iYdJjLCM+HVr+Ide/uYXWuRdbkIvDHj7N9FiF15AU9fa6m9v4WpkybWLxSHbHwWM/FBSp+SQKhVImWI0di5MYjd1qCaDY3P6FJwNOst7z2cYb4aIWGZWfYbJCprCtQDd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB10005

On Tue, Dec 15, 2026 at 02:50:22PM +0200, Stefan Ghetu wrote:
> devm_clk_get() can return -EPROBE_DEFER when the clock provider is not
> yet available. Use dev_err_probe() so that this case is not logged as an
> error and the deferral reason is recorded instead.
>
> This is a preparation for allowing deferred probe of the driver.
>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Changes in v3:
> - None.
>
> Changes in v2:
> - New patch (Sashiko).
>
>  drivers/watchdog/imx2_wdt.c | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
> index 4b3a192ee3e82..5edb9ef8c7cd6 100644
> --- a/drivers/watchdog/imx2_wdt.c
> +++ b/drivers/watchdog/imx2_wdt.c
> @@ -289,10 +289,9 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
>  	}
>
>  	wdev->clk = devm_clk_get(dev, NULL);
> -	if (IS_ERR(wdev->clk)) {
> -		dev_err(dev, "can't get Watchdog clock\n");
> -		return PTR_ERR(wdev->clk);
> -	}
> +	if (IS_ERR(wdev->clk))
> +		return dev_err_probe(dev, PTR_ERR(wdev->clk),
> +				     "can't get Watchdog clock\n");
>
>  	wdog			= &wdev->wdog;
>  	wdog->info		= &imx2_wdt_info;
> --
> 2.53.0
>
>
