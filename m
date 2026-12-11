Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.162.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797010190;
	b=ONTdU+vMh8d+IKzwyYfxVqXrpYPN2v8g02nOCAUN8W+66Z3s9tqBm2eJaCDsa0NAILnv
	 V/CviIWOU+3/BTa6gZ42IzSDEmFdCq1xDsN9Fz8ZWvQFLyF1x6CTE0uJtlh1rax6pEt10
	 oTq6FYOZrKfFi9uREZKphXLKKlUyw0ppzy5xAhaFV2OXBTKBL1xzlS0ddbFVCUPjuB05R
	 cqpiBxAoeLgNGaAHBbpOcePjD2P2+wcPxmYqeAdzRgPqOoQgMmaOIusYXfDwr00Ew9ufy
	 Q9DOHmKuIJP/glyPGLz6Pl00SrjS3Di9rJllO5qux+dTDeoDXSQFRD4a5o1u5rHkHtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010190;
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
	bh=RgTCGb5gSRYFm/M65TvBro6rn8Jmq2YUmXicjRFhKm8=;
	b=Yfp6FTa8RGV2LovQfUk1IdsN1I1Hgt7mkUTZt2QRF5jbpXA8dzIPVn7qAQm8miy8j7Q4
	 jOaQEyb4pc6hBeDFylWv180VtA+N+CYn9FLbjIQPDiUTrTFnhz4kg9j2eN/Trg3JNIntK
	 LByJ3XNHq1smrjEvl3S7VNH3ZD2K7lflVTqA96+4zJ+xIsSy45+fjNKxoY5pUSiBWkA9h
	 +gwa+gnMylrwUqP66A9IS0yV2cSAeD4KhsPzuz3uKYyaA/CxBTkKvDlNLwsrt+A9h1MV3
	 tF4VP74PuORBuRE3ACTW41qaTaeS3drBLaSFkyP2JX2Ch3nhi2B7GGmgiReyqmyXZxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sAn8mQG7;
	arc=fail smtp.remote-ip=40.107.162.56
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013056.outbound.protection.outlook.com [40.107.162.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A090606A31A;
	Fri, 11 Dec 2026 17:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A090606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sAn8mQG7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aY8L1GYbgGlk+J9407a02FlnT/3p88zwVomtmxQ5nkle4PYfhtqu4KKrbnsx/IpfH4pTK3QC/9OcrNN3+nYVlwsE9D63R/l8Ok+yK9yTq67xbkrwQD+Sof+hxX1gsqExULvVhQfAUlCIsyF8TSFxJ6ZSicPSyS66B8oEyb2EVLJMQiHg5B+uD+TDstN4APYKpTlw9Pq0WiJd1olYL2834CtTcXdg6lXtGoRd73SyiK7I6m51eKTbWiOZUMvhihgqP9Jd1/5cM8wbDx/lydk2FP9aaehW+Jx4X+pAOsNYu7O5j3KkSi7WmQ2dk7Bglimnn8oTn0T+Rr7su4AtgTV6oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RgTCGb5gSRYFm/M65TvBro6rn8Jmq2YUmXicjRFhKm8=;
 b=dsHpqQVVYUFdCPURxn5iZEDwNNcVrZMCYEqWzGaC4uSVkISeZaRRB/BtRpgBowHlcBn9GTEB3n4Ab2fGov/0MHYI0KlITWoO9c1HBuvGzSTRp79gexMtxlk+S2+bYQ4Kn/1zf49qWpoN5PkYr/RRXpSXUWfAqRkmjhTm/4BRyY0eb4suRUG+g6RhFr8oLYyRde8rtIT5MHrdAGCUMc//PbRHzo4nsczqjziyYlV9uJeiwc9Qsxh10brxYqi/EIup8k+KGU6r+82jFcvDZLXcMweUfmmgyoSZue9ewSAuo44OSjBSTkm2Jxj+S3cImLyAUJbGYo+bhYhQtGok75aWvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RgTCGb5gSRYFm/M65TvBro6rn8Jmq2YUmXicjRFhKm8=;
 b=sAn8mQG7FBn4wy7e8Y1Vnffn0bJ6vBvAxDuKHT3V8kB4vyIM98YzFcJCvymqJV+GG3G6r65gSOEiPCq5thiL2Ii35/r52ASTq/KDwbfQfgXH1M2wqVmShCuRw7EplBh4zjmBu/x+pi8UT4HvWaiVQk9yGicfJwLd0Hc8VFGFLK+YYW1k+2mNXKyXoIjU+Z+sFdEGs+3M4J40dSadksrngZbtUBhEWpZKZ4DVirQ+WDl0Zieh3R6qwaFtMpcELQJ6kSTWYdlfIDDP/hFDilnhhwXntmExrN3AZrWPdsR6JrcCVBBw1yB+/ENJMgFQ+SlpzANwwBdoRHBfBlp/4LoJCQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA2PR04MB10130.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 17:29:46 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:29:46 +0000
Date: Fri, 11 Dec 2026 11:29:39 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Angelo Dureghello <angelo@kernel-space.org>, imx@lists.linux.dev,
	dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH] dmaengine: edma: update email address
