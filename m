Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578446;
	b=P1gKjL1l34BkSpBLlw5PSwqJn/luOJgRUolVcalE+eQZ0sRi2kz6EnBNnZ6QLmdT1gjn
	 8ObDhZkdZ2e8tzs0RP/mEkyCneWNPlH/eqQHYOhahdJ7IKbV3mIK+Abc2nlWKPG2J6Ktt
	 c+bgMCxeFcGMWoOUi3Mts33Np0ZS50rp7jg/pqqn8wrUbekr3UebeDt1v7h/4S2NhkMb6
	 nQc7Mz8MUd3AoTilo+sW6Orp08ZIOtfp8+ttoK/gX65Rg6lEKHiAodiYSAuO9wzXCHo+1
	 AQk3ej0k9hQAUbuECXBOYMw9oxnQ7rv9MPNO9tp+LTEqqaDForLbB9rjhKrifauurPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578446;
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
	bh=HZz6R0ZNQdOf9cRgaLj2kwvwhuTiPZcO9Gg4Km+vUuE=;
	b=svDGBb8l5AIGWEDWmXPozTRiZq4YGomQP5cJ2Xm39as3EB9e03mMUgzD2LLSmJNvYGOd
	 4IX9lM+Okb96kHydqf/+49CCarQp6jwJPcZmqJ+FqkkUMEtYi8BVsFLSr/iCF6UrjT51C
	 rKa0PelM4uNghNHMwZa5X9TmMtNbtXiYWWrzUfM+6VkR/TbtAzfeFNgEPKQFnq/qWzVMF
	 cJecpgKghRpjxpSZmnT4I4JJ+6C7FE/kZ/aGApZ1wniwCcsYRV5/P4t95afKpBxRGemlB
	 IpD2kfa/Bp633/757V4eO/JPro/70/iPuj5zldTcr73tMlbwG/dbsAZ2fXz9OwXfBdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=OyRcWzFD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.23
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011023.outbound.protection.outlook.com [52.101.65.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5796C606A32D
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5796C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=OyRcWzFD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=al2rku/yi1aquNI0sCtikKlbKJGWh1jce1Cj1HtREYS13JligP5yHUjCAoExywTqUBeSyTr4g+kGJmcmLbB8o6fmgVPg4r0NmcikboR4Neg6RL/V0pOe9SifnZOtbo1jxeGMjH05hvUQST9Yd9OSNAoQJmrQYBj/H3hcjRob59wobtmxX4/LgIgEzD+B2tkawT8r6nb8U3vpKGWtTGe6F325ppYrpx6+9jKG8HuINN5BFAfQ4IvmNcFdRFv0SJT/K2jCk0K/VINvFkouP5yz3JuDF9W5E5zChdImkVOwyiCGC12Mj5IbKU8v3as6k/dfJFzoJdxxnOjB3UwZYOJH9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HZz6R0ZNQdOf9cRgaLj2kwvwhuTiPZcO9Gg4Km+vUuE=;
 b=eAAjZ3srLcHc2Of6hmUIFwVoik7ervnPr/agj2T7xcNVZvP2p039bpl8l1uHPuon9wL7vh+jCBoz/rni6naPCcOWVticHTOq3bBo284FN6tcK+xt+FXxZGkpEhk+Ef2adrpyO87cdIUIHIm7URA59jUCEG4yZ+GayGSbhouNbLP1AfiTZR6Yqk7wmlLzOsV7ca6g4DXaPUtayAOhEwuoZ+ywmnB/SbNXr3PytDpRBc+/Xr0gCx5ZL7gSZsVC2WBiGRACAf6U8ao8xFRW93ndWgd4Cv2+a1A13Sy8pReDsgNRtJTaHfx/SXtPBc1737ZJ2jy9fTyInY7NtMM72p2o9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HZz6R0ZNQdOf9cRgaLj2kwvwhuTiPZcO9Gg4Km+vUuE=;
 b=OyRcWzFDjlZQjEGgwknO6O5RUmucqReAmdFsFdEd1Ra0PVguKLrwMMHV6F5FDcWZewANmJg9xLqSztkDWZaHhbSjC4DkrAJPxhnmJiTgfhgQSrQBnx1frVPV5pYaTttw5yP2WYaeWUnxw0ttktDLg3Fpo5oi5b0zY0+bnE3OcbOC1maxWobvAJubgW4HjmJueFCrM5wFhosSjTF+kJeX6dHtjWsHQSvZfa2BLmSZE2lPKGtdpZYfUE3qr2z9gsMJZdN7m8q80OPktsQSI2QvSpYzfy+J6TEOkJ/Sthn7MMLR52KuXu7AWtLik6wbcqwNegPJQwbtgDmzO0/Dii80eQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com (2603:10a6:5:3c::17) by
 GVXPR04MB11654.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec 2026
 07:20:42 +0000
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e]) by DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:20:42 +0000
Date: Fri, 18 Dec 2026 09:20:31 +0200
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Alexander Stein <alexander.stein@ew.tq-group.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	linux-arm-kernel@lists.infradead.org, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Dong Aisheng <aisheng.dong@nxp.com>, 
	Jacky Bai <ping.bai@nxp.com>, LnxRevLi@nxp.com, imx@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: imx: Report i.MX6QP in the SoC device attributes
