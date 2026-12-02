Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.69.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796229553;
	b=aR4yD85RM5jn6BFh4IJzplNqRSw3ERhXPC20SdeiFDFdl20vSgx0WCvD4QoSWjWGkDke
	 XkK3K+kXrNnjYd5MauFw6xTp07prKxNm2Fg0iSuPEgb9wQiEUoZEkW6JGq8BcBe55GpmU
	 jF4gy8qDerOUv3QtJSbUwUlbUi/YDqA1MVgIWA6toyA8jDvT3d8mAHgwkps97G/gMl2eP
	 gqPF7xKSMUnj33F4DqfCVqaiNJPlcEVI2ldVnm4ICB+ZR6Wb/Q6uUaAxa4SVAPKzAoAgT
	 BEyaN8aFE8lcD6+NUbFfXAIPMgyzpolnZGPv3JAp4mB75MVOGXD+U5Xu/cHR5l66ycw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229553;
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
	bh=mwoMKG7rDIjijwLYyg6as3fJITlCQS938rxPdMIDaa4=;
	b=5mXNu6578N/nxQ70ggNaANQNvnfMjar2HfJXyroKoxiS3D3vucp4KVT3y547ai5JBZeP
	 PxdNKXVInZCv84oTHS6fmN68BcgilRVxdOI3xw1GeYqjURUdQtiFyAOIeq8UyZfySNKNh
	 I9JktoOiJxFpDC9t1qVkRzTSa/j1eXy9nOncNHtd0oYlkFGk9Z1qOk7Lc72xMDDTmPirl
	 Ctdvo9bUwCYAq7XDTQg2qUAG7Z+TrjTYQq1FjIYPgWofZPr5xa6hVkPv73x33e2fW63N/
	 UkdWirhp2a5wrXE+1L93jAkOgFDj4B4HvYvZjrERVxiMi1xoPd5r7aYenbhaRIAq8rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nNowLZjl;
	arc=fail smtp.remote-ip=52.101.69.16
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010016.outbound.protection.outlook.com [52.101.69.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7198C606A31A
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 16:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7198C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nNowLZjl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z9xTfm6GEQA6kuBbe1LLcLTWmPLAoWRhJSAPhLOBbJhsK1WP+66EbAGk4ve1mthqWyafsPqRNmbe/LnPWuYgIxnxZhR6/oeGksC2/KjlTvdm+fBTLRTJtgcY/PsmSwp4i9zIK7f0IBzVYvaOrDVZA/pRxriuMipOjup/orjnbwn3QpHnNUSj8MrNY0dl3VVE7iK0DhnYl+jC7zY08kO7bsdbVz/JBS4YyciJTBgscntnLTttDNO9fjIvhzGWWcpzi2CBN6A/tYpY3E+v69ZFm4ocjI8kH1sa1UXEG1ZE0J2h54vd5OQl7pGfN4wDGoy2/loW6gs+8l5Id3h1klsRVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mwoMKG7rDIjijwLYyg6as3fJITlCQS938rxPdMIDaa4=;
 b=be2KrLv0III3vwTPwF1FLqkKoIIPdYjDw6VVjWmMtZkAokOsnlxjlLN4wA8+wYdJlG4jl3llUtoiS/xsxZe23m1Jh+FxmwlndWSqR9Pp/tYzzI0/5A58QAGUTEz+NR9BN99QbQyaUVyYJznD6GP9L03WfFkHnfsQ7tuYHjT3R8NSjWHwIWeiS26ib08kOmdswX990BTMC6jGFn7wmtIPckegL4DlboaUK4sk3eRFQ9Law9eAVo13avEViaTclgzD1jIudIng81pit1UD6AL32aB2JlDTQnxQVBCmLfVIIvAqxbf2zQtImYrqYVdJiooTyo+FyCI9OovgLspoHBTsSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mwoMKG7rDIjijwLYyg6as3fJITlCQS938rxPdMIDaa4=;
 b=nNowLZjlCY1QocVqw3cxov27OdztckdwhXmlmxfPOSFe/y309uBS22M3lOjdM2iZrcoA7CdiKXCAD6RoHnh9Du6hExS5p7qpWicnBlBrUcxMxOsynBxn50oyEO1zGOFDLXOkWdiL3l/b8DtrgBbZg0SlQmQ0XoGwnOsE/IZomhldcvnEnsDJySwFuvjvV4NQafR+p9YgXtgNkBY8ECqokS9/6FU3Uwas8UOmRdBlr/u55PWdQkzYSGpKeBvlS1dEwadBU/sPyb8fb3b8WYk3JYdTusGUa8splOhc4jRlQ/wyKmhFoPWER5o+m+nnt+WAY7Yjn0Huc5clKiuAJqkUXg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB407964.eurprd04.prod.outlook.com (2603:10a6:150:418::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:39:09 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:39:09 +0000
Date: Wed, 2 Dec 2026 10:39:01 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>, imx@lists.linux.dev,
	Frank Li <Frank.Li@nxp.com>, kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexander Stein <alexander.stein@ew.tq-group.com>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	Vladimir Oltean <vladimir.oltean@nxp.com>
Subject: Re: (subset) [PATCH 0/5] ARM/arm64: dts: layerscape: describe the
 DCFG_DCSR region in the guts node
Message-ID: <axBJpScYsyU025Iy@SMW015318>
References: <20261126150632.1560355-1-ioana.ciornei@nxp.com>
 <179614690048.3036901.9644747364774654511.b4-ty@b4>
 <u7vt2kjj7iwgfgrdfhisdt2jd45jbbdbzqxc4fmn7bamhtxdoe@2cb6643kance>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <u7vt2kjj7iwgfgrdfhisdt2jd45jbbdbzqxc4fmn7bamhtxdoe@2cb6643kance>
X-ClientProxiedBy: CPAP307CA0009.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB407964:EE_
X-MS-Office365-Filtering-Correlation-Id: ce2a2f32-6d7f-475d-7069-08df5092c9a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|3023799007|56012099006|10067099003|261022105027099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	wBpzGa1VtqaUWlI+Qrk/PnDeOLXJ5A395BqKs6cGK/ts2JWlej0FVGAhQAAfVkGKUabR/B0pIs7kKb+b4za7zhJqTvTt9zw+9crPptACVde7wjNGiVlYkITprCk6Iock/TQ+ELfdaHy1v3hHCKhW5EzurpVcyD6Iv+aDZfV/Y9Z+fmH24JFsok01JwdESnVJtffVN9ym7nGiwdmUj8IcR2VBnlr+a9cojd47UKjTHz7wteoVIN63jKHTNJ+qkmT8/DAyfehWj9M7HtgENnQ9r5wj9lYGcRLMx/8EoC4+itmm9+SYGo3V6zY6YaMJozZeNd/p96HCWNGfzZHkGicoRGLBNth9XJIJvM/LEnr8sOKvQgRGlDwM01xTBlfLkUCK2fnKlOkmvhY3UVPa77enm76eB4SHcxlkA6yRbFTdSE+E06YvXtDhGLyUwS+mChYyWsdgX3NqB1VRpH+fputk6src43Rqp6BItwSD7zXuC0EkXiId2jhzh/MOEzxT/Ba1eHzzwq1/D5YUMJBOX7HHCmZZnoAPn/cpRQsAfK9Guwel7aIEoOmQx75Yddgj797vFEU2nITTBkM65E73s2M5BC6Dq4If3K/MfSSqerar3mov+VihS4RfdsoC8TF6fF2uul8RG9dBvKAByo3hpeLkK4pbs4HcdMkIJJqSCDxCBOM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Tv2JjUklqpjIXUh9Z+zRxs8BGIRkxqP7TTCtgmhh+FhqXhMZsHRN3NP8v4jb?=
 =?us-ascii?Q?XxtiSUSoQxON43rEGInbyBx7FCdUzY3KP6VMWt/2bVa1Y5vASvRWfQQUXOhv?=
 =?us-ascii?Q?dVgZ4IH021O3kjDbHfcvgtAfbwyAoXFqDMUjFuhbpnL0a0DxgXrTYygx+lJe?=
 =?us-ascii?Q?49DRcdIecKAj6br3lQiJVCJ+ydGEgweIbQ4TOb1lR0FF5lsKzU70NABm+uV6?=
 =?us-ascii?Q?Aet4FMVKxjqEC2XYyM/3KLmF7fM4jcJ6eisglHB9xHa+rtdaXVzhsNBEnf1Y?=
 =?us-ascii?Q?l/z4meMIEabk6XMjQQmm3dw5SU2IfBDjhfm6VoD0iTydqXdB5spnrIpps5Fq?=
 =?us-ascii?Q?vW7WyGL4FXSwKcPvV0hs/htoRMQJQTo87AfYEMY+qq68u3dVG28wtfoJkLyi?=
 =?us-ascii?Q?1l/gysZKHsMbNNywQjoIL0WgOan6M1SK7vINpN50UMLhzun9FifGY5hIvOnx?=
 =?us-ascii?Q?NJwXaNSpOV21guuNWGz9UapY1JAzpjDL1wPXr2FPlfBDkKsJV/WerIc3cj6J?=
 =?us-ascii?Q?CG2aTx1RFRNLgAutQ+7JvMJuTuwsS8Ny3fmpK0TcbvLIMUpX+oMoQLTPn2vk?=
 =?us-ascii?Q?UBXUSEYiBdDZ4SnpQeSu/t62VRYr8FgsDIo2KFDlYdOGPRSsKux7UFgpbsWL?=
 =?us-ascii?Q?kaGwUeCHCsrq3gwlPKBrzyLZbIlGzSGYJOmmVEJ7APul7qVwPSS7jgkR9QLs?=
 =?us-ascii?Q?kg/Jsd3b8+qg70raA/j88ABXA0R3gF6dNJYNJwK5eNQ8yDU/8EFV9jG1tjJq?=
 =?us-ascii?Q?9xJdveMk20lINijkG34XxRliAjByyNaOxtw+0KqtEd/ObrzsmoMc0mJDqA25?=
 =?us-ascii?Q?Bo07ogfxBGyk1r5umQtYg3kw/UEKt4tC2ViuHJCPl2JS/wsY8GwKgn/rY6NP?=
 =?us-ascii?Q?d5v1WSaGvPcmr2OE47Cc7zI53GkpDrNxAo9ARkRXVe+LNilizU7EVn5YT8D+?=
 =?us-ascii?Q?5+3rvD5vwuDAdp4Wt03yFsURhb2VDzhu2ydYCZzmr5V3eBN2HApTOpR6ORri?=
 =?us-ascii?Q?1eJfQQjmjUqe2Qhcta2DuSrnIU7yDe5efAxoOdssCLf4++tHcq7PvJxR0iwC?=
 =?us-ascii?Q?yBf+kWY7extpxOB3n4I1NpxiBa/BkyhuHmdwMiQKf2/nUvnopDnxq5LtE19Q?=
 =?us-ascii?Q?9yu7gDUuN15FVThAq6vyfIIZh9pl+ffAenbutJ1npgdpBXxWL9C7sdhBq/N+?=
 =?us-ascii?Q?/l5pPh8M6iTbs00Oxvpy+YRlpz8/8/443iWoHzTtvgGQ3zuWn5f5AZRa9Htg?=
 =?us-ascii?Q?yDgD2hSdaoK3Dh+FWaRwb6S7s42wxC+nBjRazHDGwL6IvvPa8vZRSUMBrdc6?=
 =?us-ascii?Q?hVIukaU52yRiezg/OjTn0t/PJZkXXGAnj7w60H4gdRRcj2tcIq7to0RIlFPc?=
 =?us-ascii?Q?b9Dq4p28eRVkjtUw+ERTqqM82fTtx6A9AlzRsneundbHiydCF0zL8YVk+Y20?=
 =?us-ascii?Q?+zg8q6xXYodKQoj5Vo1HAB/6lSSwvU+ck/O82ylGnmKrqkUb8yID8vk2L2tv?=
 =?us-ascii?Q?Zuuljj3l0vEUu49esTBR17kZzvy3Pobvek3MPQh/J0tCAEYBsSo73EaAFNTS?=
 =?us-ascii?Q?PU0RtqghdoCtq7KtNJiZ4nsvyLnEA3fBiI5Ot8Z2jLCqTFQzpUs0MgzosG7d?=
 =?us-ascii?Q?cN5lU0EJ5nh8cBK5IApGh2goWL+bEI9rpO5ueB+I+oBLw5LXR0yYQ1yYfOGF?=
 =?us-ascii?Q?2xT+6sb7X1f0qpTHQxKBlzCCdD+KP+jzBxlZLOMFaUN6k1blLlfkvDO3gW4F?=
 =?us-ascii?Q?f1yq00GOdTTcG7Vwd53nURZi76msMITAqaO0leEY7zyrKyPELmpx?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce2a2f32-6d7f-475d-7069-08df5092c9a6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:39:09.0905
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F9QbvanfBDkKsI5uCGsnPqySabkCv7ORT9uH30y17Y8Rg9DslUGWN/MGDjFCTJUlNka7ifRpt1G1BBe06vqtbIMnlkxA1pQwetjZE3eDY7imjBErPH56xdno9SlKN2lN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB407964

On Wed, Dec 02, 2026 at 05:08:57PM +0200, Ioana Ciornei wrote:
> On Tue, Dec 01, 2026 at 12:41:48PM -0500, Frank.Li@oss.nxp.com wrote:
> > From: Frank Li <Frank.Li@nxp.com>
> >
> >
> > On Thu, 26 Nov 2026 17:06:27 +0200, Ioana Ciornei wrote:
> > > On Layerscape SoCs, some RCW fields can be overridden at runtime through
> > > the RCWCRn registers in the DCSR space of the DCFG block. The dcfg DT
> > > nodes currently describe only the CCSR space.
> > >
> > > The fsl,layerscape-dcfg binding now accepts an optional second "reg"
> > > entry, named "dcfg_dcsr", for this region. The fsl-guts driver uses it
> > > to apply RCW overrides, for example when the Lynx 10G SerDes PHY driver
> > > changes a lane's protocol. If the region is missing, the driver keeps
> > > working but RCW override is not available.
> > >
> > > [...]
> >
> > Applied, thanks!
> >
> > [1/5] arm64: dts: ls1046a: describe the DCFG_DCSR space in the guts DT node
> >       commit: 9302bd768e0fe298c01358afffa2894dd1e7f0f6
> > [2/5] arm64: dts: ls1088a: describe the DCFG_DCSR space in the guts DT node
> >       commit: b6ac32bdec09e88bd8c9f076d6d74404e1759143
> > [3/5] arm64: dts: ls208xa: describe the DCFG_DCSR space in the guts DT node
> >       commit: bd7988d339bb6f92805d6cf665f4ac9d1ff9aabe
> > [4/5] arm64: dts: ls1043a: describe the DCFG_DCSR space in the guts DT node
> >       commit: e5548abba85c15d4bba4e692af80103055c27896
> >
>
> Thanks for picking these up.
>
> What is the status with 5/5? Will that be taken through a different
> branch or why wasn't it applied at the same time?

Patch 5/5 is for ARM. It will go though imx/dt branch. I already sent PR
for it. Not sure if there are chance to send part 2 for ARM32 dts.

I plan send imx/dt64 part2 PR in this week.

Frank

>
> Ioana
