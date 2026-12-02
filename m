Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224146;
	b=FK5MWkudcYNfxcPFh6PYiA3zGY3sY30UhP8J6KV72zD5QXrcfrhE4Cg2l60rVk7S5+GT
	 ECkieS4vfIg1PxUVfcKcALwwFoE4MWT2JZQQf8Ihql9lTzGcLw7stCVcc4XI2m05BQiXG
	 wDY6sAlufsEwrihlLKElpNQiS281B1z/aPF7c/KURBsQUiuyncm0/hoQWIf1dL+lA/xb1
	 8zKZk94zAPwnW+Oi/kXDdkdWnrV7UGwE9C26MkW5VbOrKRS3J92ht/e++0i3pKCv7z15F
	 bzKzhnkVzcom+O55Mpz5RDYNDmZtRGeBUedr8E1Q+LxbC0CAuRQC0ZR/Rn9KFslHPIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224146;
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
	bh=esu+o6M+QIrR3y/nDGf3zkrDmS/4tX/7qMWXGtXP+d0=;
	b=UkmpK2YeqdZWa/ARbfMRmLE28qnRpVWU+OhtF61SP1vEGDAzFd6/WcU72LOk8B8hSQgs
	 lz6NjvxHfwX2yGLZUXJuYEbNj3z38si4bt+TvF4kYEgpxZjy3jZ2RMteJozEk37MThzMw
	 cd6Yx56UYpWvJ1qEbs7lj21/iKacnNKbfDLVSkULXr88xDjCUzZfQv+Ef9l9ylt9Qkt5y
	 fb/zloRZkb+/6BNogj3W3DqAAZoFYKoSp5b7uWorxzTGgBkxl0mY7InOVI/riztCwhvIr
	 2txdMAWzhpk2ygSF7m/7KYQQ8FQUZQ0uW96T3dSzynkkYIutMoixMlKmCjHKrJEErbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=BfJ+WYLl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.38
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013038.outbound.protection.outlook.com [40.107.162.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818EA606A31A
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 15:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=BfJ+WYLl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xWAwd8yBbFHFM0fVnd+iYqkP9+oMdEWOt7FIZmRvXaQ2DjQcG4eEilTf1+3A/5DDY2iF06RCzYE1JZkaZfCxdVERZ3BogGHYwxJ8vEixA0aSURPINNhE2puSPa2nqjcykPHki46SniqzLIRj9fjjuHB+Rpz6o1Iu6OUh65yiXySCG35O9Ffm+VBuU2o5gRWOEhIPBxAiVejcWJ6yZs2YLPtz1yGKwh1tdidih2MYak8bL5ft9OCgiIFsNKlDsmYt1G0slRKEiRGlJYuBaIovKW/1b8p+M2QHgxnDGFEW1MpOTctiK0+9aC+8MkasgzCd0kLvvbKxdrz4acLJCYjUZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=esu+o6M+QIrR3y/nDGf3zkrDmS/4tX/7qMWXGtXP+d0=;
 b=NH9iY6MwJvttymbgdhgSwIWWM9OhcW9xqqPKdRwlIypdsTsjSL6r06UF+LpTm7wq+um+n35vvafzZBDGGU0AdPfc8URnGcqW0z/NQL07dP+e66pOsge2S+PKgB4lvAk9VyxxUBeJYlZfaQzO+800jyukG9Tfx4p/AgS5d6ZL62J1T73Tp+d6cHUw8TvWPPBzcgd9iNWUMQl5hfQ+SRssX/njxWTrVpFSNE0w8yx3nIZaUd+pu5T1GHPe5YuOiOdHKnAigKoPXUTe0+G+DtyLzpXc0dtKSmodN+pHIIc0uERWCh6/AqsGIzJxsiHQvzq0xy6NtRCkHfTggGasfINDIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=esu+o6M+QIrR3y/nDGf3zkrDmS/4tX/7qMWXGtXP+d0=;
 b=BfJ+WYLlNOk4yIKW146QyNvvBtxEFnhC/zqvypg37Zx896xmyPhvi9mFPRYfZWK+lJY43TvXnY/DtRiVgrV3U1zvZKagArWoZhoA8LIIcJTJTjFcJS4F/U9CkJjBRjaC7MVwZP9EYBNUXJmDu8l8t+nV7deKEgMqenMTaQVC+fYPjRNXDPxDCvSm2uXLnL6i3LMN7ZmJ+Fg6DScjp/govnnVt9AdEgjClbiXmhuRYlC2fu7L3spPUG3gSLVaJg/F5PWK7lC110gvmAgkkG44+P2B5Jlc4kHdXfwItnIj8eGM3COSelttFm2CoLEEBoUmeLeBw6ZMdM/2Prf4SE5bxA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17) by AM9PR04MB8874.eurprd04.prod.outlook.com with HTTP
 via P2P; Wed, 2 Dec 2026 15:09:02 +0000
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8]) by MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:09:01 +0000
Date: Wed, 2 Dec 2026 17:08:57 +0200
From: Ioana Ciornei <ioana.ciornei@nxp.com>
To: Frank.Li@oss.nxp.com
Cc: Sascha Hauer <s.hauer@pengutronix.de>, imx@lists.linux.dev, 
	Frank Li <Frank.Li@nxp.com>, kernel@pengutronix.de, Fabio Estevam <festevam@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Alexander Stein <alexander.stein@ew.tq-group.com>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Vladimir Oltean <vladimir.oltean@nxp.com>
