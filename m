Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690637;
	b=Xj+2h0Y+2RMJUpbpnIk5QBY2R7MFLIT4o8+L8R59uArVoqdNb+JgE5i/1L+eKpwnjAO+
	 o/LChUgsKT/ase8/x7UGJpQ4a1GKUK+o/OZpRelG0CtgMwWbShvn4XiBWKC2nWVPym512
	 CZfYs7qPeX9SnUOhWsgB064r0Dmjm/+6R6DRApxKyZo4aPYA06xRaMMXXqPtHV2m+75IO
	 +Qpj5Phfxhc/8ap5riiieOSxMhCCqUc0/nYsF3CQZCmDw0/SkteI7Iv5YqH2BAu6mpwgB
	 jAzot+u/EvCwoCnqXSyS7WiJ7f4WzaX76pFKgVH5CToTjFq3uTjuPnL87GdFC84IE4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690637;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=qSjr+XbkAd7y9jC4COjBRF0bPo5OdPKN4tNgrUEUM9M=;
	b=nykLEtGqIiGPL0GumZWQZXsAioza4ZzKNOZ90Ny1aUzfwFYe4+BaWAbhD/TMj/v7GWas
	 s4C7+wYc2XTuDT8dAwpiCy/LH7pZro/tCjC//kxkrA5MzOUTZlVShTI0iDiUQVHG2oDPy
	 oK539Ein+kMVyvSqeKd33k6HUlElUcJc3Wuoc55BB03Ek9da6Z8/CFLfKZ8h4LozyTgXm
	 0wrmCJx00ch6UzqhSI5442ZTR+i6+9ElwSZmvY0ubxliekAKy95C9JaDhZQgeMSVyohEB
	 ERf2n/Q3SpCHQf2r2MAaqpyvnkfYEaIilt6k+NHTVU7CnYnCB3R0hZPZhzGxtaod9SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=i3rLEWxO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.104
