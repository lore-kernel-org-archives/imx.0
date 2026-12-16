Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437620;
	b=QeSfsDPT6w0R5CSyv0yhvdoeHUJu0zBIjIp6bGt/QdUFqZjHbOeT2jcsP90k7CRtXGee
	 305YpjSafq1SCeI8I0xGVctm2i1VHXnJChkWDFQMA+bNRIXcqD/uAJrwNbfhULtjt9Hzr
	 sKMlTIY95+8gbHDIRc1hVNAUbMywIp9ZL2motmH/Y0C5OwmG5jPrF+PQAi/wKLYK/MZXK
	 YJAss1uu4Cqz1qwCJdcBCYnqOxEmrH9FiQuZtA/q5TlVTdqqmxnY2Op9U4HnjGXBt6U/x
	 H6t5B73URUSCC0wOY3bu82hV/E7gdCwT0HDIo5jy68azUBZA73YMW2MRsD9lHb0+/dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437620;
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
	bh=h0J2v52fX+WRUugWHRQoeEO0ns7C++5GJ66pBwXDXnw=;
	b=sUMVZVesEqCIzSdTe5HVsnY5Z6IMMqysZgNh54cxuU4WennY4bDOpy8tdnFXm6TjXeBf
	 WBmdaW7WTdaDq4UFNkgH3MBXyrOcVFSmQsE+Bnm4vNunBsnELYZ3CuOnA1z811Hmk1Ebd
	 4mK/vyaHOEsKySGR247DrIAZGzt7Wq6ZNjytlJGxWTCJDR5xs9jtavI7FxXNvOnUGh78h
	 7RP3oXuGc4pP5QA/Dj9tbLXKI2zblGvU0GlJ+gLsI0MWSsOjtwl7h0kOz9j0OIGaFz0qI
	 HZN+oxvE6WLqGaXNi9pGxKJT/S6pC79SQOquCH2Cs511do1NJBL2EEcvN7Dcv9pHpBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="IIiaPs/1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.40
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013040.outbound.protection.outlook.com [52.101.83.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833EB606A32C
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 16:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 833EB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=IIiaPs/1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h4SOO2rHTY+4QqNuvjSuro8S2uydErb6aRmxBmBEnhAulvG9cgKrAXf8WLnVwv1Ry6AOvsPdkFPwUvPEnkPad4qfe1DfqbRKyrwrkzN135aeeA2+1pkHlw9PVIrCfIMWMMLdU3xPTSMs0TKJaGEsrJ/cZELLe8aE/u6GZ20qbsYis8T0X1k3ri8cZmR9FgWuYi7HKD21ytO8FT4b1zvSJP/yaxE2SKt19rTmRw2mcieV9GA9nvW5YmtqJJezm/Q5S7ART0fP18vkscRQziXa/G7kgVoAYGeIrMuZI2nlH+NRG7bZr8T5c8Q9R6jVV07f++iN4lHGNF4t2SysdRNrmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h0J2v52fX+WRUugWHRQoeEO0ns7C++5GJ66pBwXDXnw=;
 b=XhsshXn23YotPg6d6H+qui8BPUwUajL1EA7Gg1Apvu32gaF3DQpGgmHZscVxZXruRV5TN+hBOPVQzHagzFsX5YKYfyk8eLduShwlscZ9VbY/gALaELhQVSeutYYGP26eO3+Mh1srD01i3mpZQm7TNpY3BwB6enkogmcDpJaF6snURnxECaVisqyzTR2aRsyS2h6IH+H+DVF69ThK0HkEXCOeWtG8qPwSxB81/ya59SlqCIC/iaaLTqV8Ul946rQKQ7kbFe+6lN6T7AahTKuUCcG+V5+NGcZlg+9RuUNYEWJbB+A5w5rmzk8md7SvntTW3B/Z84Isk4OKgjGliaBdYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h0J2v52fX+WRUugWHRQoeEO0ns7C++5GJ66pBwXDXnw=;
 b=IIiaPs/1/IIYC4BAqCUTXpu3Qz/h0yYg/Aqk86fcTtjtPczjvtF/WgUo3Nv9RraKSzM4DMxJs4POHUMuayvMyecX/aJMgQ8B/jOJ/DMf8xF+2X4/4AiFvltfxsfmf5Kz7C4pQAWSEiY/Gxd68vNjfEmeVuPsLw2UvrN0fL7cVpey5UBEJ5Ih9uqjfs+rSU2opKEwAoH6hq4UwESCAso0Pc52Ityp4uZ+pDaNF3A6JHhVeUFCvDcZLd4OEX4oiKZr2SvkBVrq1ktj8uzMm225khugfE2r4V2r7zkrwDShsa2jUDk9M3HTanYFaUsm/InigTKSY7bKjw5Tm7rAZbqx5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM0PR04MB6978.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 16:13:35 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 16:13:35 +0000
Date: Wed, 16 Dec 2026 10:13:28 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Drake <ddrake@baylibre.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm64: dts: imx8mp: Restore arm,primecell-periphid for
 ETM nodes
Message-ID: <ayK4qPoZ1nbrhJuH@SMW015318>
References: <20261216-imx8mp-etm-periphid-v1-1-2be1d0f8b93e@baylibre.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-imx8mp-etm-periphid-v1-1-2be1d0f8b93e@baylibre.com>
X-ClientProxiedBy: CPH1EPF00000550.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::65a) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM0PR04MB6978:EE_
X-MS-PublicTrafficType: Email
client-request-id: b24919b2-321b-44b5-bc2b-76a08959aa5f
request-id: 8a5cac3c-6dd9-412f-eca4-08df5b8f8968
X-MS-Office365-Filtering-Correlation-Id: 8a5cac3c-6dd9-412f-eca4-08df5b8f8968
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|19092799006|1800799024|5023799004|11063799006|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026140227099003|261022105027099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	fCg2S8DIBVdLLvh+WUElCEXOZFnJW+bNZJK/aHIJsMWqytbvy1/bieePn/GBcomSsSXygnAdrqrCQT5IKOQTXZCiRqVbYq/8w5+JLh1LGndfiJvKzTqZXpH4gyBS+OEEEC+2Q7OE7919v/FDWdl45Bt8ZNmQ6g4aV1BP+7nnIpsy1gZ2cBH93QNYqWgm99j5zttlQUH72ZiY686+uyyaaJWqhL/nTOUhC+qoCHUMPROJK5dN16uAM1SkJx+7vhxcBStgBWhiS7ksIyfdVu8XQ/kSXPb6fx7Gjdvk5emWkv39bO+1iyBNyd3rn0vk0CfcptqQIhUbmKjLPR6eAY5M9nbzhVpX4Z+DJ6XSGTMXe1sghu/13zk4xwKVYZopg10eYQDhju2I4JrYSEICLVAmG6f9Pus7G6GZQMFkZgR/uPWVVZHEdDAdkend5j1hT4j5nDa2akHfRmxP7j1NZpvUYhMzOCXyvVKQd+b+X7SxiU1hFIUDIN3MMx0KlII+nsem+55gWVc9JINwbExX77lYQrmdeZVlL2zTIiYXwIUw4X7lQTM6ObJArfQotxeWUmtCEw9xVs4aB7WDkCyqnFDhVZ0CF7j04awvc4Tx6hUxCEaKGjjuBPmzbh0xZn0R+S9buSjA1tZADezjs3M0J3IVRwxlCoIkWg2axP/J8ya9ngg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(19092799006)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2YKHV2B3Qh9fiGLTEF0MwZtT7sDoxsp3RRvSW9aErBOT0xMo6pwpVuDG4Qr0?=
 =?us-ascii?Q?gglVaSbK5M5BM7cWYtK749zhp8nWNlVPFhdsFKRzU0TmCsnWcWdNKI9wjgll?=
 =?us-ascii?Q?EnEpAXt0LZSagsjd2YVeDqcwk8l3xUu9FwOB7WT0loFGUoi5sDf1Iqll+QXn?=
 =?us-ascii?Q?jGpHYfzIcHOl2MKWkxxGoMMRU4mW970TJhr/CfqdPTbAL0riCnGUJEPyN6Ho?=
 =?us-ascii?Q?pQwCDbzGZG2Njnuo8crxViN1pcOooZtasPbp9oZdaQPBR+C9RLc1Rm8PepwT?=
 =?us-ascii?Q?olxEOqt6NaieEacU/VblT3k/ceHT+wW+3InRgg+SnqKa4BuD1vaSLnGncih1?=
 =?us-ascii?Q?y/tqukBdAZx/iVh5xjV2SbwPyEOyqMe7gw05/445q9UX1b8FnMXml6sJYE5Y?=
 =?us-ascii?Q?zFFJ/WWRzuy1s65o+A/dtoRBcMBBnWxlE9w8WJMqcxB73QriSNQANXwabf8Y?=
 =?us-ascii?Q?uaIvhw/I2kNzUy+IvN7+OsUmGdMhJg1PrO2dAQCAj+TGs1yoBsBkQbiZf3o0?=
 =?us-ascii?Q?ynPQcN0d5Nz4Jl5lUKFI90UKUJws7xx5PXFLOxmA2kYkg5jwmr0Uvx4e3pYQ?=
 =?us-ascii?Q?QFmREM0De6kmQ1sSLKx5REjZjd+d5qF32GOH1n4AXigytaqjWPeN416VEFZF?=
 =?us-ascii?Q?ptr4l8ZlCRSgSarVf3dLsgMUDq66kmYDnjB8PFauEPGN7UAo/GEP5GGk3D5T?=
 =?us-ascii?Q?Z3l3XegrTHOsNu/D+Le2t/WeGCB6akJYRgOKfOdcJKG6ekvqzjhuohN1XcrT?=
 =?us-ascii?Q?o4ZJxiKqIsq2T/KPafpyklJaqncG57NTGgv4xdXG4LSsu/1c+GowkttFoALz?=
 =?us-ascii?Q?vLAL/sTWRUPuMg3rzPNm0LqKJk+0IpWIQQdNe/3lfTbS6XTSc25P6t+wnYfx?=
 =?us-ascii?Q?GaagASL0a6XjP1JurG/P0XN/XRArrOcOpKiV8Zq/KBqSxfc29TqSIE7WHnJr?=
 =?us-ascii?Q?e34EohWzp7X5yoxawtQHVJy6MO0Mc1MAZTIygw4Yta9vF1Co7JZ++ec/FxrE?=
 =?us-ascii?Q?WNw31hHM0kVN5TejXpTny8V7ytTfbqj8+sjbM04slI+3PsnX1hvCBYM9YF30?=
 =?us-ascii?Q?v76yOIr/usnolUBfc0pgOk2XF4kFRsg0yJTsdOr9k3oQ4dkp2lW6Mtk2M3+U?=
 =?us-ascii?Q?Nv+n7sZ7vIxApe/7w1vcu6qDWAhRdxMCI6bxXFpYTKoWIdMtgSyJ2/qkbOvW?=
 =?us-ascii?Q?Gl4tRYRTJfagk2VRIXxRNehYQYuEPTJiqiuTmUwU57x6u8DSaMc8CrLp3B1H?=
 =?us-ascii?Q?8UqLMKkYzXOJQQtTpCL0mhuGt3kugXTi5Jk8GwT0QH1+3opuWBA/xGbqkpHy?=
 =?us-ascii?Q?K2xZgss3D4kRpSas8GY4wJLc8lZ003Io4eaTZ5GQFv1VyitWFzlSCeyxRTFs?=
 =?us-ascii?Q?QbE2iRQ2mirrAgnDd9ZEU+mMWjoBKTYEgC8l933Far+gclrce6oOqKERpCor?=
 =?us-ascii?Q?GuK/Kuz0hxnT46XDa0KDOBKIaXP1LIFpQJBIt6C21ZCHhfLHO8u0vTECifAO?=
 =?us-ascii?Q?+UQ5m4NE5W+GHXtYh+MyDetyqFh72ayeROa5WhQW8QVqRFlf4te3gNZZUHWL?=
 =?us-ascii?Q?li55RBMED6XYfbtBxAgkSbiRvf75e7HyAufcQtllGiDH4+4KZEnzbe1/nlHF?=
 =?us-ascii?Q?m7UNTXiYnRX/CIQZSaVvdrgeg/JjqvxMJ3Wjcddp2oA0Xm5WLXpH2tDsvDqx?=
 =?us-ascii?Q?xSHjDWB6lgqKxdYnOnWXpG2qIRz5j1OHJyt5j7Gl+4e7I7Ogk4qrIlOMQ/EK?=
 =?us-ascii?Q?us0BPh9TGsf7OTMUQ04HORqRZOotTz/YKTKbU5q6LK7qMN1S3LGB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a5cac3c-6dd9-412f-eca4-08df5b8f8968
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:13:35.6320
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6ycJOxCU3eNtwaJhnCSKlvPa6oFY7xAhPOfJuz7nrWvtWUd5EKN1QLhAcqBKbo7goIyftx4TVJY8CDN7ndEJoaGPNrv9lzJRlSs3le3o6pgfByKgugY/eTweh01x9/F0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6978

