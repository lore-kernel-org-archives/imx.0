Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675559;
	b=AzqvIp7tslq0OC3D1D/UCULpBZltmiGp+uOngsEPFs4sXnKDHmTVOo0g3WUijK6LU9zo
	 FBEZlPTGfXjvLXQfToiPEU4BCc/2u9qLqNwyGy7J/sIIe5nVpgXf/BWuQe2MKLVacEpYF
	 uj1dGwvA9WxpNK/N4btfINT69Fepe8Rs5dnapahFNgTIss7EpItSTBUwUDm+lcTC64IhT
	 QHQvA8nlVBXvwCUyVywb2p4++9EQnA5ZVGNYEKCVIQ4/p6oyPdinK2IV+qdbuujmA2nHa
	 QdCQ3NeH9cxvpGLQawaT4Plhe+YRwhb7fx60pSuzkoxn3GtprQ+/v91Ih2QSzCt1Xhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675559;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=yDJ66kzpjM0zBOGBgD8wpkEqg4W4m0WGLbWDQrzx1+U=;
	b=CxGXhQjbWakxMRPkVP/Kf7qqIIocKvsbWXCG4RhT2E/qv8GjRrwt9jkBwvmj94KSvfuk
	 oSSMvVWjjMyo0XE9gPXhWSO+CWu77sJJfbBtRFJMbsvqR8BROpUIP+FbVTrXQN4iMIquj
	 f4WqmuwqBomniy8ZrA6tAWmjO1HysHhEBLnbDo1U2VYfLh2JBLnUrEQYS11RghpA5X1WH
	 RqYXdIe+YPg/w1TrGdJcwhdxb1opVc31gb5wgqfE9ZShMcXq3H4pa0oJnhMqJ1ZpCA0yZ
	 hq2YVanDMLZjtphDK8e41lBDRB6rlUzrnQ8wGb2Q8YGUhGR/dcYVgDXLcHlZKmmgdkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QydHCkbu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.10
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011010.outbound.protection.outlook.com [40.107.130.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58162606A32D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 20:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58162606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QydHCkbu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S8MVmAP5qb8e1aOji56/uKxxdMEnmh7FucR552ppNE+QWUKzflzjrhva4BloPUrLdeP8+vz6bAILV1V7geoBe7Lz8uDqhNhirVAi67NjrOvCFEYyC0/HTd6ulgsPtRPggfb4DI1EznWLncca0yZdOJBPaBw5zX0uDuu8PscAL/ok+GwIr349ygeFFea/SKK3m3E6ZhhRgkFmkWTb/MYgmRl0QM6piMML9QinS+keU/HBOYh9I9v7ISRnZGS7poa5aqWZ/Vk98STzRcKiC++sdtyEBr1ZcjUGuAjaOD53rbs3avHGPZ84QlmKW45aNMNHW0u6MiOs6hHF6uoquSUaaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yDJ66kzpjM0zBOGBgD8wpkEqg4W4m0WGLbWDQrzx1+U=;
 b=moWxqGOAtAr55L1aCYv3Bau8730+xd+2J8Rcj4xIw2hD6yn4AvhLex7SFDPtJlL1Rub3F+w8lyCYtlcaDafNiejId1oaHPtrtawYp4qBBczSCo41yaIQ9a/gLQCDfwAe2c8e+DEGwzLkiHAk8GODHmgWn0FLNhrdViNyxSLiFieryl3udSNkpMO/zbPJ3w3VemFFEvZdZX8VNvoUKd2aELEF4cDgx/FjD1oNAIKAXlsP6lsFGlCPh2M/sfNkAESzYfI89uiWyL/8njty22SaPLPbZQ/wrx4bkWTQxuoiRLY3fdhqLA74c1uAyepgBlWoFkev4gqTPVmnuD4DRFbVBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yDJ66kzpjM0zBOGBgD8wpkEqg4W4m0WGLbWDQrzx1+U=;
 b=QydHCkbu13IY4NeCNsh4ZyvpWOF9vqRbnvSDKKhBi48V5aUDAhuGhy7e+rPoZu5WXQRraYnzYMi6lcfri02xlwfKqhs0BF2Iu0Iz35Em3Ew48+8vBsH6bbf7ROVmBdsC7pRLDwE4azyPB6mOFtaq247QH0nzOMHF03IrlT4jcVksRlLz/Cd0jRwIBRsDblb2/CieG3DQKf6w2S+s+engtkVhgI5vt+vbHQ/m5KBd+RnM+x498TjzSdey+FLHdypVFA5H6F9dAfHibA3DvC9G1KrO7/5uEdgOD7V0wl5FI3NzedwnnO1DUGsi/7sQuL5Pz5Y6yq7y1Mcsy4WrA7wn0w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8877.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 20:32:34 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:32:34 +0000
Date: Mon, 7 Dec 2026 14:32:23 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>
Subject: Re: [PATCH v6 07/13] ARM: dts: imx6ull: Extend Variscite support and
 add a DART-6UL board
Message-ID: <axcX1z5rMz-Zm12g@SMW015318>
References: <cover.1796660600.git.stefano.r@variscite.com>
 <5458b5451db33f14f6e790a216bddc974af6a9bb.1796660600.git.stefano.r@variscite.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5458b5451db33f14f6e790a216bddc974af6a9bb.1796660600.git.stefano.r@variscite.com>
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8877:EE_
X-MS-PublicTrafficType: Email
client-request-id: fe987935-4426-4cb9-ad6b-14ed058573af
request-id: e2e37748-9313-45c2-fc4a-08df54a1399e
X-MS-Office365-Filtering-Correlation-Id: e2e37748-9313-45c2-fc4a-08df54a1399e
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|19092799006|23010399003|366016|10067099003|56012099006|261026121527099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
 Oqy221QooqHdnhAgpuU4fI6wYejHMevXs6uhAb0mLxSnYpsM8acFh4bp6QxAhHRKvZl8ysglWbhSKJb+q4jEu8vsi9ToQ8F8mV3upm0SN4StPSP1vvqEZLzMxFg5AY7lZ6IQuGHo4oplOW319SMmvFp0FsyYiLCHcSdyAQ/EKYVunAw08pghbp7/6KIXHDqnO3FfpDvAo6RaT0J0wgWzDeBCIGXBqV1Wr3R0+Naq1iR6Knz5z9tPR96iFxTudyEYE2jjHC1dFurCNSa7ODNkbZW9K+/0dtdKCNNmsNwYnRWgMADsmzVjxp6EF9D/RDCtQgYSOH2dylXmXACnTlr7Iaw03JY5JJMHw8NPVOP/F9AJV+dsxKDE3DgAigG1JKw6UbHVw178TPJ0pzheJ5zhsmOt9Wnsm1uZdxyxCbJ44VTyRWmwOAG4zi+F+vBjUq4lJMg9LiA13a2USHDLz4rE/QDsHSzaU8Hq/16C3E/i7tkl9D9q8FWtnrGYC8r8Tjljv7P4+8XPdufKPOmXXcoxHX8EmJjwyPaNZzcu1Ggi77EoiXVRHX/N08gopPbOGIwGthPo6IT059+V8bbd3uLAidCPdyaxnchOJqm6AXaP8tE6gF5oOnNjklrgT7NMEN3+/K65oysVHJWBDZ2phXjGN6Hie+BhPWXJQtDrt5hCX5c=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(19092799006)(23010399003)(366016)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?UsK52ryW5J5cC+YRGCObxlErRtYyjEDtxz3z05elp2WUrAPbwtl8xpiob9SM?=
 =?us-ascii?Q?6PWnn0srJiVZHi8v7RwWalFNo50vF+VCItoh+/6r8BMabHVGX7SaFQLLWifo?=
 =?us-ascii?Q?7vcBghEkBgyyWDXIPC1Mpy/O3/m+w/TtkpNDTmpcbAdGwIThvnw8/ZIgVu1V?=
 =?us-ascii?Q?6S+SCyOGdAxo1ZAKgkOaAKi2cQmsT4y0oPm144+dR7vI98xxgpcFSmQP2dQ1?=
 =?us-ascii?Q?EoptK1helx89q/XNPOgOD6Dq+hzEykHHpD2Qrsg+SM1Mah10rTmZ9+XYcT+m?=
 =?us-ascii?Q?JGSejozDZ+Abki45PnHv5sUKp4MitqHMq4Rmurfa92PnoNiAExcaOSe7zila?=
 =?us-ascii?Q?4+kK5pNlnISHxEE2aBElJPXjmXkMbKqv05PTdyJynlBmE6vF67pGoDdPKKzX?=
 =?us-ascii?Q?tnSffTCGrjMmodrmqEaiVajWLtiscMmLuNN9OExATfzbWAPv0kxReT1jHG0y?=
 =?us-ascii?Q?kh0roRT/lW8hQDL9lXsReW+e0b/U7qjfhXd3OOkcV526+dsMtub2laO+ebPi?=
 =?us-ascii?Q?hoaLowIf7wPDWZZ1LEXczy3FrsuGjt38rQqjrbCFryc1wfltla5nC8X6R5Zb?=
 =?us-ascii?Q?INJuQHxJWsi+pqgN3sOIDMsUEDWAYT/bp/8jS+OlPD63iGKBU2UM0QUn7zWw?=
 =?us-ascii?Q?J4KL5Ea1siuFuisWeG5RjK+VsoXILwS2kso2B/ew+AI+lVPiRgXiTjW+bPYe?=
 =?us-ascii?Q?Oth2iVaSeUgL+6KcGfHmvQOrcs/64s4C3jjAUUlAe21DDwk/BGPMK0k6U97W?=
 =?us-ascii?Q?jI2u1At4fzBfIs6RZfVULt1NVjzxByRhS8WFgpY1p+Txuwj6+uEv3vUr1IX+?=
 =?us-ascii?Q?fOj7A/NLM/0k3vXvFQ2kLwkzYQjI0tK9DWDq+S/s0HyLHLAmz26D94yarkhf?=
 =?us-ascii?Q?/Po21b/8dwPpH8I9G1P3iTZPUYf7o/jcnNMdprbmxQ1g1wyaAs9DnzdOqkNc?=
 =?us-ascii?Q?kPRPKYZXbeJ7nGaBIZym7+/X2duNozEKy019kJCYjgzza2ARCcDZyPNistnW?=
 =?us-ascii?Q?MdaAXAKWLcKO/VveineCxULv0bH3kbMjm3I9XevL7XPmqGavnlVN6/VqKxCa?=
 =?us-ascii?Q?uRmSFgIEykcTmD979qomGol0scT2ewcoQXt6flUtN1bZEXnkCFMPQyWKtmXv?=
 =?us-ascii?Q?lTrBDvnlhvxR4Jkw9EjIsymVws+rrpkTgKBnkL6F6hles9Dp9s3xSwOg81Hf?=
 =?us-ascii?Q?dHijXRqUt9EvYpR+uiywqjvgP/uh9CgPUHkzMyvpfyc85Y/rj/qp4wCV0edL?=
 =?us-ascii?Q?83vBrZ8acjQp6bg/GZIeAJJaTOBPQ94OEEMEaa6JHQbxp2JnNSoj1QV0ETlf?=
 =?us-ascii?Q?OJXLRW4Ao4fKV94BNfc84LnFKyZlL4QdFNLfmpn/+aXqDMMWZZukZ/SmODrR?=
 =?us-ascii?Q?0AVlvk9aHNWTqHJLHcyi0lpbExf//yJJbJENW1ttXYhXJSeVKzBDeVZKdyAx?=
 =?us-ascii?Q?BnKFClIVk/tD4amdDsvACVs6xjXropLyY7jJX1z9x1DVYdmCcdtie3jK/Bjm?=
 =?us-ascii?Q?LMYMH2vM6vMoqOtOFcwRUKuf7oNBmD3d3Qd2dElULAw5uc9swhT1Zoeyi9mM?=
 =?us-ascii?Q?5oJ6Y8nuqB3joYam2osDg0PZTEiXdgh6BN1UT/Nfw9DfJg+wdAsPrEUqPjQA?=
 =?us-ascii?Q?2Mic2oVmIBZJSigdPMHqKz+9LUDgySjDHiRF9MfkdNnk65pLCR6MjhoMYPEP?=
 =?us-ascii?Q?mdozr0ncRML3M8TPdD9TBq68jrnisjLbXQ7DhWGv68MIt+y3ISfN1J7lg0tY?=
 =?us-ascii?Q?9rJd2ZNPWo0VmUxqejGjorZEWP3lKtO0DZiQDRic4Ag3et7+V+En?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2e37748-9313-45c2-fc4a-08df54a1399e
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:32:34.5877
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IHsshEy8lcEJ1M8nM5yjNzYWxxGZZH0NmWD/B6znqebhNCOCbKvJOS9UlZ5EsRC6mAmaL/XpWZ7u1lwvDyY30JFignwzk8o5HPDrB3t+zQjJlYxdyL6t7e1ETfgUy6FZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8877

On Mon, Dec 07, 2026 at 07:25:50PM +0100, Stefano Radaelli wrote:
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> Set up the i.MX6ULL module and carrier SNVS pins under iomuxc_snvs
> and supply the ADC reference on VAR-SOM. Reuse the DART carrier
> description with the ULL pad wiring.
>
> Register the eMMC VAR-6ULCustomBoard with microSD and WM8904 as
> the first board using the DART module on this SoC.
>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
> ---
...
>
> -&iomuxc {
> +&adc1 {
> +	vref-supply = <&touch_3v3_regulator>;
> +	status = "okay";
> +};
> +
> +&iomuxc_snvs {

you change iomuxc to iomuxc_snvs, does it fix prevous error? I saw
brcm-bt-grp already use SNVS pad.

If fix previous wrong, use sperate patch or squash to previous patch if
it is in this serise.

Frank
>  	pinctrl_brcm_bt: brcm-bt-grp {
>  		fsl,pins = <
>  			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0	/* BT_REG_ON (BT_EN) */
> @@ -33,4 +39,11 @@ pinctrl_enet1_gpio: enet1-gpiogrp {
>  			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0 /* fec1 reset */
>  		>;
>  	};
> +
> +	pinctrl_wifi: wifi-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
> +			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
> +		>;
> +	};
>  };
> --
> 2.47.3
>
>