Received: from SEVP216CU002.outbound.protection.outlook.com (mail-koreacentralazon11022104.outbound.protection.outlook.com [40.107.43.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E238960A2607
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 00:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E238960A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=i3rLEWxO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p/iacAenCzkyjfWP84MzT2fRxIqzLQyMF4L7VCmCf0wZhHblnltFJXUymHNTc3v+A321bq9xNMYpaTvvtewYAU8kyWAiwx9XlAGbaxAk4wQf3CiRUC7UeHyODvgWdPbzhs3tv677AWv0gF8BoYNTL7UH+mX+1cG+5sA1iwUWEOS74lCm1fWqX3TuW6P6Si4bDRb9ZMJlH8Fi/MaMY5JAqDKLbxv+jtR9VNlndy6ncEbLcp0w3QJKzpLwyj1hJg/XzqRFmdRhaiwKFg7BA5G+UNU0Ne1NZWM47atflBz8SXJ9mZKV2BHiNSmgG+8ldkxcHNLGZhc25yA2eXAzJB8Wkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qSjr+XbkAd7y9jC4COjBRF0bPo5OdPKN4tNgrUEUM9M=;
 b=CauUbx5KPVAcf0AXF1ZKY2XS1cilsB+cRMVfhUeNMTRS3N0PCXiSAGXseBd9WsqHfJhcmOUf8N94oYgwTXzUh9fK+VHxmrEcFB6RMo8Dn5FAkezjXF5ItoHkOgl7U/1rSfqiNDvGFD4Wc3Q3DMxWvGayaqizYSkforH4RxfODyrd5ip4FQlZIfv6ardRU8wI8ZgDTpoil+/mM37mzymRW2AyJiPJQESp1a4Ajk317LM0thLKIi0c9bYOqAhqC5/HlwbQS1/NAD0Q3Q/2YsYzuwbqyX7vcJwDqSPv/8QgqMwnR5U0bh1gRjUi5267VtGtBoWeURhObY8Xlp6BLOXMrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qSjr+XbkAd7y9jC4COjBRF0bPo5OdPKN4tNgrUEUM9M=;
 b=i3rLEWxOOGh4Zh/h2a9CtHsCGa/7HjZQFWBp/uNo4gRzRkDL0N1iOatuhxgKlfGXg7FSm9SwXtyHzJh/DbThB6TYn/b/n+ENE5tU3K8M4UKL6ZyJxYubc7Ded0Zt7q6RYHabLEU8c3gIIGqEZrONzLV3+KyOiV8Em62hsMYVrwFp7rqzvSTSEdEdPLS3K/yolwaauKVWNzGNmftduszjVckaST5YQpuPMA0lcK48LBgV9UpNRoD3IWFKP4iS/4j3Jz7LMDKokb8sdifkp6dtwpICYUxT0Lk+CH3ZhmpG8ociqJwHYJRo47nE9TQ5I3jeKt+RH6C/5LNDVXz/fC2jCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM (2603:1096:101:1b9::8)
 by SE2P216MB2851.KORP216.PROD.OUTLOOK.COM (2603:1096:101:28e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:43:47 +0000
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232]) by SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:43:47 +0000
From: Nas Chung <nas.chung@chipsnmedia.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	lafley.kim@chipsnmedia.com,
	Nas Chung <nas.chung@chipsnmedia.com>
Subject: [PATCH v9 09/11] media: chips-media: wave6: Add Wave6 thermal cooling device
Date: Tue,  8 Dec 2026 09:43:21 +0900
Message-ID: <f3ab8eea516504ab9e527ce22ef8ba812f2ecb8a.1796632836.git.nas.chung@chipsnmedia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796632836.git.nas.chung@chipsnmedia.com>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0139.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::7) To SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:1b9::8)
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
X-MS-TrafficTypeDiagnostic: SL2P216MB2441:EE_|SE2P216MB2851:EE_
X-MS-Office365-Filtering-Correlation-Id: bba1ad3a-fef9-42ab-0f4d-08df54c451db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|52116014|38350700014|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	lVg1gH+COVyUnmjhQBa/55oG+RgA+O0rWYZnteUW6kcfaGYBuTjSSt97YIG8ATuTaJLHpsh/z6LHIfsxUqczQT75eGFq2C7fHYO1M6BaEk2/vzEs/PvTnkJKDMVZ7iJqPUbUJMj6KDGlUvfybZK564Xff1EJwwqjsqCIm4EOd1GX0vM2nNVvpKUO9GDAK/SKMZTmQK6hdYhJ3zTwEclP8IpFkaeqz59pFgoQ1YdX39vCUZakGKa8F4QPJTds55ngli2d1hbfQGynb6FXN47UV2/MjuvtxIt9npEtSHbgqv1VR9q9UBmVeMd0d6nsZmsYXU7XqV5ks1yVvab2UWXiYKNMjBqFIN3JDIx89i+UCQJhSEQXPRPLFTP1ww5jnlB5qw1jr0633dFeRdGPv0J7mUIRkuzI3vOSgr3HRTWsFt0KQAi8BSrZ5O/9XBJXtH3XwOLNJYDFOgPeSwiervHxpIWcl3MZniG8gTNGioS8Fvp++rXHKp4579F9YwY6c/dlsnLiLowv4a41xWEO81hXNrL2pXaVGPAWOK+a4mDThaT67SO2vVTeHhprv4nBbiszmVuA8yjTbARRRB0D3IIpXWy2Cs7Kfjao+jd5CuYEgp/AMIP/HR4TkIFBTiL8Nn5RdKgnOPQj58Mfd0HYshuE2kM+g8aotBT/7iAEOk68zlddu64fhA20ZknA7ge9eSUdfWAFLlxkbXtBs2y3ehLOZC5HPjuad6Aj596HBVbBda4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SL2P216MB2441.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(52116014)(38350700014)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Tt7aInuqAaYAsnRnXyNWpU4Rd9tTI2pTJBwM9zeoUfP8JVao+WBKmuM7V9d4?=
 =?us-ascii?Q?e8i3MndTuIfW8VeXhJQurHYqE6RMZguUHTY18XiFdnut1XIZCNwE52t7sugn?=
 =?us-ascii?Q?7JEGhDgXq6QRwlsHPgIr847Yq9AZQwvNp5vNgy7zcXQxPQP625+vX0ndjiHq?=
 =?us-ascii?Q?r+Fk6KUOp6MzsT0iuOLkojV/uw1Oi94+/ljb68QoIdbtEZW/WqWtWDFYkE5m?=
 =?us-ascii?Q?g6MpyueS/bqHJADubH5hWdglYcYGsZ/lWCoGmFzoh7/d7u3XMnZSuY1HPc8m?=
 =?us-ascii?Q?EvfoJGia5L+8t8Iu+LI9FZV0UE88H61u5P2Cc6sC+9rn6PuihCOE1MDNuZYE?=
 =?us-ascii?Q?X6aovXaRxMMQgOPH1rP0MnQKBZ+8dnxnG3owH5j5EuBZ7oaNJ2W/Fra/oqA2?=
 =?us-ascii?Q?ieLOlrNRwDqjBXa2s40RB5qe/C0Qt33i2d1kVK3nYDP6D+dBMgOXdLFubpyX?=
 =?us-ascii?Q?fBHvcu4URVJAqrML3Iz4VaiWqu01CFjTQxM5aKPrFNcWaNJwAtAJNqBwhj2x?=
 =?us-ascii?Q?KVCfFarPgy70QnrD7I/Zu/S5pO5QRl4Gd0vdNZun/PAHdkaUujR+r9eQ5Dbm?=
 =?us-ascii?Q?L61oNmHWDjzuJkF8w7xTGfKDeBGK7dxiI9nydgTPoDXmdTFUEr8yzGBBQKmC?=
 =?us-ascii?Q?ywx/Va+R69wTBkMZRyaEP1Tne9NrduEV0uc2Sy4CWFRXijz5DQiIR4wXsOer?=
 =?us-ascii?Q?WcrOH+yDI4zMir9lV8e69aPbMASn+kAPiYORUnD3kgJNj+9VUxx5CBFYw41n?=
 =?us-ascii?Q?Ok8XBOtKXkxFK9kUtBwJESa2/DVWLAZFUUFARCLToY/bwMVuN3w2Yh+VXY7H?=
 =?us-ascii?Q?v/UezoWSLh+qwVoP77ON+DKFSLQarbPx8t+2ZZnEWUHjZkdplz5/cLr13HgV?=
 =?us-ascii?Q?y/2LP3uyVNIrVKI/TvE0Oh0x+D8rH4ZN3B1WvU1FkOXhVIxr3IVxUFKUNgBi?=
 =?us-ascii?Q?RgS/9SYo/FHg46WwMwmOGUA+OTdgmmt47mHIiaj/yqSv1eMTFt78Nu8iTkjd?=
 =?us-ascii?Q?LdwgxhpU3bvLoAjkzmihm7JOAl4Q7qMAvlVsq5e9+XwsH5re3SnhLDvLkp04?=
 =?us-ascii?Q?WvXDmui96Y5x9QTZ5vcEnlepLNp83xsr/9VdirTKENxoKBez64f0HsW7PGty?=
 =?us-ascii?Q?iiypylTnIxHoPUJLhVflmIrqXnS5/xk+rPZlCcXG7VjtLtJN3d9SoRhOXVdO?=
 =?us-ascii?Q?RUtCkvNZ3zMty3BCtZRYzoyuWnFLjIYy4bYb/PoERmUsb3m2x0YB5F01oT2n?=
 =?us-ascii?Q?8mpXZV2atGaxlzh7Qv2+f1zkdMvTrqFziREAMZ826Hh9LK6qXWnygZDsLFdK?=
 =?us-ascii?Q?74e8bxKVluJpXGnGBH2/wwxEOGHL0LgTi/9s5u2nZt2d4Pu2nqoAtQFglgpB?=
 =?us-ascii?Q?BJ+NkJG6XX0wU46CftM8xXE9CQr3MP/oYJkTdBBopmQRjYIf1QkFNO+sQvwa?=
 =?us-ascii?Q?4ISB8xzGvuf82DPQvvhfCdOT2r2mhSTof9inxvHfXCErKkowgiRaSssFeqBJ?=
 =?us-ascii?Q?Fu9yC8zUWMLhU3FOpvJgPrtLlQJ9TeEWzkMMFN0YwMsLFIXbEDWFKMKAMENq?=
 =?us-ascii?Q?5ZSrFyA6LFVq3/mknd0zLnkmylj39tyOsuQpgGb29F8oieh0FYdAMnyx2eGP?=
 =?us-ascii?Q?wW7AwgBiVS+LpzoLG6TEZ/FfgO0h8mTNzbXJpg9DUon+tv/GcWAo4j3J+kL1?=
 =?us-ascii?Q?bBKMbpx2y5KgV12wSkkohdDXu1asWlF4gy7ioNUgJCxuTuJVcoOJmSeS8e+Y?=
 =?us-ascii?Q?Uy8EZo4QrLpZgwzc9sd7XayOlM0MafA=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bba1ad3a-fef9-42ab-0f4d-08df54c451db
