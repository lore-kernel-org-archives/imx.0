Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797045214;
	b=F9WhWL5cKhRDKVHH5Yu3rnLGh31mkTE3hkck+XjUfCfcZHUdpoRjaHwNi4jjrIxyBxl2
	 aZJ09350x3LaXnm7zudvytZx3J6hCz97iZOxbX0R0Oiizrx/vAC4EuRNsBKFCCB88TdUl
	 OiHg440Y2j11zG0A5PUtCKAL7OoEBOf7eKVO7MpAsnGjI4DxZEQsdP1qVNm+QjPtDgTdf
	 GURsVvUMEcZRDXtaR3xfsWOhkX3jnJVwHa+oeARvP/C2XT1yr0xHTZt4S5kstv28WGZIp
	 kVk25NQSPGBG33ZkCIBm8GOvAzCXjn6VwtT69UWXgO5iPzw58Gp7PYxesJG/r2BMo2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045214;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=2oXmlnJ2dP33kFCF1g9cQeLmsOoobZTvrBcsGvRI+F8=;
	b=nfdn3D5HMDxub9buN2gc5dvI7qnQ6BUpDTFavLjFPlFAjsXioDHlcr5NRorIn9eKG7Hc
	 x2I5yAI6w9pvRbLsv7uB8AYJ8nbbDt9MbwcomhMZ+VHJK+SBWgOADO6i2AZ2UoRt2F24I
	 MuIGn2uNZc9N/sb7tYp/e79ada4vECFoS48PU6GFJprd8xBbSLBgOA8MBpuDKdGhrXKQM
	 T/5lApj56/t04tBfspLvV1OQCTZu6aggghvmMx73NEmmlYyZL20fK9fatRFW0JIrguaqH
	 CEK+2latmsI4HCUpDg0jjTWnc2xNk0OqiZQUVshNsO2CC+V3fgWeGQE/MN4yDSDfCnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UNDTK1tj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.31
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011031.outbound.protection.outlook.com [52.101.70.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C3F606A334
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 03:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C3F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UNDTK1tj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xwKBQhdQAbBfY4UdP1mRZrfCWWjM1+GMIikqOBglx4+VinM6CNTcdcyOuW6rkz9YBOL09vqyBbzWnJ7rxTKOijNQIJS/yF/rbEf3AOhImdqmGbYsOWJI/o4tK7TjDCTF+X4x5j0YMiV11WYX1D/ZXjDMvN6FshWQAu2RdvtC3emEuSzHqT0k5Dx/APs8HQQqvCXs4CLlueScNspXyGyoz71AGqXkInxMd3wM+IFydmZVrrfgJF64JUSddDdmwqbLfRn6DkztyQOYVVsELeUUFgsrEElg24DsxI4cUyUkGnp3gZVBvOg0vOKq1+BQ3UmcUoFyXPmncdPoZBBR67kLlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2oXmlnJ2dP33kFCF1g9cQeLmsOoobZTvrBcsGvRI+F8=;
 b=xsT0SKPONqa0hAck1tg3NF6XbEC9EB4SUh1yBQhnjp9HJ+l0QPOzl+CGpIttPKR0M9DTCBSbmDUietO+aT3z2dbza6FrvvjfP7LKNvDn5PFlmq6Xa632ZqJRhkm3Mc9dGMP/8Tf/n2UDNQ8WsRAmqGkJ11HmSNjFYFsvkTvuzDJLl9tzEbD1F1kYdcSMWG00v1eadCif4mfMLaKhqAXpP08sss+361f9JZc9wrV24PPKqWUMhdyYS7sVI0UDPy0/nnCSkNEMtQBgS+S5eYNkndNZW1iEYOICkLUflpvF0f4gUvaSDMzZ1ySiWdnUJUXEluvtXUrQx8sbQqIpHgldzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2oXmlnJ2dP33kFCF1g9cQeLmsOoobZTvrBcsGvRI+F8=;
 b=UNDTK1tjgzklyCpUssNfHB4gDG2cOa3EPG+Mh+VhQcUA6kwnhDhzQihTu1Yriu7AGxbIaBpLzSEcl47pxW85SYtL1nBe8fCVuYQ9CTnfWxErHUGoUANOscw9zFyIu/W9ez0yNOFRsAjn/f/bQOmNVCTWjqfugePmZyMeqnlzrVuE41Gbk7q0iQbRB8NQc/4xJM8uTXK7njApCFk0+V3++5jLK2tk3xu89CklrJeNkdmDGFfN1s7DyVzI8CpQL3zatKiVF7gSF5e3JSw84ytOmwMQSDEj4MajFYV8Spf84mZ1bDj06WX/tYd7iNI202cn3xMjEjzc8Y+t6D4BjGmZDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com (2603:10a6:10:1e9::23)
 by GV1PR04MB10331.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 03:13:28 +0000
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb]) by DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb%7]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 03:13:28 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH v1 0/6] arm64: dts: imx-verdin: Assorted collections of small fixes
Date: Sat, 12 Dec 2026 11:09:51 +0800
Message-ID: <20261212030952.1489585-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261211172456.218207-1-francesco@dolcini.it>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0049.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::13) To DBBPR04MB7883.eurprd04.prod.outlook.com
 (2603:10a6:10:1e9::23)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DBBPR04MB7883:EE_|GV1PR04MB10331:EE_
