Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870855;
	b=dCrAnhFbQ6QDI/p2zUNdF3ki/lHbo7s/MtVV/www8sYo98bVuM2MgYrVwglZcWxq9tKI
	 bNUPSOKrGdU8hpVbUGTYpsBlnt8RDbgO7hn3kfvocKRPhJ1kv2oCb/l1wIpGVprd9NbBT
	 xKlI5WZfhbFCwOVFgXROTMS/oykVh0OQNb+29rZuD+nq5FDIFk33AZSaH8cwF9jqbVomb
	 9w0Z78F2Js41g9GHaVsHa0vP2gqrmhQ3UrLvYBXAU0/X5rAjpOJ3jyVF5/J7YiMqns2Od
	 2YUcS8YuARiyvsGWO3dI0Jnab/6Mk9y6lcpn3lJ26oCIBuPs9h1aI8OTYdAlLstEy5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870855;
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
	bh=ChZtJDbqbyWyt65RwdK2a3gjqiwbz9NdFSC+wtTxDMQ=;
	b=XsSTP8oDfUioP04UVO292Ij2XNVybuiCk0dhwK/yAKp9fTXJAJxZAP4cn6PlNoA0m2aR
	 Xdrnlc+Mn3zge1Urvx5tNCB/dtVPJPVM28NWz2vpAveUdiCMCle2pAHZpA7PEzYyPe0an
	 WSXVQyRrG55q62MVwkomqfpQM1Jr7cWaKDNr9LEeHut0wB2gziI8+UWcuEVGyEySbDtOE
	 ISaSnoPch7I3OAGRHy+Uf5lU72wn8qAII+BJB7jU89qT+uA0oBp6cA/CWhvfJYbpoh0/X
	 Gtsekw9KeGQNikwJnxUOQFr6M9IjB0YObt54CAJagPXE+gL+xGXVMRDjxItltzqRBAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SckyuMuR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.40
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010040.outbound.protection.outlook.com [52.101.84.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB6A606A31A
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 02:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SckyuMuR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JOxPSgWzy9Js3biCoJ41cJsHZcq4vuLYdWQ4JW+DnB6iCDzIVpO8LpZpW0dB0WTGn/gKfsXmLHVkXluXSLp8qhhDqEqG9h3moclPJrrPE+qxXhIFkVhzhba+Px6wOCP490xOp5OyJcPIXMvOtf7Dyx2lDnPqr3MDMUXs7H2vqZYB6JiS0NoWQ3f6FhxN9MzhPoBAv+kCVNJzpZS/DSd4IazA1+IQsVpMr8mW7kuxo8alAueAIG/cOY6vt1QwplWbZegr/Uu0UCs7kOTsUtgP2otlslchh7qsFht8g/qSEVivrXHDai31chNaysMFryec2uFHmS5VNHwU8EGnTZGoyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ChZtJDbqbyWyt65RwdK2a3gjqiwbz9NdFSC+wtTxDMQ=;
 b=hYgBMeevAnOsJ899SGH7v7qNlByuj2HLH0aNxDmN471pJMzlXsnX/OwUa2BNKNnPNlKYwk+ttfArDrITDLW7Wx6/SsQ1n6ojb9gI0Y5kVxPfLWjhxM/8KIMfQwrKJpvocx0YWcQyTdk9KZUdnbmBtC0HBFQqwJh6pIe4st7jHqoaPZsjBjYqU1xZv2BK6wB7KR3LoegBMhVxhOEJfh89f8J0ScN4HFJ0Xv1hKADLWSAUR48BG5qIF6HIFvXJWP6AQY2745dl2QfXMzhlTCf0cl7VKUjpzhiwh61ipK8F0+JOLBudQ4s1LT7/VPgoDbF9vwTrp0hXok6j74/RRaZKjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ChZtJDbqbyWyt65RwdK2a3gjqiwbz9NdFSC+wtTxDMQ=;
 b=SckyuMuR4Z82WnHQhQMPlCd18w24FVBxUYlPtLUpdfl4rEf383xytVApOw9NtWsX4GVHCgOiDWnfnayHMvcvqYRIoySprAAXqRBmgFayz3wTWih0CDG+hxu8vTrZrZQLOPEKo++wimuYGtUB/2PbI7AMoBbTE3hswSNu8Srz3+ASqt2VM1DZej+mINkz62mWaCRoePwfRPLWnO9xm4yV6tca6Z4KYIOm7AA8VTdkX1UpUnc3VrgI+imUwbGEkiQ0DBXyPDdNpkkq8sr0F9RVIbGoAWC5nlI0z6GBkL6pNyP0Q/CtxCdTrWIQACVRxpU3dMO4m+UNLTLxxps830P5fA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8605.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 02:47:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 02:47:31 +0000
Date: Wed, 9 Dec 2026 20:47:22 -0600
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
Subject: Re: [PATCH v3 3/5] dt-bindings: timer: fsl,imxgpt: allow to use 32K
 clock input
Message-ID: <axoSumYRKTgkXxss@SMW015318>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
 <20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
X-ClientProxiedBy: CPAP307CA0005.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8605:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8193a27e-a7dd-4e45-b065-ab2f3136fdf4
request-id: e272d8f0-0ca2-4216-cda8-08df5667efbe
X-MS-Office365-Filtering-Correlation-Id: e272d8f0-0ca2-4216-cda8-08df5667efbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|7416014|56012099006|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|261102123227099003|261026121527099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	/r3LysWB0SQvYz360MfipdgOnyP5h+rO9M71VymnUix2XjKLzKk+UUdgp+mL5LgztI9nCf62M+0kTs8W43XQhM95k0nnmrFvHFxKBILamxhsboROUhhyRnbGyxKem+eGoE3kH7qPdhsGFq53JoN5cuA984a04FMLP0biJZ/W4Rc65F9ry5wmEEInEEXpfeMDP2vh0OehTbTv3E/nlnms8O0bxuAMRLOwZjqPHgbQZhcBOhGHIH+oUvv+1qbLrANXdU/897YbxWgpLx+KYTter20d3PO704Pvj3Z9NCoQSLhGPKoWlFA8ePWGa9jpaHvAzVq7Dz8DwApM+8oho1JMrEYr3WUUsGGbH4MJ7QhkEkI6K0Gv/x8wXJde+q0oqLG81JZGbt29+wbGqGbKWBXFQeo7ewQJby3+3CTusidOXyld6XoL7Ps4uFpRpSng7WGovwQsffy4BR4i0bPAaBlvT45GPl+fYKR6szL8P0uuKF8dKdHUmlj5913FvlEVAwIjJVU+o8qSyX3YK9ifyNFtK1k1XXluc6yxBtpi4rjVJAGDsFEqINHlFy0FXCm6/ucpzxqogxfvtqmtD+QPgHTHB3cNczPJYeClWhQHNvZNelOiF/CnnxasoBMMCESRXezw+oRGIypYTXo4Wpupx/gGIUDib4DoBLNbyBaGeR9FDfE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?A42n6C1TA9Ls6Iji101zYMFOZHTPlYkaBvKIJwTtaRBxc7r20LcGKOl/x+c5?=
 =?us-ascii?Q?nrUxP6sFy9T4m3FSOSonuOl2FXQ0e5KdWJ6dtcWjL/50X42UNom3PU6+hpDR?=
 =?us-ascii?Q?ZiYVc+kML5lNTdCxKLVbVX2aOhQYvHnmjMZqypPyukpfWE++Nu2TonxsMcqy?=
 =?us-ascii?Q?RJDi1psy9/n9yBFijOlBxWmSLka+fDNhAoya/60VMlt1ScCD6YlbKsGfc0Ez?=
 =?us-ascii?Q?ci9mSb3FiM9bYulmfK0oD+iERC9Uncnh8Ytzr7PibXweGwiDs7Jlxt42jl5u?=
 =?us-ascii?Q?vB4bEiiuqDkZJn8OAOD/jkmng56G4eTXzgxq0klPMzLiWus2srD2FVGePwyk?=
 =?us-ascii?Q?3CVmy9bI4uFdSiZWdEsDoaGRWFHtx8kmZA2OLIn3bj9i9u1p/RTXRCqvpIFc?=
 =?us-ascii?Q?ZIG0kM8S8Cq28tGu4tDOkqxShxPusBBilWl9Op+Ust6zRzLouk8szroYmqUe?=
 =?us-ascii?Q?gEXxokti1fMOlp6iYUw6Zt5K0bWj+RlY6uAkrZslHRiQpPnRDeXuDb1udXKV?=
 =?us-ascii?Q?8XrSY2Hxox/mtOr8Mm26UekfkQXL+BwDiZTib8Mx4HLBofpvR3tz9KSZ4aO+?=
 =?us-ascii?Q?srRspcHojMd2cqg2A+Q9o/+JVi074dDG4cn9Fb+0oGJGZWJuu5EhvvCSA+dn?=
 =?us-ascii?Q?pS6LzDpjGBPKy9pDXLHu3R/y2SuPUnjGGBuI+1sYZftzek57IUsuO7HEMNr1?=
 =?us-ascii?Q?GGW6wqEXbwqm9Uf+TlMVGPF+61PVAKAkvbBtQT6+z3QU2bjncEj4xTPepOFJ?=
 =?us-ascii?Q?9ysiDnqs/qRw5GX+HVpkH9mKU+4lmPRRi9vMj9KLxnyxws/xcgO5JDL0r7qE?=
 =?us-ascii?Q?rhFerO0D+A0GiOxlknMa6z6ObEi7e8jzdTDMgKK5WfONlmgP04ks9mU7Ysx2?=
 =?us-ascii?Q?LQAa/S1vZj9u/UL0+CeRyj50k8+PTof0LA+SbiRRaN7mPgqGkols7+iRwUJe?=
 =?us-ascii?Q?7i29UitQmudYm7UYexk1zjKl11D9wBlWLlHqAdvjD/8pfkkTMKVvo3YClSlr?=
 =?us-ascii?Q?oKXBOsRdGz4I5FDdQTJhdgH5Ffvs3Xkxa2oGiwAhN3J/f4XjJ7bfgeWyyRV8?=
 =?us-ascii?Q?Sh+dF2oEv8Cro76n2ZYslgCEnA/bJf6Fj1bhvIrDfNNBBCyyb2pjNM0co/4H?=
 =?us-ascii?Q?asUYByOaMQw1dTxqbaHZmsmehHvGnp8ify0RbKWi4JG+xUB2VRQoEdz1uGQo?=
 =?us-ascii?Q?Z+0SjqwX+LVV69rsUzjGqMUNYoGCna8lJRuRpW/DlX9rElnVGTmZpIC2MThL?=
 =?us-ascii?Q?0dSXl7RhQDvswVBormfXpzX/DuWE/P1KO9sN+9JU/JDyoaYq7JAvPvq2HPIr?=
 =?us-ascii?Q?M7KKw+0ovg23B3xu/KPOaP/xTfeFOtClfxfJvJRr3xlcqykLNIc8USesW8tL?=
 =?us-ascii?Q?VBqRsqECX5l3UoVyMMI0EdGmFDX9N6NnlIBFgGdoKII6cUraviEPw7RxOhka?=
 =?us-ascii?Q?IQSyaM8r5HqwNOY9Q/nh2/iD6HKzmvk2WfNh2LlYujpvLhsukNRt0Q6+uyj3?=
 =?us-ascii?Q?X3fQRQx8/oi60Y/YRnjySZ4oKeztFMN31izECFgGHFH4kXs4rieN8sAiuovP?=
 =?us-ascii?Q?XR6b5gy6488uBPBS0oPhDlnZuoe6m+QuA7ulC2Prq+THzdJwHuhqtlQAPN/D?=
 =?us-ascii?Q?fjKfX0Xzwm4CRftd+FZRul5DM+4FI1QHF8eFP+Q3EyKWlThdyeknKyqvdFRe?=
 =?us-ascii?Q?dmfS+JuSOLyEQgBLm38ZN1hJVaNLKVcET3fMi9pNyVEwdEnIVNfOFCzNjYNj?=
 =?us-ascii?Q?66rNRCVtciAeSWoUjlZwUvoA+ByodZ2L3DvWfnLG7YHoq5okGTZk?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e272d8f0-0ca2-4216-cda8-08df5667efbe
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 02:47:31.6189
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pjX170IsSwoIFpu4T9gjg1JASOTjSBZiE9tmVH052TjwaDXblJfD7OpvhMLPuuS0x3XE0L7WdGCY2dNN0lV54qNq2VIsmG9XPgYs8Wn9KP7CKUd6W+eOI+smEJxhKYhs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8605

On Wed, Dec 09, 2026 at 09:53:49PM +0100, Andreas Kemnade wrote:
> The clock of the timer can be selected, to allow that to happen, add
> a clock with the name "32k" to give the possibility to alternatively
> wire up a 32K clock.
>
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> index 6d41fb1203793..df4e28c27f531 100644
> --- a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> +++ b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> @@ -53,14 +53,16 @@ properties:
>      minItems: 2
>      items:
>        - description: SoC GPT ipg clock
> -      - description: SoC GPT per clock
> +      - description: SoC GPT per or 32k clock
>        - description: SoC GPT osc per clock
>
>    clock-names:
>      minItems: 2
>      items:
>        - const: ipg
> -      - const: per
> +      - enum:
> +          - per
> +          - 32k
>        - const: osc_per
>
>  required:
>
> --
> 2.47.3
>
>