X-MS-Exchange-CrossTenant-AuthSource: SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:43:47.4771
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yjhisxqly8r7//0D30kmWI2/C00dd2ZJIWY5ticnCqDmJBGHr+PMXetei7AwRB2189C8wod6zuXjdX9LyhIvZOFebjLl6O+oRVpyPSzhoSo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE2P216MB2851

Add a thermal cooling device for the Wave6 VPU, so the thermal
framework can lower the VPU performance state when the SoC gets hot.

The control driver registers the cooling device on its device tree
node. The cooling states are built from the OPP table of the "perf"
power domain.

Tested-by: Ming Qian <ming.qian@oss.nxp.com>
Tested-by: Marek Vasut <marek.vasut@mailbox.org>
Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
---
 .../media/platform/chips-media/wave6/Makefile |   1 +
 .../chips-media/wave6/wave6-vpu-thermal.c     | 133 ++++++++++++++++++
 .../chips-media/wave6/wave6-vpu-thermal.h     |  24 ++++
 .../platform/chips-media/wave6/wave6-vpu.c    |  22 +++
 .../platform/chips-media/wave6/wave6-vpu.h    |   3 +
 5 files changed, 183 insertions(+)
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.c
 create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.h

diff --git a/drivers/media/platform/chips-media/wave6/Makefile b/drivers/media/platform/chips-media/wave6/Makefile
index 426af279af6f..4bdf51c58f46 100644
--- a/drivers/media/platform/chips-media/wave6/Makefile
+++ b/drivers/media/platform/chips-media/wave6/Makefile
@@ -4,6 +4,7 @@
 CFLAGS_wave6-vpu-core.o := -I$(src)
 
 wave6-objs += wave6-vpu.o \