X-MS-PublicTrafficType: Email
client-request-id: bc163673-491f-4c0d-b466-01010545086b
request-id: 58e52ca9-89a6-460a-f641-08df57fde49e
X-MS-Office365-Filtering-Correlation-Id: 58e52ca9-89a6-460a-f641-08df57fde49e
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|19092799006|23010399003|7416014|18002099003|22082099003|10067099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	JialeChyek23cq0JIJ+tQ5OgfXEymG0WpcgiHt0KLUw/EI3f7fSJe6d5oCQvz6DimBAET0SWz6G0jbSwKx1t30Uzqx6+d6DDxoltf8fTGhzVJgGVuAgvCWDl8GF3I5qZi+KpLbAMrkFO8Y+D8qdvtQMDRb6McpEFxXKBIhL0lsazMAXN5F1ZPNRqxtFExEVDnf1XzeL9er0UBfKmsq1BS7KwpcWOrjRaQ2y32Q7ZcE+OwN4h8MPjd+mlF6cI9nvjmNbxLcJfNa07JXIKUqgTGO0ifnu0WtNgdoEkCDSeT6Uucs/q7PBkOQrawj4/Jgh8Hgg5OapZU8nnjidugNYNYKzNiXoNVyh8rJlFGBhYQiNWZE0WTe2B+jqreu2Y7Vo4OAUPS0DpNRm6XX30mfAkDfk5WsLOaueqNrweHxLujmhe9OFJ0nA0HAEoJEx0lrZf9hKF6qjMUpE0Wmyu8oOciX65BTJsB1iasH0la6l470KrfJEzZytjRdJzf8ivvx5IFumITjmW/7LMaJFUKkt5LfCqtTrMFS9PqlUov5uOHeRrlR1y1OdDl1YJ1TyZhwEG4Pqa8Eng7kyLWtY14/d7m3WAnD7xLMXoBm5zVvbKSmAQACTHicOWZW981QSR1t9SSYvxkV3C+IocZeMPhKwWhu2Gjri3sZDtd9AgGp7FPlU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(19092799006)(23010399003)(7416014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EgqHxzS6GyFK8AGLqEHCu2EvIipKPDMoi2pOPkcwfjZoYcFnsIWcgs/Yi7Qo?=
 =?us-ascii?Q?roJX6L6TsHSKrLnKTyPmZeYcMVGeLt55VnkY8Z23WLXf/UL18/QPA0l1csEz?=
 =?us-ascii?Q?fwGa0wfyDg/aIepYH1nvd2esZ9+hIUys0sRu4UPWV8heudZAsX8zsrCyq7/5?=
 =?us-ascii?Q?Efa32mFB+xHzqROx0WKvTi63dCG7Ipswe1UHtrd0mHJOTkXjdqaKil8JZtrP?=
 =?us-ascii?Q?e4gquTB6kF5thV3Zb8KT0yYmL/LlZII9nO4RVxmaVwTd9/AmBSp0g0+tdDOu?=
 =?us-ascii?Q?D9tAabeltyh698a9jiJ7cyyG4XhimQaksIP7xyHV3Mhs+kQATequ4/kZRbAG?=
 =?us-ascii?Q?iFgFVtIVDIJ+nJndMYH6CkUZl3+9ZPFfa+J7nXDLe2VzagvPj3gNJQA+f24R?=
 =?us-ascii?Q?y1IRoQJOLBon7AAavvapDRsaAj0ace8UxoruYSW4k+Li4yNJRRUYAPjvN0mo?=
 =?us-ascii?Q?FSVVoPj/O/i6lg6+sXeHO+Vvwo0EF2ANjGwmX0oyBlskNyuRolTa7ivTHwvT?=
 =?us-ascii?Q?NZIxfJSKulenq282f+UW7S7uHlZPn5+4rlgAUBVjBEOSloAfKh8r6pWc0QY7?=
 =?us-ascii?Q?3Fk+Uex0VP4203WpAGPKNHbUpZgj6nldRk2GqtTAXVMvcZszJRSchdwD00Ws?=
 =?us-ascii?Q?eebzFjf7v+LGwNIUNp/0jiAjteNjh0KaNpP2M9KoqFgy2X+bnL1wVIyGbOPz?=
 =?us-ascii?Q?AeYPxu/7xPP7zxaLCufiHDG1FXE/j6oQK1TCw/E3h6L1kPAyj9mbeiWV1Zn6?=
 =?us-ascii?Q?qlzodnaQxweks+2t8t7Mv9r1w2YaCg1BdN817t5AmOL+OlM4Ae53gPhg8nWh?=
 =?us-ascii?Q?LsPQLiCe4XoHaFeadgXlVh5zucWl8olUWkpq6IfnmR1hpAznPwJZVL9HZ/d4?=
 =?us-ascii?Q?Xd0VM7SkK69jXC+TDT7nvFxYYpWXwFprk5Bl/yVdY/bARzckmF5Tmevk7U/X?=
 =?us-ascii?Q?12kRxwse9/0MAxdvX4WZ4OQFEAKza4xsyveHKSfO4Q/DEcfbPWfPyxWZsvN1?=
 =?us-ascii?Q?6cGvsvpPzAMbPvETubkzj+1Yc0cNYu56eeojzjqPKmnHJjmuNmZjsU7PMDXe?=
 =?us-ascii?Q?hEOp9p7g4kDfRNs0nw1KfQzhwm9ecy4h4Z0D1pPTXOOqZUD7luUE5L41g9AK?=
 =?us-ascii?Q?JY64/WBbmdOs8uImjNuaEDMxmpj/p48g6aE22T7EVjLKxA8zMWRDKHwqhK3N?=
 =?us-ascii?Q?rKg9jcu6yAOMvxdbFEtNxB8TitCr+qB5UnFQCqMAQ6Pxlhrm5A5A3xpSe7Ge?=
 =?us-ascii?Q?gLzt9FW8UtBJuT/7Vs4PWosRH8Pv0x4qHhxXlC9hN1GjP7PR0RiQReWO+jOz?=
 =?us-ascii?Q?PApSo6NG09G2Cmfgo87lPoYn0s6yZrsiAxTauAcXn2lL/U4uvNxVivpbwpQV?=
 =?us-ascii?Q?JiMhzLoUxu+q/CfnoQrGfIo5iorDhyTnIgPCHLMS1ZARRubfI3H6hkFzhmw0?=
 =?us-ascii?Q?JO6H7ISHQuSxAkdFvy+zx3Rp5wUADxLlfu5JBVGk0BE+Kuxy/mILHBlwbY47?=
 =?us-ascii?Q?EDtmBVBoQR48XrPIlOvyLZZH9Vs43hMDc1/DBWNAw7Pe/rIpZ17000NISjwF?=
 =?us-ascii?Q?DfC69Cr966wxnbMJvMs/7pYe5TWkIIhqshik0wGV291XcQjCoxpxhI2zHnh+?=
 =?us-ascii?Q?2ppmoSY1UooxBmQitjIO4vj/ezBnzqBPQvkKj2YzLzL5xRn21p6IMXST05nM?=
 =?us-ascii?Q?c1/iQIvFdk7ivv5kPmaYyZJ/JrJrthXtZ3IJX0o3ZSbHRvMUv50lmngjRLyp?=
 =?us-ascii?Q?92RWhGuGZ04DtY/Vl5O2tHPqLxqeJfAVYhNijHt6ImP1Dv1iyLQd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58e52ca9-89a6-460a-f641-08df57fde49e
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB7883.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 03:13:28.6153
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IKPSa3g+BzlvR8Khcy3nS7RaADgp3w+NoiozycRUCPDYMm/IdEJUv/oRpTGXhrUxzCz7w/1xO1gcV7vSCzJq9wq/0y6E7K2i+KrUjezxeeaTTyQHgppXghTwUgLXldj6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10331

On Fri, 11 Dec 2026 18:24:48 +0100 Francesco Dolcini <francesco@dolcini.it> wrote:

> From: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> Assorted collections of small fixes and cleanup for Toradex Verdin i.MX based
> boards.
> 
> Francesco Dolcini (6):
>   arm64: dts: imx95-verdin: Fix Zinnia UART_2 CTS GPIO pin group name
>   arm64: dts: imx95-verdin: Fix usdhc3 200 MHz data pin comments
>   arm64: dts: imx95-verdin: Use lowercase hex in CMA alloc-ranges
>   arm64: dts: imx8mm-verdin: Fix CPU core name in UART_4 comment
>   arm64: dts: imx8mp-verdin: Configure the ETH_1 PHY interrupt pad
>   arm64: dts: imx8mm/imx8mp/imx95-verdin-ivy: Drop unused mux.h include
> 
>  arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi   |  1 -
>  arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi       |  2 +-
>  arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi   |  1 -
>  arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi       |  2 +-
>  arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi    |  1 -
>  arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi |  2 +-
>  arch/arm64/boot/dts/freescale/imx95-verdin.dtsi        | 10 +++++-----
>  7 files changed, 8 insertions(+), 11 deletions(-)
> 

Reviewed-by: Peng Fan <peng.fan@nxp.com>
