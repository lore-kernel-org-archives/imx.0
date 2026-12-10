Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796871627;
	b=ZpE6nMur83AveWKKX8C3dWhM8pEfC1vkOlU3rrFaGoBWHi7p8mer+H0qx4X19fnr8PCX
	 a0GSsUcMF3Y+ZBNL+4XND4EvJ+YP5fvgrNAkCNi/yFoA7y+7Urw/1j5o3wwMAtPe2anbG
	 XFE93gHmynkansppeMzhoxhtrj9/KR2e40U1pBSAYe93MVadorp4RiwLhH5mqqRyi3lPA
	 3gah6Gjme0vvtBuFDM0hVeinV2fvtA+rE4H7lXVv3rX4Xl9ArYFMpbbSKt73md98BCMwr
	 FhPSHcTHM8F27y1CaC1cBUFYw9cxZulH0iCYQ9dDlPVg6UvJKBWi7KvEUgQ+ukeX5Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871627;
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
	bh=T15cy9AIZYsN+VDRTP5cYoVFGrMPi5ck7HOh2NYNNro=;
	b=XLfKq3aNQQsvHgXTRsgGSUoicdu3ECP9usHFQnAuQ3V7SsuH8gpe2cHNWsV30+pXQU0Q
	 e268o5f7YKQoz8jrevwG50E5kJR7j9LVnuCpbszjLfsxNrQY+rwE0t9IFckcEbqfSkG2G
	 +vNfd/ppwx84+tQDXWtB+ngtyEJ2wg6dIrNFrKpS5Q54PqEfZ4cHlqTBBeEVw1aMl6Qcn
	 FchDAoGBjo3BNPkw0dg31AAn2SFRCFK6PoLopzZsyowIp5bITVrAdTgHmn7bobBG75Fwd
	 zA32jvTS2VIVDuchKOGxtk1rmlrdPGzmr6PumiX+ziJ5z3vPFGfSmYIntWYfQtvQmfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eAUyKA1l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.68
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013068.outbound.protection.outlook.com [52.101.72.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72A2606A32D
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 03:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E72A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eAUyKA1l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ma+Lky+Z7w9opn0sR+tWvJ2NApXyNHs+SW7LPfrN/9DCac54phbFYHN+9dBEumeM1I9dge06ntOy/5ZLpwCRa+Yh5C33Oq2jGK9kPqTeYUbdl+jm1rVaTXPVLLRYXyDgq4pJIybOeRMGZGGNo8VfcVIdJjB84QizKnZqVZf0e+Dd/kFy44kSnCnh/KxEGAl20QsmoxFegcZ6BA5mub7liFFXvir4Lx38y1Rmke3bSha2zgLAQRMfszOIitLnG7SSNIoUW8cxzeb9Ix5TPM94bvlRMbeMiKdf+aOCPTi85n9DLquykBugU0PkZUK7V6dUdIIY2U3mA+8lLxVFkM0K2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T15cy9AIZYsN+VDRTP5cYoVFGrMPi5ck7HOh2NYNNro=;
 b=uXELFgSCOT9tGgVxEhmKMTh9o6v/Wwg5UY83U4UcWH/zr+wM8e26J9cTvqcYIvrT78lD4nHTZegsdjujsZhdrVTazCUGICg2l9sQ66i0EjVWWyFIZFUUXcN7cNkySN6MEDdfog9iEcJT9yA9U1HlLb1YrvU5HJlrxEUGKwj39E/wa79YTMDI79DzP7BY/yUjtPIM2EwIdmTytwvBm2geYfopWuAXLvVjzmwkxVrSyZ7zEHepTJ1gMCOMt1B2N3mw7P3Lvukj3wndYCUHSKLtJC+P9dZ3M6DtmfoBb8qJjYNUApK4ex7bJZRnuEp6GoTaL65r+EcL/VnJ3iae8xMgUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T15cy9AIZYsN+VDRTP5cYoVFGrMPi5ck7HOh2NYNNro=;
 b=eAUyKA1l56G9wCKJS7YIydw1IdOqPVB4rg70XMRyeNHoaPVMsy/TD4/pFmqgIPs1CRSqtueWdSR2zuLOsQFzSGZScEcizuOuisCEOw9/snLM2YEKuOnP1NcZXPgUM1s9419hPncbUQpz2uvKa2l2MUy/nS8U3pmiu6S1P2cabBh3Yz9ICkmoCMEvat0QuMOhHnFS22iC/OAlGZIJKjGluX97TBEaz4Woc29Uvz7WShH8XWp2KwRvebL9/vGC0DerSuJDaoJ5xOejicw8XbKuFNUs9u6WWf0OpsXcfi4jmCHW6mTKll+67BV1pXRwzMbSeVTdQVTLOW1Nqlm+hGp3Ew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7892.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 03:00:23 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 03:00:23 +0000
Date: Wed, 9 Dec 2026 21:00:13 -0600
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
Subject: Re: [PATCH v3 2/5] ARM: imx: enable STOP-ON mode in idle if wakeup
 requirements permit
Message-ID: <axoVvYc08aS-R_ak@SMW015318>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
 <20261209-imx6-idlestop-v3-2-802ae284208c@kemnade.info>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-imx6-idlestop-v3-2-802ae284208c@kemnade.info>
X-ClientProxiedBy: CPH2EPF0000012B.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::605) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7892:EE_
X-MS-PublicTrafficType: Email
client-request-id: e46c9167-7dcd-4848-9546-a60647221456
request-id: d181ec34-ef83-45a9-1379-08df5669bbf2
X-MS-Office365-Filtering-Correlation-Id: d181ec34-ef83-45a9-1379-08df5669bbf2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|376014|7416014|1800799024|56012099006|11063799006|4143699003|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	bH8U2ootavSyoHwR0LaOJ5XljyduocCVbxXtOODg1zAQ16kbiDMPu1wApJbG/hFW+0Lzew4daLNTCqHB+7CvARVsc2FcLygzab7Dy8/ND3ewZ314RgQTwPCAl4Amn7HsRRq41euxmnmyWZxL7va8nJ7cKCWiBGmtcWfmg8P5leDKjMO6yZDimK1tpzatCOn2bBOXG7wAA8z7b/1H+w/keqhsVxzaAHTkVTaOEKrqQxnaTHghYVoDJRB2N0l5b0e/QyEQo+5ZsKINIOQYTzSby0SxQEei0JfLmkbKT6ja3JiFhYimR8vIbFLYe96PTL56iqF2Kg5tBvhnlI75iYrlzqJkh8ynPYI+Tpx2vQvEvq2GDYRdvJW6Giel1jZLGUe6fYU438d+CEZ3KCAYTsOGa5Zg7CHYTjGPUEjiFF7o/L9TaJxuobL1cvKSfu7qsRE6n2ikSKkIKEO0N2ffMIu9jDxlYy5zqEScBrQmhLyFam5xXXNK9PmLc4ejFCOrunNyjsPpJGcaNApEUN6jXQNYIcvdYn9rZciwCSbnHpbl6FkyepFLxAT8qi4DQIhTFm5liTHrRXJY1m/aUvEZvb8SqhKYn+HnNcOO4Ir7VUsf4OGOgNLUlkhTwozVg1AYBRS2qwUtg4Y/M+8RC22kDuVQtl4FpnWUqscPsi1om6+2usA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MwS7UR2x5RXweRLoxiyu6m5CmRqb6sPgUTM7cUZBML54VVzjhmqqIahIexoY?=
 =?us-ascii?Q?17vty+p5+t+/gTDHodV3sqcDccZB1Rce2sTKYHj8frUaISZqSKd/WuDJc7zh?=
 =?us-ascii?Q?fvDm2oJxhMmGP9y+YogES5lM5N5A7JsIW8QSXYWlsKDibKogysh12Ol8+EL2?=
 =?us-ascii?Q?+BofG9vIE5U8ftK1loo/6tHME2fSOADElGaufI/rL0a+QkY5W1YkXQ4KceVA?=
 =?us-ascii?Q?oidTdO/uI+qKmrzkVckWKWcUS3DrfW+Ou4aL5mdWzRAQbqo8udgpDtXz7ymo?=
 =?us-ascii?Q?7xzXJqLyNv0vOmS9bVmwKDREXcbDS928q4iRVPKgwCjBKMdu2cTwC8Oa6HKq?=
 =?us-ascii?Q?CKFs669MM9BciIFCppt3ONlq6DcqEsVsZUCPtVAhbwXwkmUglx66T18BRKeP?=
 =?us-ascii?Q?psyzqfhTrbkit2Nv+LM1bqdUdUDyFC4LpPcbsgJy+O0uXMCwlQhTQ2K7g2/J?=
 =?us-ascii?Q?ylfiuSRqGPg/TeVaZHsugHlgaQvuZuJl1xLAPQyuodgEb6W/se4FUft/D9JL?=
 =?us-ascii?Q?OWIGa4UFgC3MhKqT/Dlq8PuhjaEhXH1ZD0Q74cepOkQM8xZ5rNBRWu9PZ/9h?=
 =?us-ascii?Q?/HYI1zisEZv20xTpqeIQzaq1ClCTYnBhr+0euims9B7Aehb/vYqQ88xGYWmD?=
 =?us-ascii?Q?5v/HBUR357ui/Fx4howUDXAz077Yazd922UD8WGEdwB1z5sYEuZGAcEVPsLy?=
 =?us-ascii?Q?pAx9aQ+GDpU99OUVGjlqRNG+ibIH/9mHEcibTtRZ3p0b778NC628b650DDU4?=
 =?us-ascii?Q?BQb31riKUkVVZk4gFx3j6NVC7/Kq6X6ckHKfPvaVM28EyK9RluV5jX1/0tfm?=
 =?us-ascii?Q?JhqHtmipgyeyIwbEU66waZglp81pxRw9TSAU9fZQVxgSOj03ZBdaF9KzlR4q?=
 =?us-ascii?Q?/T46KaQg9co54DxPtA0qcEdmJD0nXOtHt5f3wV6d0KYA3NX6pt1lrS7TFEU+?=
 =?us-ascii?Q?ZpPvmea81rjrkcpJBeAr4NDKcOtvVnN4jZx4bAELumS6W9UQHJLg3MerHFRO?=
 =?us-ascii?Q?BuKDJ9UCgrsk+DzaDsNskXUqN23sx4udsgGkUMpNqgTF92PP5OG1yfsAhi9u?=
 =?us-ascii?Q?probsai7S0fg9E6pG2m+mTydvDR+MHOhSmmE8KszAU1X8An6etnzO+FG9hki?=
 =?us-ascii?Q?X3JYnx0wteMxegODB+1BemVGUP0dmBpa3beOFrPtRiRw/fPAEoqYxbbvai3q?=
 =?us-ascii?Q?bJAd2o4sQxBxz53nVHxPyIVyNyvaV35ZFQBVx5vUxKfTmKt9r3nZNM4LOVzR?=
 =?us-ascii?Q?npAU0xwYpMjMGo07jrN6YUZOBDDp6V/PeZe2vpea1c8SyYDfL0YXBtGTA75B?=
 =?us-ascii?Q?ZvTMWXubTbM17dswcdYrFRJVHpkHXZhwe1A7gFSC1x1Y9aW1WMSvc73EI3pv?=
 =?us-ascii?Q?y1imyB8kSm6+BXi1TmkH9f0aaifdJeoFHjvjfqwcWBo2ZiPkULSHq+GfQ1cs?=
 =?us-ascii?Q?KrW8dTjf9O1aFOjh8TeZ4qqsODRuVBBXZXuC2lT1M6sq7lFd269MBpCPd5FJ?=
 =?us-ascii?Q?d18EeDAa7CRlzaMd1owJoGHqfRJYU2aURrsiLUIFME5TFj/121Oa61o240ol?=
 =?us-ascii?Q?YXsP6A2mKi3pgCuZwtIkhWxSVUoFBJBljyXI/IUOkabQglp99I5stS5je4Af?=
 =?us-ascii?Q?SKIAOSkKq8PTLmT8NCKhXg+bUAgeZ+xk4wI8R4ygp+/tXuwNV6T+2w/NBwUI?=
 =?us-ascii?Q?QUWmCAwLdQ3PwAyfAyZGQ/Zffl7cCyUjO8fRlsgwJ0rUl96673Zz2tE5AFkh?=
 =?us-ascii?Q?8GzQ8YpLYdKm2Uayf6HQHmBeUB0hew5TLefad0o4Ufr1RipCj7Cn?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d181ec34-ef83-45a9-1379-08df5669bbf2
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 03:00:23.7240
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3IKPwQ7XpJ9J9pSyEnymsmpGAMm7vciLtyiU9nbclYr1PSEarPFYUI+jOUf3Sp4wLxmtEy7LUPi5mzgv4W8YHxQZoTZtvnK0zsPlWaCXyEw43EDX7EAfewJlCoSD9U0C
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7892

