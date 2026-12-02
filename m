Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232678;
	b=NUdGc6BIQW8ozgy32JBahdsJvFwxpvqKTP9159ge53ap9SaCJ+kb71LSIyflulBxQR6L
	 ZwHe8S5YHp3aPrnElKhPAmCi2ttWZHs5aSvPOph5vGLByR6l158hGAHNFGgOfoDgQWgRo
	 M/ta7/U7+T0db339Yex7bd0C+AnBks8c/+2nBAlPwnKBuN3Qd/Pn2GSxFaECtgL3s4sLH
	 XlJLj/gAHhAnSLh3Wxu2Hs6n7rpUkqQzFCKMvnZIFIeeGIKyfVpuuhpPtKndmWKowKxPc
	 q0w8Is2Eg1u606mDjvP1yblGYQHavr/dXdtp7rc4vIGxzqUB6T1gHcWOP+tOImOlGow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232678;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=h3XCoauCqnqA5TUpw68vhKsAJ6dKnL1T/zKX2grvsrI=;
	b=uy5gx2HRbw8LeIocv4RntMehXb6xIQOiMjiE3th2N2DoNDVbLoEnok1xsP/NacM4pZuv
	 aaZc67VRTetPPDPg9kLepBwMMcFbtmeo4SNPae0ZXizT5RUB04gZjSD9g+zMoUqW0oVG4
	 e+2UgtTa7V8xG0xh3d3fyEJf01MoTBXiMiJB/XEFvM3LzIWUY16YAK8Lez1cUJODAYEtZ
	 nwUkR1aH3hp6n3HSMgcVyYYkm9PNZoP66nfO1eDZ0QIfGXBt47vncO2z7pDAHP0i6AcCD
	 h3pvE8NIkKOzWnaeWnZXzRWLZCyC7fX0wXtKjwNrHHDFU5ZLkVS4jRpiu1sWw7xsFuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XRN4m3ui;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.38
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011038.outbound.protection.outlook.com [52.101.65.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1772606A31A
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 17:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1772606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XRN4m3ui
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qr88dr7XUoYunCh/2ryQKgsxSBNE864gwD0aEapLRIY0Mdp00DXUmrxGLnFvJJAfkO2W+GEiMb/+/UocwKm9YantYR0gtRygyekTH8o2dGhWGLwJ8nNJGD8gTSQl12eSs7bknFeUmKiv6JlmJJp/OJR4xkYkVyfy45L4uA57YjpswSrqTwvMvowFX1PX83ME1cxSObuoJvSqC3a5dYecgbpfL83uLZFD+FWx63oCz3X69+TD8TR/D2j07zBWwnqR79nxFQifMVzR9qPKFachFiWTZlV0SNIuICUpxi9wUwCystZSxGF0P2Eo0IYW48bSPnYAr3CaaX90Cd0yf8P7tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h3XCoauCqnqA5TUpw68vhKsAJ6dKnL1T/zKX2grvsrI=;
 b=TK9PmIhozTmPJQ8pZPKqwKXu97XV47po1cvlegpvaoWxkJZvfsxYrehUJ6TFX33Ta6dIGNPPYgsQZHtnRr488fOd2LegwWymHkHU+Cst0rc6M7BWjnjnXEOkdx/+zilH82ozyrkv6/xragVF1GAp+1ptkrgCZ3JJN1jHFaWZ73LDVLX7US8F/d2sREzdjMq0Si+oDAwth5mDquTT1lzk1umO3tnuxNVSfj/CD4o46/ULHPsA+HX7EgOQe/UWS/QloeMCSL6alOOlqZfqZQDgRyeZyZxPSZwqDdcPz1BzCHjMN/LYUtERZs1fqG2XlTkaYnv/ae2ZMFYutAyJmLT0Vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h3XCoauCqnqA5TUpw68vhKsAJ6dKnL1T/zKX2grvsrI=;
 b=XRN4m3uif/UQn8WLxDPHH7x94LgYFBs9jekG8t22w4sN7tM2giqXo3uGZbjCmPKjabL+v+ZxeTMvmunudy+NiGJJyVmvk2Nj+MIe9JQNwMR0lcc0H614KI2DndQB8q7V9SASuKkBcqwdVu/2izAEVLaeGAFvIGawt791dKFC/8yZp1yT26fAFp+0e/nwZY48rrIX2WLJhf8cz0v/WgqdNXR8SaZyA08yrFNW9y6WUZIF84hXf8F+oLK8TlsdAdKJ/bQL7W9ZRwRDhn5YWpJ3qb21X3kzNF0WbIDGizfkE10IZ6a9BGNoaXmuF/30gmEkZZW/dfC5AcATo9KeGqO/SA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBBPR04MB7500.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec 2026
 17:31:14 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:31:14 +0000
From: Frank.Li@oss.nxp.com
To: Hans Verkuil <hans@jjverkuil.nl>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Frank.Li@oss.nxp.com,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev
Subject: [GIT PULL FOR v7.5] i.MX NXP driver for changes
Date: Wed,  2 Dec 2026 12:31:05 -0500
Message-ID: <20261202173106.4068338-1-Frank.Li@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR02CA0050.namprd02.prod.outlook.com
 (2603:10b6:510:2da::19) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBBPR04MB7500:EE_
X-MS-PublicTrafficType: Email
client-request-id: 484d15be-e336-44ff-80c2-c3d703b4c4ce
request-id: 5e8cb4b9-6cb6-4ac2-a103-08df509a10ae
X-MS-Office365-Filtering-Correlation-Id: 5e8cb4b9-6cb6-4ac2-a103-08df509a10ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|19092799006|366016|10067099003|56012099006|261021121427099003|261026140227099003|261022105027099003|261021123027099003|261102123227099003|261028144727099003|11063799006|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	ztbOjO9u+8/EcZsygP0fhhWqsoa/pRCz1pHnPEm3EXc5n0TDNQwNb8VDtKo1x5c+QBlAmehekLv7S0VCr38ceC1GPTrcss5dKQXt55Xdr3wTalHJD6MygpRMpbtBBzppTQmaRjRB+k39JLOpV9gkRNs2UrODwbhQ55Kr2H4lh+qADvsHEyFIQEret1Zn4ZDQ6sDUAVraOEkj4lID9TqLPBCe1RebCGZ2HveEvlHUE9CoIZ7QXoO0lpQJAYev1Rc5npmwH1ZZxe6td+af+LfykrAno5D9BFJtpc+Mc3qbPG/7TeWvRafhSrdOTDU4Rl5+TLyRiqd5oNtfdjKPUDIrb++EuKw2lcHRIlOqjnz/hOExvUyECp1I5inj/Ix8ZGLgJB8wyvHmQaNCzQNFSRU5VTeU+IHb7KqaI+K0WBKbknuvGZhJjewlo3f4fz7/ZEQRf32C6EYNcZcI6FCINO+eqYCIhNcpRHxBUo63FdKZJP/JzG8EkhI4EpRXjR3vgcvDKFIqA9rsrNrCHAZkUT8x66k6ve/qAy3NSG8Jrq9OjfDklyMHtR1Szabc9KcOdWgkt6ozht9QiNLg4/+O/aKsb+FlK8PEZMMc3GOpWz8CdLQZLq7Pj91Tz8Au8Ct/ggNN
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(19092799006)(366016)(10067099003)(56012099006)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(261102123227099003)(261028144727099003)(11063799006)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hUFMZTxIs+sq2LFYXnUoYechmERWRcMInnijX4lY44Jz0LZ4zNtNb9efQDGH?=
 =?us-ascii?Q?Z1bNKm6FbRlUOxBlUxRGlM5zAap4V4zhv3VRMmjHeh97mloiTmyY1ZWA0uCi?=
 =?us-ascii?Q?EXhqXBo6bVqCGXvHDmlEBIVOrCqITsMNAT2LFY7hb+SnxyqE87wVmvUqBKnJ?=
 =?us-ascii?Q?PSffvulMCl96awCABHY1OGItW1gXz0oUahb5rk/Hy8Gq4XVTNVICWdTywvhU?=
 =?us-ascii?Q?vHpDb9bfrsvRp+nfRuDYuaWSbfS8aW+dW5o1qeopBepRJ4MSn0j4nzsXcsrA?=
 =?us-ascii?Q?bE5qmq8sRA6hALJK/R4iRbYxOUMfGlS9/1aaKoqZPd9ov8jI7UHoidwgGjQB?=
 =?us-ascii?Q?0t3UpkLbdQny2jn/zpJiFmWHF8nA0WR0Z188J3IQhvQwemubyhoG9URKphOx?=
 =?us-ascii?Q?qv/jUTM4vVdhEJwMnXO7zNB3ys+dQBNfZtClKF93f7pTaQl8gCgU1ntgJYpi?=
 =?us-ascii?Q?BQ/dX0bdBLMF7q4yBB60kI608A+jameJfq7FSsPIjQClcCipEZlfn9+9iejj?=
 =?us-ascii?Q?FVCsz7kaovYiMHV78Nw+6By3jnqja94wCvGJTuF1HLuOI4ncCFgPlSCWc14L?=
 =?us-ascii?Q?lcOxeAFwPVMZk8JPafu3pLYudP5YWkKCaTXifkfvHRpGRcrxbR7nExPQ7Cqh?=
 =?us-ascii?Q?VLKgJ2+X2qqCuFwKDC+hQ7DGFoUlrpZmOMQCatMwNiBSDAxCoFHVjcesh2lr?=
 =?us-ascii?Q?vq+24DAxWovuTJyMfe3MpB7y5T7aFXgdykWokw7qY4fqp4UnLtSXZ7aKbamd?=
 =?us-ascii?Q?z3UPcSMRCg7FGDi3jA2l41UxxSS0ZueN/l4Cjp9A4vIMjNvnIN5APDNz/JtH?=
 =?us-ascii?Q?oeFSGNEDZfCzjK6ZdPXunab9mNxZb6HDAt1iLednYeIREf3ZFFJW529fzH/H?=
 =?us-ascii?Q?mHKaBi4hJ0Q5AwvORKM6vbQQiPQBsbspUu06MQk95d3x5QIF7YvS77RXsIyw?=
 =?us-ascii?Q?sFh33jcO2yMqfvueUes4EFJHOhVYG9F8zezDIFgsIRT2U+bvs4E7i8MD05sl?=
 =?us-ascii?Q?f18MYpcaSV0AcBAKMqOuEaeIT/D069rRNSVQedYzT9AVbnG87D6G6ogkKA1f?=
 =?us-ascii?Q?wWFZxfnKJwAP9sFATjpDKw49EOsmWtRp38UV8Tuvu60M2kNkcT0uqfnTs9o8?=
 =?us-ascii?Q?PZDyZS3+7Ep4rjA5leSTg1mMD+nhABkwZG+s9IMAAa59oO2oUw6UTnZ30wAf?=
 =?us-ascii?Q?zHyDhoM/O3R6EGXf6vO8IfjwtAE90tUZTUBXgQ+afjWg8ofbdOrldwEo7bMk?=
 =?us-ascii?Q?qS2HTy1Bzs1WcVDe7OwbiiJL8xUAHsPoRSWTzzd51SQHOZS72KNCJUsIdAFI?=
 =?us-ascii?Q?PL2ldui8roTka2TKThXYpGsoaDcUOWZnT2LP6i12qtnvT5nebjuxXvPeDPHI?=
 =?us-ascii?Q?oL3EgPITAZ2nnZKZ/FXXuCYEDXBfuPLfIRU9f+sAY/6vbQ3F/Ok26tWNgIVV?=
 =?us-ascii?Q?42EAN5mxGJSQHKAcYeCXFpovzocP0k7gs55CCukvKahX8sXzsY/rFSBeDTW0?=
 =?us-ascii?Q?Ck8oLKuJn3oDEtUI2hv/5HywuJci3dFFJfcQZGOZkVHjFyd8hi1BKcW3ZqKQ?=
 =?us-ascii?Q?7BNy8sx633q5o2pQ/d82vYwWg8cacG/y7467dSuWd4rhAcF4eMMnQ4a4FJc0?=
 =?us-ascii?Q?yrvn4se0WHP6PakkDIwo1q3604JvubqcEQ3ekF/hvIldtNAB0avhrvBp4Vgi?=
 =?us-ascii?Q?ZbEG6RR1sIRkyxzm6QQFkxE9cxe39uOZQFiKpf0sZCeufAhIu//q+70rXpQS?=
 =?us-ascii?Q?A0mJa2MhoJhfqkPwAWm6FJrsMY5d4G5TnwJZCwJIo6rGzx3vTIA7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e8cb4b9-6cb6-4ac2-a103-08df509a10ae
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:31:14.6044
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WkrsEPchG9i1osQh6hE6GGI9/EUfWkQDUA2ZHGzfjIy290HmQcmaVSeCdPhgCnntxjIzTTPoCu7oPSYUJHbWWEc99BSG8raf5aJWAqLHmwQLtUKVRhtxkyhNHkGziS7v
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7500

The following changes since commit 52fec895d81d2b587f1b2c43e661509c1276096d:

  media: tw68: guard empty active list and serialize stop_streaming (2026-12-01 14:28:16 +0100)

are available in the Git repository at:

  https://gitlab.freedesktop.org/linux-media/users/frankl.git tags/media-dmaengine-cleanup-20261202

for you to fetch changes up to 4da5ba31eca0f8bd8fccc430eba01d0c936e7d84:

  media: pxa_camera: use cookie returned by dmaengine_submit() for logging (2026-12-02 11:29:34 -0500)

----------------------------------------------------------------
media: dmaengine API cleanups for v7.5

- Use dmaengine_submit() instead of ->tx_submit() in omap3isp hist
- Use dmaengine_desc_set_callback() in pxa_camera, rcar_drif,
  j721e-csi2rx, omap and xilinx
- pxa_camera: use the cookie returned by dmaengine_submit() for logging

----------------------------------------------------------------
These cleanup patches were missed to be pick up by driver owner or orphan
drivers. I create PR for this to make whole dmaengine cleanup work move
forwared.

https://lore.kernel.org/linux-media/20261103153721.1232488-1-Frank.Li@oss.nxp.com/

If any concern or someone already picked at his local tree, let me known.

Frank Li (7):
      media: omap3isp: hist: use dmaengine_submit() instead of ->tx_submit()
      media: intel: pxa_camera: use dmaengine_desc_set_callback()
      media: renesas: rcar_drif: use dmaengine_desc_set_callback()
      media: ti: j721e-csi2rx: use dmaengine_desc_set_callback()
      media: ti: omap: use dmaengine_desc_set_callback()
      media: xilinx: use dmaengine_desc_set_callback()
      media: pxa_camera: use cookie returned by dmaengine_submit() for logging

 drivers/media/platform/intel/pxa_camera.c             | 12 +++++++-----
 drivers/media/platform/renesas/rcar_drif.c            |  3 +--
 drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c |  6 ++----
 drivers/media/platform/ti/omap/omap_vout_vrfb.c       |  3 +--
 drivers/media/platform/ti/omap3isp/isphist.c          |  5 ++---
 drivers/media/platform/xilinx/xilinx-dma.c            |  3 +--
 6 files changed, 14 insertions(+), 18 deletions(-)