Subject: Re: (subset) [PATCH 0/5] ARM/arm64: dts: layerscape: describe the
 DCFG_DCSR region in the guts node
Message-ID: <u7vt2kjj7iwgfgrdfhisdt2jd45jbbdbzqxc4fmn7bamhtxdoe@2cb6643kance>
References: <20261126150632.1560355-1-ioana.ciornei@nxp.com>
 <179614690048.3036901.9644747364774654511.b4-ty@b4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179614690048.3036901.9644747364774654511.b4-ty@b4>
X-ClientProxiedBy: FR4P281CA0216.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::20) To MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB019273:EE_|AM9PR04MB8874:EE_
X-MS-PublicTrafficType: Email
client-request-id: 250ac265-b458-4937-b2be-f982da7be248
request-id: 977dd2d2-2937-465d-3433-08df508632bf
X-MS-Office365-Filtering-Correlation-Id: 977dd2d2-2937-465d-3433-08df508632bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|3023799007|56012099006|10067099003|261022105027099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	VQHlztw92aseqpy3vXVoK5xIdn3Zt6hYAxLsfS9UBWP+dW0nrnhKMQaP1fzI2UJ0+jsxtk3xgIdLQkBpEo6Nmeb+ynQ4qi416xAtkQv909ghvZWnIVEP47d9OBckTAB8KjP7YuWVmzLvARjLvH429Mnzj8xRBGupIOHYy1QNZ93jZLpPe4JeTNScMXmdLlv4SAWezbXIpiXrY4g8zjlcwjjmqn+qriGO0nTrOMQCE84k5EcKRs9juoag1q/N1uEVqPuRFGZJBQa/BKfIbOIPMFpnML1URzNRqc4jFWbB6k2w+cspnFEg+fBvz0QRVjIeaBnmmJyOISBwpwHlrrFginahm/gkOpCnZt4s18Xf3qZ+B2ldw1COv+Mib4JWUhENTOdrO12Qu1LYY857+vrFLEnhepXwmX0VmYcskSqruJOPWXmiHrk5u6NBY0tD4apphZ/InBqCIvCxkpsl8jBmqG68Pwl3fzDguleCmgVarPCUStbvWX+7hduPcR6EU/6NgE4Ww1PaBG4Yarwi6mcn+0Wwi/ANepPs/YlGxff/0mPKkmAreQd0yUWybiGl5h/yKfP+d0FwF+7QYdcq/lBFPgjYLw3/bMKIkQUXb8ywIxzkkyRs/88S6u0PiCd9cz17rx5QvqjCLeu1HbNsHUu58nFsHaKerJzfVSRr0yqN7Us=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(3023799007)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3l8BoD8jACmf535jbuoAw6uyT2rJy4CCvmhCzkd3KQAvHutF/O6LSOQzFlbl?=
 =?us-ascii?Q?QwKlEPD8HYTe3Dn+bii3uKkAUTJwfSIwMmRfsoinaya3bzpKcrUxsbySRdDY?=
 =?us-ascii?Q?Tgmycpn+1q9VZqYqUkJjIxssn68t4iDtBRtpgGSWCKugGG8Q9Q3KbibZGvBU?=
 =?us-ascii?Q?HiSKhOYhft9GsL9TVfJU8UiVKChKwgi+b1jF5wTtEFFrEfOklFrU+i+GhSoZ?=
 =?us-ascii?Q?WRwj83UN3LCU6nGKE0JzJ64WWVEQ+nB0LvZfmJpTfGJpSAMzklJQe2qLikFE?=
 =?us-ascii?Q?ny+ufULvRqcKAK+0DSADREsxfJy25TzTYJicmmad3K8WXnSysiTdkJFXoPRp?=
 =?us-ascii?Q?Xn0yafFk5QrYyVaLJK3P+ItGo/o0nz71DBCC5rnOKHZGvn1/X+wLeR8zm/vP?=
 =?us-ascii?Q?9NU6ppDt5hhkFqxhMIO4QLr3LX1+6c8+11BtU1suZQYHkOdCpz6qK+y/A19g?=
 =?us-ascii?Q?IC+p6sd0cCfZrtaHBLDH99SKnyNJUtNfXr6KCOZnzJIkksBU8AKdA5T9tzYs?=
 =?us-ascii?Q?6n2JDPeXnTsC+5wOYLMSHktRo+8f3tz2gSYfHHMSXXYny09acMgB16zdWmXL?=
 =?us-ascii?Q?+Bzx6HYyXcM7zamfDMZASqbMNZWi3NHYF3z4LB++CQLfPLKDQ1M5i68Gzbs4?=
 =?us-ascii?Q?ucdCqS7GkWrVzkSzRpCX7EhlO9Up9pAi+2q5aLTrcF1L+qVO1TiESPKmG5dC?=
 =?us-ascii?Q?gW9aBFC6XPhhOWISoL1xOOjtX5u0B3ZYcjyl8KKt32jU97ZzftmLTgDrHHdM?=
 =?us-ascii?Q?bFBZD97eaIf5UzLQvEMdG6X/zBrAaU2nHMTTj8A6qJ5/XLi2HuifSKkHYXjX?=
 =?us-ascii?Q?7olp+fIneHehNKr2dMUv7KJ2+5DjkxcbJiaT6b9TzqVqqb8KNi5jSBtz8YG0?=
 =?us-ascii?Q?uOabZjtv8LahxMAcSyE6SQWe5xpCiccPYuwwDdgNnIH1NnJgvHfWOSwkXs20?=
 =?us-ascii?Q?7ppi06V7PEuz1hvl2igeChqp5DDwO+3jtvnHd5lq0mQszHMZWZiHEGYFmOIi?=
 =?us-ascii?Q?pWc+ERqfWaE5uoD4Gth78wClMK1pMWVl51V6Sr6qsQsKJxhsoF7PXYTBNBFU?=
 =?us-ascii?Q?mgKbhel3bnC7D5ccpf5QlqC7HUbNbro8AYRtPBgua8XAcMT8JYYipCCBM9lL?=
 =?us-ascii?Q?HkI3c1tkbMxFYtdiK8/PAoLHN0vFXdi7SPDHSP1j9Xp9Vip/2TLxK8wJ4BBt?=
 =?us-ascii?Q?UIaC1jZYgezLXYNjAfem/gOSTeLNUWaaQqTer/zGMOFX/nwM4zAOom2xKOCE?=
 =?us-ascii?Q?V/PJpSaz9l/ERB0Rq+8kCtw4RY2+xDhIA2VBXTBVLumcBawgU1ReR/nfOw+/?=
 =?us-ascii?Q?uT9QAkzW6IWtPTqCC9IHy+SWH7oI9wRsta/9UhlzJ0ZDT8OpUyIcLkJ0pQO4?=
 =?us-ascii?Q?tmf+gnpEQM0DLQf0zek6HlAuHe9SDqOECV5opGwNv5n24umHeFYKjvi4a/a7?=
 =?us-ascii?Q?LOGZKB8CQcPxiUGBrHJUQZt9AoTJqA52MUBV7Lyj3/O6PQfRT8LZuWvCneXE?=
 =?us-ascii?Q?7Wl07xfFsRQLOvj+HSqgJ1C++ntx8Gddg+Ywrlz56A8ky0wu5Is9Nh/fTb+Y?=
 =?us-ascii?Q?CBnYu7/Mq4GcVaJ17UKsutUSBy8cfZuNlSbV4Sklt175/l5iGIpJwuVBNGX5?=
 =?us-ascii?Q?7RMazwDNpodvA0ggvAH4ZBiKkq+2fy8R/Rgzt/chiIAe4c7kpo6tzNEccbNu?=
 =?us-ascii?Q?IVLfVdv75cGBTiql++KBw1aEx3nY750WI0jpg4Q3kHxuBxoz12fBhFBJK/yr?=
 =?us-ascii?Q?r44MZlNwVQ=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 977dd2d2-2937-465d-3433-08df508632bf
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB019273.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:09:01.8156
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TmRitfqg3v79iuKQgsP4p8ifCab2tDx8WDBqDGAzq36CYY6JJwQzWjf0JfzXJQnferUtc142LDe+p8HrkBRdCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8874