Message-ID: <ayTd1DEoOP9-1cbO@pc>
References: <20261215125033.2253286-1-stefan.ghetu@nxp.com>
 <4491484.mvXUDI8C0e@steina-w>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4491484.mvXUDI8C0e@steina-w>
X-ClientProxiedBy: FR2P281CA0177.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9f::13) To DB7PR04MB4474.eurprd04.prod.outlook.com
 (2603:10a6:5:3c::17)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4474:EE_|GVXPR04MB11654:EE_
X-MS-PublicTrafficType: Email
client-request-id: 12956b6d-ca59-40e7-aa9b-ad152c961109
request-id: 521071b8-169c-4187-b1e0-08df5cd76caa
X-MS-Office365-Filtering-Correlation-Id: 521071b8-169c-4187-b1e0-08df5cd76caa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|19092799006|18002099003|22082099003|10067099003|261022075727099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	oeYgcQE3W0cRs5CejfuPJruXwPYGERsFdApdntxfrP2+DF7Ehh8ilGbhrMxbqLtE+trXyMES2iJzAiTNbigFvvVpR0k9QnrFJCEItEPrQiA7v9yxQ2z+hx0TCYekuLE8eAdoYQM41HihWNS8UDP1x4vi2ectgdSCgZy5BmV0fSrBQ3xNEeswvQ+3g5P93sbLMTKUqSeUsl7O0Fi8exvQgtboAMT87uoig7hJm+BI1ubhRVevGUsdVUwMEkWFc4+tmxxpH3jHOOJKd6Xmqjv9wOMWCaB4G6cv7VwZvn3Xqm++9JeEacL/lqm/FL3K/Fyk6odrf3jm7KETnu2mFNsb+t3Px4elsLFSXpevNfFtu0yJv6tp16lbnFkKIT0JoH+/WhJvwDNL7GJNb4cJORmIConV3E4/MQ9Jz8BC4UaXrkh2Anny9qAaFbumsmQbZKYAW3DaZ86YicyhUkkHKIafrpHoj2IlE3mAZbj5HqL+OxEhNoSwHQlasgHO4/QCkM9tx0j/7tbtK46tp5/btgHxagJhFZTaFxin7EuwjIad3GshiTf9Ix0lsWO42CMRGEXWvT6cvgk/IlXVB1dePAsA4phtG1FfwUsbuZ98EXRPEsKolToMDGj5irODzngm2OE8u5rlMRS6mydkyqSzmXTg7qWfxMBqntQ0yz7pYPu1Nck=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261022075727099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?crj4VuUxdnDfXpunIeNkwzpntMiD8Cds4k4VXXTXv4bAJXOO947URZ/5c7iK?=
 =?us-ascii?Q?7Xq4zQ0bsCgo4w46fkdS2dGLgUD+PPvdnVzJDCgHvMJ5mCFyEPi8d1xczqeu?=
 =?us-ascii?Q?hYxwJlIgCsrVZ5ycKh3PA08lpfAoPBFp5QhtzOvwEcXRgBzo6ci1JGImFctA?=
 =?us-ascii?Q?T/h1XKRU5hCymRWLuQbxPcyqvJoRT0yxWM+iH9WReD2b27R+hnzRrMrSTy/0?=
 =?us-ascii?Q?7qcyYZdn85Y7D8wjvr/S094W69BfF8KEFbROSgkrEO9Vuo6mCEVYByv+3ze7?=
 =?us-ascii?Q?JuFnLUpMc8aa57SvVejuO8rT9tpBm/o1HYR7WXfM3H3xC8inOt5wxClSECsQ?=
 =?us-ascii?Q?IVdYY89PmK9zZ87q64o6RbjIF3wgzKU5IwbpBN4IqukeUhpRGXtHFqfWpzax?=
 =?us-ascii?Q?sqM9Pz0Cz9sEsUUCrgGUoNA8BcbHikHY0WQFaVLHR4Rk7/6yBWkkVDYKS953?=
 =?us-ascii?Q?N+MfVnQXI6fFn9s/Actnav7EWaNXwNp1i0K5zOOUNRQ1TJ+yZlIKMFbg4P2i?=
 =?us-ascii?Q?aX/eMqgPAr0vYSSrHHx9CoaQMRMEoRjDsgOMwFtvEtPyAjM38bnHaEltAfLC?=
 =?us-ascii?Q?tyPwqwfpqe7DAwU8tK14ZmkJ8yrJDnvOUzcLLjRVdOm2nB1R2bmJAzvNogFY?=
 =?us-ascii?Q?PhttPAj/mkr+HakFlYIHLkB1aFH6BlzREv6d8erRyPJWmBjYjmlRR3GRTr7f?=
 =?us-ascii?Q?0vxuLouRjMw0vewoOXCgE2psguuxGzPG4BZhiJjND4SLapjYXMS7+W07hkwD?=
 =?us-ascii?Q?TqFsghzkJFSxPweS4ZjHbwvWKLbvjUnAtYQrKRAVYQpzA9KjqDhNw96Il5oV?=
 =?us-ascii?Q?li69yfKR98yIc4js4pdTtWpPc/82An2wXJi8VKq/FLJ+7lGDzWC+2qZJKvQ2?=
 =?us-ascii?Q?pt9kbXFNQTzSnxN4cC49CeTQ1yZcwgx6IkQSg9jUXtA+f9y7g9Lv+2Yrr8lo?=
 =?us-ascii?Q?Sp0Pe2DdANjbUzY+tn7Dm8qtVoHNHr0/ARb9I5tfYtksZ7TMxZLwYBT052Rh?=
 =?us-ascii?Q?irMh9ZCvvNYWL2xLdn2HM49uEVWFsps9d/rv1RFI+WQUoPUrsw1oiorVUgbR?=
 =?us-ascii?Q?/uwQnwBU9n/T8xvbsdRML3rupWALKimDb1O4qJwM8x0HKnSGVLOEVGuK8SVo?=
 =?us-ascii?Q?68e2Yrw36QV0rbz8G98XVsi7bdcnHkfn8V7RIEuUmTZVKkeClyF8vNZeuGBb?=
 =?us-ascii?Q?Eu+71E5Zfxdy/99HC0GPQKpZJaJPqdWCnlke6s1qSwNCKaeQllc8ZcF3OFo3?=
 =?us-ascii?Q?TcSd7mlDhAAg/e9zEvzdLExDD+ooVeMdcJ29DVecIKHLDpgbKgLvk8sAXpzp?=
 =?us-ascii?Q?IQFXsgJN32xem3vxuVhEJqszKmT3jU/+T7bk5NQrtLQzi8WLax8qOyUOEqKi?=
 =?us-ascii?Q?+3+IN7kb7PLU+xE5nZTlLDp2MGXI+eLo+OGlK8yNbxrKTdh+f8RPHGYAv0Vl?=
 =?us-ascii?Q?n9WQPQtdz5cml66rIg2OAxb+NYUHK4+C/QdCxFtCmlllE9G04lrRi3TkwilB?=
 =?us-ascii?Q?lF1hCSAgylrf8RrS/wY/X8AZL9CmRKNja3/iPjgyAHBNBvNlmN2LYrlAo1+v?=
 =?us-ascii?Q?3Yhg+NjkYwDEPQSr/gzj+95FCJqtc/o5YE54bZlUGpFBvYS1BjyYzkEKp3l7?=
 =?us-ascii?Q?5UucS1cEquZs44Jn0UOTYQofbV7e1/8H08e7NCWljUQ27TSpuS7078vy5mfa?=
 =?us-ascii?Q?V+kwp9gk3d5jVkVu+qRNrgaAh99q85oGDKb/DgASSzam3r4u0ZJc2JKma53l?=
 =?us-ascii?Q?XrTr19N2RA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 521071b8-169c-4187-b1e0-08df5cd76caa
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4474.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:20:42.5165
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XsRDgq2ikHOM+q/Pja5ZVOlX6KbA6+MNlm/ZgmThhvogr3PkNaGqN0hoanEk9riSBMR3pwDFuemFDvW17fMCHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB11654

On Wed, Dec 16, 2026 at 09:42:04AM +0100, Alexander Stein wrote:
> That about the i.MX6DP?

i.MX6DP reads the same digprog as i.MX6QP, so it is reported as
"i.MX6QP" too, matching the boot message. Same as i.MX6D, which
already shows up as "i.MX6Q". Telling Dual from Quad apart would
need the core-count fuse, which I'd leave out of scope here.

Thanks,
Stefan
