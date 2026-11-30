Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796071883;
	b=CysS0fCpA50Z6oPNgy2auXSM2b97ptq/CQVNhjXsTWY4ylyZBp90LR3+FMAWwiUXjIWk
	 hGLQ7bZj1YRk4EKCn0G7t98lf4CZIRI3ptwHDa1WJrTrWe7GSY/KQdadSPUEPir3fsSnK
	 EzXDe0x1S6THlUTGHo8S0oJXDEJIRjfBTYW8S+/swqEY42rLZ2FPPwGJEKAKtWy7nRGbi
	 2NIzOdrvIHTrfN18ahb8O/egNd7hX+42jk5iAnN8gFEvnLMG1Gfd0i6N69vHWdopdS3RK
	 rWPk3SYKgp9MaEtaRmkLWGLc50QO2/LwT1ZswHy75OaU1iBq04dCkZ16G2F08xVfLmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071883;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=hswz6w83wRaakaEJzc+PPIshI34n3ZaYfqylhUKFmFA=;
	b=edCUDeNH1QCxGqc8gsVPlvDfjlgFmRod1ZL7IADvD8AckNPdFXtP2rRyNz11mN918qLz
	 CRY6L4OYU0G9DU3LMf0Gmp2VI4mUO1l4eM/YkcnbwtgngEheDTKaB46Pvtdi+UwHQn2xd
	 TpTB2FMwfiF6C+XoNm/Dqn0GRS6cpXdBhG3sintT4heQMG/EvO7uvIS7yqhoThAhzawPl
	 AZaBaXghqDQoiqiVlisYh7mZ9TGbW+u0fGiPxA2QtDOVch+wnwqUnpoKOfKXLkGOa+9JL
	 OaiPjQm+3jdxuQKRkAI37VPj4jB0HbrSCRu8qE3BYdZhOcnt7Sk+koDYQpY6S8bBHiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=F7jN5xte;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.44
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011044.outbound.protection.outlook.com [40.107.130.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA905606A320
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 20:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA905606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=F7jN5xte
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rDC6M8bfjQmWVwNj7LcVP4HhnOT/J27EtHGUfwmH82lPTeiKgZGnfzbzwIsJue2Kj2FcLGGnChE4KE2PhHmtQ5/vTTUZRQde/ryagVh74TIEzsPCPrEaLiH7vrvkhqSs2skdFL3Lrc1NLMuK5wpftAhviZpglRDGsT0N+X6y3VQGH2r3bfwL/S0qH/Z91da1tjo7mlqBDVPARoBIRG27J9OT6EUZe/bu0haT+wy6v+9YjjHIK3qOUjWcBcWX4lcblYNBZjHnPLvKcuoClsMfydnmYhyGMUhwdObG99KR1GK3uAVRRE0sKa3s4ETBAg2LCzFOE2zyzm3q82IRUIYqYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hswz6w83wRaakaEJzc+PPIshI34n3ZaYfqylhUKFmFA=;
 b=ckFjrXZG7pn0LCOPG4tT6SqgEoAm/0ghHU2riH/3dmfG1tZj4n9lwC25+AhSaxdVx18eOuVdr8Zr8b51kCZN1usQM3LMuewIXVskOkAmmr99G6ShnFftGCTl8d6sUcx1J3cQIuBeuxXwbQbQPZMqYdWaGjdPm5inbbTs1Ae2NYS7u2yccR27okvW9/jlk47Qz3GcQq7dDmsDIwrpz8z4DRzdBu2nooEdgNLZT/n9EHSG9+ODGgGx100BVldRr/4+hVc6HOeJ0zRoTWmxf41xW5T7xZ/RB8nl0Fk3RUvVnpOfBPCUcsB8a7AaH6JbfUMO6KxVkdgHJy6DSutn65NBRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hswz6w83wRaakaEJzc+PPIshI34n3ZaYfqylhUKFmFA=;
 b=F7jN5xteU4yZTIyxOhy6/UgBSpLB1aXb4fk/Lbv+7N2tnfam7O8ZATuu2remdO1djUHSwRy4Zez0vzZonHYM+qybaLR/MIN6me3/Vsa+dc8mixv+NwLCPPKBBUhpXFsmhnO2uEqKXwND6eOKLyUkACetPBpbGvhtBlPjQKJe1Q7ZgPqE55W0Bp94UgEgRyecQRfr10Je7fJf9R/08eijfD3PTEm+Ha3+asoHLbY7sB8ZnwhfoV2bmGTVqoW/UFTmubdcQp7sZ5mE+CKzv0TZE1Aq5q5Tj+uW9LFqyMxX7A3hl6gDINXTznsBkJCBW98YON/+tiFft6UhrSoicC7TRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PR3PR04MB7417.eurprd04.prod.outlook.com (2603:10a6:102:8e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 20:51:19 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:51:19 +0000
From: Frank.Li@oss.nxp.com
To: Hans Verkuil <hans@jjverkuil.nl>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Frank.Li@oss.nxp.com,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev
Subject: [GIT PULL FOR v7.5] i.MX NXP driver for changes
Date: Mon, 30 Nov 2026 15:51:09 -0500
Message-ID: <20261130205110.2142296-1-Frank.Li@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7P223CA0006.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:338::27) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PR3PR04MB7417:EE_
X-MS-Office365-Filtering-Correlation-Id: 13b03c0f-20df-4521-3f5c-08df4f23af6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	6DWd68kg1JpTUZuklavoncu5mO910InX8GZslQ9lp1bCGGbqCRSnJ3fjfQ659ZiFsxpY0Ir3GiT423LK2lGCW8871K/iV6v2q54XNlC+8KHQ8xpO4j6TAY2BtHck0amAg1M7yvCFT0of5sQKGEt8MARtcku/dWOPBCpX7fPNIoazwz9CvgxqlW2gjGRd0bdrx4Gw4cmsuOQWN3cj3O3GN6jNq8HyhuXeVN8saH/qaThCV18qYKyAobW+CLXyaHiOvUJJt2Nxq/fl+oTVXHzSFMzyuclSUHrKeSkpjL5+/LHOytVMSn+Kb3IYKGd0Hjtmx09SxkKiuE0l91i9o9O9IAQGs55XwCkhpnMcu9bhLtGiPQqsBYJz+Hg0C5wgQJKRKXEu0rHvjQqn8poySYJLsdPNT46KdgozHKe29Y6FfnIUVye4iHVJs/xX/dY+GXHBZ0hEr9ZnffZgU9LIDgICB4Sd1+ZyoZl2o9xDTiZxpde3iYnx62WHgH6ZHS5YZIW3HyALwODfD3+QQ3G9Q1TTTugEGig9L8QRhlije9vQbsMkR6pR7co3UXXncdgQX5zFLPZp5iXbpTpyWWTc/uMq9q6oBL+3TmiwpIoDSQMMKus0CsxQwchwI/P+zC4ykr5G
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ton45vk6jtwH7or+zVpJust4lFgynXhNYDa/6FDwazKYK5Uvf1ZiHIgjCUGq?=
 =?us-ascii?Q?syTVjKwRwMkZa7T5RLKvjkfWMNZGYga3QICxOkcV74k4wf9XGNBDy6fM9yEa?=
 =?us-ascii?Q?uDQYj/RiI4V45A/0MsZG1vF96jeRE91pLx9zKHxrFAvZ7/iyuCAAKUyR3WcN?=
 =?us-ascii?Q?ys07d941UeXaJTakDQzyfvjLg/FiVOjnPoY7+TNotKmYO6KliDzh8PvHrOUk?=
 =?us-ascii?Q?DjViPFLh8nYJCGZHBkD90xpIIanZZn2fffLn5SyoDWepz2IsjVUKy3gjGPBd?=
 =?us-ascii?Q?WHuyBplYg61IcOYkPZrSFMii01WOU5e43Fi00kKDt4EGDFrp+UYpBIbXMa45?=
 =?us-ascii?Q?wXuObmsNgMx/KR0ErdX+cw1tTI6B56Wz0w3S2aBO7Enn3VDwdymhQ0e1GTkZ?=
 =?us-ascii?Q?HjD0Xzt9uL6BGaD8U3qj5SApTjzBWqUGrMqDnsuCRxF2ubIvKlTmLAYt9K60?=
 =?us-ascii?Q?fel7U/oMFvijTxOGFmp2lfBABZTUN7zZ1nSBM3QiKeZgq6omvzmhbAHtveRM?=
 =?us-ascii?Q?klWNGIf9v3YojMELEf4r0mOuEOvrBEZAnTmCCAbpQCKD6b72mSeDAUcGD0To?=
 =?us-ascii?Q?gozYL+70ty/5lfd4xX9W4X5suSZeNQzQtkC00hasfIH/Gcp0Y0FqUOMi98PU?=
 =?us-ascii?Q?5TM46MPjZApevqrentHk0lDemse2odwVo7chNZDzx3b7/0m4co/BukBV8kSn?=
 =?us-ascii?Q?+mBYmx0uBUAQ1B5y0uOUFer7fdbulFav8qRNMzbw/uug6tV0dL/ki0ukZmqq?=
 =?us-ascii?Q?y5Q1aqUAJ9NuHOHyvUUbnqImOGrNG2MjzbeZjVvRP4qp5MxuGC6Ns39vzEfV?=
 =?us-ascii?Q?E2Xr61o5KAsrQKGI451jdhbWNPeseT01aGtAiep6M+Bi6SaGHtZiIA1lvpJx?=
 =?us-ascii?Q?0+tLkAvcp/zCJK+tZxAEwFVXxuqH9olZHDYa87Q0g2R0aVVC1GBLZlA/QMCf?=
 =?us-ascii?Q?p652MJBnux20cbEV3jYOv5e5rMFyDLwB8t9W57JKfh5LvlkErSjBlEjBBbS4?=
 =?us-ascii?Q?/LH4K5REFozno3gNZNIn/NseG6Mrh6jLwbD5Rar3CI/Zatg56FbXq95rpoBa?=
 =?us-ascii?Q?eXkaDp0n6QT7jMA7rx7AKTz0ZeiF4BXcOqyYHp/LHsOK7gBMC2FlOvuPPJdv?=
 =?us-ascii?Q?5ML9AZW7Apm+SUp1pgKsrf7L/Ey5tx6Z+ysPQNfmRoNGHkYky9GRr83DvRmy?=
 =?us-ascii?Q?syBcVRqMzCTD5ZJFpwCKhJW+AA6D4uChFSTqxi/XCn1pckuc4C2Dkp3kEm3i?=
 =?us-ascii?Q?gh4D9fZY9jqbkyt8IZoCckQbagQLE+CDCqJlOUPSxgQJv41PwdUOCaMT5O2I?=
 =?us-ascii?Q?0gLveG5fPV6cHsGVeuyKJFs9Kayf+KFFEPk7gzOxe4DbfeE5/nWq5MCfa9Cc?=
 =?us-ascii?Q?M68FDoOtpNw6T+YASplhwJZ8zj4UB18mEcYcWXq1vUAjGeStlOUWUnCSSzYJ?=
 =?us-ascii?Q?ABVtWxqU0wYXgb7LjbacZ48PMpk3/KbuLueV22MPguP27Uw9aUkcW7MCzUrA?=
 =?us-ascii?Q?BwFCOpMgOlSfFSjPrxTmEyue+TU6ghqSbAr3qtQpWVf9wU/fJyhfdK0wRiCL?=
 =?us-ascii?Q?g2r6InggrBLzQjZjyWZtXZu7DasY7Y4deiLn3T3QpThduAlM9oaAAMSsJNAU?=
 =?us-ascii?Q?SPgn5OIEiW/lO6SSFymdy8esQkVQ/hf5bR+M7fNJorRp9rcxm0B2NyY7YbMi?=
 =?us-ascii?Q?Ny/yTguMjbmx0u0pCFsFK12x1Fco3wRg9Rf/6OuzMJyYZqghu0q/2b/RIORE?=
 =?us-ascii?Q?BWfiXcIDIjz8n5XI5C1GhMNDgHJO5/cPkoPrkMsnRhPpkgad/dv2?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13b03c0f-20df-4521-3f5c-08df4f23af6d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:51:19.6404
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: heJ88B/mFBQyuSC1I1HUosGFfbwAoEF7S8nimPNWrWIb7KAFMf6MVABdSCB/hu5Sp9Xt7lBaTg4Wi6fP506ID8qJ72koPmvKqDn4FZQdKDLpqvgK4o+pnl6oe8eDjklj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7417

The following changes since commit 0b19af378cd5004bdf6bfaf7b3809fbbb0711a9b:

  media: i2c: ov13858: cap analogue gain at 15.5x (2026-11-30 12:41:44 +0200)

are available in the Git repository at:

  https://gitlab.freedesktop.org/linux-media/users/frankl.git tags/media-nxp-20261130-2

for you to fetch changes up to 903845c5753cf8b60ade7f01f7b5c644a75b5f5d:

  media: amphion: handle debug runtime resume failure (2026-11-30 14:26:53 -0500)

----------------------------------------------------------------
media: nxp: updates for v7.5

Fixes and cleanups:
- media: amphion: handle runtime resume get failures
- media: imx-jpeg: propagate encoder command errors
- media: mx2-emmaprp: return failed buffers on bus errors
- staging: media: imx: fix coding sytle

----------------------------------------------------------------
Avi Weiss (2):
      media: imx-jpeg: propagate encoder command errors
      media: mx2-emmaprp: return failed buffers on bus errors

Jiale Yao (2):
      media: amphion: handle core runtime resume failures
      media: amphion: handle debug runtime resume failure

Raiden Horner (1):
      staging: media: imx: clean up line wrapping

 drivers/media/platform/amphion/vpu_core.c        | 13 +++++-
 drivers/media/platform/amphion/vpu_dbg.c         |  6 ++-
 drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c   |  2 +-
 drivers/media/platform/nxp/mx2_emmaprp.c         |  4 ++
 drivers/staging/media/imx/imx-ic-prpencvf.c      | 13 +++---
 drivers/staging/media/imx/imx-media-csi.c        |  4 +-
 drivers/staging/media/imx/imx-media-dev-common.c |  2 +-
 drivers/staging/media/imx/imx-media-fim.c        |  5 +--
 drivers/staging/media/imx/imx-media-utils.c      | 54 ++++++------------------
 9 files changed, 45 insertions(+), 58 deletions(-)
