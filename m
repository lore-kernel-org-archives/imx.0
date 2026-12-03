Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.70.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796314363;
	b=sW6PUsvuGcocfRgrvNWGnEH5g20j4fKLRHTYHNFBVcInWFK25N9PGyhgQlMubvsyZwm8
	 vIYDrutAsvEwu5AwsRd1z+47MQm4aYfdWiuVovhayUvXy96T7PaLVMisNxJGMxm51x5Ih
	 rDToqsibIfMbcgoFdDgJ5ExIYq78GNx6lDkO5Wal/hklraCE1/7eqk/qwvbcQr2DfskRF
	 gj0fTx6VjM8YeQBzdNe+mV8s1wLyGHkFTKheSOS6pZas9kGNLeXFU//oB4YTUDFDnnqgI
	 hmMDlHgA2c40ilKpXRgbWkz4p0RYkhdsu69g3gj3YXOx/vBieyHCAh2tqeBpynKuRkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314363;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=qt1UVkID1/F5ntQtfbvnF0FUMIfdJwEZMmupRUsIFyU=;
	b=Lf1FmYm38Qv3nnn6e62fxqatqGfGhtTQi7D9nI6AwWkHjFc76pnIaDFxaVOr2OU56QsA
	 lHe8LpMoyN2Kl6owGxrqEi1LohUev6e4H2jQNurhPKp9af1puvnYL/v8nVdOg9ZlbBKkU
	 4nfQvezw8/RDeCbuw+H4lmWzJL3XKNNl1URTk0ljug17KZLMVenQIabHBVGxN3AGassyi
	 29SVcJY93sxhB7M+z7GHEMC0BcIDtrDWuEZLTK6bz16lD3Chx6XruDjAUkhMWw646VTpi
	 zYjc1AIxz3D4mkEkm8jG/IPA+BEeFPYleoLrpqgB8ayMR6bqxjc7Q9UrFQFP1rIeeHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=edw5cT2V;
	arc=fail smtp.remote-ip=52.101.70.54
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011054.outbound.protection.outlook.com [52.101.70.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C48606A32C;
	Thu,  3 Dec 2026 16:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C48606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=edw5cT2V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KU3AwhsKJe7Jmxdl1r6QUs/kpY2cHB3PDQDlAm6TgRW0aRykAsO1XnyAa2yE8mYagUB3ttbUJRV/BSaWflaGYIxZb0KcZSqReyc3hZPc3By4+ij2H0I8FvI8icxW2c9MMFDRxEF8Jz70ezjVG/nvZ69bVRmymjam6BeKPypgCmXodXNQ9A8GHAOIvGF4zqwUJ82lSZwsYV3TyLgEWmug9EQjhLdwWvuihc5NifrGYb+03TMgEGbL5+SuskIEJOfqqIk6L7dvfW96Z1dwQxTDezJS68JIIqIvcTD1o7bxatNM2HbVNrgcktBzMC3DRKKLocEersQYGghc/CdG7Njjug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c57YZo6+OcCKpsSpCPENnGohaWtlJOdZyNcuhRH3UWY=;
 b=yb0VEx3UmgpPsFBCrD0QI1VRzkLAuFNeJCC1+pRy6yHgz33BmUnGkiLE0fgYqoK3eaGGpP2PkJMOmwAhzrpJb7fFUN7F8ZhPvYo9fjyEiip+Drh5hq5TP4wq5pAe33hUI/ZdN6xiraZXOSLIJtSRq2ljb8Qvw6FA9hXy7AXyGvTuD+Aq4yD97DSSt75xUaI+9LOIEgtEo8s0ggdqWPPMe/q9bWK14y/cqEFfAu8PpPYuvRPz1kEbLAKDDtiqXtNgamCnC0g5hdTvUXs8wgkvxBge5jKIEQjzb+LPNiKcA6dJ2PPUFa+P2IXy+AASx/MfAA57E4qxDVA7R67Y7K9yiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c57YZo6+OcCKpsSpCPENnGohaWtlJOdZyNcuhRH3UWY=;
 b=edw5cT2Vh/Mm0ZcFFuGujief9pYR5UpE7zt/7U/5h+gSdnOSNu3G4DlJzC4unqNfW0jF3i1sJqeAK1AVcfXBXzW4kUI9DCwElznq59PA5XGpcEYZzjAqOuGTOqHjHCtfWw4WTlqvOw9QzkH27mu3h6Pxn+IHCQOP9Gm1czVQIobK7AxfwpE3tTRVaKVegDCWVJEHRXnztTlf8plOkfl5Gq/CZ1c7kymQw3drmsissL5fEljRNE1d5tNXe8brpfuoyBLO+DGEDgX7MgybwAosIDPzOqLzXFPW7TErUJPVkAH/NgeTRUaczlQpgEgCY9eAhYk4tULx1Hk8ogoY1yKPjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS1PR04MB9700.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 16:12:38 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 16:12:37 +0000
Date: Thu, 3 Dec 2026 10:12:30 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Benjamin Hahn <B.Hahn@phytec.de>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org,
	imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
	Frank.Li@kernel.org
Subject: Re: [PATCH v3 2/6] arm64: dts: imx95-phyflex-libra-rdk: Add
 phyFLEX-i.MX 95 Libra RDK
Message-ID: <axGU7r5wwxJ8kTvR@SMW015318>
References: <20261126-wip-bhahn-imx95_upstreaming-v3-0-a2bda009bac8@phytec.de>
 <20261126-wip-bhahn-imx95_upstreaming-v3-2-a2bda009bac8@phytec.de>
 <sashiko-outbox-235805@kernel.org>
 <aw3UIQKHOASh-qcX@lizhi-Precision-Tower-5810>
 <b62f71cb-678a-4455-aea2-ec9a2e558f38@phytec.de>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b62f71cb-678a-4455-aea2-ec9a2e558f38@phytec.de>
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS1PR04MB9700:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7d129347-6529-4da0-ae08-92214e25b01c
request-id: 22d26631-6cae-4df4-7dc8-08df51583f88
X-MS-Office365-Filtering-Correlation-Id: 22d26631-6cae-4df4-7dc8-08df51583f88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|19092799006|22082099003|18002099003|56012099006|10067099003|261028144727099003|261021121427099003|261022105027099003|261026121527099003|261102123227099003|261022075727099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	uKKkjWuTefBdryuYKWhdXnEH+97B/r1odkPDEKKR9fSLLGTf4OWt9NGLxpreJ5OyBNsboSkKEjKUnSH3LN52SWeELLG5Joq1y0hmMAmGDBUINsAQRbBHY9aih5ITWSL2+WgUgCLTknFEwdhpcA2oKmBh5+sJ/2JTjmetvoT0dMSTOrVsvJ1eRW59cd55EjH2ZNQJvTGhJ9BgNhFgFhn2E8zD59qrKgRCJEbAV8x/goMLJj1Tw0TwVVOXvtJy7aDO+o4EXeF2+XOmuothJ8KvzmWcmf3JmxQ8L+Ei1U9bZ78CVXqx1ktHg/cU1clkqBn36O1ZSSEzzIlRHZqmqSfjxKZFg0AGE5wkMh4bw+81A9g917e+A7Es07dxOHxc/6KOJIJnTHffEyxhIKDZPCUpWI4Xiv/BdaIFOV3m3StZphQMlODbgLzL5KD3B96zl7TFx9Tns0HE9ELzujZ+vfqx6Ma695UoXt8q/7Vh5DjiN4AHcB3+VnXFsfqqK+Xro67dmoGVn2mcmACJX6C1j9w4RmFitC9zHMFOOHuNLS1cUfRDrZNglZGA4g3aV540TsLqXYXbyg06f2YQFx5D/FuaXpxiijv9d+DDIMW8cqhbypI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261102123227099003)(261022075727099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?WldjOEb5o/0GmMGz9C4HdYP/0wzXtxK5q7U64wO2w5Gldpx4GJ+Cmbfqtz?=
 =?iso-8859-1?Q?dFIYPewe1V86nxtBTB1uUQ48SUxhFakp9y78up6nbU/4EK5XByBnGIB/yn?=
 =?iso-8859-1?Q?5eN9Uo4X0YApZcgBNAniM1cjVGyopboUpVcKs1iPTZXBROv7qa31w6pJNm?=
 =?iso-8859-1?Q?PBHPGgh0O9FLEbvOQXHWfK+/kgW12gsy2umhWChS9qYfkiMGkJ6cQvTTlY?=
 =?iso-8859-1?Q?rtfmlP3CEzgMJmRmfOpHDpT6VSeiKsHHaCr+zaC+wjmBxllu2B7HWcHb2u?=
 =?iso-8859-1?Q?mdUtYlQVBwEBv33giB6Xs8QnZQ4UIg2Y9DTI7+oaQtNzu+MPAxsWRJ4pMD?=
 =?iso-8859-1?Q?JqBUEV90hEMSZEN9EXGbRnlekX13uhgvieJqcu2J/WVsobf5pyWe1yhiWB?=
 =?iso-8859-1?Q?fc3c6QHiO+NjzYQQ2by1QTsYNvtsWXzzQtNtgRmZVo+k3uaT1790bZaJVV?=
 =?iso-8859-1?Q?PfvWqUEKRFUU7cfmmM/t9RtPezRVzgmuXiMUwOqkfZ1O5XMKrT6zQAVE5+?=
 =?iso-8859-1?Q?qZPOrztSVUh1opQICCLdEgIN4PYo2HArmnulf1456KlrOoJDWNoTr/+sGj?=
 =?iso-8859-1?Q?DjmN6BW6iq/3rr5ScRsBMF1qIDBYbvgfeYONvxuV8oz9w9W0IxSqJ5eS67?=
 =?iso-8859-1?Q?+kbBttjHLz3L36fbuQiGk8idWqvlynTkFBHcN5yqIzm0UXJPMt3WP8emfI?=
 =?iso-8859-1?Q?eBh1bRmfN139alqNAFsYjFjBnwujC7aIW2h11/hQYy88/NWeQMGOeXoSY3?=
 =?iso-8859-1?Q?1bX2TzprryTFtr/MFveck8BauiWD67jvHaJlAIE3N734WN2HUVcNDJD+Bt?=
 =?iso-8859-1?Q?GUEhHzEC/Zz7FNKcnTw7Ig9JHTVuml/vc0HJJl3aEpJ3wt8lf4P2uHFedS?=
 =?iso-8859-1?Q?cImhEsI46onFNHDe0GoDtcbR46LOuqW2GnW1gb3K6DvEjsZK1PJ3YYDD1j?=
 =?iso-8859-1?Q?5S5YMc+RcSuy1ImbL/Pbmohar1bOd4t/QsaaLiq+u8lhtKEd2H0tgjEZxI?=
 =?iso-8859-1?Q?tFI20m5gono1PL9BqMjGV9f0sT1csJ6djUdHceSM0rvUiC/rWxPfS3e1Ob?=
 =?iso-8859-1?Q?sAvzwUtc9r7o8Go4diBvqiQjQyrEhj9bG9DhgyE2wNW3ZiepcX71eqS6Ka?=
 =?iso-8859-1?Q?eYrK3poMjv8T6vzwUXPLe3vH1pNrXoYIBLd+ieGs05by9Wrcpvlooiz0O+?=
 =?iso-8859-1?Q?hOpaJ+3vFGjLBjjfZa3o1hIWZivMIVO1/mWtIwdHozhCpfSbJVXU63GLSm?=
 =?iso-8859-1?Q?zy/CubvHD25CYF9H0mcesWsA0XnmraRyAKTaD6FvPv7b/EfmGwkazOvsgU?=
 =?iso-8859-1?Q?75vT3mwFrMcDOw5TscNpDuH728FRoPeLmCTbRoC6lkNVieHN9LbUIzs/zW?=
 =?iso-8859-1?Q?8N0+brDXo/Qodb/Dg7p4eAWKtj7mb1KNIOjwDzzh6JoyPGIJTXpDftRaE6?=
 =?iso-8859-1?Q?TkkuJ75350MkvPZoQXvQsqgtrtnl9JUTrmi/cat1pw3Yh0L/vUKSNHc74D?=
 =?iso-8859-1?Q?Gf5kf28aUyZ5LAZM/j0HwcDlF+Inw1lVBB+KcPcNz5nVdHJsV4l8G4Pju3?=
 =?iso-8859-1?Q?fKCNqA9aAlNi5Wx8FRe7dNwDcrda4Xzw3JJGROEpn7DzYjGyHjmwDNSyd2?=
 =?iso-8859-1?Q?fme8rITtZv0LTixsHM7Emn0/p+XptBCjHzpJk/uLGqeENyE1toB3jDtjU3?=
 =?iso-8859-1?Q?KyuLYV5c9RqUzOGumj/SAH8HZLyp4EGskQ0r+8t25WqosY+0kBsdGcyruC?=
 =?iso-8859-1?Q?Td+gI0YDNfcweklm+RNyY5VttdQuTXPXZg59F7WtME6d9wtEVLZ/ppSkD0?=
 =?iso-8859-1?Q?KcPtU1th17mr0mTBntSvItqsKQfkwJSQxvOhbiBjhhmDnBjOSOAy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 22d26631-6cae-4df4-7dc8-08df51583f88
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:12:37.7216
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: akpQRdm2d13yMrbZFmWcbSOKM2OgXNg6LbdXmAepl6C3hnIoPmWvR00HLpbKyaHBsjvNoXsGBz34yRMKyYwLIZk/hPt7PcyZ0X4EHvdc/L733BdE1OA7ZMQnfnherCxZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9700

On Thu, Dec 03, 2026 at 04:34:00PM +0100, Benjamin Hahn wrote:
> Am 30.11.26 um 20:53 schrieb Frank Li:
> > On Thu, Nov 26, 2026 at 03:33:12PM +0000, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 4 potential
> > > issues to consider:
> > > - [High] arm64: dts: freescale: missing OF graph ports on M.2 connectors
> > >    disable radios
> > > - [Medium] arm64: dts: imx95-phyflex-libra-rdk: descending
> > >    cooling-levels breaks pwm-fan
> > > - [Low] arm64: dts: freescale: custom aliases in
> > >    imx95-phyflex-fpsc-g-som.dtsi
> > > - [Low] arm64: dts: imx95-phyflex-libra-rdk: deprecated clock name and
> > >    dummy regulator
> > > --
> > >
> > > commit 344d2e7761b7f7fe50aadecc9f7055eddf8720b0
> > > Author: Benjamin Hahn <B.Hahn@phytec.de>
> > >
> > > arm64: dts: imx95-phyflex-libra-rdk: Add phyFLEX-i.MX 95 Libra RDK
> > >
> > > This commit adds devicetree support for the PHYTEC phyFLEX-i.MX 95 FPSC
> > > Gamma SoM and the phyFLEX Libra RDK baseboard.
> > >
> > > > diff --git a/arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som.dtsi b/arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som.dtsi
> > > > new file mode 100644
> > > > index 0000000000000..2611f6ee5a1b7
> > > > --- /dev/null
> > > > +++ b/arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som.dtsi
> > > > @@ -0,0 +1,746 @@
> > > [ ... ]
> > > > +	aliases {
> > > > +		/* FPSC alias definitions */
> > > > +		ethernet1 = &enetc_port1;
> > > > +		ethernet2 = &enetc_port0;
> > > > +		gpio0 = &gpio1;
> > > > +		gpio1 = &gpio2;
> > > > +		gpio2 = &gpio3;
> > > > +		gpio3 = &gpio4;
> > > > +		gpio4 = &gpio5;
> > > > +		i2c1 = &lpi2c2;
> > > > +		i2c2 = &lpi2c5;
> > > > +		i2c3 = &lpi2c3;
> > > > +		i2c4 = &lpi2c4;
> > > > +		i2c5 = &lpi2c1;
> > > > +		pcie1 = &pcie0;
> > > > +		pcie2 = &pcie1;
> > > > +		pwm1 = &tpm3;
> > > > +		pwm2 = &tpm5;
> > > > +		sai1 = &sai5;
> > > > +		serial1 = &lpuart8;
> > > > +		serial2 = &lpuart5;
> > > > +		serial3 = &lpuart7;
> > > > +		spi1 = &lpspi7;
> > > > +		spi2 = &lpspi3;
> > > > +		spi3 = &lpspi4;
> > > > +		usb1 = &usb3;
> > > > +	};
> > > [Severity: Low]
> > > Should custom non-standard aliases such as pcie1, pcie2, pwm1, pwm2,
> > > sai1, and usb1 be dropped from /aliases?
> > >
> > > Devicetree sources only allow established subsystem-generic aliases, and
> > > pcie1 = &pcie0 / pcie2 = &pcie1 also conflict with the 0-based
> > > linux,pci-domain values (<0> and <1>) defined on pcie0 and pcie1 in
> > > imx95.dtsi.
> > Please remove all unproved aliase. Krzk is cleaning up these.
> Will do.
> >
> >
> > > > diff --git a/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk.dts b/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk.dts
> > > > new file mode 100644
> > > > index 0000000000000..0f44d7f99707d
> > > > --- /dev/null
> > > > +++ b/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk.dts
> > > > @@ -0,0 +1,576 @@
> > > [ ... ]
> > > > +	m2-key-m-connector {
> > > > +		compatible = "pcie-m2-m-connector";
> > > > +		clocks = <&rv3028>;
> > > > +		i2c-parent = <&lpi2c5>;
> > > > +		vpcie3v3-supply = <&reg_vdd_3v3>;
> > > > +	};
> > > > +
> > > > +	m2-key-e-connector {
> > > > +		compatible = "pcie-m2-e-connector";
> > > > +		clocks = <&rv3028>;
> > > > +		i2c-parent = <&lpi2c3>;
> > > > +		sdio-reset-gpios = <&gpio_expander2 6 GPIO_ACTIVE_LOW>;
> > > > +		sdio-wake-gpios = <&gpio_expander2 5 GPIO_ACTIVE_LOW>;
> > > > +		uart-wake-gpios = <&gpio_expander1 13 GPIO_ACTIVE_LOW>;
> > > > +		vpcie3v3-supply = <&reg_vdd_3v3>;
> > > > +		w-disable1-gpios = <&gpio_expander1 9 GPIO_ACTIVE_LOW>;
> > > > +		w-disable2-gpios = <&gpio_expander1 10 GPIO_ACTIVE_LOW>;
> > > > +	};
> > > [Severity: High]
> > > Without OF graph ports linking m2-key-e-connector and m2-key-m-connector
> > > to their host interfaces, does pwrseq_pcie_m2_probe() leave the M.2 Key-E
> > > radios permanently disabled?
> > >
> > > When pwrseq_pcie_m2_probe() binds to m2-key-e-connector, it requests
> > > w-disable1-gpios and w-disable2-gpios with GPIOD_OUT_HIGH, asserting both
> > > active-low disable lines.  Because neither the connectors nor pcie0_port0
> > > and pcie1_port0 define OF graph endpoints, slot_pwrctrl_probe() sees
> > > of_graph_is_present() as false and pwrseq_pcie_m2_match() never matches a
> > > consumer to deassert w-disable1-gpios or w-disable2-gpios.
> > >
> > > Connecting port@0 (PCIe) between the M.2 connectors and
> > > pcie0_port0/pcie1_port0 in the base DTS does not claim lpuart8 as a
> > > serdev (which only happens when port@3 is linked), while connecting
> > > port@3 to lpuart8 in the Bluetooth overlay allows btnxpuart and the power
> > > sequencer to deassert w-disable2-gpios when Bluetooth is enabled.
> > Please check this one.
>
> LPUART8 is also used for RS232/RS485 on  the Libra board and can be
> switched with UART1_BT_RS_SEL. When the port is specified here, it will
> not be exposed as /dev/ttyLP1, which will lead to RS232 and RS485 not
> beeing usable anymore. That is why the ports are not specified.
> And for pcie, the imx pcie driver seems to not support this properly. There are a lot of error messages appearing when adding the ports:
>
> imx6q-pcie 4c300000.pcie: failed to power on pwrctrl devices
> platform 4c300000.pcie:pcie@0: deferred probe pending: pci-pwrctrl-slot: Failed to get the power sequencer
>
> It seems to me that I am not the only one with that problem, as in imx95-tqma9596la-mba95xxca.dts there is also no ports given.
>
> >
> > > > +
> > > > +	uart1_bt_rs_mux: mux-controller-uart1 {
> > > > +		compatible = "gpio-mux";
> > > > +		#mux-control-cells = <0>;
> > > > +		mux-gpios = <&gpio_expander1 14 GPIO_ACTIVE_HIGH>;
> > > > +		idle-state = <0>;
> > > > +	};
> > > > +
> > > > +	osc_mclk: oscillator-mclk {
> > clock-mclk
> >
> > > > +		compatible = "fixed-clock";
> > > > +		#clock-cells = <0>;
> > > > +		clock-frequency = <19200000>;
> > > > +
> > > > +		status = "disabled";
> > > > +	};
> > > > +
> > > > +	osc_mclk_gated: oscillator-mclk-gated {
> > clock-mclk-gated
> >
> > > > +		compatible = "gpio-gate-clock";
> > > > +		#clock-cells = <0>;
> > > > +		clocks = <&osc_mclk>;
> > > > +		enable-gpios = <&gpio_expander1 8 GPIO_ACTIVE_HIGH>;
> > > > +
> > > > +		status = "disabled";
> > > > +	};
> > > > +
> > > > +	fan: pwm-fan {
> > > > +		compatible = "pwm-fan";
> > > > +		interrupt-parent = <&gpio1>;
> > > > +		interrupts = <4 IRQ_TYPE_EDGE_RISING>;
> > > > +		#cooling-cells = <2>;
> > > > +		/* startup 35%, duty cycle 30%-100%;
> > > > +		 * polarity inversion does not appear to work
> > > > +		 */
> > > > +		cooling-levels = <255 166 96 0>;
> > > > +		fan-supply = <&reg_vdd_5v0>;
> > > > +		pwms = <&tpm5 3 86958 0>;
> > > > +		pulses-per-revolution = <2>;
> > > > +	};
> > > [Severity: Medium]
> > > Does configuring pwm-fan with descending cooling-levels = <255 166 96 0>
> > > and a pull-down (0x51e) on IMX95_PAD_GPIO_IO26__TPM5_CH3 cause the fan to
> > > run at 100% speed during system suspend and after shutdown?
> > >
> > > At cooling state 3 (level 0), set_pwm() calls pwm_fan_power_off(), which
> > > disables the TPM5_CH3 output driver so the pad pull-down pulls the
> > > inverted fan input low (full speed).  Because reg_vdd_5v0 is always on,
> > > pwm_fan_suspend() and pwm_fan_cleanup() enter that same disabled PWM
> > > state on suspend, shutdown, or unbind and spin the fan at 100% speed.
> > >
> > > In addition, pwm_fan_probe() starts at initial_pwm = 0 and skips enabling
> > > the PWM and fan-supply, and pwm_fan_update_state() assumes cooling-levels
> > > is in ascending order (`if (pwm < ctx->pwm_fan_cooling_levels[i + 1])
> > > break;`), so writing to pwm1 or pwm1_enable corrupts ctx->pwm_fan_state
> > > and causes pwm_fan_set_cur_state() to skip thermal state transitions.
> > > Configuring IMX95_PAD_GPIO_IO26__TPM5_CH3 with a pull-up (0x31e),
> > > PWM_POLARITY_INVERTED, and ascending cooling-levels with a non-zero
> > > minimum (such as <1 89 159 255>, as on imx95-19x19-evk.dts) keeps the fan
> > > off when disabled and preserves ascending state order.
> > Please check this one also
>
> The pwm-fan is tested and works as expected. The levels are inverted on
> our hardware. 255 is fan off (if the hardware is cold enough). 0 is fan
> on full speed.

Looks like you miss PWM_POLARITY_INVERTED

pwms = <&tpm5 3 86958 PWM_POLARITY_INVERTED>;

Frank

>
> Benjamin
>
> >
> > Frank
> > > > +
> > > > +	reg_usb3_phy: regulator-usb-vbus {
> > > > +		compatible = "regulator-fixed";
> > > > +		regulator-min-microvolt = <5000000>;
> > > > +		regulator-max-microvolt = <5000000>;
> > > > +		regulator-name = "usb3-phy-dummy";
> > > > +	};
> > > [Severity: Low]
> > > This isn't a runtime bug, but there are a few devicetree binding and
> > > cleanup issues in this file:
> > >
> > > 1. reg_usb3_phy defines a dummy regulator ("usb3-phy-dummy") only to
> > > populate vbus-supply on &usb3_phy; vbus-supply is optional in
> > > fsl,imx8mq-usb-phy.yaml and VBUS is already supplied by reg_vdd_vbus on
> > > the usb-c-connector node, so reg_usb3_phy and vbus-supply on &usb3_phy
> > > can be dropped.
> > >
> > > 2. fixed-clock.yaml deprecates node names not matching
> > > ^clock-([0-9]+|[a-z0-9-]+)$, so oscillator-mclk above should be named
> > > clock-mclk.
> > >
> > > 3. &flexspi1 below repeats pinctrl-0 and pinctrl-names already defined in
> > > imx95-phyflex-fpsc-g-som.dtsi, and the dt-bindings/mux/mux.h and
> > > dt-bindings/pwm/pwm.h includes at the top of this file are unused
> > > (unless PWM_POLARITY_INVERTED from pwm.h is used for the fan node).
> > >
> > > --
> > > Sashiko AI review · https://sashiko.dev/#/patchset/20261126-wip-bhahn-imx95_upstreaming-v3-0-a2bda009bac8@phytec.de?part=2
