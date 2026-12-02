Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232966;
	b=iA69878poDECuLIXjhySd3c3ZSNTzmxK6g7iwwO23ESxwiuTDGLLpi5CGqjKe/orPraB
	 hdHEEunnrMm9lxyeGOlxScCUUE3UmMOKkdrLsNGci6gwJROBCE9TX5GpkDSTAFz593VxD
	 PQRdzGLMMnl5kYSiA625uzdKKxmZAro3cSQdZM7xgHughZAN5uUkZh1fvfFMUzAfYydk7
	 zFMhyGK3FO/jgdykFrv9DU2rS6q+VqVKfOcF8L6FSvc69x3ip7osIkuyM2wyftqQfbl1Q
	 5AK9B4Iw0ewR2nKx+qR8wpprIyLhlR7nhSjhutJWjdQ7szK3J3XIb5Bln78C1V/h/ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232966;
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
	bh=8h8y+arEUH0FlCz29vmx7nHbaskJUzhqi3FO05tBZkU=;
	b=Yo/U6HXq/Qc3JSxovKSZbKciPC9o1Qs/srSEwNIUhjkUZa75/qMX1rX5pqwNmtr0CNIQ
	 NXtDdV5xCKVenCtq6ERGDjqaOz6s0FobdmIqFRmVGtrmNteY20iVeqi9SJuPl/fZYVSs6
	 XUk1qgjR4KEEKxNsMn2/Q2L275/z83mp4Y6m5kvNzMMae/xCYiVUbrHK3NoCIvC1nyVRn
	 GJMOmzQFoXr719oLo0aSDaFpKjm0mm6dpqOA/58LD1LzfjvSR6IxpuS0a2IUs8QJLHY1b
	 acRjFQJJxtapspZ/bHNB9XlEIrIUiBUCv+ECcM77NMgSE20QCnBD9ZgymrxZvB1X7xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cxwZSTem;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.70
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011070.outbound.protection.outlook.com [52.101.70.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E645A606A325
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 17:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E645A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cxwZSTem
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HOu1T/LqQgq3By8E3NSMSzi2Na1KiO/PsTAwu6b8f6xRnM2i2OuCVMA8sE8XcLrL+Rk7/phiF82Gw5GXPYP1kfLzUz51w75JttwcSPNG4r0Ni/HmsFQltI+FkXNcAGBH9mV0SPBFUIBAOQFeBwyJKlEdfzVc91V4s+PWAIEvLDQEAeqi6aEVHLvOt3celmU5Zxa6PNZsajZbiWcWm71Gf3TNMeFI1g0nd7lSZKs+UPjMHmZA2IyNEXkEfftqjQkUngm0XytBt67i2u9Fw0LxiuLEjSGBdszLAM6izaR5lF8R4oZ7ArV21Zx9v3gsVBnXoFatDSgneoIp7ee/CpdlNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8h8y+arEUH0FlCz29vmx7nHbaskJUzhqi3FO05tBZkU=;
 b=KMptrGyFDaH+GmEtu+KZMnT5QoabM0A/hSC4YxWAGiD9oqYG4bE9JTDki9o1KUAV9RHfFOMl5IpZBh/8oHeUdyB5At5vYSP8kQr0NJAB/cIj3zUFh2JTschGO0V9Y8Pf6+0gW+HGxG73AEkpsX+hi1GrNAX4iRPZX/wAVo+cs1GJVIfSF64UQyYfSFRYvRjX3e6+QK+TjQqRDpH8RyD7O2981BygUZ9bJtEIfLWeHbi6FQPr/6RNw/YVzGsbGVHTsp037J780Y8ihkIUyDuNjCmYMWuTygrii39XM+mXUw/qn2rwY8Zo0xNdQc1vlMXRIPthfxT7htn9xIO+d3Ow3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8h8y+arEUH0FlCz29vmx7nHbaskJUzhqi3FO05tBZkU=;
 b=cxwZSTemGDnRkMJID+RYPcCtTVrjK27UHktww53Jv0rTEo3PaHk5Q+l/OwSyEKeHM9d1e8wzIeeUUsxdUCBtQg9dndaAODnOpWQ3g1iH5n9MyXkS4SPiodw3vRX6xel+ZaAZq8ZGQ/FubCrTmsSAvd4242siCwqW2Pkuz1CGshXqSSebiWGAilRWfUDsKoFfAraKb5xxvjSrzYUFrCGjGQ8Cx+mrKVm2EccPKlhVUMETnXqvpHawKfxXGd2cwonFSZmEBEcFOvgAuWXiUgD4yepJGocH+WOiJ/oN0v4N81iYwZu2PIDCZZ7UCChcz99tK5kWPkwEJFUwmCckuQ7w9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB7506.eurprd04.prod.outlook.com (2603:10a6:20b:281::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:36:02 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:36:02 +0000
Date: Wed, 2 Dec 2026 12:35:56 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Hans Verkuil <hans@jjverkuil.nl>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [GIT PULL FOR v7.5] i.MX NXP driver for changes
Message-ID: <axBW_CHOhrqtecue@lizhi-Precision-Tower-5810>
References: <20261202173106.4068338-1-Frank.Li@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202173106.4068338-1-Frank.Li@oss.nxp.com>
X-ClientProxiedBy: PH7P221CA0058.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:33c::28) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB7506:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cad97a4-6f00-432b-4c87-08df509abc6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|19092799006|10067099003|56012099006|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261009223027099003|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	f6yKap+EXd/cS8G3RoSabgI4w1GMiihbsIJQnC7JgaZeCXlSVNA/9QYCx49Af8pdoULv50ga461c+9Wbb2NdlCfBS/nXDoGEpWFUpxn4Ll2izC1b0mhxovZNL2rBxNC/ph4cj7zQYbkRiRlYEawGZSZBdAm+vZpAfUA9PFQCXhbfhnuq2BIHITnYjyJtk3sld9yKoP6z22JyJekRFCK9fixZqzcxt86nNGs08CvYQI1oVkgemuf7CFo5HlwxDP8TSOhettWhAx+bghslqRQZW3Dy2xcD/CrfhOpeNjXLIaoo+g1AEGNPYHwu4juaMEi59C3gbXdcZ8Sw4l0wv/2381h1W1SBxsVzqe0Of+NNI+Zh7UJGLSBqRnZzaaWqx2qGmJfr/h/B/oclI1fnYhps+CdpSAjbg3aF7rokZsqwaOF+iuXTZ2AZDSifG7xoyJgtBEyEY0y9r5gp5rTLOBpXgbEDdP+tNZUnjyQREtI/wpSgEJI5cbiyWJvYdVoEaSVHXLUPNhqcPN+UG0WfK3r7P4NBV76Z/CRKyfkYjTuXOLBPXDrJGBMtOIAuC02u0kY48XUi+DwE2nf3PampIoz8LIwrmrSHHlqXtIXVBWQmEfypSSQDRMFVKAcYkC9GEYPG
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261009223027099003)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CczOBVdxvzm+Ocbbi2x8E2SozXK+SNEIh8wHkHKlft6H1Z4VQV+yY9lkj21C?=
 =?us-ascii?Q?b78MKl4N/kQf+Zabh/8hNlwDOzkcKjIsc5OwNW06R6nkC5B/Br18lF2X+5tI?=
 =?us-ascii?Q?xesADzUNuEpGSuCqP7KDRIrL7R+pyaE/M2Ce5qZUm7DfMgjAKjvMJg/Y+PEG?=
 =?us-ascii?Q?omKP0Sj7uq8Di1DwJa1C1gneWxwIeUbvGJz8ZrHA6Tbvu1cCbgy/NJ+ztPUY?=
 =?us-ascii?Q?Cois3gDmOgMM7CAeIv7BU9S+k0H+P+O7nbSwen9nU4e+vMUwuYLq15bJGhRQ?=
 =?us-ascii?Q?AaorKfGO/937pF0userSB9g+zgSkq4vH/8ZHPhCwJIcp3oZ+kIbNKhjtIziP?=
 =?us-ascii?Q?G4A2J/aNaQCyssRXclzQJXZVjQtSBaBLvVysEJgeA3ZbkGQenw3AgBPsT3dc?=
 =?us-ascii?Q?IGO0tjb9LyAQSeC6CaUoCIcbKlzDsjwzDsU1CQPGum08eMeH2V2ccB18Ybe+?=
 =?us-ascii?Q?pyOIMfBOQ+Af3FWPiSnNnnULJRnzieWXKYVBf+eWsw9WNTkRQbefSFsKyEnV?=
 =?us-ascii?Q?vtyQKKFULkxZDyIMGcU2J5GhjQOXyj2Sk6ZnkMxQfNdMB/CZ5uVy0f92aTlM?=
 =?us-ascii?Q?bvdcis0zA3Ve+eripldS2lJ1WBc+7tF99x+z2Qds53zF3WEc1/JMW2f40FFT?=
 =?us-ascii?Q?guPtYuNfLRKB5gWtQ25cu2dZf9+Cs/UaP+lb6gkEp7M0dF13DDOPdkBq3nev?=
 =?us-ascii?Q?kBxxNVNRGhGe6W28VzTPZ3GHJn0mxw3OBO1Tr4G0hbO3ymEAyvfnox789O7r?=
 =?us-ascii?Q?Gta6GbaRWMovGC94e8GDQC+vFbmKAXGhm2aJbd/fhI6Jq0j6w5VoT7fsHSmA?=
 =?us-ascii?Q?j7eoReY/4YkavkxTngP8c66flw5HP7e3W6LwgaG8T8N3SPrl1tzHM7UIxxoP?=
 =?us-ascii?Q?wjozOQlHfMRed19HEcclmPIvaeEr1Mw2hdOrLLvdZbnkofwE5FirldIjyKK8?=
 =?us-ascii?Q?8rwU60ExLQjuiKxVrcshEgbT4gEwkyBEXYIPV7K/TLo+I4E3yc3WKo+39Fsc?=
 =?us-ascii?Q?NT4JVMZr5Ki1hxzX/oS3nTPl4010IrkFWxdLA3vP6NLNz3LBxCTJSW8w8Fpd?=
 =?us-ascii?Q?/JTJAYN9V81anQD3idgaV+1AbCXNHYWwSVjc9bU+fahGLxpM2Cmrx4tStEX+?=
 =?us-ascii?Q?BSi+hfc7Xp6PtTiDKvsQA9H7Cg5DzppLNORxmkWBTTtlkOSHkOW9qZfLKjNo?=
 =?us-ascii?Q?fjq+fSyRDolT+zcpgnxv/imK2bPgQ2CcsZl8HBN3cwvqiecuSRKvq8qZ4PSr?=
 =?us-ascii?Q?VbxITt5Ich9WwUV+koREqiv0YwPXKAdXenubSGhe94rF2L9yhyhE64D4Th+y?=
 =?us-ascii?Q?eLXGIVekf+ufdcfzaPxZVSESq3JyNkjzFrB2nno05tI2s6gH2D1FAfYsq1sd?=
 =?us-ascii?Q?pW0iKNETOqQi4b4zzUZ9YiWJDgMROIhOpgB0T0xb2MA+TWGgK5P+9xv0ipb7?=
 =?us-ascii?Q?6G1gYjOWV1HuZg7ryG4oMxUZZHSIzd+Q0VWg1UmfUGmO4y3GM960WjxD+4XE?=
 =?us-ascii?Q?tMe7lNi+7dBMTlNniMAe1nnx33Qvef81XsZX3saA1ygwbYsSlzSAH0LiOHsn?=
 =?us-ascii?Q?HjiKCJuI5IIGBDAl2eq85ZIiRqURN87SkeywbYt2zLZmwytRX+2I6/EIfyf4?=
 =?us-ascii?Q?5XUW++2lYR37gh00/tILV5kmict6ate4iXMNEdag0bepMdW6mAsOGbdOHiTS?=
 =?us-ascii?Q?JNNFue5um0CvESDT1HjbD8z6XjlXNbPbbkExlUs3m2G5zHso84O7b7WVjPoc?=
 =?us-ascii?Q?uGaioDScc+9XV1fZVx/waeAU/6ZhamEG+WsEQgCYOJIYiiR8OY2N?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cad97a4-6f00-432b-4c87-08df509abc6e
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:36:02.7369
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /Yxd4OcvoSz0NVTjis4syVtx2atqDtIyOkxCiXtMGAeeDEET06S3jQZwQBpHRkkJef82wcTUECtAClVYHLTGi6mSyXgbUCjSbMEqtPTmjaSKKHAFtjMT4+YnFtqZAGFD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7506

