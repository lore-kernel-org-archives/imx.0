Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796250512;
	b=jL68L3wCT4SmXUuDW/oDIP9Do4DydQKcZ62288gV+9zzWzSMn+5zy6BsdhbFQGtvmUE4
	 pp9QoekywOgY/rktNh+OMxp2rTtajs+xnpFc4n31+eidLL7Z7ITL4TSa4A35F/dQ5uKdt
	 3y68i6hQZnQCS3TzRU0Fn+grUQKxJetDx8Rh5JrOV0vCwR9Cf5iJf/DPpyaHe9QRRAPYh
	 zTwkUG4DQPxsSYNhrtbCcnlBk8X+VqNMeXkP1H5G3EFdz5dSs0UVM0ROttBnloN8zzubC
	 NoRlQ46tZCtL31LXLG3fHf8TrAR8ZPmOMXI6Oy8/XcbbSPP+ogpxgkie2sXNi3uhbCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250512;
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
	bh=2QNFiXdooplfj/MiWxLc1NkqCqKQ8WQH+kCNIQI+UNU=;
	b=WEstRqiXs/FxcT7/EMmsMP4F8N38HPQ1/aIvZClFve1wJbi5zNED57x//f2qreaC/QV0
	 nqXiyji9sbzl7hopSXjF8uMNDJAlr3+Ajv4KIpjITyOFWRdeUkXsapvq7MAnDoENGScb5
	 qyHNS8CctbBUBVFIcbf0vVoMDytEo2GCYqDqDJ0Queh83TeUp5D34nTYzitIlyOI1Fo7K
	 UbkDinMuQxj4ZWAR7mYl9qGy/jpA/4lOgvb/nz6mj8G1K1JMM+GMLf/hhVz3dj7zlSvyj
	 vhf6aEmDCMV+JbX2OzNW7wZ83K2hvzl49dfrLPfKZ/d1huSKR0u39tpRYoGph/xCf+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=D5wmVgiE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.18
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010018.outbound.protection.outlook.com [52.101.84.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC04606A32C
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 22:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC04606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=D5wmVgiE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lu3YqeC8hjMOkXefNVXKDKij5DSUJjpNjjE1vlyMlh+O7ANaklb05EZyfhbY5R0HkVDQ+HiLKvV4s+IRdLMvkYwlGGZBbLKZeH+4dzLJYaHZy9BejBFXPHuiU/xipNw/CfVPui3AjrrD4MK/86LtaJSUJjZHAXG/y9ScGn4pBcgHytPG6UW2B6EREh94p6mfx53m/T48OiNHpPAep+R3md8umNDhtogDq0x6b3EqDcCFsidJIQ961UQbVCldFFiR8Hf7/A4HeKpkbnJtyjcHC1S57K8c9OFI/Zhrr2uXFLo+gWaRpr+yt3q0YUwGcg6jHoZevL2tU+URfKkXyDl+HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2QNFiXdooplfj/MiWxLc1NkqCqKQ8WQH+kCNIQI+UNU=;
 b=OpTefOcOH+YNR2TTQL25KoEGlCHFLB1fWmRkh0/aWCubYVL4f08cDyd0G0coAS2Dtr4QYpliSAWlpRXEfOcxXMECWmAsX9cW9bz+AIOLVYDY0qbkqdiSpGByXyaPK8IhBq+uKq6jfrO+M30JY7/Lioca0ub+QSoVRQwcB4PY8nUnRA5tmt9X4Nn3fmIhkJO6bTsWa+yE0Z4HJa6etGKcp4lqNa2mpVn3mtx/OfXrvfMH/QWbggIR3YMKxxk/oD6xBLTiqs5L+gCrQdSWXopC+vsy8sANAaE4l++mPLqq04q2u7r+hGCsFK1YyOJGjU6Qz48KqMBnVFC4j+5wUzf3xQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2QNFiXdooplfj/MiWxLc1NkqCqKQ8WQH+kCNIQI+UNU=;
 b=D5wmVgiEwvj/Pv4Hgzvoz4psitNZi8LZ6kKe3xKR5f9Wxvuq5u7WlhSy74Kl9kemuHWu04iAAHnORN9YD1IzQ0xFlpnIX9TDlTBe5MEU3YjUwO+ukU7s8rH+E/uwVGxOKd0BoTajeEaLfT4n2783SKKYxqzt1iJRQrqzIZB1NySkqNMGeQS0SAn+hQepAo6zawQxxPiLw4LxvLBfBiwJ/V771+Eu1WIK4zHyREhb5Ves096hS00TjGYKbD/9kR4c+qjHD3zP9ieFH5ibfe16XE0QWhbPlB1O4l8wpBpvXN25uwXDidvb/k/4x3Z+XSFt/9JT/KfXHmzRkdnM+oajfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBAPR04MB7384.eurprd04.prod.outlook.com (2603:10a6:10:1b1::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 22:28:27 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:28:27 +0000
Date: Wed, 2 Dec 2026 17:28:21 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Waldemar Rymarkiewicz <external.Waldemar.Rymarkiewicz@bshg.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	Waldemar Rymarkiewicz <waldemar.rymarkiewicz@gmail.com>,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Michael Trimarchi <michael@amarulasolutions.com>
Subject: Re: [PATCH 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: keep SDIO Wi-Fi
 powered during suspend
Message-ID: <axCbhSlXJ04DENvP@lizhi-Precision-Tower-5810>
References: <20261125094825.3873696-1-external.Waldemar.Rymarkiewicz@bshg.com>
 <20261125094825.3873696-3-external.Waldemar.Rymarkiewicz@bshg.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125094825.3873696-3-external.Waldemar.Rymarkiewicz@bshg.com>
X-ClientProxiedBy: CPCP307CA0010.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::9)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBAPR04MB7384:EE_
X-MS-Office365-Filtering-Correlation-Id: 92e032e6-72dd-4fa7-4f79-08df50c395c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|261102123227099003|56012099006|261028144727099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	cKWvPV/92krwE5ALmrsHWUTLXwLVeNDb1qBuAjxjtNfKk8V2JBev4mvFu5KvRWFB6S+irFo13L1tcTj6jw8gCcHtduTdFSRdGRrv5LfwB63HBTNOAk5SLWosqr9dhJ6V60vy7V2Io3JW9hwp1HWW+nmqYT5VFptP3KARY5G33OSZG6J5DdS2koND29+zJESiSARpKIYYiGzWPvpMIEcYEn2tiIy9hJcxTuLtJxRwwtcwFdnhQ/vZu9DzuEFHD9qPYBNdsrB2sjC0kCX59xnt9NSnyx3pEnjtZAWr4fn7280G+5cphX7+sBif/LGDEfJ1L9bNc7BIbOyRCG66Zutw7HbNm4PNbISyBWj1ZPBsM5K6hX8y11x06dnCXePh6kBctfs0MKDMKjzuEkuobJyYfn4ODCKyol81DiUK+HwxH+hrwGRdrO0NQRV2CB8T3tItvcgTgKIcixAkvj61Ji2Vd2ERk6isxP7LQ2poizAgT2+g1GbsKt9v6jVxCxtv2BMfCZPT7ddWHpLKwg10ZEilL3KRKw6zBT9Ep8voGQQbGlmctaZIRHfV9RhkfwE20hkGCfJxrUkq/vOfPeboRXT4YCwfhFrkeHQB2/rkFtoONI0JEhcxVLh8xNsHtXbgEgppdI5Co0CXLSS6Qr7gWfLeC402AotDA5pzhPr94MWVf6o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(261102123227099003)(56012099006)(261028144727099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?T3aTeNx8POJHRRKZaCglBjivAgdFSKtS53Aeld7uKLUEC5l/NezEbqNMNYNT?=
 =?us-ascii?Q?8iEFVng+LcG07K1ySa7PBCPvbiE9GvPiec1ddnoTsemvyws+bXmAgHayQwqh?=
 =?us-ascii?Q?DACKrycHtdMd6yg+fXvVjMKRCjt+tSKWl/RDx4n5/7yhFzXyrsa7p0cbR8pA?=
 =?us-ascii?Q?XyNG3H7g9DlS9dHJ0z8xb+wlj8jaqN53nm13TIKhD/cv0T1p28vS1LI872Ci?=
 =?us-ascii?Q?f5wQOlWGhkfv6QVP4ZsvFLCUxmVltQBXvPnx6aQpKXvwfGfODgk2q5B3mctk?=
 =?us-ascii?Q?2BYXY93W60fjhbDrHtK1QpZqdUtfpwAIhE4CskWUSLDuSUtxtATDPTfPU+ny?=
 =?us-ascii?Q?CdFfpYE5tcerW/PP2CpIwDjx5BjdaJf/GlwjZ3qNU1UPk9aP0zvuS6Czg7Gk?=
 =?us-ascii?Q?9aJoCucAwsDMPp4KiIJH5Ob3MgwuVyuKo8JmwaVckyp9GUgzcRDJfwfHhUgo?=
 =?us-ascii?Q?+iRPTba7gcPXGVAY9r2dWhEPjtLSBB0c82ogmjfj3XrldlZmCWJq0vEbVgVJ?=
 =?us-ascii?Q?dnK+XRCpKqBkBYBqa4dYM3fqCJD7Pxokg2k46jauDHnXVKeWjVGp2MMTs9RL?=
 =?us-ascii?Q?J82IsNHEDgxyhjcmEF+1QI51qA8ZDE49633GxpM2Nhp6etoBxdEF819zPV7g?=
 =?us-ascii?Q?YMcs7DE9hHDJLTzSEnG/6ZzwbnJt01yfxQYgvJ35YXR8OsuApwEXyIml36Hi?=
 =?us-ascii?Q?kRw/Ho1TR5arWTeu/p9zj3oAUnF2k/YgOY1cznJ9QfgM6sFtZOZHvooYeogk?=
 =?us-ascii?Q?HIJdFg4KIhOekFpAzu9xK4lVH8L47ZnbIX3j5nPtqX/TS69u/x+yui7QQ46L?=
 =?us-ascii?Q?kHL2mB2ib/uBNT70tbgbh7BSijWDlyuPnEpReKvIyIYEpNUHoACvDf/z+uA9?=
 =?us-ascii?Q?Fx+xrS9lomUCfdPkPAYm6AP+4PCqyYcA0XEgkxhka/2LJ88fAlq5Y7ftjSEm?=
 =?us-ascii?Q?ifToxvBbCb49dHJC7BqRaW1gAlgxG9ICqZemCDGWDdAULfgBr0MZ6CLtQV9h?=
 =?us-ascii?Q?cT49YYKZH3vhAjSO6qmeRnVJghMMR5kRDRPTFmgZZOfKdkVR6WD0jSxvL67S?=
 =?us-ascii?Q?jmzspfCOohUatvBGq2l7nzFa3v1AqvlpkDoVK6q2OybiLn0tAdjv/O4zS17A?=
 =?us-ascii?Q?R7OWIEAh9m5eUVPLY6M/oQ7Q/z2So0RQhhuPcp+Optl+RBKwjV+P+YMFkS9r?=
 =?us-ascii?Q?a7P2BD2/81t6wEMlho8cCq1/WaNWZWv6pRPMYziILrLUSVv5eS+qq1hGSXeV?=
 =?us-ascii?Q?ZD2WxCA2s0STkIqblW2USEjJVZXp8CXQlVfGo1O201tk3FIB5Dt7H4tBJlgC?=
 =?us-ascii?Q?L2ZlXVxMUmgs5/rn/ESmNTnTXBGnH8kP+HmzUCiMfHEGA8SwUzGDdrF7bXCC?=
 =?us-ascii?Q?qaL8OwjI1vvF8Hov1AAw8rnBqBiHTT76l6pF/xv5P99M6eoBikD1rU5UwK1C?=
 =?us-ascii?Q?AnYUzDyNxWDVfX7DxmeTshW6QmuBXGrFWKf2PELDu+zxaFx3usFC45K04rgw?=
 =?us-ascii?Q?D4TFEHPYYOKbV6TCRNxPlwDG7An+ZLR1XEt1JyhXCewOY9GcZTkDzLxhbI2V?=
 =?us-ascii?Q?1ywJe+oG43IQTN0xrXwSwPjRe94s5pE7l7GqVj/b1JYdgQ0hziLpIwb/m6YN?=
 =?us-ascii?Q?4bsGcQ6o753807mkmbadB59nb8QWf5fQ0DkRUevwa5m4Fn8zWN71O4jcIuFi?=
 =?us-ascii?Q?7bZM07CABMA4ld9q2PWSui0LLsEtPLH79L+wM0hcVgydnVRbeDHaDo2QtSXO?=
 =?us-ascii?Q?7ZppLdiFGSLlbZoSb/yyjrNxSNMokK9FttnqZysOeP640R5nAp94?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92e032e6-72dd-4fa7-4f79-08df50c395c1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:28:27.2068
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PzFKw8kfTeAsc0mvmQkmIRfv52eADhljNODc2xGqoz4upNXN1LjIsdEOxtqm7bs5rgt9qeWE85/Kpg2jwC5LSQUfbPn+Z4bzh5Y/zI1vO4mWQpAFpPde6X7wwlIXJxTy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7384

On Wed, Nov 25, 2026 at 10:48:25AM +0100, Waldemar Rymarkiewicz wrote:
> From: Michael Trimarchi <michael@amarulasolutions.com>
>
> Add the keep-power-in-suspend property to the usdhc2 node so the onboard
> SDIO Wi-Fi module retains power across system suspend instead of
> being powered down and re-initialized on resume.

Does it conflict with previous patch to add cap-power-off-card, which
allow power during runtime suspend. You set keep-power-in-suspend to keep
power.

Frank

>
> Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> Signed-off-by: Waldemar Rymarkiewicz <waldemar.rymarkiewicz@gmail.com>
> ---
>  arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
> index 67c4f3e364eb..dee126fbf4e2 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
> @@ -264,6 +264,7 @@ &usdhc2 {
>  	bus-width = <4>;
>  	non-removable;
>  	cap-power-off-card;
> +	keep-power-in-suspend;
>  	status = "okay";
>
>  	brcmf: wifi@1 {
> --
> 2.43.0
>
