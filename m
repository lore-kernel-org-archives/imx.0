Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797608904;
	b=gChlqToDbqFVZ4B2BQLVMqJnksqW/CCp0Hp2wRmepEwdUodmAlr/CGS5GN4ZlIIexbWm
	 S598uSjG5ZmPsDlYy75SQleGVQgAGjQl5w6JTgUhpYC128i2UW+P4/en9rZm7WHL16QWT
	 iu/6m73044CxsCuGkYUZIKf4GkHSa06WHjED4k6V9fUmrKNGmeTgJ4DijBQO2JgoI6XAq
	 U3YRcEEFa6nsO4LQfwQPzGJi6sI9lipVHfbBsxWB8HMeeF4rXZwhYwYMMBNCtQKkHCCv5
	 IZiVCiKTtj+L4XVG5pekE8cgP7i9IYSgpviUOFXrvl3cALuGryBjbMZ59CpMcy8YkwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608904;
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
	bh=DpBNwZscmnrVlfrM3WRV7rzHNNtsBcekSDK+b7KqO2U=;
	b=0ayr+uazt8xtg6AgCTkqQENZMqzE4+02Ds2sLTjZ+9yM7iMYQjeY6tK+CLH+neS6CCog
	 L5mvE7E1HTSXGQW4fwyEfCXbF2p1cUdAU2fPr/Q6agvLzuRHzY8zSBzoYUvFU+rPEUY8Z
	 i9VFwuyOkf+tbKzxdcmBMgWqF97i/Gg0zkMKo+e24QknYVhqc3F7pCv6H2J5RJBgVetym
	 cC/GeLHrNxudQDCJwextIdVEqLUSyA2aIgVtqHmQ86ofKq73qkiCTV8wIauWDzm+dtDV4
	 L9zgGMBvYfTzBPOncirELwQzCcodEFTt0F9q4y1iANIeftEHhpMjKq12BY53YFn98xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZeYixvVC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.10
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010010.outbound.protection.outlook.com [52.101.69.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD60606A32E
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 15:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD60606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZeYixvVC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jmMWBoxw1Hce2FUMCCQCd8xov3X3yMt/jAbndy3/fNjDgH1Ww9Lz3DiiLXMbQfO8UStPI9+wgYbm2eCTYsRTBNUk5i0PX26CchH263YCMPkRrnAzWj5NezSO7+hOrqc+MalT++JpS4dy3TPRPuoMQLQnOXVKqJCSnN0DBb+OD/0iRkeyid9ug040YnumxV3WXLicMv5lokeAIA+HsQt5vdxNFjLEGsrKieel2lyUF4MQqcM/On8f/W7MydIHJGEbIN5CDLj3dckKnwZyaE59JKGaaUgY5M8Udw3/cWL/8ejBe8Kt+hRADeCBgKyiAPiTcLnSLHaI329A1UTej2nCeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DpBNwZscmnrVlfrM3WRV7rzHNNtsBcekSDK+b7KqO2U=;
 b=aQEQO/i/Llj5YmwkMAHL+7Gw1Jqtedd8TEnVmmAWjnGJPjpeqdUloukdkBerUz1S3fLLiHlHmpsAKd3A9d1R1iqqYB0ZdeqzrA0ubLfbUgjMILU+Axv1lC2e9Me6AD1YiKc0MqP1d7FPGBhZCd+7ym+tyvsJ3oBZMbaG8N3dJas9qH/EQGcFhy6iAPREteclJkkMe4B3jy0usW8AA4G595AVcVP1iD+g4efZcWuxwm+VyAAQTtUaBZYNVXzgCdfPzDfnX0lBOF//WbiwFWVXOCXBA+1e1pX4oxbZUFGO5Ing0J9hmhO/QZfseLg19v3lSx7ljHuZfYs3SNFp1cxjqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DpBNwZscmnrVlfrM3WRV7rzHNNtsBcekSDK+b7KqO2U=;
 b=ZeYixvVCiq1NACHGhgGfI7QD2/I89yl7bTGWxHv3X+vZ0FIWI8ekWLMoejeOuSds6yYPJmrwbkHD/bH7k4YMOQUVD8tid+OfD6YQwfLy15H5vVrvx/NtAlCUrgZ+70ipPYmETy7grCjtas2joRaItKP+PDwSlZtMUHoizyMgN7NIXvX+IgcQtHR+8pw6/TLpKDNmURl9D4SpDERn1tVemVbIQNNf5gVlHoltA3KD82tO6Yja1Lxy7rl7m8FwGwL2Janj2gkex2fYhj5XT6ZxuwEv4deW7qVLgJKARlbk8Y/SA+x8gePNp+p2ZgMz/fD26niTgJkcN79KVO7XyJTQ7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB9076.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 15:48:13 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:48:11 +0000
Date: Fri, 18 Dec 2026 09:48:03 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Sherry Sun <sherry.sun@nxp.com>
Subject: Re: [PATCH 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E
 connector
Message-ID: <ayVVs_wfl1cjaf9m@SMW015318>
References: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
 <20261218-imx8-m2-v1-1-f7607dc37f5c@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-imx8-m2-v1-1-f7607dc37f5c@nxp.com>
X-ClientProxiedBy: PH8PR05CA0012.namprd05.prod.outlook.com
 (2603:10b6:510:2cc::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB9076:EE_
X-MS-PublicTrafficType: Email
client-request-id: 93f8e14d-a197-4e16-bdc0-ffcb531a3f75
request-id: dd78c23c-055a-4075-fca4-08df5d1e51f6
X-MS-Office365-Filtering-Correlation-Id: dd78c23c-055a-4075-fca4-08df5d1e51f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|376014|1800799024|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261021135927099003|261021123027099003|261021121427099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	nWdBEDm+A+dT0jlJwPFP5FS404yV1ydlw5TYu+c7LiX1G050y+yBKo7StBoTCfArfUqHZ00FDeVNIyK8V95FQYslBIUJfBPFKboAs/8SCkXMUhRYYEBygHW0sm7fI2PZKC/7JqoVoFfCxlDWONTLomfqA3OWDXIMseM297OgZ0xtI2Fznk3qW1Un8KeEUiZUEH7ml7pA9msUyU5oCUPvvoNkadTFIRsUX71cJKpSevQv+IDVxpSK3hjDHovIA0m7vZxeQCWf6fr3ks7MJ65v/aYlF4/57NKq8Ja+NJAsWK1enOMVl1Y0XA4T81Spqv2FwTZ4ou76Gc84RIG2jsKvqn5MYHGpLveMzs6myafB4IM7wmjZIHUM9GwyQUEy6JqGRKNWmVo0cMa0xjreN4vQorZeLpnbIKw+/zdk3un74czQi1rh8ZM8PyUv63e02KorANjXgyWDm6mKPeo1o+c2/AIikNtSFkdsZKiGnVgHzc8uUvSeItqDuL7RU8wN/ZpnKuZ/FaGhBK3S11SgXOEgS/IgnbS0axgFHejZPQlchVI/hpOesj5uOvGuxe3gH5mQE6JPHw09qBBT23t5esPtmQFLIxzaL6iW2nIer+01fklIecja2BTsDwLCZBGm9PVMNtJ9ceBV3ssh1RsIWyx9wdiMNAeCQLTzB9MrYxGiq7E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Lb8JTzxKliffCNuvhPi/YxqhelpsmBly5fMutwyXBkH0sVWs0wZfLtebqC5h?=
 =?us-ascii?Q?cuj5iVOsQGPhHYOCnFraCGocfZojaP7RfpK3CjzvG1WkbW7C2ms64OBG4Pnv?=
 =?us-ascii?Q?RflUSJD40EbMHeKG1fNona4iLlOLJleKDnQBTYM4unYiRxbPNmcMV8TypoCc?=
 =?us-ascii?Q?cVLhOkn8AaU+PmiietzbwgXfE6akFvyNoMq3dHRBDwhaI+JSFuKmqzF87DpO?=
 =?us-ascii?Q?s725ysAKlgtUNwwvgpaVUNf4IVwpItQf358SNk2qH+LbKY1bnBNPYAzoarVk?=
 =?us-ascii?Q?Tmxaj72eaRlho4zL+Mwaauu19NWG7Q3KRaCLokYm2wQPuITU8se0jcKsQQ1A?=
 =?us-ascii?Q?+uoM3hPvRzqrfRS5NO2b8sLP/jMPmINWf3H1ZFKvl9wat/kCm6MQEiMH4luJ?=
 =?us-ascii?Q?aIa32jo4Y56+QbFHGxnmcV4ETsnsSmHqdW1mYxJ0zcye4HxXdBzUex3EiTWm?=
 =?us-ascii?Q?roxcDBkPNn2jOP16tlOzTBjnK0VeQn4pOQJiBb7gb4XHViEAVKwas6F4lq34?=
 =?us-ascii?Q?HYWBzJfDG3pds4xNIRRVxXK3jV7QjPjMDb7raIQ9VRUbzDcCvIVvxiG7FZ7b?=
 =?us-ascii?Q?9IHHFM20xNdrtS3GIbdNKJfaYwX4DUg6jZD3ILEN2QoRqbLWu8WY1OnagLTB?=
 =?us-ascii?Q?R7TNrqMlxM3bwVGAr7KroERzJf9MZmpv1DjRby64M5YGJKZRJYTEv+x5/ece?=
 =?us-ascii?Q?//oIdSZV+u7YqPM26m2BEmwHNudm/e+wtFCS0HhNGEpgc2fLSk/68ubVqvCt?=
 =?us-ascii?Q?9rxjfzFENw/EvyQoZvzHBIF9z/ar5JX/hNpKpjz6H+X36n7+26P0m0zZTlIV?=
 =?us-ascii?Q?fXXI5U55yyy+K+wWeUEBB2FSJwnI7s2diJBOvCvh63+027xbq6Duq6pdLY8b?=
 =?us-ascii?Q?MS6NQoBacc3SI/m7Q7P32QaBsPoMPlgeaV68bZA/Jepp/z0sDlwGjX4XNFG/?=
 =?us-ascii?Q?fQQcH/obW4K9mc30oqo6/Ly5ECLeqR+JK2k1RJRPJezGEbHR6RMxwEBYg5S9?=
 =?us-ascii?Q?z+EqFT8dMs5k6GKN+IkAZjOdpMr6zZJHxZ35/+diPcfkQza07RD3jvP9OCuK?=
 =?us-ascii?Q?8BxJMPi1dbwAR9HvhOi9eAwV0J+Jj6d+KOYJNCNfzXwAzuoibdbX6nOoMYrU?=
 =?us-ascii?Q?/Y90sdC2ElVpTl3OllkJ6MZGM+9GohRYuSsqBu1bW1d/0Ke8jVyXkUGCdilk?=
 =?us-ascii?Q?dgt2XXhVMJ/LF8uRxxr4sk0nKkEKxNJ8NfLB5xipuxUi+dnX2LVC+7wRNHWs?=
 =?us-ascii?Q?3MaMILZq2YuMnz+MjaaFIGXbg/2P3ILBf5yW10zEVwAVuKBejmU6W5SYebzA?=
 =?us-ascii?Q?APKkOnFzQyak28LIKebbm4OfTzft1vBJPKu3Z/q8r677pbzL3OFrcn7UmwYF?=
 =?us-ascii?Q?7X2yXtXXlMp+U26a/KZ9/ZfLyJI/smOjBuRvYbMWegxIg0IK6NineX0+i3vo?=
 =?us-ascii?Q?96VO/WwjIqc3+s4PSU2oGzmeG3V5Y9c7iHtI5H2Z3yl4/EgCNsqCB0bbc+vL?=
 =?us-ascii?Q?F/dCQNyhOSSPzshI+vx4eZ2OPOi2FHAJGeLVLzLMu/LxJ0Wg8Tp8tT3/iDL1?=
 =?us-ascii?Q?RAT57482i2kcM9D22xEanKIdnJ9Yp+izNiZecQ0M437tu9ueXyM8+ub2RUEO?=
 =?us-ascii?Q?dn5sVKBXg3OCskt3Kas9bZPRyVXZkNJKfM0hu0nsBKIKgdxufZha/GNihPaO?=
 =?us-ascii?Q?PH/yMxTj1irSyeok3OBQpO0SeLDztMkmPeT9kOUI46ggKeFbTWxmGChFB8Vx?=
 =?us-ascii?Q?Yu1ezgkK1esglJWDNArHmUM5woRZxwjDG2GLJ7vEmIg3gxQv+e5V?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd78c23c-055a-4075-fca4-08df5d1e51f6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:48:11.7491
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zQ+CysriSLOWfS6ctvoN2jvyfommyEcnrJwjONlCc+p4ZEKnfLcVAFwcKYfF1aZbe0ZemfiHfRxZxXIBqA/xpfKOB6Wl2EUs4Q/sBXfigejyL6g6e/7WrZJt9sFgMgt8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9076

On Fri, Dec 18, 2026 at 03:59:03PM +0800, Sherry Sun (OSS) wrote:
> From: Sherry Sun <sherry.sun@nxp.com>
>
> The i.MX8DXL-EVK has the PCIe M.2 Mechanical Key E connector to connect
> wireless connectivity cards over PCIe and UART interfaces. Hence,
> describe the connector node and link it with the PCIe b Root Port and
> LPUART1 nodes through graph port/endpoint.
>
> The M.2 Key E connector is powered by a 3.3V fixed regulator
> (reg_audio_3v3), add a reg_3v3 label to avoid confusion.
>
> The Bootloader like U-Boot doesn't enable PCIe for the i.MX8DXL-EVK, so

Known other user (u-Boot) dosn't ...

> this change won't have any side effects.
>
> Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
> ---
>  arch/arm64/boot/dts/freescale/imx8dxl-evk.dts | 59 +++++++++++++++++++--------
>  1 file changed, 42 insertions(+), 17 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> index 71eff3efa6d3..d2dd83cd6000 100644
> --- a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> +++ b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> @@ -42,6 +42,37 @@ memory@80000000 {
>  		reg = <0x00000000 0x80000000 0 0x40000000>;
>  	};
>
> +	m2-connector {
> +		compatible = "pcie-m2-e-connector";
> +		vpcie3v3-supply = <&reg_3v3>;
> +		w-disable1-gpios = <&pca6416_1 13 GPIO_ACTIVE_LOW>;
> +
> +		ports {
> +			#address-cells = <1>;
> +			#size-cells = <0>;
> +
> +			port@0 {
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +				reg = <0>;

Need empty line here, check others.

Frank