On Wed, Dec 02, 2026 at 12:31:05PM -0500, Frank.Li@oss.nxp.com wrote:

Hans:
	sorry, subject is wrong since my create pr script problem. Tht other
part should be correct.

Frank

> The following changes since commit 52fec895d81d2b587f1b2c43e661509c1276096d:
>
>   media: tw68: guard empty active list and serialize stop_streaming (2026-12-01 14:28:16 +0100)
>
> are available in the Git repository at:
>
>   https://gitlab.freedesktop.org/linux-media/users/frankl.git tags/media-dmaengine-cleanup-20261202
>
> for you to fetch changes up to 4da5ba31eca0f8bd8fccc430eba01d0c936e7d84:
>
>   media: pxa_camera: use cookie returned by dmaengine_submit() for logging (2026-12-02 11:29:34 -0500)
>
> ----------------------------------------------------------------
> media: dmaengine API cleanups for v7.5
>
> - Use dmaengine_submit() instead of ->tx_submit() in omap3isp hist
> - Use dmaengine_desc_set_callback() in pxa_camera, rcar_drif,
>   j721e-csi2rx, omap and xilinx
> - pxa_camera: use the cookie returned by dmaengine_submit() for logging
>
> ----------------------------------------------------------------
> These cleanup patches were missed to be pick up by driver owner or orphan
> drivers. I create PR for this to make whole dmaengine cleanup work move
> forwared.
>
> https://lore.kernel.org/linux-media/20261103153721.1232488-1-Frank.Li@oss.nxp.com/
>
> If any concern or someone already picked at his local tree, let me known.
>
> Frank Li (7):
>       media: omap3isp: hist: use dmaengine_submit() instead of ->tx_submit()
>       media: intel: pxa_camera: use dmaengine_desc_set_callback()
>       media: renesas: rcar_drif: use dmaengine_desc_set_callback()
>       media: ti: j721e-csi2rx: use dmaengine_desc_set_callback()
>       media: ti: omap: use dmaengine_desc_set_callback()
>       media: xilinx: use dmaengine_desc_set_callback()
>       media: pxa_camera: use cookie returned by dmaengine_submit() for logging
>
>  drivers/media/platform/intel/pxa_camera.c             | 12 +++++++-----
>  drivers/media/platform/renesas/rcar_drif.c            |  3 +--
>  drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c |  6 ++----
>  drivers/media/platform/ti/omap/omap_vout_vrfb.c       |  3 +--
>  drivers/media/platform/ti/omap3isp/isphist.c          |  5 ++---
>  drivers/media/platform/xilinx/xilinx-dma.c            |  3 +--
>  6 files changed, 14 insertions(+), 18 deletions(-)