On Wed, Dec 16, 2026 at 12:01:09PM -0400, Daniel Drake wrote:
> Commit ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid
> at etm nodes") dropped the peripheral ID property from the device tree,
> causing it to be read from ETM registers during boot.
>
> This causes early boot hangs on the FRDM-i.MX8MP around 5% of the time.
> The conditions for the hang are:
>  - The ETM register read is performed by CPU1, CPU2 or CPU3
>  - CPU0 is powered down (cpu-pd-wait)
>  - CPU0 is not woken up by ongoing timer events, IPIs or GIC interrupts
>    (which are scarce during early boot)
>
> In testing, ETM reads only complete when CPU0 is alive, and if nothing
> wakes it up, the system will hang indefinitely.
>
> Readd arm,primecell-periphid to the device tree to avoid the problematic
> register read during early boot.
>
> Fixes: ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm nodes")
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>
> ---

Thanks you fix this.

Frank

>  arch/arm64/boot/dts/freescale/imx8mp.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
> index bec64cbb3634..96d49defdd9b 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
> @@ -415,6 +415,7 @@ soc: soc@0 {
>  		etm0: etm@28440000 {
>  			compatible = "arm,coresight-etm4x", "arm,primecell";
>  			reg = <0x28440000 0x1000>;
> +			arm,primecell-periphid = <0xbb95d>;
>  			cpu = <&A53_0>;
>  			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
>  			clock-names = "apb_pclk";
> @@ -431,6 +432,7 @@ etm0_out_port: endpoint {
>  		etm1: etm@28540000 {
>  			compatible = "arm,coresight-etm4x", "arm,primecell";
>  			reg = <0x28540000 0x1000>;
> +			arm,primecell-periphid = <0xbb95d>;
>  			cpu = <&A53_1>;
>  			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
>  			clock-names = "apb_pclk";
> @@ -447,6 +449,7 @@ etm1_out_port: endpoint {
>  		etm2: etm@28640000 {
>  			compatible = "arm,coresight-etm4x", "arm,primecell";
>  			reg = <0x28640000 0x1000>;
> +			arm,primecell-periphid = <0xbb95d>;
>  			cpu = <&A53_2>;
>  			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
>  			clock-names = "apb_pclk";
> @@ -463,6 +466,7 @@ etm2_out_port: endpoint {
>  		etm3: etm@28740000 {
>  			compatible = "arm,coresight-etm4x", "arm,primecell";
>  			reg = <0x28740000 0x1000>;
> +			arm,primecell-periphid = <0xbb95d>;
>  			cpu = <&A53_3>;
>  			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
>  			clock-names = "apb_pclk";
>
> ---
> base-commit: 0f2b538a0e6998c94dc02dcd241df4fd668255a5
> change-id: 20261216-imx8mp-etm-periphid-d3efb247deda
>
> Best regards,
> --
> Daniel Drake <ddrake@baylibre.com>
>
>
