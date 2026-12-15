Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346346;
	b=FD86TMcE/4d+WBXe6Ol4/N9ToxKy57Pj+yhvd66brNyQC1O+ZIHiVpCHAd9WB3BumT+A
	 s17udC7fwHWfehweGZE7N0GYgldAOAYaivLG73yLdI19zuwS6mC8sB4oynMiMo/OShM1Y
	 yqoUZIAdUHqVvuy3RmLQL155eEg/c78IKN92Dnrh0cr4ewxLmTFlE8W1c6WIg96AtZL3F
	 roSiuwezzCa7XlWMDQujRw7AGbijPoqubrJzWFo4ZzVoQhmoia6a7dGtBT1wyVDa6Ejj2
	 XdaeU5wLwSpvT1QkH1Is9u6MFyR1weT8b3cbdLmUwn6YBotfLHmPMsx1x5q3PrO5Ldw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346346;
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
	bh=Oo7DSP0B5toX1ZyyJG63RPnjZ3JOZvk95eYrEBzIoTk=;
	b=0PFVq45bl97DFzrS+27KDKUOZEvqg6AQpLSTseso/DPwKyz6GnfFiaOIgROfhGVePbKl
	 7MmmFOblk0V9kTl1Ek+RZb5HzBlQseZ98RNBKH6h8rieSUC61+wB+KGSjviSdd94p9+7z
	 60EWybhB02fsI+vr1LL7NNoeRqEu3hnlPg1VxKf3X2E6XX0km+3g84qB1IuPdDE7GZ2eG
	 j66LRbQlNXsWCJURrvzHrnfg745k33tum6nURuiy4oYWvOvZg2B6CCxsUOOiVNhbQWb8Z
	 RX/hcxWTKBgCfv/JVXUVdu4n6SsK2IlCT723SO58M8cnNN95EP1rUZrp+L/UvDdHd0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="bSSIqgG/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.63
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011063.outbound.protection.outlook.com [52.101.70.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA613606A31F
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 14:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA613606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bSSIqgG/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M9nMWmU+si3Zu0lPig3/FM8+cCXFp82x1oWNDX7DqpyKJMFxBR1z5v+CsmCf/4DCi2+RTi0gtsEHIX5IWuw58p7sXyv4iqe01g96A2fx7lJaEFByGxNq6NZ4slfl0RRlzSlCr4QseH0Xc4y5vFrhyNEjhejrWzpFsOd+/OAnSv2UGQjSM/L1KfCoL9hKH9GgyQaNtPi3wgxMaGDwVw5H830gixWQ++0Ie/VGZb7S1Id62ZXGhht3WSNtQq1cPX4PM01abCXHE1kOPcFIaLMUBwBJ5jeWgCPYpaijSwoD4ghpLVPqzvSKzCL6sTcttCrb8wNQmXwwV7y7WfC6A/aebA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oo7DSP0B5toX1ZyyJG63RPnjZ3JOZvk95eYrEBzIoTk=;
 b=fYwAzLLXUjRBttNscunjuuWt6dYwp0du0eNbmUDNbi0Ny3EBn3lBRADFaxgJ+9Wq3fdQUJr6q97ALnwRoMl/reQcbgVCGFOk3I/AymbcDsuf5zIlNwRhU7LOPI3P/2HDEeB33V37qa5OTozKgPcmOuxf9ao3bYGXC+PRTvUsxjdEtTR+5PdeLhPRZgB7k4LK5xWVJQmi0/OzBtMx9zjxwYPkcL6wfBPKA5NxKR5G/ggChyvRX8BD82RpkNbamDJ3H4N6QGgkmMdw5q2lhbnT78W0J3Vv1jXUxh/6ZJv2FO1/aTpt+nhTPfk6S0cL/yxGWEjdCudg/xee9sPoLlqi0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oo7DSP0B5toX1ZyyJG63RPnjZ3JOZvk95eYrEBzIoTk=;
 b=bSSIqgG/WK9of9OXcr0Mh4YdIaTQOw8Vq5KmC9HEXzFva0fyR1PgeG5G0R5abKEOQjOdfP5UJuXzlZi2hr29ZbpgFi4QLSPqy6ALneA4oHui3RhsQA1cT0XLaeWf29LtdGSCiBG8sHN0T4DqoxFJ170Rb3MC5mfzcOKC9JuvM/PRZfXf65MKgl278SSNQN59ADUcUH8abQr1f+SL3MwI8YXNuNMqKYedSzektN7/hscvKnDlimgIaoOd/f0IjOfVjIPezgf21XnA40AVFRrLvhbV9uUU+RBF1A1yr1zAzZg3fw1XJPU2NM6G88sYTu5YFOljNXxeXmVuhoSKO7EHGQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VE1PR04MB7311.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 14:52:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 14:52:21 +0000
Date: Tue, 15 Dec 2026 08:52:14 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Marek Vasut <marex@nabladev.com>
Cc: linux-arm-kernel@lists.infradead.org, Fedor Ross <fedor.ross@ifm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>, devicetree@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH] arm64: dts: imx8mn: Increase KSZ8794 RGMII TXC DSE on
 ifm VHIP4 EvalBoard
