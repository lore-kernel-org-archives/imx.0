Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748359;
	b=TZHT2KoFrdsMcTjpcv4EHm5qSqoQMWrCvKPtmU6pwpyJnuD6bHUKCAj/joyCWH6jADvS
	 sp3xQgGUevw9YDNTgUKtf4qxnLeAHRrDRe7a1b3batkU22vRPYmRDXoPDx0E6KBWnKG4o
	 BlLkzJi2MSqsLG/U0sfabn+nxsA6QlQvdJ6ALA27qQyhSpyAzBr65bPLgYklR8ELpsHSw
	 BmB1giLJrxC2v9DY/4/CMmtwmwlFnyeXLs9muqaW2hbuDeQa0ZMBTDUc/DVw8K6ImVUr8
	 MFZ4B0SPMGSSj5WoNH4BAq0mnhoMPuMuSTsrte/mazhxHT57vQUIyObL1ot1r9WA07A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748359;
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
	bh=WtdxDkrdK5rCwvf30At4ISD1Cd+w8MM1VYnDcGmEKzw=;
	b=nHgRhVIG063D0JGXeKPkK2NAE4X8VKRoFIsS883UpLhfvd6xDT/AuftZYV4ZHKrn2AbG
	 hm3qaSvix6UKBRvlXK524jmcE75NDrW9m0JKCxSg8+91EPgAApIB1rxhHrlqxgJxPNoIy
	 NcvkatY0LO+MMSqSkbsHyyJdsXeexWL6GNln3PDJy5AfAIsD5g4v9aXr1yiej30tYS+NE
	 JVi5WNUsAi7pohxDBg964f40hqKGPSrWJQ/PjZyOJ6yUdDYk5NQDzM7aAHQ+qR0FjGVH3
	 WhxFNvKXVI9HKxDVk/GjHiNhBBTB+RbJZ/b2pg1gPjk4gsJ36aZNa7jf7fOPph163/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TPn7gk4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.0
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013000.outbound.protection.outlook.com [52.101.72.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC835606A330
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 16:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC835606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TPn7gk4+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ofKMTqF0nyUC3kmL33xJsZx2ygOAXvkJXBVceJ19HvtyXI8/qjwKXqXKeRsst+Yv5jZbQlnmZi0Lm/8Wg9WsKR0ULiZd1EN1+FsAPNqM7cA8tfV3+v5nbO4d0NKjJX33EIcg9wKm9xuajHbU4Q+6oZrIN+9FhF6Bttu5ghDF5AjdSISSZOhb7UIbqT+PiNy86s4gd1Yd8kYPB+/X3DkbWq/UrRThv1AIg3GMji9Jwg4eATMVACMBgZwKrqCO1zdIQ80cs/FmOZwcYgY8IQA+Cw8ecIuB8yyU3WtkJt9L58JEoov9dxdaOBS4qiy8AqYoRnIGKRPUnlhcYE3hxIC/+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WtdxDkrdK5rCwvf30At4ISD1Cd+w8MM1VYnDcGmEKzw=;
 b=FPGI1tBor9px6rcndP6p/+PvTW2PDpHI71qkE4cM3OmE4V2FVjk48IafiNXW1hsIzvbUwImfR3oHcVL35uf6u4fQRyzg7Vj4CoOW0e+rVgBEvJkX+07KCQa+gUskyGhBAztZm11/6TzA2Uo+JSFbIwL6s9rg3GvkuKDLmjGwj/q7QYKhN1hls+IXA97swuxKwSAXTbBW1J1FcpWiDwIAMWnwb4GHuou3hmcMcKBNTtfEigqnvENExwhwZYpaxzm6Ez6dLZP7au4QgOIETdP80CtAwsh8RnLe5xaQO7WOTPiqxm95iH+qpbqLchpzK5ogyfIOHsyjeptF4fxxPfROlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WtdxDkrdK5rCwvf30At4ISD1Cd+w8MM1VYnDcGmEKzw=;
 b=TPn7gk4+DTDQnaq+XdCStgODFZ53yqT4/4UAn4Jald6DB4JNmyu//vx+4WTJxQW4c6kUUIimDX/CQtUedY+tuF6g/iDbO6cACeV2ZWIhUjTxtSLFs06WiI4zTVqVMGs+F3/Sbl3oDwTD9GlsjwYnf6YDsjgGr5vGOn6sl9HRi6zSNHJWeR2lm1aFJ6eSeRWuEXNWbBHsp0q0D2KBLzxTjGXbphwQYATXLkUblXSZ1ir+yD2twZDGajTrYBPRHY3t3ezsds8XrWYYNe3K64uO86d0DKyeCj9bNKN8IViRzVz++QyoCRQz62hcnLUem5NpQS/kazLP9V14eFPYyz7qOw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB7618.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 16:45:55 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:45:55 +0000
Date: Tue, 8 Dec 2026 10:45:43 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Nas Chung <nas.chung@chipsnmedia.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>, linux-media@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	lafley.kim@chipsnmedia.com
Subject: Re: [PATCH v9 09/11] media: chips-media: wave6: Add Wave6 thermal
 cooling device
Message-ID: <axg0N33MEDCwZbxI@SMW015318>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <f3ab8eea516504ab9e527ce22ef8ba812f2ecb8a.1796632836.git.nas.chung@chipsnmedia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f3ab8eea516504ab9e527ce22ef8ba812f2ecb8a.1796632836.git.nas.chung@chipsnmedia.com>
X-ClientProxiedBy: PH5P220CA0001.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:34a::8) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB7618:EE_
X-MS-PublicTrafficType: Email
client-request-id: ce71b588-e824-45c1-8a57-7542b542d197
request-id: 874c0a91-3303-4bf2-a4df-08df554aba6c
X-MS-Office365-Filtering-Correlation-Id: 874c0a91-3303-4bf2-a4df-08df554aba6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|7416014|23010399003|376014|1800799024|11063799006|4143699003|261021121427099003|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pkTTgyMVIWyHlpjO+OBNyDYyG9FhzfurIAwTHwjEmsAV6BnstGR9e9TUscU7Sh+dAaZnboCUfeOhR/sp9tWgR59fo/uRauNDtvuY8DVaqgcfKnnxx4pagj6AXEjq9EKsHaG6jmyaFECkcAIZc/ja+4Y+LlStDOtsFJQLmZw2BpfzYkvPTwnlQicYhZTpR8fUwsXjSVB5naR9vWhMW1+C97JFIrHTJh1fXk0ZHKNL/AOpcqgbN+UeLl/nb5iC38IA/QTGjtRp/KakQ1l44LAcnnfsRu85Jrbm1pUwdISP8vT9X9iydh3V8ZDrgI557OUG5pe8/ifZzWQ3M56YrL1Qkx7i4GlisJwNJl5t9yBAHzxAfDFA93rfrey/vGKt02yPNQZHYjrEf9XPv0Iq1qZTbHb3h7mesW57cM/cV4y62hwHZhQqys6pNYBFS9eZsg7wC8EpYPUJfcwDJbJg310kEDG7zl1LjIvgxRSzOmRVZfSucr6jO5ZzTvYVn7XFa/mynDESCujAcVJJbxULl1UvGWAFaWiO6U6ZGNmbTbkvAIitjnh/tuzqIxe9WHQE+YMQflbuLjzPD4SLG5gn7qtLYUz1rWjAB/hFbZ0bYlr8wvtRiajvcGhUrbvUpZEkynWBogo56vx/1uQ/ICuVhOFI/D2MqOfbLFvyznxjTTP5JBs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(7416014)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mbR58UdNWggdHsfJW9y00hWe5PwR8mnUVBiTZvC24tRfiwoPClxMXy3nOadE?=
 =?us-ascii?Q?799HnmwCLKgHuIMMOMyYvq0V7D2teKmnK2FyTeEJCs1bZ1pvF4eBkmNAkR28?=
 =?us-ascii?Q?/xFt3norptXm44nYPIl/y0A1+luQnTL9TcVryAOxDo4nsHp98Nkq7YrRTo22?=
 =?us-ascii?Q?bvW0MlHviQkWup9oVCn4SDji8ii5DC3qv3s9U3dJvMIJwThPRMcJxw7uW2NP?=
 =?us-ascii?Q?l3oZcNG+ab0qwMhHnIVru6r+q3pPlLXUfmWBbhdKD0ybqR0x6qKTbQ8P87Yo?=
 =?us-ascii?Q?Pvn71pIyquCJnHEG4+/GSQ9Mo4Q/Z3HITKEFagYzIQVWS2l7dnkR2FPCmJXT?=
 =?us-ascii?Q?wlKHGQzurCPNOt/WAAwi0DS+2I0Q398Ztei+PPZ8JgQQ4xs1geKFDBY2u1ZT?=
 =?us-ascii?Q?ftSHm7VCVBKv5eTL8GFSsMZ3gcgXyv/ABJR+nIBjzw6mtP4J7bVujgo+HDRL?=
 =?us-ascii?Q?kMCSmeGaJr1oo2EAWrfUsYb/jlaDjMvkpVx1YazH/5qMkTnT61kCGNmUT++n?=
 =?us-ascii?Q?OBngyH7rQi6gmjhxMdR/pG5PgIHLwRFkPM7FirbkfAahGamL5Pwr+IU23jyF?=
 =?us-ascii?Q?Kcvmz09En9JkUQRpu4SNyu5BCX2YsgjTlvk1rPLbCOqfhd9HqcD9gdgnFNYY?=
 =?us-ascii?Q?a/mle7+0VgfrT/1iRJBhGOy6IUwCdVDBjyaSwgfF87eTs+jSbehbRAsi+bUW?=
 =?us-ascii?Q?y5RZM89vvlbM+ps4w6fXarfzf53/FFWzcpQV3DzJjihTEoKezqkJTzzNmzg8?=
 =?us-ascii?Q?XS5uUfuLyJDCDC30nDXWFJMDPYw2cufpmmefVNhqMQTbUxlo1hlJPMP9rFZA?=
 =?us-ascii?Q?owxAKoOI3fRF5Mf160rlZ0moABl+3hwvZQz3N7UtB2ZqXdWKTjlCvx5WHccQ?=
 =?us-ascii?Q?4ci/c1uDLkjxp4DuF4+LPY1STdPlcWx2goHFRrWPtdJ9zqd4KHL00qq/DzI8?=
 =?us-ascii?Q?d5BiJnReAJYn9Z7XwwIoohU2CAc7bWHJuvAys60/drQ0qnajSBorFDuLNP86?=
 =?us-ascii?Q?QiN4RNMYZeztnT3PVnA3QztjX/ITSWdUP9wH8HUaLMJZqdVysXNLPwpiTRkK?=
 =?us-ascii?Q?kA9+kZHRGdZJ8lNnuNHB8MTJxwUa7D2bS+xOG9dxZiDYGjeli47XRrx14EXr?=
 =?us-ascii?Q?YTnc3eS5LUyhD0+9yoLBhC915+WaA5+lMtjJ58DgkIAG4u1XCoNpwTw221Gv?=
 =?us-ascii?Q?1guq6ll/yxXoNZhBtRraGv3kXt+LoB65g6XMciHqJCmmQXURUO4JGEZU6Hw2?=
 =?us-ascii?Q?RCWpC8V+3d5BE/EKrrhqJhzB9dpKL1tjIKhusfTz1SuSm9Qyz//UnkAT7bST?=
 =?us-ascii?Q?Rq/N+VE+0b8KeI9fbRJ/n+C4301ZGzUmRtt85jqmZmHNCF5VOZIP7vTW2W2/?=
 =?us-ascii?Q?ZvMka5NdEePX9K5G7eiKlFa/ToQYs9Zl+NxI2kZqEl6URS+2/rmWiCUd3oiH?=
 =?us-ascii?Q?EJPiDahgduppw1BqB8Zi28kg786w75XIS35GyfS6fFP4hUSpWUyR87HAVhLt?=
 =?us-ascii?Q?fk0ZDKD1DKIzKiKHmyE8yhBsCkhADavfeqQmztN0FUL0SjiIBRO5fPPV2yVb?=
 =?us-ascii?Q?lHpSyy39ZPiyxXccUuBGnQHdMoWF50l4krpeT20XOb0fceeXABHA4ltaKfCx?=
 =?us-ascii?Q?i0sXUODm3hOyx+Bj6glYkSlZ2cyonWXuWQWAtGF9TjX8dxhqRAzf7jiiIfVI?=
 =?us-ascii?Q?nDqdMGXCTc6Pl6agJuIJUXJUSZrgzHqkI2c9ILPtSOh47JYmxhCWJiNeQv7N?=
 =?us-ascii?Q?PHXI6NFSrDBb1wnu3iFp2ThYPPJ6wDi15ZN+dl3TAsVZ8N1dDP62?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 874c0a91-3303-4bf2-a4df-08df554aba6c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:45:55.5706
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: brFw/MTKzRLw1kDRWqwu9l65yTe+sZ0jV3NqZmX/88XZvGfYzPEvZequH2Pc9UKu0CdYdapvTxlShcF3VE8mhYJ6QGDZaNHIliWRlBI/UXtib1ldJJIh8d8o6nG7LUp4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7618