On Wed, Dec 09, 2026 at 09:53:48PM +0100, Andreas Kemnade wrote:
> Since there are situations when only wakeup from some GPIO IRQs is
> required (besides the timekeeping infrastructure which can be fed by
> an always on 32K clock), add another idle state to allow power-hungry
> PLLs to be turned off in that condition.

Add empty line between paragraph

> Since some clocks are not turned off by RPM and
> implementing it seems not feasible, keep a list of clocks to be ignored.
> This includes clocks marked as CLK_IS_CRITICAL (romclk, aips_tzX clocks).
>
> Collecting references to every clock feels a bit too much, so just list
> the bits with comments.
>
> To avoid spurios thermal misreadings, disable the new state when thermal
> might be on, until these misreadings are sorted out.

Add description about don't cause regression and option-in for this
advance feature.

>
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> ---
>  arch/arm/mach-imx/common.h         |  1 +
>  arch/arm/mach-imx/cpuidle-imx6sx.c | 48 ++++++++++++++++++++++++++++++++++++--
>  arch/arm/mach-imx/pm-imx6.c        | 31 ++++++++++++++++++++++++
>  3 files changed, 78 insertions(+), 2 deletions(-)
>
> diff --git a/arch/arm/mach-imx/common.h b/arch/arm/mach-imx/common.h
> index d7ecaa822adbd..7804cf5d83922 100644
> --- a/arch/arm/mach-imx/common.h
> +++ b/arch/arm/mach-imx/common.h
> @@ -35,6 +35,7 @@ void imx_gpc_set_arm_power_down_timing(u32 sw2iso, u32 sw);
>  void imx25_pm_init(void);
>  void imx27_pm_init(void);
>  void imx5_pmu_init(void);
> +bool imx6sll_check_pll_are_used(void);