Message-ID: <ayFUHj_b-iigrYSF@SMW015318>
References: <20261215144632.172160-1-marex@nabladev.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215144632.172160-1-marex@nabladev.com>
X-ClientProxiedBy: CPBP307CA0004.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VE1PR04MB7311:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0d632743-ac1c-4a76-8115-8368ac0ce389
request-id: ed7de959-ac21-4070-2279-08df5abb05bd
X-MS-Office365-Filtering-Correlation-Id: ed7de959-ac21-4070-2279-08df5abb05bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|19092799006|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	NjobFq54llbEWYAwyetplQQULKJrHDTNXZXDJaK7dqycH3p1pbJqHeXtm1VzdylYDduOtZR34r+u7ordR/p2FoowQ4maeoAkVwMbJp2l7HGo5cWCgcxt/2sXSMmVY5/du9UbDNGmZVEfag1STT1XPMfhzgHD5vBGAvSx3ifLQcqTF2SUpCAvm+wqn67KmNJIFrFw/g50BxcOIgGfHCdJ2s/4+ztpK/SnfJZk0leu6TdNvMxp4JNNAWKxoxfRioCkLtdx37BUPT3/IMzAjA2nhZvkKCWkcOmjEf9Qb7oAtg21tsAobZGHiNlfhusJLb3lXAZjRLa8cGVRBM+owdzX1sm9LHDj/MKvGHuJtNaq6GcXg5+2GU92BJ209wFhMhLhuB6kiEpeVdDW8S1CsRI/09HxG9qbUZ+XcelfOp4q6Noyv1eJlrZjt/x5NLuv3eGfeVMYeW6BJgUtFOy3yaE95mRElsgaw0vdydH2hb0mF6uxw2QT8H2ruh9DOBro8RzrXukDG60WC8z3yP1anEprVRuk6Pg2MGBa2dycsuiqSgH1qNYMigGdtA61tP9tAE19ExqhitwKyxU57910xonqFt7VBIA1S284l+l1GFdKRUuqHYILcCfBQW/5nZsLBJyHsad0UKx6+42OPB7UgcJILZnHLcz/0J2d4H4gTadPDlw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PjRar0JhV9UNiTeROGBY73sw+gPC0/ROleWShNeoxrUr9ckPZE0bdt9yDcQ/?=
 =?us-ascii?Q?O4l4G28bYvCnV6nv0vviZLvy1yAOW/e73xdramyuBb3d2XVz55txKw8294J8?=
 =?us-ascii?Q?Ttk807ZcY7S2sfXp+oEiC8cQPrNCtWreXAWJw5LiXdYH7HI3fQ1kehVl3LV4?=
 =?us-ascii?Q?WEEy/ExTQFr5oA3+EkIHErjoyGqFlB2AQJRUtD6SNzNdF4BVcUkbHIA0gp5o?=
 =?us-ascii?Q?yc6gLc8RQo3XHoGGJNZQxppG9sWAt+PFulnXb3Qk6WV6eE4nSb4uD0eOEAVG?=
 =?us-ascii?Q?xYtiGUe8fg9401BS2nvDeNqXSrhpAi44yqee+mlHLRA0NAOaFae6bAd1/UEz?=
 =?us-ascii?Q?NLL3x4H+aUNXPKe3I4scchTcVI/xZlkWK5vo6Ncj0v8B6kJyis9XtLFloc5R?=
 =?us-ascii?Q?tTJdPD8xFUhqzlCa2ReTO3gmvSLptDJfeQGm04qwTnxCih9smmxsOggBdzze?=
 =?us-ascii?Q?CFie/nnrCKE/T48PYZhXlOhjEySVLRkImdrK/E8keIdG6vvkByfwwdGiUE2o?=
 =?us-ascii?Q?XG/ETHSvlsWlJAEqfyaJ+eB56TDCTH/pNU0mnnGmQl8L+gLtaUHDL+TPJbYS?=
 =?us-ascii?Q?4hm9VI5EGJr+QQ6wmYhNs032MeRtxsg2AiEQ9n14tLnOUlbAfK9WtBz23f2n?=
 =?us-ascii?Q?eG5nrzG9WlzX7nvIszgUJIvpTiSgpdeuIePry78CJWBsQQQTUMYwpH0jLexO?=
 =?us-ascii?Q?MEQeC4RNk5cV3iN3skOudCWcICDM5u8pbQvxl+IX16WwwgVtX1It9vMa9hMA?=
 =?us-ascii?Q?iqXZRF66uzhFJfsQ8pluDAbM6LVfKzKF1S5lCaxVWguLlsbn2jxQVNfo6I5u?=
 =?us-ascii?Q?7ETlsA0YXoaTntbpgIHLwU8Vk+rPtsIGaRUYIFMGxHTIJsA/P/ATXviEeXAK?=
 =?us-ascii?Q?UxevZ7/ow+pCdvwbgmyGIh8zjGVurcEDoKFOsK+393sHfFovIh5AERItd3A3?=
 =?us-ascii?Q?bx9nRD/gUVpNPBQhkidkLofiZzgQthZQlIRJgsCPZ/gWf6qdrpgwxhp9oJNH?=
 =?us-ascii?Q?HafoEJGFFJza0z3kbqq9gZZ35kF/s/RYVeSW39P38KYwGsu7iiLQMGs461uK?=
 =?us-ascii?Q?Z0yWS8wTvVNgAYv/QiPgF/gE+mqz4XATydjxPQCQMLWPCTn3CSyclWXSbC6v?=
 =?us-ascii?Q?DO2wmWBzNLGauzsSdVG5PJic3uNXuNj1m22un4lqI+BAxquvBuuUfapn+pwW?=
 =?us-ascii?Q?6mB/n45o5TYC9FTKumOuPIwRjTn1NhcRDxY7VAjqI2jgrUjmTSRrBZyruBaE?=
 =?us-ascii?Q?u1PIny7wPPEbMmjb7LuuSoF7JJ7m40IMvg4qzb1kGfRxr1s5JuEbU1xDRUxd?=
 =?us-ascii?Q?UWrOLj5+1XsXCS0gznbj+I/o1EQfZh/VwvFJagQFrRNdlJYsQRSqVIHT2O8L?=
 =?us-ascii?Q?jnDyyLvnUkIjpTBm1aN85iae7ySEYmQI8XpN3Rj+X/jZhBMZduIVuio8a2hB?=
 =?us-ascii?Q?iA8YONkJePLDKDSfVo7WXe6kBsVPtvpbSJipV6IO1ukv+Qbxa/qTx9lDrYjy?=
 =?us-ascii?Q?6/uLW7VztLlIqtN06i1qXUkaQLzkBvmnsI60UOI2TxwAoK8Ebjj6HNz0gRUT?=
 =?us-ascii?Q?jJOUZ05sU9bzU8vAyvZTxpnEm41arw3NM/I1PGUsoQR89kOpagr8LpkKsScM?=
 =?us-ascii?Q?YXNQOLKfOOi8ceHKxHGejsh0riKDq1jSm/Vn4vYDZQY5PMu7+DA5fm8G2jp9?=
 =?us-ascii?Q?hFkdKlAkE9vJ2Cp7IWBxdjKenfFj1Dr+xCL46riRzGqsPBnqwkmbe1Y1gXZD?=
 =?us-ascii?Q?Q6c3W7MSJc8gQtPjnks6jYodSKEEvpwrfJSvL8bFhuqXHS89B3X1?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed7de959-ac21-4070-2279-08df5abb05bd
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:52:21.3776
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lCOIoalxKsbrYf/hXW7tPOYnxBlKyMgfX7lJf4LjjNtvjsXULbg/zXURCDilYn5sWa159XbfUouyc/nd+eZeyedQSxYuvLvUAprZOgkOg9TzYF1F07vpPd2AmHKW/Nf1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR04MB7311

