Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760540;
	b=VBJLWrzJGJ+DcZADBjJkV8V6ll2B1zSnjHs2jYK/N7FL3a0W++qj1NehxqWsF2HlqBvV
	 kXF4YGlWvqZ0VgFGZL0gHkWC9AKd5fQcfvXsSpjNHLyrnAHJuF5EzSlSLXt1oE+QAPmjX
	 l5NqtdM9oVlxOLKMhHdYKf600t1sZKoQQIkKicJ1uoUIvPdSGl235xQXAIy9BWYTYGkhk
	 yPgrIRFojbi5pa81hSRnsqevSjWVMV6ZafDMtbyrGh0enn2Dx4MIKvhyMacpKcJ9FMUdT
	 RffNG+Hw3yOBNw7E9Owu+835dJbUY/4+gmKeGy/95jjvMFBfGq8Z3sct+WnUX1HIRZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760540;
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
	bh=s7BvuOvCaFHAn2peHrWf8SIBJg8vQXOWX6seWQD5IJM=;
	b=Gc+iMWky2JB/RmlooxWJErkRgMsTK8j963ZPaJP0oDmU3xvc+dPaUORaJ6ekWlnXEjrO
	 JiazwMz2bCOhv+21ynJUK16fZaVxYZaA/l70/SeT1wqgvRyaREzslbC/wFjqeQ9ngAHO+
	 fxHoGUPgwgq4X/elk4tzmp+p+UTp+7l0WQUU9Dc+pdVkY5YmbAADN7L0KdDE0yo5JkfvD
	 D+Pq646YlQDcDM/Kd58k4bG398a6y+26oyltyPbhPrPoGb6XVR7+R4x6GTTb+BD8UT1bF
	 wGnf4G+SdaP+iSQYcwoEuK7Vjjg6BqYGH3xGKp6qrdxJs6hy5YfyOXmPP/LQdgigf7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=C3YmCwxT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.8
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010008.outbound.protection.outlook.com [52.101.84.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD17F606A330
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 20:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD17F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=C3YmCwxT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AIKchxVfSS0ETQbcPnW0U6j4lyMk0Hrum0v5feerUQh9tdK9njUwAE3+/NyknCLd+zmoG3tQnwyt/QkmPTS6fy2y9LWl/ezW0dmtWj1/LKp27DO5LasnIU9G9flttV0VS/1m5mNgglIX8dOu/ZmmRtkQBLJoEcaHILgM0ggNt3c6XdbCC73MINTwZxjuF5Rt4mV9wn1nJZS4tgmgxzDHlnDcOPO22IEffAZ6EntUQaehDjtBfg//b/jVEfGnaAHksj6rEEqK9IsCS3wZUNoqbgoOBbAe1xXBDAT4zmC4F9Ev6xuyPFjZ7F5pTYY8aMJe/ekZBWAN7Uj2UolxBK1cDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s7BvuOvCaFHAn2peHrWf8SIBJg8vQXOWX6seWQD5IJM=;
 b=zIMRh2ykAB2au/xxMkYHyQyL53Be+1CD+8f8NTk5b1P7cyftzOCRgiAQcGtONNvUE/Vhh8aCTJkESBfQORxqOPiK5GGd1btI7SYiI9VBYtE7HzQiGb3NR6m2AESTYDoVaSCRNyxVRb6N23cdZ7WfKRR01uU71Cw1qC7r0WiyxsNcju8IVozNh1UJBdc9lsUB3PEKcecnLqkA1OATpCPRHltcYTGe6Q22HRsQQHAy5LU3pu7gqCbUqVcvg4q90AAnpgyA2HbPvqox5EgJ2mv4k5xJ7aZgexr12pwzFboCd/hQGdpgo0EpXYZtXMbDfevKmolDfgpn872sf2JYYcgQVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s7BvuOvCaFHAn2peHrWf8SIBJg8vQXOWX6seWQD5IJM=;
 b=C3YmCwxTpXzM++0QrA7p/Z0jXIBuEgE+va1rO/nh2FBiTThQAkWmkaneSA0YObVsF+tOl1uFoRqNli7nhHMAJv6qRqM54NwCyZcVuz4SLEkX01FH0NL2/ze4F4HLu+dDlQREkGoKAmFMclqN4a+4Mo661iEqAFphtcOHD0zD0HZ3ZpE9ndeYOKPMh0B49G00rB9aRQVbfQk5F5eEhluZyWDjIFa/bbEgX43hIPSF6aR4K0iqPTK3EAVfrwU+qYNaFOgrIqbm17DUyfRGQ/COx1uLzmPdaXflMSSkgZ1xkes5g93v9jBZqD+dXHp81Hns7JxZVKhBWVa6GDA1aJxaMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB9555.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 20:08:56 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 20:08:56 +0000
Date: Tue, 8 Dec 2026 14:08:45 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Benjamin Gaignard <benjamin.gaignard@collabora.com>
Cc: nicolas.dufresne@collabora.com, p.zabel@pengutronix.de,
	mchehab@kernel.org, Frank.Li@nxp.com, s.hauer@pengutronix.de,
	kernel@pengutronix.de, festevam@gmail.com,
	linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, kernel@collaboar.com
Subject: Re: [PATCH v1 1/4] media: verisilicon: g1: rework VP8 codec
Message-ID: <axhjzQESlCqvTVr-@SMW015318>
References: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
 <20261208165810.58657-2-benjamin.gaignard@collabora.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208165810.58657-2-benjamin.gaignard@collabora.com>
X-ClientProxiedBy: PH7P222CA0011.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:33a::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB9555:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5af54653-2c64-4893-a410-388cbe1f8748
request-id: b3974416-d784-4b58-70a2-08df556716b8
X-MS-Office365-Filtering-Correlation-Id: b3974416-d784-4b58-70a2-08df556716b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|7416014|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261022075727099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	QOpnohjvEtA04GN1N4KT5VMmtf1jnyKGuGIkLhfjbx7Wp81vNqbdIvGFpzk3+FPbT003IYjhShWVo8+EChCcQPXX0yzacupXy1mnJVAypUkddvYTVXqxOlr1oI/Hvlb7b/Uozl7+9ahWj/exvaHFBQyacs+b+1+zssppCfqZjs0bIZ98gmnku27LSkzrxOV/qec2H9/Uzuq6y6uGdRiyFnsuKziJ8+4gQPbcKZ4tDGfVbn9cNWetAFCfTfWYCUqtKjlaqja+BAvCWpasdzpphsN6+0G1nUhTbL7tKKNz4JivwZzmzFQtlXX6Q10WkEQu9EVgwDqqBIRIgCGe5aqdGqIDYJVWzk5IyUeG2KVkSasgDA8bMApygWRVh7mK9EzyNYsVnCJvkPMXjjoGG5VDdyvnFFJj0l12sOdct+6/1ibdZa+6m4oQx3pyVEvaVxAYsD5iBYKOhaLDudc1nspTl4lqBXrIHpqeOX647Frl7ZTD0jL/Zq0yZPSO5+n1ivlvi3UxmhA086llwhVBnGBWhk2E5t6j8e7OoVjn+NLir3AG7P4IqmHGqRLrKIc8Pgp9Ia6aO/dO9+JUEXxJSVH1ZJpRJUlALMx9GtoQkSw1qnAWX4Mkc3mQIHG5eBOiCGZbKc7/ifozWeytENeZIFe0VCK9sNLEQP1pv2YkJfAY9Ow=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rk77R0A0bPyuUbs/Cw59GXaY9KgJ1gWDjNZYoC5tS1h1sopW7/HfRq5JhR9S?=
 =?us-ascii?Q?qf0J2rQPbALZ7w9t4yGi3M4dEniN6Q5Uh7Vs90FDJ91s+vPi8sY7nb1WIN3A?=
 =?us-ascii?Q?dbwbd5pmNUr/S4BCFf5b1sCw4G2kYIaHzEfq6k3D/CJRQMQY1W6MDY9qJTVB?=
 =?us-ascii?Q?fsAV+PdIUNUB36Dit9AeZUgrbIYiFrte//8HHxEcUYZaYZ+abV41MnTqEOmc?=
 =?us-ascii?Q?OysVmYX/UBtYb/Bc04sEtPpA0lob/cOuIGFMUZseDR7W+Ewz/TRKL5JlBqqS?=
 =?us-ascii?Q?butEbwgQftNyzXPZp41MdKpG15ri7H0ULNXsqqY2wXvnehS6Y9zx1AkwhEvk?=
 =?us-ascii?Q?7fi9DT5qZ1bn0ZO9QSbnBxxHqaY5fOmjp2iapLMWDiVQuggJRiRJH2LDu/lU?=
 =?us-ascii?Q?0FuP3hcifefcxM0jYKz5ShUsGBfOkwqQ417LzluzLsVWcKuAR+xmNWftdemU?=
 =?us-ascii?Q?/IOu9scrJiviIQoAZyoaTlUdxmEsif9ywMhvjn663cvPhhOHsSBcDEtJAaGc?=
 =?us-ascii?Q?kvU0J4xwl5AJkUTvKoSMD9TGi/sOrb7W/g7BztZsYY3bI0Kw4KDhBfihUXQJ?=
 =?us-ascii?Q?jOVz1KPH7beMRW2paCcZhiESK9U5G2D8hUV7Nu7tl3vSyatrtgPZMXLt3VBs?=
 =?us-ascii?Q?wBPxqClqScAAYC8od3IoaELbVmrj7wZ64XrFtsxdtp79Y0xksULCgNtlFtIR?=
 =?us-ascii?Q?f20rDo3W89FUXCA1iBWu8g4OeDh+9gD1urMeVj2q9SJjJzax9kYzWTmOusWv?=
 =?us-ascii?Q?2ohVcKdlfsxp05T6/Z6PGWelHJzyLlgqg399eJbgCkJNBQHNTizdnyID6Oj9?=
 =?us-ascii?Q?/F0RbfkNVPsLlNrC/Rel7Uo317ZHrD+AqaC6R2YOopHyJRtDIXK9UDKaBrdW?=
 =?us-ascii?Q?agsFMBZMsmUaNGxVpLIlcYRE96mrbxY5o8UxTvYSvFifrffS4Z47tdBjvl3C?=
 =?us-ascii?Q?0PQJcVsoK81ejhrhIdZAZ+T6Bshy3gQwbgbyAglI5lU3dIXkxp6IUhUkzcF5?=
 =?us-ascii?Q?4CPtN+IlSAe9CQWj9Hwxm4AbBg2NqAwZHCawXCf7ieCRzyXtkwQKZxGZh46s?=
 =?us-ascii?Q?lQbVymavLO8DHa9UnuTdrJuhwshiHxrkQ6GRWCauWUDcDgEjmji9e5GUBpEf?=
 =?us-ascii?Q?571MDyqaeAl+tXZeskhXSsEqwpJd4wSWn2UAb1+fBRdG+EaXXmQ2yEGfhG0q?=
 =?us-ascii?Q?0snRXX8sbzLEupha+Bp237Ir5oazrbcsaLTQAK1mr5CBahU2cpndookwxzmN?=
 =?us-ascii?Q?dei8/LL39trytuBA51a8goCxqYSpPAVmqMTUoiB+2/+yPF4wQtJ6K9nlVBV4?=
 =?us-ascii?Q?jhLjTtIYGzDy8++aVrV8OvoA/hkibw+oLgQoy/JFKXqSlmnoDV8+3Dd/qzbN?=
 =?us-ascii?Q?gDIJiwf1QBC1EJwqdMzQ5Ycev8/vg1f9SqiyQD/GEjMC1Qx4bYfy6SWn3+es?=
 =?us-ascii?Q?BqmA/JZsr49CuYAr20qb2PwXDS41GvY0bsswe+9Dpe3/yq47FupXiA8ODUNm?=
 =?us-ascii?Q?j0HqGz+bJ2Wt5PxDJTa3xue66HWfHVTSzntK1woLQi6/0rFYKSuYL1lfuV8F?=
 =?us-ascii?Q?VXmdEOu6y8uHGUsmabpTKWvGh4GDbFhEdpUe8J7UHrUcgn+TgFjtpW/tPzfe?=
 =?us-ascii?Q?EWZQ0raSgyDiU4Qrz7NhycxKFvf5xXkt7jTWvg6rrQAnqeQl1ctUoTB3aNvS?=
 =?us-ascii?Q?v6kOlDNZGFarO/NtOmobljJEQDxcDyWnNJ5GXlgqK+FMdgBwfGNO2VyaukjV?=
 =?us-ascii?Q?+UGwGE98EztXdvmSRNe/cjfNdFTfz3yi8eOIc1UtzpKu3iJHGqas?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b3974416-d784-4b58-70a2-08df556716b8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:08:56.1959
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N/4IY0VFOPY7VquSWzYY1ylPx4YA9KiOYqy8adQiurgl53pfRyMCvW450vi+Fi51fGXdFXUAOziELKkH+N4nQcAnwJwfN66IcFpMQUWl4n6Un8o9HgvBKSF4+QtOCUxa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9555

On Tue, Dec 08, 2026 at 05:58:07PM +0100, Benjamin Gaignard wrote:
> The codecs implemented for G1 hardware do not use the `hantro_reg`
> structure to describe registers bitflieds, unlike the codecs
> developed later for G2.

And empty line between paragraph

> This patch changes how hardware bitfields are described to unify
> the coding style across the Verisilicon driver.
> It also introduces a new way of programming the hardware: all values
> are first written to memory and then copied to the hardware in a
> single operation.

Are you sure that tolerate difference write order to register?

> This new approach will be used in the next generation of hardware
> to improve performance.

why? I suppose should be similar if use writel_relaxed().

Frank