can move this function implement ahead to avoid forware declear

Frank

>
>  enum mxc_cpu_pwr_mode {
>  	WAIT_CLOCKED,		/* wfi only */
> diff --git a/arch/arm/mach-imx/cpuidle-imx6sx.c b/arch/arm/mach-imx/cpuidle-imx6sx.c
> index 83c5cbd3748e1..ce09452c2ca56 100644
> --- a/arch/arm/mach-imx/cpuidle-imx6sx.c
> +++ b/arch/arm/mach-imx/cpuidle-imx6sx.c
> @@ -33,13 +33,38 @@ static int imx6sx_idle_finish(unsigned long val)
>  static __cpuidle int imx6sx_enter_wait(struct cpuidle_device *dev,
>  				       struct cpuidle_driver *drv, int index)
>  {
> -	imx6_set_lpm(WAIT_UNCLOCKED);
> +	int ret;
> +
> +	if (index == 3) {
> +		if (imx6sll_check_pll_are_used()) {
> +			for (index--; index >= 0; index--)
> +				if (!dev->states_usage[index].disable) {
> +					if (!(drv->states[index].flags & CPUIDLE_FLAG_RCU_IDLE))
> +						ct_cpuidle_enter();
> +
> +					ret = drv->states[index].enter(dev, drv, index);
> +
> +					if (!(drv->states[index].flags & CPUIDLE_FLAG_RCU_IDLE))
> +						ct_cpuidle_exit();
> +
> +					return ret;
> +			}
> +
> +			return -EBUSY;
> +		}
> +
> +		imx6_set_lpm(STOP_POWER_ON);
> +	} else {
> +		imx6_set_lpm(WAIT_UNCLOCKED);
> +	}
>
>  	switch (index) {
>  	case 1:
>  		cpu_do_idle();
>  		break;
>  	case 2:
> +		fallthrough;
> +	case 3:
>  		imx6_enable_rbc(true);
>  		imx_gpc_set_arm_power_in_lpm(true);
>  		imx_set_cpu_jump(0, v7_cpu_resume);
> @@ -95,8 +120,20 @@ static struct cpuidle_driver imx6sx_cpuidle_driver = {
>  			.name = "LOW-POWER-IDLE",
>  			.desc = "ARM power off",
>  		},
> +		/* STOP ON */
> +		{
> +			/* times not measured, just hopefully safe values */
> +			.exit_latency = 500,
> +			.target_residency = 800,
> +			.flags = CPUIDLE_FLAG_TIMER_STOP |
> +				 CPUIDLE_FLAG_RCU_IDLE |
> +				 CPUIDLE_FLAG_OFF,
> +			.enter = imx6sx_enter_wait,
> +			.name = "STOP ON",
> +			.desc = "ARM power off + PLL off",
> +		},
>  	},
> -	.state_count = 3,
> +	.state_count = 4,
>  	.safe_state_index = 0,
>  };
>
> @@ -114,5 +151,12 @@ int __init imx6sx_cpuidle_init(void)
>  	imx_gpc_set_arm_power_up_timing(cpu_is_imx6sx() ? 0xf : 0x2, 1);
>  	imx_gpc_set_arm_power_down_timing(1, 1);
>
> +	/*
> +	 * play safe for now and try to avoid spurios false thermal readouts
> +	 * and unexpected actions on that
> +	 */
> +	if (!cpu_is_imx6sll() || IS_ENABLED(CONFIG_IMX_THERMAL))
> +		imx6sx_cpuidle_driver.state_count--;
> +
>  	return cpuidle_register(&imx6sx_cpuidle_driver, NULL);
>  }
> diff --git a/arch/arm/mach-imx/pm-imx6.c b/arch/arm/mach-imx/pm-imx6.c
> index 3c73e2cdb8ceb..d00c4c21eb229 100644
> --- a/arch/arm/mach-imx/pm-imx6.c
> +++ b/arch/arm/mach-imx/pm-imx6.c
> @@ -64,6 +64,14 @@
>  #define MX6Q_SUSPEND_OCRAM_SIZE		0x1000
>  #define MX6_MAX_MMDC_IO_NUM		33
>
> +#define CCGR0 0x68
> +#define CCGR1 0x6c
> +#define CCGR2 0x70
> +#define CCGR3 0x74
> +#define CCGR4 0x78
> +#define CCGR5 0x7c
> +#define CCGR6 0x80
> +
>  static void __iomem *ccm_base __ro_after_init;
>  static void __iomem *suspend_ocram_base __ro_after_init;
>  static void (*imx6_suspend_in_ocram_fn)(void __iomem *ocram_vbase) __ro_after_init;
> @@ -287,6 +295,29 @@ void imx6_enable_rbc(bool enable)
>  	imx_gpc_restore_all();
>  }
>
> +bool imx6sll_check_pll_are_used(void)
> +{
> +	/* check for any clock active which provides more than register access */
> +
> +				/* uart2 | dcp */
> +	return readl_relaxed(ccm_base + CCGR0) & (BIT(29) | BIT(11)) ||
> +				/* uart | gpt_serial | epit | ecspi */
> +		readl_relaxed(ccm_base + CCGR1) & (BIT(25) | BIT(23) | BIT(15) | BIT(13) |
> +						   BIT(11) | BIT(7) | BIT(5) | BIT(3) | BIT(1)) ||
> +				/* pxp | lcd | i2c | csi */
> +		readl_relaxed(ccm_base + CCGR2) & (BIT(31) | BIT(29) | BIT(11) | BIT(9) |
> +						   BIT(7) | BIT(3)) ||
> +				/* lcdif | epdc | uart5 */
> +		readl_relaxed(ccm_base + CCGR3) & (BIT(11) | BIT(5) | BIT(3)) ||
> +				/* pwm */
> +		readl_relaxed(ccm_base + CCGR4) & (BIT(23) | BIT(21) | BIT(19) | BIT(17)) ||
> +				/* uart1 | ssi | spdif | sdma */
> +		readl_relaxed(ccm_base + CCGR5) & (BIT(25) | BIT(23) | BIT(21) |
> +						   BIT(19) | BIT(15) | BIT(7)) ||
> +				/* usdhc | usboh3 */
> +		readl_relaxed(ccm_base + CCGR6) & (BIT(7) | BIT(5) | BIT(3) | BIT(1));
> +}
> +
>  static void imx6q_enable_wb(bool enable)
>  {
>  	u32 val;
>
> --
> 2.47.3
>
>