On Tue, Dec 08, 2026 at 09:43:21AM +0900, Nas Chung wrote:
> Add a thermal cooling device for the Wave6 VPU, so the thermal
> framework can lower the VPU performance state when the SoC gets hot.
>
> The control driver registers the cooling device on its device tree
> node. The cooling states are built from the OPP table of the "perf"
> power domain.
>
> Tested-by: Ming Qian <ming.qian@oss.nxp.com>
> Tested-by: Marek Vasut <marek.vasut@mailbox.org>
> Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
> ---
>  .../media/platform/chips-media/wave6/Makefile |   1 +
>  .../chips-media/wave6/wave6-vpu-thermal.c     | 133 ++++++++++++++++++
>  .../chips-media/wave6/wave6-vpu-thermal.h     |  24 ++++
>  .../platform/chips-media/wave6/wave6-vpu.c    |  22 +++
>  .../platform/chips-media/wave6/wave6-vpu.h    |   3 +
>  5 files changed, 183 insertions(+)
>  create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.c
>  create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.h
>
> diff --git a/drivers/media/platform/chips-media/wave6/Makefile b/drivers/media/platform/chips-media/wave6/Makefile
> index 426af279af6f..4bdf51c58f46 100644
> --- a/drivers/media/platform/chips-media/wave6/Makefile
> +++ b/drivers/media/platform/chips-media/wave6/Makefile
> @@ -4,6 +4,7 @@
>  CFLAGS_wave6-vpu-core.o := -I$(src)
>
>  wave6-objs += wave6-vpu.o \
> +	      wave6-vpu-thermal.o \
>  	      wave6-vpu-core.o \
>  	      wave6-vpu-v4l2.o \
>  	      wave6-vpu-dbg.o \
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.c b/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.c
> new file mode 100644
> index 000000000000..a952fbfdfdf7
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.c
> @@ -0,0 +1,133 @@
> +// SPDX-License-Identifier: (GPL-2.0 OR BSD-3-Clause)
> +/*
> + * Wave6 series multi-standard codec IP - wave6 thermal cooling interface
> + *
> + * Copyright (C) 2026 CHIPS&MEDIA INC
> + *
> + */
> +
> +#include <linux/pm_domain.h>
> +#include <linux/pm_opp.h>
> +#include <linux/units.h>
> +
> +#include "wave6-vpu-thermal.h"
> +
> +static int wave6_vpu_thermal_cooling_update(struct vpu_thermal_cooling *thermal,
> +					    int state)
> +{
> +	unsigned int level;
> +	int ret;
> +
> +	level = thermal->level_table[state];
> +	dev_dbg(thermal->dev, "receive cooling state: %d, new perf level %u\n",
> +		state, level);
> +
> +	ret = dev_pm_genpd_set_performance_state(thermal->dev, level);
> +	if (ret) {
> +		dev_err(thermal->dev, "failed to set perf to %u, ret = %d\n",
> +			level, ret);
> +		return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int wave6_vpu_cooling_get_max_state(struct thermal_cooling_device *cdev,
> +					   unsigned long *state)
> +{
> +	struct vpu_thermal_cooling *thermal = cdev->devdata;
> +
> +	*state = thermal->thermal_max;
> +
> +	return 0;
> +}
> +
> +static int wave6_vpu_cooling_get_cur_state(struct thermal_cooling_device *cdev,
> +					   unsigned long *state)
> +{
> +	struct vpu_thermal_cooling *thermal = cdev->devdata;
> +
> +	*state = thermal->thermal_event;
> +
> +	return 0;
> +}
> +
> +static int wave6_vpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
> +					   unsigned long state)
> +{
> +	struct vpu_thermal_cooling *thermal = cdev->devdata;
> +	int ret;
> +
> +	ret = wave6_vpu_thermal_cooling_update(thermal, state);
> +	if (ret)
> +		return ret;
> +
> +	thermal->thermal_event = state;
> +
> +	return 0;
> +}
> +
> +static const struct thermal_cooling_device_ops wave6_cooling_ops = {
> +	.get_max_state = wave6_vpu_cooling_get_max_state,
> +	.get_cur_state = wave6_vpu_cooling_get_cur_state,
> +	.set_cur_state = wave6_vpu_cooling_set_cur_state,
> +};
> +
> +int wave6_vpu_cooling_init(struct device *dev, struct vpu_thermal_cooling *thermal)
> +{
> +	unsigned long freq = ULONG_MAX;
> +	int num_opps;
> +
> +	if (WARN_ON(!thermal || !thermal->dev))
> +		return -EINVAL;
> +
> +	num_opps = dev_pm_opp_get_opp_count(thermal->dev);
> +	if (num_opps < 0) {
> +		dev_err(thermal->dev, "fail to get pm opp count, ret = %d\n", num_opps);
> +		return num_opps;

return dev_err_probe(), check others


Frank

> +	}
> +	if (num_opps == 0) {
> +		dev_err(thermal->dev, "no OPP entries found\n");
> +		return -ENODEV;
> +	}
> +
> +	thermal->level_table = devm_kcalloc(dev, num_opps,
> +					    sizeof(*thermal->level_table),
> +					    GFP_KERNEL);
> +	if (!thermal->level_table)
> +		return -ENOMEM;
> +
> +	for (int i = 0; i < num_opps; i++, freq--) {
> +		struct dev_pm_opp *opp;
> +		unsigned int level;
> +
> +		opp = dev_pm_opp_find_freq_floor(thermal->dev, &freq);
> +		if (IS_ERR(opp))
> +			break;
> +
> +		level = dev_pm_opp_get_level(opp);
> +		dev_pm_opp_put(opp);
> +
> +		dev_dbg(thermal->dev, "[%d] = %lu, level %u\n", i, freq, level);
> +		if (freq < 100 * HZ_PER_MHZ)
> +			break;
> +
> +		thermal->level_table[i] = level;
> +		thermal->thermal_max = i;
> +	}
> +
> +	if (!thermal->thermal_max)
> +		return -EINVAL;
> +
> +	thermal->thermal_event = 0;
> +	thermal->cooling = devm_thermal_of_child_cooling_device_register(dev,
> +									 dev->of_node,
> +									 dev_name(thermal->dev),
> +									 thermal,
> +									 &wave6_cooling_ops);
> +	if (IS_ERR(thermal->cooling))
> +		return dev_err_probe(dev, PTR_ERR(thermal->cooling),
> +				     "register cooling device failed\n");
> +
> +	return 0;
> +}
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.h b/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.h
> new file mode 100644
> index 000000000000..35377a104aca
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-thermal.h
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: (GPL-2.0 OR BSD-3-Clause) */
> +/*
> + * Wave6 series multi-standard codec IP - wave6 thermal cooling interface
> + *
> + * Copyright (C) 2026 CHIPS&MEDIA INC
> + *
> + */
> +
> +#ifndef __WAVE6_VPU_THERMAL_H__
> +#define __WAVE6_VPU_THERMAL_H__
> +
> +#include <linux/thermal.h>
> +
> +struct vpu_thermal_cooling {
> +	struct device *dev;
> +	int thermal_event;
> +	int thermal_max;
> +	struct thermal_cooling_device *cooling;
> +	unsigned int *level_table;
> +};
> +
> +int wave6_vpu_cooling_init(struct device *dev, struct vpu_thermal_cooling *thermal);
> +
> +#endif /* __WAVE6_VPU_THERMAL_H__ */
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu.c b/drivers/media/platform/chips-media/wave6/wave6-vpu.c
> index 42b14772bcb4..7666e8dfa12d 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpu.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu.c
> @@ -605,6 +605,21 @@ static int wave6_vpu_attach_pm_domains(struct wave6_vpu_device *vpu)
>  	return 0;
>  }
>
> +static struct device *wave6_vpu_get_performance_dev(struct wave6_vpu_device *vpu)
> +{
> +	int index;
> +
> +	if (!vpu->num_pm_domains)
> +		return vpu->dev;
> +
> +	index = of_property_match_string(vpu->dev->of_node,
> +					 "power-domain-names", "perf");
> +	if (index < 0 || index >= vpu->num_pm_domains)
> +		return NULL;
> +
> +	return vpu->pd_list->pd_devs[index];
> +}
> +
>  static int wave6_vpu_probe(struct platform_device *pdev)
>  {
>  	const struct wave6_vpu_resource *res;
> @@ -691,6 +706,13 @@ static int wave6_vpu_probe(struct platform_device *pdev)
>  		}
>  	}
>
> +	vpu->thermal.dev = wave6_vpu_get_performance_dev(vpu);
> +	if (vpu->thermal.dev) {
> +		ret = wave6_vpu_cooling_init(vpu->dev, &vpu->thermal);
> +		if (ret)
> +			dev_err(&pdev->dev, "failed to initialize thermal cooling, %d\n", ret);
> +	}
> +
>  	wave6_vpu_allocate_work_buffers(vpu);
>
>  	init_completion(&vpu->fw_done);
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu.h b/drivers/media/platform/chips-media/wave6/wave6-vpu.h
> index 7dbfd9e103d9..0101639d59e0 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpu.h
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu.h
> @@ -12,6 +12,7 @@
>  #include <linux/device.h>
>
>  #include "wave6-vpuconfig.h"
> +#include "wave6-vpu-thermal.h"
>  #include "wave6-vdi.h"
>
>  #define WAVE6_VPU_CORE_PLATFORM_DRIVER_NAME "wave6-vpu-core"
> @@ -86,6 +87,7 @@ struct wave6_vpu_resource {
>   * @work_buffers:	Array of work buffers
>   * @work_buffers_alloc:	Number of allocated work buffers
>   * @work_buffers_avail:	Number of available work buffers
> + * @thermal:		Thermal cooling device
>   * @core_count:		Number of VPU cores holding a wave6_vpu_get() reference
>   * @num_pm_domains:	Number of attached power domains
>   * @pd_list:		List of attached power domains
> @@ -114,6 +116,7 @@ struct wave6_vpu_device {
>  	u32 work_buffers_alloc;
>  	u32 work_buffers_avail;
>
> +	struct vpu_thermal_cooling thermal;
>  	atomic_t core_count;
>
>  	int num_pm_domains;
> --
> 2.53.0
>
>
