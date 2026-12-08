Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748176;
	b=uyi/9AqwgZX7sfjwFrGDuc0zqzinwUl19yQKknknN7akoi0RqTfEe3ou1dj0BIzOREDv
	 tfChXtXEG7QDJEQgPDFdjNmUC5o0K5NRaSTsa3S4U8ztRV2GjsCDv9uD8y7SK8YwT1+gU
	 PluUeJwp6XsD71oDePOqncC64OzkoxnR47yr6qd5W8A9oljARZPmtfWii4fUBVqvrQYc8
	 RzYIjn9gBNUuZPg5Ci1G0uDDrpovyZ8D/0W7YSlqTDrD4ThQn+hZ3GBK1tloTDECbUXaL
	 c+eOaeDMTW/n90L4DPDpNLHGoj9rZXrjbds61dR+ElNdwMaacYeya+CwCezO5RBFOhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748176;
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
	bh=M6CV8wJUrHeoznInYzJSrbYc5azE0SOiFk95MebGIjw=;
	b=Cf3Yj4yBRq1a9cm3CUcfSDJMfp5t+bNuDPguDcXOWwkraQrcK4nIgb1ofkSQJ6m/JUDM
	 lrt/Wn/bbvxwQa6IMJ0sh27CKPf8a1WohNLg0Y7DATfjJOBF7nAd0JJrYdAHTHugWUoln
	 3198UzkD7yEd/AqGHx+Zuag0TLrCv5kC9852bnWokm08nj0ajvXYYizJFDt74RdVMfvIa
	 hxIdyafcGoLtr9EYnEJMuLsUJKWhRX2Z9WMdO7s1lW4AZelMOup8PF8dgSGeblyq44zdK
	 aCQR/ykLKmlQZfG68yRlW0lX/Wb/lr3QAN58o8ANxIcTHuPP+cXpiEBkaZgIk0uU9Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kkcYTEP3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.9
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013009.outbound.protection.outlook.com [40.107.162.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E52606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 16:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kkcYTEP3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dq6n2l0rbR1uSMrfurb5e+zvZusvm5PQyXq8t6V+e6Aaza35MudrT8c2DsPCd2ge0zEds1XYqPKxT9yfjPdBXkVfge5/TTwZ1q+gHVvoQV80efF2al1hcrrj0E0kl3ElOBk9VnSPg7d6LlQ1Kr/8cCUSbdWn7FIGMeSDO5ZlGizDkeR7PZp711qiT2PtCury0elgwuev7s2f73odWJ+w9BsVLj5FRcNJx7DE4A4oMQ1m8s3pZwyDXo8xMw2i+bLhyiswRBx0vbP/8uMVXC9ZQ8dP/JEO37NYsbHW+Bn7lriLoPLnV0c4Mp6h/zfpQ8IeyNSaGNe9TeemUMy+Xc2KKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M6CV8wJUrHeoznInYzJSrbYc5azE0SOiFk95MebGIjw=;
 b=W8ZbeYxO8jaV5TnEWHkxkABvzzs4i9IAd4sVYcpbfBrULfetnLDcNJAwljcaylPDc6Xggiyz0Euinn0XwAYQWlU25Y9ifhUeqUR81SMm7ZCi9Z9KCBe99DBm7ATPHRDI2zhQiFl0jN4NGzGl0S63lYo/uE9LqpVGzBeeqbAkrS/nxTYB7fawsIsykug6djmVY/XRxGkeKV9JmoZU8rW/r8/1rAQJbdqis6MeZ0UYPmSl2oEG7Z2UnxDTNalOqlZWUB9gAC1DmN+B54FteYmBMrLw9aj73dvKFAZkyEbbBCLsUkY8t5ekQe0OX1u1J2lxr5Id9zcuyR8uEnGX6gRRqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M6CV8wJUrHeoznInYzJSrbYc5azE0SOiFk95MebGIjw=;
 b=kkcYTEP3cA3/S1vjbWtkSye0NkgzyCESNtf9nwtLqs4LwV6JTr7fRbnTP930/J7sflVj6HyEA5k1XATShTjuNykbVIjGZorCrn19QblGKJnauT1wjgaBSxXoAg9FwWTccNhxXvrdout5hjprvaSLlu36D2GMVA6Cjejec40+nqoioj34s/t2k2abf6RqGRfPtr73VK2PoE9la9E/vuuLDamut0F4qEZHKTedF1MlVHkt8nRhmEWIwOtCJEDAajoP1P2+mSCM8VE3UzL8HX3JAkUoXIA+JDw03WLqGFSe29bVkFTBdIwACUaGbbe4GWDLiYk40BUBI3Gv+YFqPz5j6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB8PR04MB6859.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 16:42:51 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:42:51 +0000
Date: Tue, 8 Dec 2026 10:42:36 -0600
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
Subject: Re: [PATCH v9 08/11] media: chips-media: wave6: Add trace and debugfs
Message-ID: <axgzfAeMRnS-erV_@SMW015318>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <7b852aa799f4cf0d42f83029f8762147a3556788.1796632836.git.nas.chung@chipsnmedia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7b852aa799f4cf0d42f83029f8762147a3556788.1796632836.git.nas.chung@chipsnmedia.com>
X-ClientProxiedBy: PH8P221CA0052.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:346::16) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB8PR04MB6859:EE_
X-MS-PublicTrafficType: Email
client-request-id: ddc09056-8856-4f72-a7bf-e2c199e4dd6d
request-id: b366b8d7-b9ed-4b7c-d693-08df554a4c4f
X-MS-Office365-Filtering-Correlation-Id: b366b8d7-b9ed-4b7c-d693-08df554a4c4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|7416014|366016|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|3023799007|22082099003|18002099003|261028144727099003|56012099006|10067099003|261021121427099003|261102123227099003|261026140227099003|261026121527099003|261021123027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	wV+LGNeHok5FrEp7IpWoqwXlfxUWzR4OdjKURRmOQ2qeobeGxu8mCO6kYuxD9e7osfIys79h5zjdtkzaiuRStGD97jStyxPFAC+LSnEcvuldhe8dtFioDaAq7JEFgSiTjurzld0hzubADIiqfgybYnfEG+b8ASjo3iRHQ19fFGXvWdiei6ZKHzyxddT5OJGNwbvNNTjGA6+31LXkfvlehCCCwXYfIXpYGL4OZtxJCU+X6upEJ1rcryIa/VYaq0lSAYbmw/6XY+dhrNUXwYr8xSWfwUBCclBSL9QPH1xVuWyBOO2JbHdGhpy9JAogPW9oBzlPhPTRvzCGH5cc1bgXKj4YI/+CUI8XmPu/1Bh2wwsrab/mSYV4/ponUtW/BAySMAPkegsYeI3dWDqA7zN9kut/MF2y8v0POwZdwfqd+TS+RTQ5NnzQl/CoKW2rsCnBVHTcZcxOQxPJLOWui/PFXaSziFmRZoTjZERJ7NnGHpu1VszWilGuNDD9MGRkwXYK748UzE9wJKGg5uaygGCwQsoUX4zXbiAGlTjn/6pULJrHqJ6CsrbLCggJ+7VihjmsLl7XlhKv430qynxxEvwJq0pr3wpHWHIHAAmkRCmZjn2t4wbmTu9RIW2ZoCVBPgnML8HOcfQEcaiHGW3wl48kOQdGlnnoTckgxptw44LGNz4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(7416014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261028144727099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GXD/4YV+uaDJ90rdmiRw2UsTmh1MNxzZUu+iafnyKw67Z2P4MbRbrRY391CO?=
 =?us-ascii?Q?lJ4pOCQul9/r3EKAPDhHrBA2F/meh0Mdn8EDqS1ao5fyCDCKf5hJYutDojto?=
 =?us-ascii?Q?LyTcHOmynMgtjKF9pUMNdfeEBBcQ5QT4BsmtQDply8aRzCKnvrlpQDG6pVtV?=
 =?us-ascii?Q?tZivJQRTyGqVCXOpgNwOQYpbtD9S431JDJ3cxQ+uZ8LJXp5ULsdkTCZGd47n?=
 =?us-ascii?Q?SP6dJZgPFgehE9GM5LkZpeIzCFCmqqyYco8s8i1QRJADHvsPSvZSTeerqaws?=
 =?us-ascii?Q?9zoqgbP1ToKbt92SgRu1j/QqmCw0D87HGJmcVWlr3np7OBkmumAotVuSHiDT?=
 =?us-ascii?Q?V/no1uhV5bpSKQMqFOZTA3B+2S/xd+nH1sxfF8GphGqAMLXc5/Mju0T8TF03?=
 =?us-ascii?Q?JwcfnF1tMrlR8n8czQnHxdy96F7hBmj95yL2aj3F8JnNUZAdIXhPZn+p+g5J?=
 =?us-ascii?Q?N+k7IanUJWiy3cNZslUbnYMNDtwAwDl1nQwiCZ9rKEkXyyB/LaSrdbaEvcgZ?=
 =?us-ascii?Q?PRXq63kz1E72n/G+DIWAsMGd6FgZU2QzSl9LfvzhwoeoVIOVH7S5UCZy1021?=
 =?us-ascii?Q?atJFDA6NRgWayssWbLXxXA9+dvkWP3cDR3y7ejuZIC47l6DzouVeJ8AG48uK?=
 =?us-ascii?Q?N5PkgTVVFJYbgFyvbuqn0RTIcGpRKETtLTYkDFoJm4ZKRNzBQEGLBWdrr740?=
 =?us-ascii?Q?MxD5Q7wEwoEIdtaSMAqpvJGBjqw9O2oxC14OBOOKl5gzi0HN2CyYP/d9Tt08?=
 =?us-ascii?Q?QuO2RD04aKPe4FGp6N1xiVWrY7M+iMJu6tUpnefr4odydkbWn3/dbaJpZh+Q?=
 =?us-ascii?Q?qjXL3qoYAeXxlcSlIrw+NkrK8LnSrDRIc7dFX6CQxEBjbcrapwxCKnDjwNyP?=
 =?us-ascii?Q?/msM+/vGGL1P0fd7gKHyssGuTKubvT1p8cl1IZj8FgH/QhyyuSvDt3flfag2?=
 =?us-ascii?Q?CrE1AHpxmEEhbt5O2HIZhqUJ6rfvpWZJr9RQEU1CAF1iwR2eyS5C1sYQacZm?=
 =?us-ascii?Q?luGiLjuCFTQYwrP5A9X+2qgj18SOxGVJl3YKShKpWuCVgKpzeUYQxgiiwyrO?=
 =?us-ascii?Q?fEneTSybiQn//b0b4R1m9JJMvE6wkIvqR/wIddxoJ7l3kHN3rRB6ls39L8dO?=
 =?us-ascii?Q?QbMadFExUxDNlzpMCORW7mFx6Rm3Pp2lRXeBxlYn9dgDw4HpZ44YHNfT/s7f?=
 =?us-ascii?Q?E3cPclT4uIux+0Zu+dkHbB2JkAnnf/a2yzsKaalnaJJ0axv1wgeEr1LKrbjc?=
 =?us-ascii?Q?83nT+gu3KiWtyVdeAv65blMchQiAWEpB9BpY7HnhuOcjspQYS1kTwwVHLk6V?=
 =?us-ascii?Q?/+KfAizCfnRODw/Uue8wCoGcmuO6U5xqx9lQAWaIN56tNcS0KGNmIdoSbOdf?=
 =?us-ascii?Q?UkYyLvmpjXKB+zGSf8mmXDvmTQJHVCIAg8cS54P8aNQYBijJ7sFPvRvxR5LH?=
 =?us-ascii?Q?D2yJwAYKPILfU4YiYVRfNho7aYelof8srhoLuOm5wow4weUwnKwqhQSi1NRX?=
 =?us-ascii?Q?phMNWMU5ZlXmnAcx+l6ouwPDOUPD1VsWou7TXZQEYhz8AWR5x5l5U+BY0ZHh?=
 =?us-ascii?Q?ZG29HDR8pA3C+67dvUc6Tce3wJ1a7HRWd9MpiCebC88wcq5ws+s9SvRaY5c8?=
 =?us-ascii?Q?xi9/OmaSp4aEwwYY3uWsi5uIT7S212XUchdjV2dIpg9cS+s/LinuGc8wQDs8?=
 =?us-ascii?Q?kjwf/2HVlYLLUHJ84r39dmFbyf4FaqqHhFskGTJCoT16LjpHBEIl78OVBMVq?=
 =?us-ascii?Q?+5Xx07R6fQUCfNzTqzhqxPhiyJxw5trjrTZBo6gV3bZ6Ndnhrop9?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b366b8d7-b9ed-4b7c-d693-08df554a4c4f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:42:51.1945
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RWhxRfbEcKp8nWsMUQtoXM+0NEsZcHoOsTvrCuBkAN77gYWEtfOpxUG6TxBeyxY9ikQzDK4x5OooD3QFnCS3Vsg9CIMu3jJ+j3fS/NAQD0YH8vnpKioklvop6sldDhhc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6859

On Tue, Dec 08, 2026 at 09:43:20AM +0900, Nas Chung wrote:
> Add debugfs entries and trace events to provide detailed
> debugging information.
>
> Help diagnose issues and improve debugging capabilities for the
> Wave6 core driver.
>
> Print a readable reason for the known firmware system errors instead
> of only the raw fail reason code.
>
> Tested-by: Ming Qian <ming.qian@oss.nxp.com>
> Tested-by: Marek Vasut <marek.vasut@mailbox.org>
> Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  .../media/platform/chips-media/wave6/Makefile |   4 +
>  .../platform/chips-media/wave6/wave6-hw.c     |  48 ++-
>  .../platform/chips-media/wave6/wave6-trace.h  | 284 ++++++++++++++++++
>  .../chips-media/wave6/wave6-vpu-core.c        |  14 +
>  .../chips-media/wave6/wave6-vpu-dbg.c         | 147 +++++++++
>  .../chips-media/wave6/wave6-vpu-dbg.h         |  14 +
>  .../chips-media/wave6/wave6-vpu-dec.c         |  25 +-
>  .../chips-media/wave6/wave6-vpu-enc.c         |  27 +-
>  .../chips-media/wave6/wave6-vpu-v4l2.c        |   3 +
>  .../platform/chips-media/wave6/wave6-vpuapi.h |   5 +
>  10 files changed, 560 insertions(+), 11 deletions(-)
>  create mode 100644 drivers/media/platform/chips-media/wave6/wave6-trace.h
>  create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-dbg.c
>  create mode 100644 drivers/media/platform/chips-media/wave6/wave6-vpu-dbg.h
>
> diff --git a/drivers/media/platform/chips-media/wave6/Makefile b/drivers/media/platform/chips-media/wave6/Makefile
> index 53ee91b88bed..426af279af6f 100644
> --- a/drivers/media/platform/chips-media/wave6/Makefile
> +++ b/drivers/media/platform/chips-media/wave6/Makefile
> @@ -1,8 +1,12 @@
>  # SPDX-License-Identifier: GPL-2.0
>
> +# tell define_trace.h where to find the trace header
> +CFLAGS_wave6-vpu-core.o := -I$(src)
> +
>  wave6-objs += wave6-vpu.o \
>  	      wave6-vpu-core.o \
>  	      wave6-vpu-v4l2.o \
> +	      wave6-vpu-dbg.o \
>  	      wave6-vpuapi.o \
>  	      wave6-vpu-dec.o \
>  	      wave6-vpu-enc.o \
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-hw.c b/drivers/media/platform/chips-media/wave6/wave6-hw.c
> index 17c1514cbfd9..0fd57524f4dc 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-hw.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-hw.c
> @@ -10,31 +10,71 @@
>  #include "wave6-vpu-core.h"
>  #include "wave6-hw.h"
>  #include "wave6-regdefine.h"
> +#include "wave6-trace.h"
>
>  void wave6_vpu_writel(struct vpu_core_device *core, u32 addr, u32 data)
>  {
>  	wave6_vdi_writel(core->reg_base, addr, data);
> +	trace_wave6_vpu_writel(core->dev, addr, data);
>  }
>
>  u32 wave6_vpu_readl(struct vpu_core_device *core, u32 addr)
>  {
> -	return wave6_vdi_readl(core->reg_base, addr);
> +	u32 data;
> +
> +	data = wave6_vdi_readl(core->reg_base, addr);
> +	trace_wave6_vpu_readl(core->dev, addr, data);
> +
> +	return data;
>  }
>
>  void wave6_vpu_writel_relaxed(struct vpu_core_device *core, u32 addr, u32 data)
>  {
>  	wave6_vdi_writel_relaxed(core->reg_base, addr, data);
> +	trace_wave6_vpu_writel(core->dev, addr, data);
>  }
>
>  u32 wave6_vpu_readl_relaxed(struct vpu_core_device *core, u32 addr)
>  {
> -	return wave6_vdi_readl_relaxed(core->reg_base, addr);
> +	u32 data;
> +
> +	data = wave6_vdi_readl_relaxed(core->reg_base, addr);
> +	trace_wave6_vpu_readl(core->dev, addr, data);
> +
> +	return data;
>  }
>
>  static void wave6_print_reg_err(struct vpu_core_device *core, u32 cmd,
>  				u32 fail_reason)
>  {
> -	dev_err(core->dev, "cmd 0x%x: failure: 0x%x\n", cmd, fail_reason);
> +	struct device *dev = core->dev;
> +
> +	switch (fail_reason) {
> +	case WAVE6_SYSERR_QUEUEING_FAIL:
> +		dev_err(dev, "cmd 0x%x: queueing failure 0x%x\n", cmd, fail_reason);
> +		break;
> +	case WAVE6_SYSERR_RESULT_NOT_READY:
> +		dev_err(dev, "cmd 0x%x: result not ready 0x%x\n", cmd, fail_reason);
> +		break;
> +	case WAVE6_SYSERR_ACCESS_VIOLATION_HW:
> +		dev_err(dev, "cmd 0x%x: access violation 0x%x\n", cmd, fail_reason);
> +		break;
> +	case WAVE6_SYSERR_WATCHDOG_TIMEOUT:
> +		dev_err(dev, "cmd 0x%x: watchdog timeout 0x%x\n", cmd, fail_reason);
> +		break;
> +	case WAVE6_SYSERR_BUS_ERROR:
> +		dev_err(dev, "cmd 0x%x: bus error 0x%x\n", cmd, fail_reason);
> +		break;
> +	case WAVE6_SYSERR_DOUBLE_FAULT:
> +		dev_err(dev, "cmd 0x%x: double fault 0x%x\n", cmd, fail_reason);
> +		break;
> +	case WAVE6_SYSERR_VPU_STILL_RUNNING:
> +		dev_err(dev, "cmd 0x%x: still running 0x%x\n", cmd, fail_reason);
> +		break;
> +	default:
> +		dev_err(dev, "cmd 0x%x: failure: 0x%x\n", cmd, fail_reason);
> +		break;
> +	}
>  }
>
>  static void wave6_dec_set_display_buffer(struct vpu_instance *inst, struct frame_buffer fb)
> @@ -181,6 +221,8 @@ static void wave6_send_command(struct vpu_core_device *core, u32 id, u32 std, u3
>  	vpu_write_reg_relaxed(core, W6_VPU_BUSY_STATUS, BUSY_STATUS_SET);
>  	vpu_write_reg_relaxed(core, W6_COMMAND, cmd);
>  	vpu_write_reg(core, W6_VPU_HOST_INT_REQ, HOST_INT_REQ_ON);
> +
> +	trace_wave6_vpu_send_command(core, id, std, cmd);
>  }
>
>  static int wave6_send_command_sync(struct vpu_core_device *core, u32 id,
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-trace.h b/drivers/media/platform/chips-media/wave6/wave6-trace.h
> new file mode 100644
> index 000000000000..430f0847310d
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-trace.h
> @@ -0,0 +1,284 @@
> +/* SPDX-License-Identifier: (GPL-2.0 OR BSD-3-Clause) */
> +/*
> + * Wave6 series multi-standard codec IP - wave6 driver tracer
> + *
> + * Copyright (C) 2026 CHIPS&MEDIA INC
> + */
> +
> +#undef TRACE_SYSTEM
> +#define TRACE_SYSTEM wave6
> +
> +#if !defined(__WAVE6_TRACE_H__) || defined(TRACE_HEADER_MULTI_READ)
> +#define __WAVE6_TRACE_H__
> +
> +#include <linux/tracepoint.h>
> +
> +DECLARE_EVENT_CLASS(wave6_vpu_register_access,
> +		    TP_PROTO(struct device *dev, u32 addr, u32 value),
> +		    TP_ARGS(dev, addr, value),
> +		    TP_STRUCT__entry(__string(name, dev_name(dev))
> +				     __field(u32, addr)
> +				     __field(u32, value)),
> +		    TP_fast_assign(__assign_str(name);
> +				   __entry->addr = addr;
> +				   __entry->value = value;),
> +		    TP_printk("%s:0x%03x 0x%08x",
> +			      __get_str(name), __entry->addr, __entry->value));
> +
> +DEFINE_EVENT(wave6_vpu_register_access, wave6_vpu_writel,
> +	     TP_PROTO(struct device *dev, u32 addr, u32 value),
> +	     TP_ARGS(dev, addr, value));
> +DEFINE_EVENT(wave6_vpu_register_access, wave6_vpu_readl,
> +	     TP_PROTO(struct device *dev, u32 addr, u32 value),
> +	     TP_ARGS(dev, addr, value));
> +
> +TRACE_EVENT(wave6_vpu_send_command,
> +	    TP_PROTO(struct vpu_core_device *core, u32 id, u32 std, u32 cmd),
> +	    TP_ARGS(core, id, std, cmd),
> +	    TP_STRUCT__entry(__string(name, dev_name(core->dev))
> +			     __field(u32, id)
> +			     __field(u32, std)
> +			     __field(u32, cmd)),
> +	    TP_fast_assign(__assign_str(name);
> +			   __entry->id = id;
> +			   __entry->std = std;
> +			   __entry->cmd = cmd;),
> +	    TP_printk("%s: inst id %d, std 0x%x, cmd 0x%x",
> +		      __get_str(name), __entry->id,
> +		      __entry->std, __entry->cmd));
> +
> +TRACE_EVENT(wave6_vpu_irq,
> +	    TP_PROTO(struct vpu_core_device *core, u32 irq, u32 idc),
> +	    TP_ARGS(core, irq, idc),
> +	    TP_STRUCT__entry(__string(name, dev_name(core->dev))
> +			     __field(u32, irq)
> +			     __field(u32, idc)),
> +	    TP_fast_assign(__assign_str(name);
> +			   __entry->irq = irq;
> +			   __entry->idc = idc;),
> +	    TP_printk("%s: irq 0x%x, idc 0x%x",
> +		      __get_str(name), __entry->irq, __entry->idc));
> +
> +TRACE_EVENT(wave6_vpu_set_state,
> +	    TP_PROTO(struct vpu_instance *inst, u32 state),
> +	    TP_ARGS(inst, state),
> +	    TP_STRUCT__entry(__string(name, dev_name(inst->dev->dev))
> +			     __field(u32, id)
> +			     __string(cur_state, wave6_vpu_instance_state_name(inst->state))
> +			     __string(nxt_state, wave6_vpu_instance_state_name(state))),
> +	    TP_fast_assign(__assign_str(name);
> +			   __entry->id = inst->id;
> +			   __assign_str(cur_state);
> +			   __assign_str(nxt_state);),
> +	    TP_printk("%s: inst[%d] set state %s -> %s",
> +		      __get_str(name), __entry->id,
> +		      __get_str(cur_state), __get_str(nxt_state)));
> +
> +DECLARE_EVENT_CLASS(wave6_vpu_inst_internal,
> +		    TP_PROTO(struct vpu_instance *inst, bool is_out),
> +		    TP_ARGS(inst, is_out),
> +		    TP_STRUCT__entry(__string(name, dev_name(inst->dev->dev))
> +				     __field(u32, id)
> +				     __string(type, is_out ? "output" : "capture")
> +				     __field(u32, pixelformat)
> +				     __field(u32, width)
> +				     __field(u32, height)
> +				     __field(u32, buf_cnt_src)
> +				     __field(u32, buf_cnt_dst)
> +				     __field(u32, processed_cnt)
> +				     __field(u32, error_cnt)),
> +		    TP_fast_assign(__assign_str(name);
> +				   __entry->id = inst->id;
> +				   __assign_str(type);
> +				   __entry->pixelformat = is_out ? inst->src_fmt.pixelformat :
> +								   inst->dst_fmt.pixelformat;
> +				   __entry->width = is_out ? inst->src_fmt.width :
> +							     inst->dst_fmt.width;
> +				   __entry->height = is_out ? inst->src_fmt.height :
> +							      inst->dst_fmt.height;
> +				   __entry->buf_cnt_src = inst->queued_src_buf_num;
> +				   __entry->buf_cnt_dst = inst->queued_dst_buf_num;
> +				   __entry->processed_cnt = inst->processed_buf_num;
> +				   __entry->error_cnt = inst->error_buf_num;),
> +		    TP_printk("%s: inst[%d] %s %c%c%c%c %dx%d, input %d, %d, process %d, error %d",
> +			      __get_str(name), __entry->id, __get_str(type),
> +			      __entry->pixelformat,
> +			      __entry->pixelformat >> 8,
> +			      __entry->pixelformat >> 16,
> +			      __entry->pixelformat >> 24,
> +			      __entry->width, __entry->height,
> +			      __entry->buf_cnt_src, __entry->buf_cnt_dst,
> +			      __entry->processed_cnt, __entry->error_cnt));
> +
> +DEFINE_EVENT(wave6_vpu_inst_internal, wave6_vpu_start_streaming,
> +	     TP_PROTO(struct vpu_instance *inst, bool is_out),
> +	     TP_ARGS(inst, is_out));
> +
> +DEFINE_EVENT(wave6_vpu_inst_internal, wave6_vpu_stop_streaming,
> +	     TP_PROTO(struct vpu_instance *inst, bool is_out),
> +	     TP_ARGS(inst, is_out));
> +
> +TRACE_EVENT(wave6_vpu_dec_pic,
> +	    TP_PROTO(struct vpu_instance *inst, u32 srcidx, u32 size),
> +	    TP_ARGS(inst, srcidx, size),
> +	    TP_STRUCT__entry(__string(name, dev_name(inst->dev->dev))
> +			     __field(u32, id)
> +			     __field(u32, srcidx)
> +			     __field(u32, start)
> +			     __field(u32, size)),
> +	    TP_fast_assign(__assign_str(name);
> +			   __entry->id = inst->id;
> +			   __entry->srcidx = srcidx;
> +			   __entry->start = inst->codec_info->dec_info.stream_rd_ptr;
> +			   __entry->size = size;),
> +	    TP_printk("%s: inst[%d] src[%2d] %8x, %d",
> +		      __get_str(name), __entry->id,
> +		      __entry->srcidx, __entry->start, __entry->size));
> +
> +TRACE_EVENT(wave6_vpu_source_change,
> +	    TP_PROTO(struct vpu_instance *inst, struct dec_seq_info *info),
> +	    TP_ARGS(inst, info),
> +	    TP_STRUCT__entry(__string(name, dev_name(inst->dev->dev))
> +			     __field(u32, id)
> +			     __field(u32, width)
> +			     __field(u32, height)
> +			     __field(u32, profile)
> +			     __field(u32, level)
> +			     __field(u32, tier)
> +			     __field(u32, min_fb_cnt)
> +			     __field(u32, disp_delay)
> +			     __field(u32, quantization)
> +			     __field(u32, colorspace)
> +			     __field(u32, xfer_func)
> +			     __field(u32, ycbcr_enc)),
> +	    TP_fast_assign(__assign_str(name);
> +			   __entry->id = inst->id;
> +			   __entry->width = info->pic_width;
> +			   __entry->height = info->pic_height;
> +			   __entry->profile = info->profile;
> +			   __entry->level = info->level;
> +			   __entry->tier = info->tier;
> +			   __entry->min_fb_cnt = info->min_frame_buffer_count;
> +			   __entry->disp_delay = info->frame_buf_delay;
> +			   __entry->quantization = inst->quantization;
> +			   __entry->colorspace = inst->colorspace;
> +			   __entry->xfer_func = inst->xfer_func;
> +			   __entry->ycbcr_enc = inst->ycbcr_enc;),
> +	    TP_printk("%s: inst[%d] %dx%d profile %d %d %d min_fb %d delay %d color %d %d %d %d",
> +		      __get_str(name), __entry->id,
> +		      __entry->width, __entry->height,
> +		      __entry->profile, __entry->level, __entry->tier,
> +		      __entry->min_fb_cnt, __entry->disp_delay,
> +		      __entry->quantization, __entry->colorspace,
> +		      __entry->xfer_func, __entry->ycbcr_enc));
> +
> +TRACE_EVENT(wave6_vpu_dec_done,
> +	    TP_PROTO(struct vpu_instance *inst, struct dec_output_info *info),
> +	    TP_ARGS(inst, info),
> +	    TP_STRUCT__entry(__string(name, dev_name(inst->dev->dev))
> +			     __field(u32, id)
> +			     __field(u32, dec_flag)
> +			     __field(u32, dec_poc)
> +			     __field(u32, disp_flag)
> +			     __field(u32, disp_cnt)
> +			     __field(u32, rel_cnt)
> +			     __field(u32, src_ch)
> +			     __field(u32, eos)
> +			     __field(u32, error)
> +			     __field(u32, warn)),
> +	    TP_fast_assign(__assign_str(name);
> +			   __entry->id = inst->id;
> +			   __entry->dec_flag = info->frame_decoded;
> +			   __entry->dec_poc = info->decoded_poc;
> +			   __entry->disp_flag = info->frame_display;
> +			   __entry->disp_cnt = info->disp_frame_num;
> +			   __entry->rel_cnt = info->release_disp_frame_num;
> +			   __entry->src_ch = info->notification_flags & DEC_NOTI_FLAG_SEQ_CHANGE;
> +			   __entry->eos = info->stream_end;
> +			   __entry->error = info->error_reason;
> +			   __entry->warn = info->warn_info;),
> +	    TP_printk("%s: inst[%d] dec %d %d disp %d(%d) rel %d src_ch %d eos %d error 0x%x 0x%x",
> +		      __get_str(name), __entry->id,
> +		      __entry->dec_flag, __entry->dec_poc,
> +		      __entry->disp_flag, __entry->disp_cnt,
> +		      __entry->rel_cnt,
> +		      __entry->src_ch, __entry->eos,
> +		      __entry->error, __entry->warn));
> +
> +TRACE_EVENT(wave6_vpu_enc_pic,
> +	    TP_PROTO(struct vpu_instance *inst, struct enc_param *param),
> +	    TP_ARGS(inst, param),
> +	    TP_STRUCT__entry(__string(name, dev_name(inst->dev->dev))
> +			     __field(u32, id)
> +			     __field(u32, srcidx)
> +			     __field(u64, buf_y)
> +			     __field(u64, buf_cb)
> +			     __field(u64, buf_cr)
> +			     __field(u32, stride)
> +			     __field(u64, buf_strm)
> +			     __field(u32, size_strm)
> +			     __field(u32, force_type_enable)
> +			     __field(u32, force_type)),
> +	    TP_fast_assign(__assign_str(name);
> +			   __entry->id = inst->id;
> +			   __entry->srcidx = param->src_idx;
> +			   __entry->buf_y = param->source_frame->buf_y;
> +			   __entry->buf_cb = param->source_frame->buf_cb;
> +			   __entry->buf_cr = param->source_frame->buf_cr;
> +			   __entry->stride = param->source_frame->stride;
> +			   __entry->buf_strm = param->pic_stream_buffer_addr;
> +			   __entry->size_strm = param->pic_stream_buffer_size;
> +			   __entry->force_type_enable = param->force_pic;
> +			   __entry->force_type = param->force_pic_type;),
> +	    TP_printk("%s: inst[%d] src[%2d] %8llx %8llx %8llx(%d) dst %8llx(%d) force type %d(%d)",
> +		      __get_str(name), __entry->id, __entry->srcidx,
> +		      __entry->buf_y, __entry->buf_cb, __entry->buf_cr,
> +		      __entry->stride, __entry->buf_strm, __entry->size_strm,
> +		      __entry->force_type_enable, __entry->force_type));
> +
> +TRACE_EVENT(wave6_vpu_enc_done,
> +	    TP_PROTO(struct vpu_instance *inst, struct enc_output_info *info),
> +	    TP_ARGS(inst, info),
> +	    TP_STRUCT__entry(__string(name, dev_name(inst->dev->dev))
> +			     __field(u32, id)
> +			     __field(u32, srcidx)
> +			     __field(u32, frmidx)
> +			     __field(u32, size)
> +			     __field(u32, type)
> +			     __field(u32, avg_qp)),
> +	    TP_fast_assign(__assign_str(name);
> +			   __entry->id = inst->id;
> +			   __entry->srcidx = info->enc_src_idx;
> +			   __entry->frmidx = info->recon_frame_index;
> +			   __entry->size = info->bitstream_size;
> +			   __entry->type = info->pic_type;
> +			   __entry->avg_qp = info->avg_ctu_qp;),
> +	    TP_printk("%s: inst[%d] src %d, frame %d, size %d, type %d, qp %d",
> +		      __get_str(name), __entry->id,
> +		      __entry->srcidx, __entry->frmidx,
> +		      __entry->size, __entry->type, __entry->avg_qp));
> +
> +TRACE_EVENT(wave6_vpu_s_ctrl,
> +	    TP_PROTO(struct vpu_instance *inst, struct v4l2_ctrl *ctrl),
> +	    TP_ARGS(inst, ctrl),
> +	    TP_STRUCT__entry(__string(name, dev_name(inst->dev->dev))
> +			     __field(u32, id)
> +			     __string(ctrl_name, ctrl->name)
> +			     __field(u32, val)),
> +	    TP_fast_assign(__assign_str(name);
> +			   __entry->id = inst->id;
> +			   __assign_str(ctrl_name);
> +			   __entry->val = ctrl->val;),
> +	    TP_printk("%s: inst[%d] %s = %d",
> +		      __get_str(name), __entry->id,
> +		      __get_str(ctrl_name), __entry->val));
> +
> +#endif /* __WAVE6_TRACE_H__ */
> +
> +#undef TRACE_INCLUDE_PATH
> +#define TRACE_INCLUDE_PATH .
> +#undef TRACE_INCLUDE_FILE
> +#define TRACE_INCLUDE_FILE wave6-trace
> +
> +/* This part must be outside protection */
> +#include <trace/define_trace.h>
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-core.c b/drivers/media/platform/chips-media/wave6/wave6-vpu-core.c
> index 023d1485524f..9bb72afab929 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpu-core.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-core.c
> @@ -5,6 +5,7 @@
>   * Copyright (C) 2026 CHIPS&MEDIA INC
>   */
>
> +#include <linux/debugfs.h>
>  #include <linux/interrupt.h>
>  #include <linux/iopoll.h>
>  #include <linux/kernel.h>
> @@ -16,6 +17,11 @@
>  #include "wave6-vpuconfig.h"
>  #include "wave6-hw.h"
>
> +#define CREATE_TRACE_POINTS
> +#include "wave6-trace.h"
> +
> +#define WAVE6_VPU_DEBUGFS_DIR "wave6"
> +
>  static irqreturn_t wave6_vpu_core_irq(int irq, void *dev_id)
>  {
>  	struct vpu_core_device *core = dev_id;
> @@ -31,6 +37,8 @@ static irqreturn_t wave6_vpu_core_irq(int irq, void *dev_id)
>  	vpu_write_reg(core, W6_VPU_VINT_REASON_CLEAR, irq_info.status);
>  	vpu_write_reg(core, W6_VPU_VINT_CLEAR, VINT_CLEAR);
>
> +	trace_wave6_vpu_irq(core, irq_info.status, irq_info.inst_idc);
> +
>  	if (irq_info.status & BIT(W6_INT_BIT_REQ_WORK_BUF)) {
>  		wave6_vpu_require_work_buffer(core->vpu, core->reg_base);
>
> @@ -272,6 +280,12 @@ static int wave6_vpu_core_probe(struct platform_device *pdev)
>  	if (ret)
>  		return ret;
>
> +	core->debugfs = debugfs_lookup(WAVE6_VPU_DEBUGFS_DIR, NULL);
> +	if (!IS_ERR_OR_NULL(core->debugfs))
> +		dput(core->debugfs);
> +	else
> +		core->debugfs = debugfs_create_dir(WAVE6_VPU_DEBUGFS_DIR, NULL);
> +
>  	ret = devm_pm_runtime_enable(&pdev->dev);
>  	if (ret)
>  		return ret;
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-dbg.c b/drivers/media/platform/chips-media/wave6/wave6-vpu-dbg.c
> new file mode 100644
> index 000000000000..2d894d94c426
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-dbg.c
> @@ -0,0 +1,147 @@
> +// SPDX-License-Identifier: (GPL-2.0 OR BSD-3-Clause)
> +/*
> + * Wave6 series multi-standard codec IP - debug interface
> + *
> + * Copyright (C) 2026 CHIPS&MEDIA INC
> + */
> +
> +#include <linux/debugfs.h>
> +#include <linux/types.h>
> +
> +#include "wave6-vpu-core.h"
> +#include "wave6-vpu-dbg.h"
> +
> +static int wave6_vpu_dbg_instance(struct seq_file *s, void *data)
> +{
> +	struct vpu_instance *inst = s->private;
> +	struct vb2_queue *vq;
> +
> +	if (!inst->v4l2_fh.m2m_ctx)
> +		return 0;
> +
> +	seq_printf(s, "[%s]\n",
> +		   inst->type == VPU_INST_TYPE_DEC ? "Decoder" : "Encoder");
> +
> +	seq_printf(s, "%s : product 0x%x, fw_ver %d.%d.%d(r%d), hw_ver 0x%x\n",
> +		   dev_name(inst->dev->dev),
> +		   inst->dev->attr.product_code,
> +		   FW_VERSION_MAJOR(inst->dev->attr.fw_version),
> +		   FW_VERSION_MINOR(inst->dev->attr.fw_version),
> +		   FW_VERSION_REL(inst->dev->attr.fw_version),
> +		   inst->dev->attr.fw_revision,
> +		   inst->dev->attr.hw_version);
> +
> +	seq_printf(s, "state = %s\n",
> +		   wave6_vpu_instance_state_name(inst->state));
> +
> +	vq = v4l2_m2m_get_src_vq(inst->v4l2_fh.m2m_ctx);
> +	seq_printf(s, "output (%2d, %2d): fmt = %c%c%c%c %d x %d, %d;\n",
> +		   vb2_is_streaming(vq),
> +		   vb2_get_num_buffers(vq),
> +		   inst->src_fmt.pixelformat,
> +		   inst->src_fmt.pixelformat >> 8,
> +		   inst->src_fmt.pixelformat >> 16,
> +		   inst->src_fmt.pixelformat >> 24,
> +		   inst->src_fmt.width,
> +		   inst->src_fmt.height,
> +		   vq->last_buffer_dequeued);
> +
> +	vq = v4l2_m2m_get_dst_vq(inst->v4l2_fh.m2m_ctx);
> +	seq_printf(s, "capture(%2d, %2d): fmt = %c%c%c%c %d x %d, %d;\n",
> +		   vb2_is_streaming(vq),
> +		   vb2_get_num_buffers(vq),
> +		   inst->dst_fmt.pixelformat,
> +		   inst->dst_fmt.pixelformat >> 8,
> +		   inst->dst_fmt.pixelformat >> 16,
> +		   inst->dst_fmt.pixelformat >> 24,
> +		   inst->dst_fmt.width,
> +		   inst->dst_fmt.height,
> +		   vq->last_buffer_dequeued);
> +
> +	seq_printf(s, "crop: (%d, %d) %d x %d\n",
> +		   inst->crop.left,
> +		   inst->crop.top,
> +		   inst->crop.width,
> +		   inst->crop.height);
> +
> +	if (inst->scaler_info.enable)
> +		seq_printf(s, "scale: %d x %d\n",
> +			   inst->scaler_info.width, inst->scaler_info.height);
> +
> +	seq_printf(s, "queued src %d, dst %d, process %d, sequence %d, error %d, stopped %d\n",
> +		   inst->queued_src_buf_num,
> +		   inst->queued_dst_buf_num,
> +		   inst->processed_buf_num,
> +		   inst->sequence,
> +		   inst->error_buf_num,
> +		   v4l2_m2m_has_stopped(inst->v4l2_fh.m2m_ctx));
> +
> +	if (inst->type == VPU_INST_TYPE_DEC) {
> +		seq_printf(s, "%s order\n",
> +			   inst->disp_mode == DISP_MODE_DISP_ORDER ? "display" : "decode");
> +	} else {
> +		struct enc_info *p_enc_info = &inst->codec_info->enc_info;
> +		struct enc_codec_param *param = &p_enc_info->open_param.codec_param;
> +
> +		seq_printf(s, "profile %d, level %d, tier %d\n",
> +			   param->profile, param->level, param->tier);
> +
> +		seq_printf(s, "frame_rate %d, idr_period %d, intra_period %d\n",
> +			   param->frame_rate, param->idr_period, param->intra_period);
> +
> +		seq_printf(s, "rc %d, mode %d, bitrate %d\n",
> +			   param->en_rate_control,
> +			   param->rc_mode,
> +			   param->bitrate);
> +
> +		seq_printf(s, "qp %d, i_qp [%d, %d], p_qp [%d, %d], b_qp [%d, %d]\n",
> +			   param->qp,
> +			   param->min_qp_i, param->max_qp_i,
> +			   param->min_qp_p, param->max_qp_p,
> +			   param->min_qp_b, param->max_qp_b);
> +	}
> +
> +	return 0;
> +}
> +
> +static int wave6_vpu_dbg_open(struct inode *inode, struct file *filp)
> +{
> +	return single_open(filp, wave6_vpu_dbg_instance, inode->i_private);
> +}
> +
> +static const struct file_operations wave6_vpu_dbg_fops = {
> +	.owner = THIS_MODULE,
> +	.open = wave6_vpu_dbg_open,
> +	.release = single_release,
> +	.read = seq_read,
> +	.llseek = seq_lseek,
> +};
> +
> +int wave6_vpu_create_dbgfs_file(struct vpu_instance *inst)
> +{

not place to check return value. So it should return void

> +	char name[64];
> +
> +	if (WARN_ON(!inst || !inst->dev))
> +		return -EINVAL;
> +
> +	if (IS_ERR_OR_NULL(inst->dev->debugfs))
> +		return 0;
> +
> +	scnprintf(name, sizeof(name), "instance.%d", inst->id);
> +	inst->debugfs = debugfs_create_file((const char *)name,
> +					    0444,
> +					    inst->dev->debugfs,
> +					    inst,
> +					    &wave6_vpu_dbg_fops);
> +
> +	return 0;
> +}
> +
> +void wave6_vpu_remove_dbgfs_file(struct vpu_instance *inst)
> +{
> +	if (!inst || !inst->debugfs)
> +		return;
> +
> +	debugfs_remove(inst->debugfs);
> +	inst->debugfs = NULL;
> +}
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-dbg.h b/drivers/media/platform/chips-media/wave6/wave6-vpu-dbg.h
> new file mode 100644
> index 000000000000..53a0d8a2f5f1
> --- /dev/null
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-dbg.h
> @@ -0,0 +1,14 @@
> +/* SPDX-License-Identifier: (GPL-2.0 OR BSD-3-Clause) */
> +/*
> + * Wave6 series multi-standard codec IP - debug interface
> + *
> + * Copyright (C) 2026 CHIPS&MEDIA INC
> + */
> +
> +#ifndef __WAVE6_VPU_DBG_H__
> +#define __WAVE6_VPU_DBG_H__
> +
> +int wave6_vpu_create_dbgfs_file(struct vpu_instance *inst);
> +void wave6_vpu_remove_dbgfs_file(struct vpu_instance *inst);
> +
> +#endif /* __WAVE6_VPU_DBG_H__ */
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-dec.c b/drivers/media/platform/chips-media/wave6/wave6-vpu-dec.c
> index 87372bce4749..3b8562feba3e 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpu-dec.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-dec.c
> @@ -8,6 +8,8 @@
>  #include <linux/pm_runtime.h>
>
>  #include "wave6-vpu-core.h"
> +#include "wave6-vpu-dbg.h"
> +#include "wave6-trace.h"
>
>  #define VPU_DEC_DEV_NAME "C&M Wave6 VPU decoder"
>  #define VPU_DEC_DRV_NAME "wave6-dec"
> @@ -135,13 +137,16 @@ static void wave6_vpu_dec_release_fb(struct vpu_instance *inst)
>  	}
>  }
>
> -static void wave6_vpu_dec_destroy_instance(struct vpu_instance *inst)
> +static void wave6_vpu_dec_destroy_instance(struct vpu_instance *inst, bool remove_dbgfs)
>  {
>  	u32 fail_res = 0;
>  	int ret;
>
>  	wave6_vpu_disable_instance(inst);
>
> +	if (remove_dbgfs)
> +		wave6_vpu_remove_dbgfs_file(inst);
> +
>  	ret = wave6_vpu_dec_close(inst, &fail_res);
>  	if (ret) {
>  		dev_err(inst->dev->dev, "failed destroy instance: %d (%d)\n",
> @@ -190,6 +195,8 @@ static void wave6_handle_bitstream_buffer(struct vpu_instance *inst,
>  		wave6_vpu_dec_set_rd_ptr(inst, wr, true);
>  	}
>
> +	trace_wave6_vpu_dec_pic(inst, src_buf ? src_buf->vb2_buf.index : -1, src_size);
> +
>  	ret = wave6_vpu_dec_update_bitstream_buffer(inst, src_size);
>  	if (ret) {
>  		dev_dbg(inst->dev->dev, "%s: Update bitstream buffer fail %d\n",
> @@ -769,6 +776,8 @@ static void wave6_vpu_dec_handle_source_change(struct vpu_instance *inst)
>  				 info->pic_width, info->pic_height,
>  				 true);
>
> +	trace_wave6_vpu_source_change(inst, info);
> +
>  	v4l2_event_queue_fh(&inst->v4l2_fh, &vpu_event_src_ch);
>  }
>
> @@ -795,6 +804,8 @@ static void wave6_vpu_dec_finish_decode(struct vpu_instance *inst, bool error)
>  	if (ret)
>  		goto finish_decode;
>
> +	trace_wave6_vpu_dec_done(inst, &info);
> +
>  	dev_dbg(inst->dev->dev, "dec %d dis %d noti_flag %d stream_end %d\n",
>  		info.frame_decoded, info.frame_display,
>  		info.notification_flags, info.stream_end);
> @@ -1353,6 +1364,8 @@ static int wave6_vpu_dec_s_ctrl(struct v4l2_ctrl *ctrl)
>  {
>  	struct vpu_instance *inst = wave6_ctrl_to_vpu_inst(ctrl);
>
> +	trace_wave6_vpu_s_ctrl(inst, ctrl);
> +
>  	dev_dbg(inst->dev->dev, "%s: name %s value %d\n",
>  		__func__, ctrl->name, ctrl->val);
>
> @@ -1419,6 +1432,7 @@ static int wave6_vpu_dec_create_instance(struct vpu_instance *inst)
>  	scoped_guard(spinlock, &inst->dev->inst_lock)
>  		list_add_tail(&inst->list, &inst->dev->instances);
>  	wave6_vpu_enable_instance(inst);
> +	wave6_vpu_create_dbgfs_file(inst);
>  	wave6_vpu_set_instance_state(inst, VPU_INST_STATE_OPEN);
>
>  	return 0;
> @@ -1471,7 +1485,7 @@ static int wave6_vpu_dec_queue_setup(struct vb2_queue *q, unsigned int *num_buff
>  	}
>
>  	if (V4L2_TYPE_IS_OUTPUT(q->type) && inst->state == VPU_INST_STATE_SEEK)
> -		wave6_vpu_dec_destroy_instance(inst);
> +		wave6_vpu_dec_destroy_instance(inst, true);
>
>  	return 0;
>  }
> @@ -1604,6 +1618,8 @@ static int wave6_vpu_dec_start_streaming(struct vb2_queue *q, unsigned int count
>  	struct v4l2_pix_format_mplane *fmt;
>  	int ret = 0;
>
> +	trace_wave6_vpu_start_streaming(inst, V4L2_TYPE_IS_OUTPUT(q->type));
> +
>  	if (V4L2_TYPE_IS_OUTPUT(q->type)) {
>  		fmt = &inst->src_fmt;
>  		if (inst->state == VPU_INST_STATE_NONE) {
> @@ -1644,6 +1660,8 @@ static void wave6_vpu_dec_stop_streaming(struct vb2_queue *q)
>  	struct vpu_instance *inst = vb2_get_drv_priv(q);
>  	struct v4l2_m2m_ctx *m2m_ctx = inst->v4l2_fh.m2m_ctx;
>
> +	trace_wave6_vpu_stop_streaming(inst, V4L2_TYPE_IS_OUTPUT(q->type));
> +
>  	dev_dbg(inst->dev->dev, "[%d] %s, input %d, decode %d error %d\n",
>  		inst->id, V4L2_TYPE_IS_OUTPUT(q->type) ? "output" : "capture",
>  		inst->queued_src_buf_num, inst->processed_buf_num, inst->error_buf_num);
> @@ -1876,10 +1894,11 @@ static int wave6_vpu_dec_release(struct file *filp)
>  {
>  	struct vpu_instance *inst = wave6_file_to_vpu_inst(filp);
>
> +	wave6_vpu_remove_dbgfs_file(inst);
>  	v4l2_m2m_ctx_release(inst->v4l2_fh.m2m_ctx);
>
>  	if (inst->state != VPU_INST_STATE_NONE)
> -		wave6_vpu_dec_destroy_instance(inst);
> +		wave6_vpu_dec_destroy_instance(inst, false);
>
>  	v4l2_ctrl_handler_free(&inst->v4l2_ctrl_hdl);
>  	v4l2_fh_del(&inst->v4l2_fh, filp);
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-enc.c b/drivers/media/platform/chips-media/wave6/wave6-vpu-enc.c
> index f27bed2a2065..9f7a573d03af 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpu-enc.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-enc.c
> @@ -9,6 +9,8 @@
>  #include <linux/pm_runtime.h>
>
>  #include "wave6-vpu-core.h"
> +#include "wave6-vpu-dbg.h"
> +#include "wave6-trace.h"
>
>  #define VPU_ENC_DEV_NAME "C&M Wave6 VPU encoder"
>  #define VPU_ENC_DRV_NAME "wave6-enc"
> @@ -366,13 +368,16 @@ static void wave6_vpu_enc_release_fb(struct vpu_instance *inst)
>  	}
>  }
>
> -static void wave6_vpu_enc_destroy_instance(struct vpu_instance *inst)
> +static void wave6_vpu_enc_destroy_instance(struct vpu_instance *inst, bool remove_dbgfs)
>  {
>  	u32 fail_res = 0;
>  	int ret;
>
>  	wave6_vpu_disable_instance(inst);
>
> +	if (remove_dbgfs)
> +		wave6_vpu_remove_dbgfs_file(inst);
> +
>  	ret = wave6_vpu_enc_close(inst, &fail_res);
>  	if (ret) {
>  		dev_err(inst->dev->dev, "failed destroy instance: %d (%d)\n",
> @@ -817,6 +822,8 @@ static int wave6_vpu_enc_start_encode(struct vpu_instance *inst)
>  	}
>  	wave6_set_csc(inst, &pic_param);
>
> +	trace_wave6_vpu_enc_pic(inst, &pic_param);
> +
>  	ret = wave6_vpu_enc_start_one_frame(inst, &pic_param, &fail_res);
>  	if (ret) {
>  		dev_err(inst->dev->dev, "[%d] %s: fail %d\n", inst->id, __func__, ret);
> @@ -931,6 +938,8 @@ static void wave6_vpu_enc_finish_encode(struct vpu_instance *inst, bool error)
>  		goto finish_encode;
>  	}
>
> +	trace_wave6_vpu_enc_done(inst, &info);
> +
>  	if (info.enc_src_idx >= 0 && info.recon_frame_index >= 0)
>  		wave6_handle_encoded_frame(inst, &info);
>
> @@ -1463,6 +1472,8 @@ static int wave6_vpu_enc_s_ctrl(struct v4l2_ctrl *ctrl)
>  	struct vpu_instance *inst = wave6_ctrl_to_vpu_inst(ctrl);
>  	struct enc_controls *p = &inst->enc_ctrls;
>
> +	trace_wave6_vpu_s_ctrl(inst, ctrl);
> +
>  	dev_dbg(inst->dev->dev, "%s: name %s value %d\n",
>  		__func__, ctrl->name, ctrl->val);
>
> @@ -2077,6 +2088,7 @@ static int wave6_vpu_enc_create_instance(struct vpu_instance *inst)
>  	scoped_guard(spinlock, &inst->dev->inst_lock)
>  		list_add_tail(&inst->list, &inst->dev->instances);
>  	wave6_vpu_enable_instance(inst);
> +	wave6_vpu_create_dbgfs_file(inst);
>  	wave6_vpu_set_instance_state(inst, VPU_INST_STATE_OPEN);
>
>  	return 0;
> @@ -2341,6 +2353,8 @@ static int wave6_vpu_enc_start_streaming(struct vb2_queue *q, unsigned int count
>  	struct vpu_instance *inst = vb2_get_drv_priv(q);
>  	int ret = 0;
>
> +	trace_wave6_vpu_start_streaming(inst, V4L2_TYPE_IS_OUTPUT(q->type));
> +
>  	v4l2_m2m_update_start_streaming_state(inst->v4l2_fh.m2m_ctx, q);
>
>  	if (inst->state == VPU_INST_STATE_NONE) {
> @@ -2352,7 +2366,7 @@ static int wave6_vpu_enc_start_streaming(struct vb2_queue *q, unsigned int count
>  	if (inst->state == VPU_INST_STATE_OPEN) {
>  		ret = wave6_vpu_enc_initialize_instance(inst);
>  		if (ret) {
> -			wave6_vpu_enc_destroy_instance(inst);
> +			wave6_vpu_enc_destroy_instance(inst, true);
>  			goto exit;
>  		}
>  	}
> @@ -2360,7 +2374,7 @@ static int wave6_vpu_enc_start_streaming(struct vb2_queue *q, unsigned int count
>  	if (inst->state == VPU_INST_STATE_INIT_SEQ) {
>  		ret = wave6_vpu_enc_prepare_fb(inst);
>  		if (ret) {
> -			wave6_vpu_enc_destroy_instance(inst);
> +			wave6_vpu_enc_destroy_instance(inst, true);
>  			goto exit;
>  		}
>  	}
> @@ -2376,6 +2390,8 @@ static void wave6_vpu_enc_stop_streaming(struct vb2_queue *q)
>  {
>  	struct vpu_instance *inst = vb2_get_drv_priv(q);
>
> +	trace_wave6_vpu_stop_streaming(inst, V4L2_TYPE_IS_OUTPUT(q->type));
> +
>  	dev_dbg(inst->dev->dev, "[%d] %s, input %d, encode %d\n",
>  		inst->id, V4L2_TYPE_IS_OUTPUT(q->type) ? "output" : "capture",
>  		inst->queued_src_buf_num, inst->sequence);
> @@ -2393,7 +2409,7 @@ static void wave6_vpu_enc_stop_streaming(struct vb2_queue *q)
>  	}
>
>  	if (V4L2_TYPE_IS_CAPTURE(q->type) && inst->state != VPU_INST_STATE_NONE)
> -		wave6_vpu_enc_destroy_instance(inst);
> +		wave6_vpu_enc_destroy_instance(inst, true);
>
>  exit:
>  	wave6_vpu_return_buffers(inst, q->type, VB2_BUF_STATE_ERROR);
> @@ -2710,10 +2726,11 @@ static int wave6_vpu_enc_release(struct file *filp)
>  {
>  	struct vpu_instance *inst = wave6_file_to_vpu_inst(filp);
>
> +	wave6_vpu_remove_dbgfs_file(inst);
>  	v4l2_m2m_ctx_release(inst->v4l2_fh.m2m_ctx);
>
>  	if (inst->state != VPU_INST_STATE_NONE)
> -		wave6_vpu_enc_destroy_instance(inst);
> +		wave6_vpu_enc_destroy_instance(inst, false);
>
>  	v4l2_ctrl_handler_free(&inst->v4l2_ctrl_hdl);
>  	v4l2_fh_del(&inst->v4l2_fh, filp);
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu-v4l2.c b/drivers/media/platform/chips-media/wave6/wave6-vpu-v4l2.c
> index 81bc79891bae..7f6b017e2786 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpu-v4l2.c
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu-v4l2.c
> @@ -7,6 +7,7 @@
>
>  #include "wave6-vpu.h"
>  #include "wave6-vpu-core.h"
> +#include "wave6-trace.h"
>
>  void wave6_update_pix_fmt(struct v4l2_pix_format_mplane *pix_mp,
>  			  unsigned int width,
> @@ -217,6 +218,8 @@ void wave6_vpu_set_instance_state(struct vpu_instance *inst,
>  	if (!wave6_vpu_valid_instance_transition(inst, state))
>  		return;
>
> +	trace_wave6_vpu_set_state(inst, state);
> +
>  	dev_dbg(inst->dev->dev, "[%d] %s -> %s\n",
>  		inst->id,
>  		wave6_vpu_instance_state_name(inst->state),
> diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpuapi.h b/drivers/media/platform/chips-media/wave6/wave6-vpuapi.h
> index dddb013cff20..6fd5caf6fc9b 100644
> --- a/drivers/media/platform/chips-media/wave6/wave6-vpuapi.h
> +++ b/drivers/media/platform/chips-media/wave6/wave6-vpuapi.h
> @@ -793,6 +793,7 @@ struct vpu_irq {
>   * @irq_buffer:		Buffer used by @irq_fifo
>   * @irq:		Interrupt number
>   * @res:		Device compatible data
> + * @debugfs:		Debugfs entry
>   * @active_count:	Number of decoder/encoder instances using the core
>   * @vpu_held:		Core holds a reference taken by wave6_vpu_get()
>   */
> @@ -819,6 +820,7 @@ struct vpu_core_device {
>  	int irq;
>
>  	const struct wave6_vpu_resource *res;
> +	struct dentry *debugfs;
>  	atomic_t active_count;
>  	bool vpu_held;
>  };
> @@ -875,6 +877,7 @@ struct vpu_instance_ops {
>   * @error_recovery:	Error recovery flag
>   * @disp_mode:		Display mode for decoder V4L2 control
>   * @enc_ctrls:		Encoder V4L2 control and streaming parameters
> + * @debugfs:		Debugfs entry
>   */
>  struct vpu_instance {
>  	struct list_head list;
> @@ -933,6 +936,8 @@ struct vpu_instance {
>
>  	enum display_mode disp_mode;
>  	struct enc_controls enc_ctrls;
> +
> +	struct dentry *debugfs;
>  };
>
>  void wave6_vpu_writel(struct vpu_core_device *core, u32 addr, u32 data);
> --
> 2.53.0
>
>