On Tue, Dec 01, 2026 at 12:41:48PM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
> 
> 
> On Thu, 26 Nov 2026 17:06:27 +0200, Ioana Ciornei wrote:
> > On Layerscape SoCs, some RCW fields can be overridden at runtime through
> > the RCWCRn registers in the DCSR space of the DCFG block. The dcfg DT
> > nodes currently describe only the CCSR space.
> > 
> > The fsl,layerscape-dcfg binding now accepts an optional second "reg"
> > entry, named "dcfg_dcsr", for this region. The fsl-guts driver uses it
> > to apply RCW overrides, for example when the Lynx 10G SerDes PHY driver
> > changes a lane's protocol. If the region is missing, the driver keeps
> > working but RCW override is not available.
> > 
> > [...]
> 
> Applied, thanks!
> 
> [1/5] arm64: dts: ls1046a: describe the DCFG_DCSR space in the guts DT node
>       commit: 9302bd768e0fe298c01358afffa2894dd1e7f0f6
> [2/5] arm64: dts: ls1088a: describe the DCFG_DCSR space in the guts DT node
>       commit: b6ac32bdec09e88bd8c9f076d6d74404e1759143
> [3/5] arm64: dts: ls208xa: describe the DCFG_DCSR space in the guts DT node
>       commit: bd7988d339bb6f92805d6cf665f4ac9d1ff9aabe
> [4/5] arm64: dts: ls1043a: describe the DCFG_DCSR space in the guts DT node
>       commit: e5548abba85c15d4bba4e692af80103055c27896
> 

Thanks for picking these up.

What is the status with 5/5? Will that be taken through a different
branch or why wasn't it applied at the same time?

Ioana