On Tue, Dec 15, 2026 at 03:46:16PM +0100, Marek Vasut wrote:
> The drive strength on the TXC pad was set to the lowest value possible.
> This was a workaround for U-Boot. Because of the missing driver in U-Boot

Does this dts shared with uboot?

Frank
> it was not possible to add reasonable clock delays, which could lead to
> non functional Ethernet. This workaround is not needed in Linux because
> there is a suitable driver for the KSZ8794 PHY. Set back DSE on TXC to
> the default value.
>
> Fixes: 5eb7405db99b ("arm64: dts: imx8mn: Add ifm VHIP4 EvalBoard v1 and v2")
> Reported-by: Fedor Ross <fedor.ross@ifm.com>
> Signed-off-by: Marek Vasut <marex@nabladev.com>
> ---
> Cc: Conor Dooley <conor+dt@kernel.org>
> Cc: Fabio Estevam <festevam@gmail.com>
> Cc: Frank Li <Frank.Li@nxp.com>
> Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
> Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
> Cc: Rob Herring <robh@kernel.org>
> Cc: Sascha Hauer <s.hauer@pengutronix.de>
> Cc: devicetree@vger.kernel.org
> Cc: imx@lists.linux.dev
> Cc: linux-arm-kernel@lists.infradead.org
> ---
>  .../dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi    | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi
> index c1a98ec2f4382..3ff939afa63f3 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi
> @@ -81,7 +81,7 @@ MX8MN_IOMUXC_ENET_RD3_ENET1_RGMII_RD3		0x96
>  			MX8MN_IOMUXC_ENET_RD2_ENET1_RGMII_RD2		0x96
>  			MX8MN_IOMUXC_ENET_RD1_ENET1_RGMII_RD1		0x96
>  			MX8MN_IOMUXC_ENET_RD0_ENET1_RGMII_RD0		0x96
> -			MX8MN_IOMUXC_ENET_TXC_ENET1_RGMII_TXC		0x10
> +			MX8MN_IOMUXC_ENET_TXC_ENET1_RGMII_TXC		0x16
>  			MX8MN_IOMUXC_ENET_RXC_ENET1_RGMII_RXC		0x96
>  			MX8MN_IOMUXC_ENET_RX_CTL_ENET1_RGMII_RX_CTL	0x96
>  			MX8MN_IOMUXC_ENET_TX_CTL_ENET1_RGMII_TX_CTL	0x16
> --
> 2.53.0
>
>