+	      wave6-vpu-thermal.o \
 	      wave6-vpu-core.o \
 	      wave6-vpu-v4l2.o \
 	      wave6-vpu-dbg.o \
diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.c b/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.c
new file mode 100644
index 000000000000..a952fbfdfdf7
--- /dev/null
+++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.c
@@ -0,0 +1,133 @@
+// SPDX-License-Identifier: (GPL-2.0 OR BSD-3-Clause)
+/*
+ * Wave6 series multi-standard codec IP - wave6 thermal cooling interface
+ *
+ * Copyright (C) 2026 CHIPS&MEDIA INC
+ *
+ */
+
+#include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
+#include <linux/units.h>
+
+#include "wave6-vpu-thermal.h"
+
+static int wave6_vpu_thermal_cooling_update(struct vpu_thermal_cooling *thermal,
+					    int state)
+{
+	unsigned int level;
+	int ret;
+
+	level = thermal->level_table[state];
+	dev_dbg(thermal->dev, "receive cooling state: %d, new perf level %u\n",
+		state, level);
+
+	ret = dev_pm_genpd_set_performance_state(thermal->dev, level);
+	if (ret) {
+		dev_err(thermal->dev, "failed to set perf to %u, ret = %d\n",
+			level, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int wave6_vpu_cooling_get_max_state(struct thermal_cooling_device *cdev,
+					   unsigned long *state)
+{
+	struct vpu_thermal_cooling *thermal = cdev->devdata;
+
+	*state = thermal->thermal_max;
+
+	return 0;
+}
+
+static int wave6_vpu_cooling_get_cur_state(struct thermal_cooling_device *cdev,
+					   unsigned long *state)
+{
+	struct vpu_thermal_cooling *thermal = cdev->devdata;
+
+	*state = thermal->thermal_event;
+
+	return 0;
+}
+
+static int wave6_vpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
+					   unsigned long state)
+{
+	struct vpu_thermal_cooling *thermal = cdev->devdata;
+	int ret;
+
+	ret = wave6_vpu_thermal_cooling_update(thermal, state);
+	if (ret)
+		return ret;
+
+	thermal->thermal_event = state;
+
+	return 0;
+}
+
+static const struct thermal_cooling_device_ops wave6_cooling_ops = {
+	.get_max_state = wave6_vpu_cooling_get_max_state,
+	.get_cur_state = wave6_vpu_cooling_get_cur_state,
+	.set_cur_state = wave6_vpu_cooling_set_cur_state,
+};
+
+int wave6_vpu_cooling_init(struct device *dev, struct vpu_thermal_cooling *thermal)
+{
+	unsigned long freq = ULONG_MAX;
+	int num_opps;
+
+	if (WARN_ON(!thermal || !thermal->dev))
+		return -EINVAL;
+
+	num_opps = dev_pm_opp_get_opp_count(thermal->dev);
+	if (num_opps < 0) {
+		dev_err(thermal->dev, "fail to get pm opp count, ret = %d\n", num_opps);
+		return num_opps;
+	}
+	if (num_opps == 0) {
+		dev_err(thermal->dev, "no OPP entries found\n");
+		return -ENODEV;
+	}
+
+	thermal->level_table = devm_kcalloc(dev, num_opps,
+					    sizeof(*thermal->level_table),
+					    GFP_KERNEL);
+	if (!thermal->level_table)
+		return -ENOMEM;
+
+	for (int i = 0; i < num_opps; i++, freq--) {
+		struct dev_pm_opp *opp;
+		unsigned int level;
+
+		opp = dev_pm_opp_find_freq_floor(thermal->dev, &freq);
+		if (IS_ERR(opp))
+			break;
+
+		level = dev_pm_opp_get_level(opp);
+		dev_pm_opp_put(opp);
+
+		dev_dbg(thermal->dev, "[%d] = %lu, level %u\n", i, freq, level);
+		if (freq < 100 * HZ_PER_MHZ)
+			break;
+
+		thermal->level_table[i] = level;
+		thermal->thermal_max = i;
+	}
+
+	if (!thermal->thermal_max)
+		return -EINVAL;
+
+	thermal->thermal_event = 0;
+	thermal->cooling = devm_thermal_of_child_cooling_device_register(dev,
+									 dev->of_node,
+									 dev_name(thermal->dev),
+									 thermal,
+									 &wave6_cooling_ops);
+	if (IS_ERR(thermal->cooling))
+		return dev_err_probe(dev, PTR_ERR(thermal->cooling),
+				     "register cooling device failed\n");
+
+	return 0;
+}
diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.h b/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.h
new file mode 100644
index 000000000000..35377a104aca
--- /dev/null
+++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: (GPL-2.0 OR BSD-3-Clause) */
+/*
+ * Wave6 series multi-standard codec IP - wave6 thermal cooling interface
+ *
+ * Copyright (C) 2026 CHIPS&MEDIA INC
+ *
+ */
+
+#ifndef __WAVE6_VPU_THERMAL_H__
+#define __WAVE6_VPU_THERMAL_H__
+
+#include <linux/thermal.h>
+
+struct vpu_thermal_cooling {
+	struct device *dev;
+	int thermal_event;
+	int thermal_max;
+	struct thermal_cooling_device *cooling;
+	unsigned int *level_table;
+};
+
+int wave6_vpu_cooling_init(struct device *dev, struct vpu_thermal_cooling *thermal);
+
+#endif /* __WAVE6_VPU_THERMAL_H__ */
diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu.c b/drivers/media/platform/chips-media/wave6/wave6-vpu.c
index 42b14772bcb4..7666e8dfa12d 100644
--- a/drivers/media/platform/chips-media/wave6/wave6-vpu.c
+++ b/drivers/media/platform/chips-media/wave6/wave6-vpu.c
@@ -605,6 +605,21 @@ static int wave6_vpu_attach_pm_domains(struct wave6_vpu_device *vpu)
 	return 0;
 }
 
+static struct device *wave6_vpu_get_performance_dev(struct wave6_vpu_device *vpu)
+{
+	int index;
+
+	if (!vpu->num_pm_domains)
+		return vpu->dev;
+
+	index = of_property_match_string(vpu->dev->of_node,
+					 "power-domain-names", "perf");
+	if (index < 0 || index >= vpu->num_pm_domains)
+		return NULL;
+
+	return vpu->pd_list->pd_devs[index];
+}
+
 static int wave6_vpu_probe(struct platform_device *pdev)
 {
 	const struct wave6_vpu_resource *res;
@@ -691,6 +706,13 @@ static int wave6_vpu_probe(struct platform_device *pdev)
 		}
 	}
 
