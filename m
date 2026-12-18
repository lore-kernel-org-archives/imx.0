Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584331;
	b=bJRoApH/T04+fLhHuDiWZrq+5w65iIYBgkoW/+Fj5hTndTLxTsR4sITYQmWw3QtFpw8d
	 jdcTWoXaXM6ws8okoZxSPACWNRvKuEyjOkbjYOIB9CtBf7XQRIrvM8MtN53/JBVuVazq6
	 ewckXB7q7vNlSuk/chRD7hBYuC9oM+9RO7LOvwbZiCNqFrE19b+oQ6E6wPSrTtgKD+xlT
	 /BBDB8xnfKa6ROSQmB8i9K1mOwhO2QHgSJKQgpVhk/EbPAV7y0zh8HZRz9IH0dSFwPjdj
	 ecd4NMCg3zruqeiISpcmAqSk5QFzr3w9HYN8HhaFYJdte+qABWVCAF3ODkaeqWlFluw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584331;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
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
	bh=WSZdwM1mIyn4h5/WZLFOHWbvLYUcELQR9F/QPx1mNw8=;
	b=h7qYqbOTYWQGpejqKEXdN0euGG5WsiYaXiZj7X5AIITDYWqX8wJuv8NqAbkVst/y7d4D
	 NTYtxjezPV+PF0VwpibXoU8f6edwmm7YqTrcBu24bpm1Xvdv2tJYAa58WY5hA6urZAPFD
	 XEmH6TMj+9cbYEWNdUHK2+7+PzMkSEDc5RxeQVkN/IIWIGrmjBy69sLX8N1kZn4/XHuJ/
	 X2/Veq1Po5jMtjwXf3YlI6Xj3flf0WKGS4P+B7iG0vEasHl/aD+DyO4Q9d6VpTPQ3CiTH
	 P1C8Yf+Wu52GZTHHghOKOOMNYVYv41yXt+ggjent205xVWsiBSZ3QnVFrF1JFFipjdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hcRdtFWX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.34
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013034.outbound.protection.outlook.com [52.101.83.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEB7606A32E
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 08:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEB7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hcRdtFWX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C8gRZOGk2H88GOe+PjouPP+WWeTLGFPP0qN4MTuGQKHm2w4DAtKR/LTd5EVe07trLDKdqokHxlh5nyS8pFkG5UORmxoYnITmSlVMKLB74m/MSMIPxplKkYMiM9am7L5RT1nTHgDvhdN76TtCEpWs+Z0AGEmcT7TH+AiVO7ZhycClSXRqJYRg9qdmzoQck8CruaRSBdyLRHPHJuYPIMW9IkDqg6y83FUzffuv5OkxGea+vp+paDheKFamXYR3VvLndokW461jiXCysyZlOzu4qbA9tOMuQK1wRYRoqcUXMHdYs1URtb+GHG0hsL4itNaa+Op35/ePvkjVJ1qtgSu89w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WSZdwM1mIyn4h5/WZLFOHWbvLYUcELQR9F/QPx1mNw8=;
 b=F+/aJq20phxrcqueAB1WBXfLX/9/FdYeh97dY4QNHvYBxhZLtrhX5T1WSlhnKKZfLc53LPuc+TyoSCYChkmhZ92yWjPpB2Iqd1M+pCIgWTwVAoI1beYmphHRxZiVBsWts44fMUicb5VKnJijfOi4h6demnLwZTNN834rCBPiIr1pKM20PFcv/d5GjWfi3RneVoZpr6zNk4NIjKi6FH24GndrxIwPOu22FT1VPliAybfINSAUzXCnD8sUdcNteFC7X51gUDdFK5YyUZhnDZ8RNzetSUp3HnrN9ooHEm+DS6vv40BUTTJNAHddC6r0fHYq3URs9vsRrySIwbqKOrjrwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WSZdwM1mIyn4h5/WZLFOHWbvLYUcELQR9F/QPx1mNw8=;
 b=hcRdtFWXj6P9APgxZLhSo/SNgmFeI/1rS4zUFkjbGdRtJ7gpyh4YL7nzVzc4aw/bB6DCYjL/KmJy5Cgiof0qM3uU0bQkYJW4R+2FP63IiJLbFrXE4TVa3q5aUnPXdyxV5z3wXMcpTMP7H51YJgPC06ck2yuSrZi+qUZJYOiTLezshYxGoOOEIItGa6xkWrMOjve5+dYSR4q1F4sy7negFuLkSIXgvAL1fmC2vpKDvPkFXbqnLcOGHomord2u2j+H2aljY9S73BOSFXOXp4sUyLUuU6W4UZAG5eoTiQQ2yGcd8z9Uri6Udj+tnUjAciyA0MaMf1CgLyyVzAJrbI6KuA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DU4PR04MB12327.eurprd04.prod.outlook.com (2603:10a6:10:631::12)
 by GV2PR04MB11325.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 08:58:48 +0000
Received: from DU4PR04MB12327.eurprd04.prod.outlook.com
 ([fe80::7dca:7a16:4167:a139]) by DU4PR04MB12327.eurprd04.prod.outlook.com
 ([fe80::7dca:7a16:4167:a139%7]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 08:58:47 +0000
Date: Fri, 18 Dec 2026 10:58:44 +0200
From: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Frank.Li@nxp.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm64: dts: imx93: Remove unused DSI address cells
Message-ID: <ayT1qeAV_Z5476F4@vm>
References: <20261218003708.208822-1-festevam@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218003708.208822-1-festevam@gmail.com>
X-ClientProxiedBy: AS9PR04CA0043.eurprd04.prod.outlook.com
 (2603:10a6:20b:46a::13) To DU4PR04MB12327.eurprd04.prod.outlook.com
 (2603:10a6:10:631::12)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: DU4PR04MB12327:EE_|GV2PR04MB11325:EE_
X-MS-PublicTrafficType: Email
client-request-id: bf33e706-7610-45bf-bdee-8d36c803eb7a
request-id: b8878daa-4bf3-4095-4459-08df5ce520ad
X-MS-Office365-Filtering-Correlation-Id: b8878daa-4bf3-4095-4459-08df5ce520ad
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|376014|23010399003|366016|10067099003|6133799003|261022105027099003|261026140227099003|261009223027099003|261021121427099003|261028144727099003|261102123227099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	U5n9Dts3Krd9F1p//R4Nr5NWS0T45cIY1AFF9rb6KlANVkOU2B3HTmLNmL72cMguEtnISuZCnKoqrJqerTbPnfGv5ge0z/UJQutmw709jVlgzTuL0VeUZEQwAjS4LdunYGaUkWJv+KSlUu3nTpl2kSa4uYBAZSY/HZ1YV7mFnFRM12DiKLOCdR1b/7ckthq5C1hojB0S9Wbv60K/9ltpxOIZKLNNawvquLvyfrJ1wvuiAzPeQt1fG0IAb9E0gTelo7yPQwOAnvG7mR5Lbl7xrbhKClyD5V7HRvhvIa7PiqfwtngaFWStiq3US2e/4NB3Z2f/IgeaeS30tRrqxz/ULbeCLW4w+cH5s7b7rkD8X8bv1le506xGVoR0E/kjPsrvDxFAp0KYO8kU1LC6TGOL301tQXOUwAuBqTGNrWZuZ6B6d3+dodLa29RiuRE8YygtoXwf9IlKEl3TcgSVSeaq4iUqrYRfofHGadvZysWXt6jpfn67MQPJqsTZtTYP0ZAT4ddfj9G0iWteTDJxBgyJ4m5H4toxxM+4lLIKkssBaj4tzyA2w44gXEKHRwbHnxkDm+q/ioQIyKJyAkjn1nkl1eieRpzNg1yfLVGtWBiiz8c4Akj0Qnea9MAlnwufJXZekJS9IDFGIkwlDerpdgP3cnvoKWf/MCfnbTjbxLgwTS0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(23010399003)(366016)(10067099003)(6133799003)(261022105027099003)(261026140227099003)(261009223027099003)(261021121427099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0KJnObbmbpLUVq+3qpTjt9Aj82J36FaJpIWWD2aawTgiLmHKV4sUQF2mTOpI?=
 =?us-ascii?Q?NqGv5aWCmZrJZqb4WKIyRz7fmJwYCNBuAgvf3nDOk47z0xt7C+ugTS/qzAkM?=
 =?us-ascii?Q?h63Zl6mHwgA2BN8Z7GXw719Mngbcn201nLUoPRO79lcgo9TzyL/SuHh+NY95?=
 =?us-ascii?Q?p33eXQMCi5outk2f5Ef9IEKiR+eBmT09W+3obnJM7d6PgTsnHz7ES0bDn/qV?=
 =?us-ascii?Q?GmnlxXJPAiLfmxh8px2Ojo8X/m7Lw8jf0gSmHv7ejCrSPMLKJnp+/GyhA6gc?=
 =?us-ascii?Q?NCug9M3vGC7oqLjblxTvve1TAnmbv/5GydUKj78GTegACPmxoRht1Hds+r9j?=
 =?us-ascii?Q?+0D7+dv25AMVKsLbj2+eNhO4prwvzgR8k5nvCH+r6hG6n0eMDaGKuH2QSIjI?=
 =?us-ascii?Q?Lfcu14LyWNN1nCjeBE0R7KRAP9KuZR0+WI/gtUROid/s61JK2WfWys8e4rdy?=
 =?us-ascii?Q?yAgJkNg4i8nUEa95AaxEHOyNhB5rxEuB0SAZhhmyxp2ur64keEHatz0NMF9S?=
 =?us-ascii?Q?6wBU3ng4JBao1HctP8+DEySCKxs1Ny7jZZF5ZJC+F0zHpbd+RgQRByQNGAC8?=
 =?us-ascii?Q?2NslOEv5LCqDNnTBcWZO+WCvPvc5VeB2U0La5OzflQqo6TsQ5VbQwz2Z+nim?=
 =?us-ascii?Q?T8uVqKh7HHo/MarGn19Nd04fsW0Vs7UI0V3xesFwemcqp27mq+AygEyNl/O/?=
 =?us-ascii?Q?1eCYiuYHjHREQ+nOUZJk8LeMbSwWZaQ9EWz/2Jo344Sfu9VahOKHkU/JofM9?=
 =?us-ascii?Q?YsXXLA4mlUVACu1/n+oS62/GsGi0+QNMt8ekLf4ZhXWbGIxEJX9Ezb4uNGIu?=
 =?us-ascii?Q?nkiifmMHaNocQuDabcw2hd0aDQ3KNdtYqczGvrCxKODVsZHWb3IE0gl9px7y?=
 =?us-ascii?Q?HBP5lcESnqsyPacBD2YsWecx4yEY2HZRF3G1NpE1gfBlIl2gp0sCyiH8Shfq?=
 =?us-ascii?Q?MAfevWMA5NYS2TP2xN7JUryvpcjhopLeD6Kh2aBA/uzRB7QdH01UV5juxEsA?=
 =?us-ascii?Q?4P3cg7ucGUNdprPDfzjgUaoto0Iv0vqNtfpvWrYVyPLFBmPLX7cr1RwFwzn3?=
 =?us-ascii?Q?ZHYk04QHiVKCGnDXsEBv8zMDVXLHS8vUV3eaMOg4m13jyYE1H0YJXyHHKyxq?=
 =?us-ascii?Q?4bQ8VBuilreshJs7xZqCxtInePF90lZwufHjGUq1oRBRYrw8dJwpLcmEuUUh?=
 =?us-ascii?Q?VMkvcJjvS4Zqqw7x21zeE5Pt6ME5impJXpUL8PW2pWo91BF09JYkS2mrGgn5?=
 =?us-ascii?Q?rICs6O+Ec2kbfO8hEzqIh3yiUl5m8Kuc67BRZqr39hv/Hh1xRkjL67yrYo47?=
 =?us-ascii?Q?BEsLoqdVY9OR5QHbfHhJmp7vXBZzNOrZyZObGzHVCAhIcK0RG0lMuGlr4NAK?=
 =?us-ascii?Q?EBdequ+g7ntF/AQ++vmwKkvMWeZztXuQsYf3AlbhjuN0bXHfLdDPoDnybPKE?=
 =?us-ascii?Q?O9B3OJJp2cpGGPObJ7MhNH4TghjzlyUFFadwV9aYXnJlyO1zbONS2di7WQhk?=
 =?us-ascii?Q?kEfMvadzCzGVLI0Y0ivzcHS+KUfFzDlqAYk3mTB3R25FhgYIoJJMPzr+vHHD?=
 =?us-ascii?Q?pXmUu38nG+OwPawdbHplLFQ7iUyknOW+258dvvCVzVr9OedRdPfpdmTJaOdo?=
 =?us-ascii?Q?2UVRFr8Sza9cxlbEnNOkF5T9FoinT+Z7uy0lE4b8MwUhA8GoXAlml++o7aYH?=
 =?us-ascii?Q?jAtHxbPDaHLC4DZBlJ20FMbkbFQm3IBd0TwX3zEgVusn1ipJfSWS6557OoI3?=
 =?us-ascii?Q?wOabCA6oeQ=3D=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8878daa-4bf3-4095-4459-08df5ce520ad
X-MS-Exchange-CrossTenant-AuthSource: DU4PR04MB12327.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:58:47.6654
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G964uIkFEXAC3oAy0pzdqgAlGbibExOhnY6jWvf9x2+8BJ0q7qsGj08nZE5z3CEpBmIYA+LKYvlk54a3/BGzUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11325

On Thu, Dec 17, 2026 at 09:37:08PM -0300, Fabio Estevam wrote:
> The i.MX93 DSI controller has no directly attached DSI peripheral,
> so its address and size cells trigger avoid_unnecessary_addr_size
> warnings when building i.MX93 DTBs with W=1:
> 
> Warning (avoid_unnecessary_addr_size): /soc@0/dsi@4ae10000: 
> unnecessary #address-cells/#size-cells without "ranges", "dma-ranges"
> or child "reg" or "ranges" property
> 
> Remove the cell properties from the controller. Keep the cells in
> the ports node, where they describe the graph port numbers.
> 
> Fixes: 892f06a07df4 ("arm64: dts: freescale: imx93: Add MIPI DSI controller node")
> Signed-off-by: Fabio Estevam <festevam@gmail.com>

Reviewed-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>

-- 
Thanks,
Laurentiu