Message-ID: <axwzAyJX9DKr1XqL@SMW015318>
References: <20261211-master-v1-1-b489f1181e50@kernel-space.org>
 <sashiko-outbox-264106@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-264106@kernel.org>
X-ClientProxiedBy: CPAP307CA0001.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA2PR04MB10130:EE_
X-MS-PublicTrafficType: Email
client-request-id: 227460b1-1cdb-45da-b7a1-ef9161e80a88
request-id: 6b08b476-47b7-4fb2-5aae-08df57ac59dc
X-MS-Office365-Filtering-Correlation-Id: 6b08b476-47b7-4fb2-5aae-08df57ac59dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|19092799006|11063799006|4143699003|261009223027099003|22082099003|18002099003|261026140227099003|56012099006|10067099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	ZACj/aoWheVoT1ibaWYBAA3DDR6Na5mmQKOELPPhqAoq0HwwETt2JNstQpkqFCYoElgaQEfZbCY+FA6X575VJXTD0N0PsdVBn+vG0KplXPz8tqr1aB5WbES+pcuDYaAWT1mrHJWJWx66Q4dHgLUyZ4Kj8kLy/M83OXTn+JvghDd56/ORz/URMBmEZzKitzx9FfHH3XcgT8hJuja2YiG9KOHxMxig6klwFNgqf2eIhbtmn0VWioEfRc+jyAO0JMvxS4uDIlmB7q0rs9UGdYHzv4oeMzRcFIiZEHtB1/xLqud7BTuZF9FKjCK49zdgOg+qgnGSWVA1f4KS7UfbFQiGuIj5+FM82aM3RYDA1jC2LeSVAK1GFj1l3WocCRGTX7PWHnoISoE1lVjRgT6tykqs6vt5vjWVfJsEoh5YyK7ndCXwbs68ue8UsGtvRC2uAmorvG4BRQJeJRa7ru/5zJYiu3FeFN45/M12M7R+Dc/mG8O3x1x958j89cUS/mKyhS/BGlmM94EM6Q1+9qUyhOjGD6QfLnLWHZnx9qYglmIkIM88KBsNeGg9YpIUUzPmyrbE/WAI2bgKb+wsGrIbgPW5/MO0AkXPEo1fQpir/B8/FO0qOyAsH/NkQAvi1i4yhUrbqTfku553YXl5GQ2Kf0wkZF05Hz8ffmrRQhnHIQhQcxY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(56012099006)(10067099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?H+Xb96PtglAFCMo0zLQuyaCH+xQtn/RIrpiHLAsVBYYmZVUawH38C5DDC5PR?=
 =?us-ascii?Q?lFOIox91QqnAEoURUta7f1d2Kdqn6ahQ2j5Ajw2npfJjJrXruGgzh+a0f+c3?=
 =?us-ascii?Q?0q2SO/OnI1ckOx8BxLNIZfsDHApcenA6Fd7D54eFyG59wg504umVeUolokcR?=
 =?us-ascii?Q?oP1maO0eCzZFHmDIUCesB/iwyGFiFutprDy+k69GlDdloCvvhCqmXtteTQmh?=
 =?us-ascii?Q?MJlPFRXgdCEZZujc9GmWr9cqRNDJqgpEFhX2FlbmipaiWMLenMAPoORM5PjH?=
 =?us-ascii?Q?OE80If6Rl8IoaxSBqS7Ie7IpPKruFItTPR5rWucCx3IHYVHQQqyt2GDGEEJR?=
 =?us-ascii?Q?uxbiF5yoJMsoJwC0i34LGKg7WmIlwouVAmX3tB89iYD8KJVUHnDDETFZx8N9?=
 =?us-ascii?Q?2ASW5pruYu7Dplvwb2uS4ImSnih3xxK7YgvORkqHoRfhInh7xix5tG2N2JRa?=
 =?us-ascii?Q?cSR5HvCg9CC0+dRW12VO36wlfkofTZOZA/h6X3fnY9SoAN+Ibp3fznJJnxU+?=
 =?us-ascii?Q?lECeqf9xeV0rR8zYldinIZ+zq5bJSNOHdIS6xrYDy2bbxpY5G5Ep4OkLrNa+?=
 =?us-ascii?Q?jUZoINDexZqIqViFKUf1zemZGbgsAG3ZS7Yu/X8n71beq6ArpHq2+OPyg9XZ?=
 =?us-ascii?Q?FdaqbebtQOzpK8YlYv8pCIVeSjcsuRthJauKxP9t8zbTNmSRNggwNX45Vjv6?=
 =?us-ascii?Q?SCSqXwIk+AkM7dg7YEOpcnUzSFfAkQjRs+LRfT3lYkATvyUqIWVvgYldIOdU?=
 =?us-ascii?Q?kpz+bwhYDHYodlTvRv+Pg82cJGYHvWP+s7tCMJQFQ2FfAdFXhO4Un5n6/Lte?=
 =?us-ascii?Q?cvwjYj0BrNo8O7SA3AAbXMAuATdOynIbVIU7fBN6clrKVufCtV+wyeiinhmu?=
 =?us-ascii?Q?brPoN5bBEe+qE8l/fBk8A7U2DqXi7gKeAond/KtXQgiLpPnOkPGHDXckGrMQ?=
 =?us-ascii?Q?cewVaEmuxiF5QnHyIGEdn0xlubDEruyAQ9QyuJtDD9i98vFH3o3sWMra6lID?=
 =?us-ascii?Q?Dea97xYE6KnU8SP6EO6EW/aF9hWa7iSpk+Vnz0sUrfNPxJzfp5g2EvCQTAcL?=
 =?us-ascii?Q?aMH4AZ/LjZWnED7PQzwoN1lesiysa3PTKz1E/gizfBUFpd1+huy4ekKT0DN5?=
 =?us-ascii?Q?qbb8E4eduIaycQ9fXuWIJCiSJu4nH1dnatPw5tq25MugZN9zpmKPUD7LIrzQ?=
 =?us-ascii?Q?Qt/03fZNghxHfK2fWc+iVvZ6HJitWPVVk2VzeoWPG2bOQJZ0dY6BjplWxHdn?=
 =?us-ascii?Q?T7HKHY77K6MENv6fq2cG8k+TwV4WSkO4JG81tTBaLk0TfvXsnw2aAUjLPtLX?=
 =?us-ascii?Q?YtSPHXBS8+tos9xtAJeCYq2E7P4m3bvA3nm/6TmqL8kpCr73WsJSAqiYHYnG?=
 =?us-ascii?Q?gyczgmDIYJPsrMeMDInUVWnIfCqMYfkd0jK/yhhnNf6ay6mKQoQol9GoNhx7?=
 =?us-ascii?Q?bb8OO2SahbrgPvdbVHbtrMduSApJ+4+CzbdxSGURj4jLxqDyFDYyJ7tVXHEn?=
 =?us-ascii?Q?fEnTZ/VOj+VhDZfCjY+YSsDoWrHtOwDrhaCINNNcF+5IObIWzf4DKesCS3AB?=
 =?us-ascii?Q?WENVcvw7bZmjPkqPOxKT29LbSNSv+uWiz6ROJp/n2ZaJRpBRU1TGBLGY5OiH?=
 =?us-ascii?Q?NN6zYhZDI4zxrxgURdMF7QacupT+J6Y7wB4HXI+db+rPElrKniRur1sfXgQn?=
 =?us-ascii?Q?iMCktyGPYaRlPMrNZt4LMN15PXtGrYd9SScQegKb+SUGdiLbg8iWheEZnHcC?=
 =?us-ascii?Q?6B+1APYm5ZCAUJ7fG9YbG42qhU0LPNkvEeXOOz0b4rJWy+V0S3CJ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b08b476-47b7-4fb2-5aae-08df57ac59dc
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:29:46.5698
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qktmqEXy9xmbafkrJg7JmwLnGbcxwQHo1tvJ1IPrZdaCCsjFaadxiWsUDirr66Na8Lj3y6o8VKvH2t770DIxrxd+STmGrTf36urK1MWAFuoMIND987IBCSZNxIZE1olM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB10130

On Fri, Dec 11, 2026 at 05:22:29PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dmaengine: edma: original copyright years erased and replaced
>   with 2026
> --
>
> commit c95857822a20b52636e82a938703c03574cd9470
> Author: Angelo Dureghello <angelo@kernel-space.org>
>
> dmaengine: edma: update email address
>
> This commit updates the company name, email address, and copyright year in
> the file headers of the Freescale/ColdFire eDMA drivers.
>
> > diff --git a/drivers/dma/fsl-edma-common.c b/drivers/dma/fsl-edma-common.c
> > index 513b0f4e5be21..afc330e1561f0 100644
> > --- a/drivers/dma/fsl-edma-common.c
> > +++ b/drivers/dma/fsl-edma-common.c
> > @@ -1,7 +1,7 @@
> >  // SPDX-License-Identifier: GPL-2.0+
> >  //
> >  // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
> > -// Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
> > +// Copyright (c) 2026 kernelspace, Angelo Dureghello <angelo@kernel-space.org>

Suppose needn't update years. Do you change big part of code after 2017?

Frank