+	vpu->thermal.dev = wave6_vpu_get_performance_dev(vpu);
+	if (vpu->thermal.dev) {
+		ret = wave6_vpu_cooling_init(vpu->dev, &vpu->thermal);
+		if (ret)
+			dev_err(&pdev->dev, "failed to initialize thermal cooling, %d\n", ret);
+	}
+
 	wave6_vpu_allocate_work_buffers(vpu);
 
 	init_completion(&vpu->fw_done);
diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu.h b/drivers/media/platform/chips-media/wave6/wave6-vpu.h
index 7dbfd9e103d9..0101639d59e0 100644
--- a/drivers/media/platform/chips-media/wave6/wave6-vpu.h
+++ b/drivers/media/platform/chips-media/wave6/wave6-vpu.h
@@ -12,6 +12,7 @@
 #include <linux/device.h>
 
 #include "wave6-vpuconfig.h"
+#include "wave6-vpu-thermal.h"
 #include "wave6-vdi.h"
 
 #define WAVE6_VPU_CORE_PLATFORM_DRIVER_NAME "wave6-vpu-core"
@@ -86,6 +87,7 @@ struct wave6_vpu_resource {
  * @work_buffers:	Array of work buffers
  * @work_buffers_alloc:	Number of allocated work buffers
  * @work_buffers_avail:	Number of available work buffers
+ * @thermal:		Thermal cooling device
  * @core_count:		Number of VPU cores holding a wave6_vpu_get() reference
  * @num_pm_domains:	Number of attached power domains
  * @pd_list:		List of attached power domains
@@ -114,6 +116,7 @@ struct wave6_vpu_device {
 	u32 work_buffers_alloc;
 	u32 work_buffers_avail;
 
+	struct vpu_thermal_cooling thermal;
 	atomic_t core_count;
 
 	int num_pm_domains;
-- 
2.53.0

