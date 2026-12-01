Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148347;
	b=AweZTmOaPt+J8o613wtl7xUcF2UHC84KFzYXBnemskVyrPqFt5xpun/f8F/bKmnvZG7h
	 ZV3QI07zr021STujl6DJ1cld3NMvBsiuj5DJFO6Z6yXYxy9grs9UR9BmSQE7ngaTG3zJw
	 EiQJTJ9auo7OkWl7GIU21h8bx+iKYQufG/4AxLStKIZEyFmhS9TwirlrckBiCK6Vct3Sl
	 6MG97YI9yCuTAmzS7kqLGeBLvwdqVCqpxzcIOXupBIMh5PXoqsYY0RhFmT4GaqxoaqGa9
	 hPe8fOv7/dKR/blMScjdEc7sh9sKdslvvRVne4IHh9yWs3xHT6K83Ceo7Hd5ysrSDkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148347;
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
	bh=mGW2AnHIWqgibWRKVH4ZUx1BsT9Y0yW+yyiPaKGNlxk=;
	b=OIHQO5Geoc3fv+yyFvRuD9zp0T88s3yEL82g07A4zXkfUinjsk6IekRVSDZ4E38GVzad
	 PKpyhkNa//bkzZKZHKFPLDAQRlMjmmbr42tYyzjjN6ZvZztMOT3QrnazHb2Y4RBHqvubu
	 yys5dyXPlznM0mg92yK0kM4Kz3OyHY6WUQx+O1Vkezo+wI+TZYt4n6CausS72hFoM+GVL
	 s561gE7iYzVjZ5cgKk80XQ387xoONGyG2CkOYay3VxA/qpdOZFi4fUoJEDkupwgc0Yf8d
	 QrbL3EtkmF9m+2g9YsTHMemJyFHxUFN6OYEyBK7ZrYM/5pYEtQirwfcqm6gdZe/aJLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=m8V0qndP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.49
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011049.outbound.protection.outlook.com [52.101.65.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E55606A320
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 18:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E55606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=m8V0qndP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FudE26byslaBcaU9e4cupR9xi1jljhgDydQ8Dn/L3iS+TVtOLz5sTQhjUGTsRo5t3Q2jM28MaifTiKBF+DJyvYrDIGyxsThhJe4ODuTlUloB5V8xiah6nReHWtJWYZWEsJK5Cg6sSUgdcxQQ74kf6AShtG5xBuf/azntKZfGMnxl/ttsiA45T1yMKlQcE4MBpQAuPcf3QMf+8zdk42y1ihpi+yXfXlojC8He1eS+f5gBasboJdoS3KaVujwYna9Wd0/8hY/BUUQuBMq0htUj14SDupCF71mnfdmk03Z5FlO5mKlX8RMGijsIDxbfpw09goqqT0I8F3WpxIg46yGxyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mGW2AnHIWqgibWRKVH4ZUx1BsT9Y0yW+yyiPaKGNlxk=;
 b=b3Q7Q2vTLJG/WQZfWvVUKjvzH6PquRw0EUEvOwqOAhqOLFz7YwSaw+I6ryrzmCTYfBUsP+lUIXQxKHgj68VkQx4rD12ojy2QRjGL0XjFPJapPz7qEe4cPXpAClreD5S4Lot4Np/MHawEeDQimmIESJsPXPYFbNxu62S81IR4jPQsjNGG1JCYRZ+EMrmv4M7M9hUJ/orXjC9+0NXHnNorlzlcCVeQvmFG+6UYt5SkO4EH7yw7QWBjvcDKUzIMmEFeJBSjKUkGihRfO2s25/5+XM2WFN1h39Ectk1VlwY+yOpV9en9qwFUuW9Ul+w7lbLLeftwVmNEfudZ3NHtIEdQzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mGW2AnHIWqgibWRKVH4ZUx1BsT9Y0yW+yyiPaKGNlxk=;
 b=m8V0qndPq8M4qzScjMfNpZXEHdzuE8ttZwhqZqqNCoZb9gyMTodzVUP2223R8u/rPE7Q4IbjTfkYZ8fC+zf4266qWnGILtFsACVzn5lQOnTk1g9K3tvb8u8jl7CAfed7G/uytKPzSJRyJN03gjKa13ajjwOWUdWo/C2ztFZLffqXD8XlU7p5d5H07h65q3/A7KHteKY+oejLBGF0gpUt/calKrySUgLEO7FuxXn6jW3Nno1zG4trGZMQzBKta6YbWA7Ipx6HIcjwugo8utmUH57DfYPXqiVByLrQImC5GoQJiAs4FZUiRdDGcND2N56w6LzDiXkhlXkENfuuK4TV1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DUZPR04MB9870.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 18:05:37 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 18:05:37 +0000
Date: Tue, 1 Dec 2026 12:05:27 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Leonardo Costa <leoreis.costa@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-bsp@toradex.com,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Leonardo Costa <leonardo.costa@toradex.com>
Subject: Re: [PATCH] arm64: dts: imx95-aquila-lotus: Add internal voltage
 monitoring
Message-ID: <aw8MZ5D_DAGE-k3r@SMW015318>
References: <20261127-v1-aquila-imx95-lotus-add-missing-nodes-v1-1-162c7ad8c302@toradex.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-v1-aquila-imx95-lotus-add-missing-nodes-v1-1-162c7ad8c302@toradex.com>
X-ClientProxiedBy: PH7PR13CA0014.namprd13.prod.outlook.com
 (2603:10b6:510:174::28) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DUZPR04MB9870:EE_
X-MS-PublicTrafficType: Email
client-request-id: ad74d795-8c7d-478b-bc3f-a08a0b331943
request-id: 0f486fe3-5f38-41fe-333a-08df4fd5b394
X-MS-Office365-Filtering-Correlation-Id: 0f486fe3-5f38-41fe-333a-08df4fd5b394
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|22082099003|18002099003|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	dsd55nR7ne86NMXdnW8gAiTaAyvFKoWnQdS4pDwxjhZw02Y/c43xpMrAwT32keVgm4Bduvx/fMIeb+RUYECO7fWvnRCjL/oqHR5twxmtKpFRgElU8sEzYi5Oh2qecKkq8hSDHIuaUwzJ5kVPsIBCgNbNX02u2H0UwD2RMxEzscOKWa8253+ARDIZwbxLnAc+ebj/buINLTq2qP7CQJ/yePerHNkSZghNRzDwIDsKpudGVx/wnf9Wd8hmTFG0M/A1Zxp5skXMbASQM01k1ADuC/voOBsA6ckRrEWynoQqFWft8AT9Io0CmTVwl+ZdY32RBWmPhzeC6XM/7Onarsh7zhXp6pX91KjzOQgQunoFsBSd84aO9Y2Vv3TbXQKYeiJ5tdo3JT0bseRR4nPrHD7qOLKYhq7OxeRLXc2KkD1l13fE6qECi7Yhw/n1S6OdZrCbJ1eXtHXgcNYtIppMruNj4qv46zy3Z/+LOnaKBBZIBtyMd/Z2sDyUHtRsqkOsuAdvylp2fEQfdzGOKZUxsQhRjqpZ5l6EO5+G+6xt8qGq9w0Bs/hqRX2oGcnMEhstTy0VhakZ7sFJw40BBAsJuC5OpW5WTE0omFtzQySpIQcstbknOBp6BDzAa4heU4gqXBBYhorEwLpobgTwdoOaBFLQDLi/p5BgQqN5/mueWfBix4w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?us0+9X+OrSts443pQwqrlgnILNTNzSEonE088AsXQ2zNvqcdxJU04Jx11bkw?=
 =?us-ascii?Q?fWVTRJHIGYSzqVIA1jkOfQqMjQWEOmaOuO5cyl6NKPQxJXANjZxZq8uj9EYl?=
 =?us-ascii?Q?H81C8JgfizXwAJSinzAAJocX27HXtzVgy70QR15uW+7xX7Kd1t/UbAP6r0bQ?=
 =?us-ascii?Q?Ze/N6Yuf+9QeYNBy9vw+5wBwpV1payZp4Kx4+MYFftk2P3TAmCYaQ1XYpogN?=
 =?us-ascii?Q?8RDAIAYQSqVIoutZ+YlHRPyouP4HFlwKxYgA2+2RnId8tHkgq7CPQqK8xVGw?=
 =?us-ascii?Q?3dYtzFxnSdZdBIQNVbrYtbjIRk3JeWXZnqUkxavZYz+7/8Uqyz9VswRn/EPu?=
 =?us-ascii?Q?y+QRCa/TY1wjmx4Wslgm6VAEisvfhnpgz1St3FtNhN5ViXEJnAjihSn8f3gH?=
 =?us-ascii?Q?TLsPilogVFmHq9hS9Y5VDlz5aQRvuujOkcAsMFmRuHcigmFZCij+aaLhysvl?=
 =?us-ascii?Q?Qvk3jWJoccqCEgemISQTyBWw+OGiy9SnH+/lNtqS7qKC8lLhWo+rpqBgDPpO?=
 =?us-ascii?Q?uB64G9akhJfccjtDOv0W/0ODplncHi4PYRRxVSVXmkTGJ+u7o7TsVP9g5ect?=
 =?us-ascii?Q?teBOPtW9bOtoWge3DyZu9bPvjePiWj1OLhnZhnO20XduJYlgk0yaSuPHRFn8?=
 =?us-ascii?Q?r/TGc740RaC7uCkbYMgQVR8Q0UiVGkKnZ2aEke/Cvy3XaCShe53BE5u9QXJk?=
 =?us-ascii?Q?iHXpOeq+e9vIAiQYzGcSwNZQsznoHwDS9u/kIysIflIInGcP9h/Cgtw817Ko?=
 =?us-ascii?Q?nJjl1aDjL63TGkZiacfGoSGur9jmhPgAXarezj1OJIm9XW3N6maCvnH414GJ?=
 =?us-ascii?Q?AiRloGnugVQhvhBBRGCJye3+EySJd07B34elz3O71s1nlokaTsMEfu0RsKWR?=
 =?us-ascii?Q?OUD0twYACuczz64QOdn5P6zttktX80AFAbKd71Y//HLx/GrMlhCIULR2TQRL?=
 =?us-ascii?Q?5F/9cfUT9EqITYkTjZVHBNqbOxLqJJLSVi0KtUfaGMN+hDUFHzHQyQQIAw9s?=
 =?us-ascii?Q?zHFU5SYNQEdHMRbt9lfcj54qpUBDLQmxxBZEm6Zdhe0UPzpR6TqeRhXuQIDn?=
 =?us-ascii?Q?xOIgi6y7+hGX4xDdwTS7Whnn0BBLQKkVXMN2igqpqJ6qDdml4s2G+OJDRsRl?=
 =?us-ascii?Q?xDX2U7lk/9QAso4ap7O7JcPLbzRIJO/bRcm2YmRBrkR5C7RNfXOVx+uCL6a6?=
 =?us-ascii?Q?LpP6je2h6IqfKdAaLAu88RvudqK0iBXnccgylhpLgbV3PTkyUVFG9Q2ATvqk?=
 =?us-ascii?Q?DlNqWbY/3kMNKFxhHsVcb7GSUZR0ceaeQEP/gvd00TGYOVsvHTdQkGKhEgOQ?=
 =?us-ascii?Q?lsy41BrGb3w9y6bRMj+4HUSNozEvfpD2IqLHmfufQs18jmvQwmeWsIXrG9Mt?=
 =?us-ascii?Q?DLO3J5CmUyg8ZFqss+2QLc3pZHDOGB1Qy77Ri06Wz83Si1XoSSN/Axno4E/u?=
 =?us-ascii?Q?MAlbUNX61x+k7rhAqfkHGsuS1FDYLRrHYaeqj9gSw42yYa50NEkU2917X1hq?=
 =?us-ascii?Q?lQAMVkX5nREIu/BDSibZzeH9+8mFaSucQd67KkeAuf06eTPIVokfPBE/Ewdt?=
 =?us-ascii?Q?ROpcWkWR7x1xXoP6BF67zTncRoG4Q+eqbaoC2xCqlfUoN9qXMh0uKaj2/AcQ?=
 =?us-ascii?Q?Ytc7WYm2rQ1MrLJKwDmEXCE07U39yMt7U+179Fll8xEKCKMaDLWbxPsCO+wq?=
 =?us-ascii?Q?hJ7PU0GntquHW11X6l3kik//6wALhI3s40YFONBcxQcm+rKB8wMwErgr5lBx?=
 =?us-ascii?Q?Amlu3KTqfgIEdHNGtf/22ssJjme0MUXOVHtYt/PwWJR2mu23Xf5K?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f486fe3-5f38-41fe-333a-08df4fd5b394
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:05:37.1689
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h7LI8PB+TJmJtNBGFuNlo3CYG/apsPfrjK2gjeHCnE/+xEAJaq1Gi9FVqXYlIiAKnAoTC4Qqb1gAafDVUyfGbHNzKI7sQedYOJBOHHrRlMn+YUtfY9bHysbznG43zyzz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9870

On Fri, Nov 27, 2026 at 02:34:52PM -0300, Leonardo Costa wrote:
> From: Leonardo Costa <leonardo.costa@toradex.com>
>
> The Lotus Carrier board routes its 5V, 3.3V and 1.8V internal voltages
> through resistor dividers to ADC_[123]. Add the voltage dividers so that
> the internal voltages can be monitored.
>
> Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
> ---
>  .../boot/dts/freescale/imx95-aquila-lotus.dts      | 24 ++++++++++++++++++++++
>  1 file changed, 24 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/imx95-aquila-lotus.dts b/arch/arm64/boot/dts/freescale/imx95-aquila-lotus.dts
> index 4ae600636106b..7c20df249eb20 100644
> --- a/arch/arm64/boot/dts/freescale/imx95-aquila-lotus.dts
> +++ b/arch/arm64/boot/dts/freescale/imx95-aquila-lotus.dts
> @@ -34,6 +34,30 @@ dp_1_connector_in: endpoint {
>  		};
>  	};
>
> +	lotus-1v8-voltage {

I grep voltage-divider in kernel tree, mix use *-voltage and voltage-diviver*

But I think voltage-diviver* is little bit better.

can you rename node name to voltage-diviver-1v8?

Frank

