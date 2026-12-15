Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350161;
	b=P9y3jPlLU2ZjreLggFy5DhpQzQFxff3brP1JZEcr2jKGXJKHPQ6FhjD/Ze1F3vyRnKVN
	 1O8HQ8SRLdkBczNy9aCmUT5g1ZIurtv263acEF62hLsY1RQwrUiPkIjy4V74ln5p4TGM7
	 eEEA2Aq/G9qQBoO+sP1b+RJTyEoqE6yFMbOhNTuQ/fZGB2Nq9lAvn7lX9y/INnIGcU/CO
	 w0uLjj46Y1AUbbBqYiTFzfH6Aw21pDd2XKllN0QqLi3OpXDVj6lvDNwwujVv71bA/ssm8
	 gFjQNErQVanSa4VcO1CjdJuZZjGIhqjGqs9CRkkbsXroJVddUifryHM5ioi4WzPmH7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350161;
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
	bh=tvIhiwzg1v4KbboNvuWzLIgzeqMUsDMp2127Wjobr3M=;
	b=jBUhhRKxPjjaGc6eXqwXHqPXsTrmS//h5musSVkWkjjyS2huU5jgZ3V2Y/VPx1uNpSMZ
	 KKXhVKF95OffzOPt26/oB2ZlH+CEoqQrXhZLB3p7bj9sZ0RtEfqWUjx444MnkeP5/fQUu
	 qgqbJPUnHOilNTG/0T8ZoLFnn7j2uhyk3kEAB1JULz+XsLUhwEFUTi8bxXXDojKTwUbbo
	 10MskN9zfULR/EDJMcit+We5yOdYMGO5Qmp119brMMs1h150/FMEAcdRnvx6PTXAAYFCd
	 5qOWHHZJqIYdXyFpPaMIFcpnBy+Zh3q0gPmBuqGMNMjyy65TztZ7kwRfsBdevqKBb3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MnBGr1vT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.1
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010001.outbound.protection.outlook.com [52.101.69.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AF2606A31F;
	Tue, 15 Dec 2026 15:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MnBGr1vT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xkfBaepXC6PctwgjSGBjtGML/0XgAkoKC2fgLbHn8sZCKkKNUL22hsZVvahcALyEWHtcq3xwTY7WxP0EWVCYsL8i7pyfbma2WDa7ewzQIH0A+9ZdsKXLzOFrKh0uwXUwBIIcQZI728yM/2AVlW3+YHtnFLrp+fz0Z3Ar4UC6GRDz7mVe9jFeYpJpjxN1EJ0DePq2Re0yOZGCZaB80rACPJ4VuzfdfUuX/WeTjA4FDlHvVhQ3hgjreXhRSdWXlfUue/1mwM1c5pbAMJknQX5xxdMGjx0ZSDxuDNLUijk6ZPzZAa7sAsnv2psocxLBNYwxiUOOUhMoufd82RSVir+PjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tvIhiwzg1v4KbboNvuWzLIgzeqMUsDMp2127Wjobr3M=;
 b=uq8eUJ117Dwi/Hxf3jUiuvyktfYw0PRx71bsJPVgfoMQUBgdp94ENMlU1I43/pmpTw2FRc2Fe3cAo8+igLzrmGtkFPBdPmBQUhoZzzrC+LBe61r6t4LDZhX3tLqiD/nPpkKcpKd4y0i+85NU8BtvKscfiDGODqd3bFBewvd7w9ZfMRUfYXCoQAaEsWLe6qngL4tRashw+HABbtbRyM7f3OYAG7PfqjWvO/kcder83AlwvJ4r9XYcapjCxrnaenaPWhrIxF4lnKafZT0vxu7uJT4d1rHwrmI+BuU9/kn+uvcQ/o+0QXQvcmHpO8uA2EQ+8QIlAEypy9YRLIa+eP4Ljw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tvIhiwzg1v4KbboNvuWzLIgzeqMUsDMp2127Wjobr3M=;
 b=MnBGr1vTc57hhHzaeLOpau+HixOMYt9nX932GwgrXa1r8wuHfcJZul/Ls57avQMlDCLZARNGRBIkcRMwtDYqvqGNw3J5ye8hhLcIPkjjY90hUA6yekM5Jt1OsAdF1Hzi5bgukJ6TRzV7BgHNycokTwmx3ofUSiSmYJnlPseFyK/B3aX/KkQMiCKmHxnmuX+AO0uG6sT34seVwvxTSukFW9px8y3M6KOLyUnvGG0ABSscTUbXeihmBOLOqihTVyf+78TIWcOwQW+G7dUPT3I8z/Hm3DTjzOBiEOPpZpdum7V2CehVvkqU0xZ/2I7ZH6RrliGhPu4Tjh1PwnTPyfb3AA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10212.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:55:56 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:55:56 +0000
Date: Tue, 15 Dec 2026 09:55:47 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
	imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org,
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v3 3/5] dt-bindings: timer: fsl,imxgpt: allow to use 32K
 clock input
Message-ID: <ayFjA0Uru3UI5UJd@SMW015318>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
 <20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
 <sashiko-outbox-259679@kernel.org>
 <20261210141651.0425ec7f@kemnade.info>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210141651.0425ec7f@kemnade.info>
X-ClientProxiedBy: PH5P220CA0012.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:34a::9) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10212:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2948e77c-912d-4eea-a395-7dae68ae881a
request-id: 3d1db152-9851-49d0-b7f5-08df5ac3e78e
X-MS-Office365-Filtering-Correlation-Id: 3d1db152-9851-49d0-b7f5-08df5ac3e78e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	FjwkEqVd/W7dXsAoBWKdN1i0q4InW8aISwIKN5/d9OdMIMdeKhoJG3G+IdurIyWY98FNwfCqZ7ILgdTul7cLrrbJQQS1e8/sUKjH0ELQNs5YkM5xKLkBOekr3BnC/YiOhSmpZbrfl7K3a6bcw49bQsW8vEW939jMl8fKwiHgZ4ujt05E8utdn3kJLhK19TPD1L7+UYTWoUNihAMI5ygx7iSi3a/xdJxPPIUT40wiDpulKklEghKgp5pJxREi8H8gf/mKyS427Ko/QZSg6fdUYL8JJy2u309S5YFBVBAV1R30cehKEogG4UX22VChgEY/ZhJ2737ZN/yj7ZUr2cxLtlz4fGldZUD7DGfGd2qIeVo+sjGC6DaQen68Ut0+yJ9fOrFD7iHqcJ7V43THXoz+L03zlJ4Z0ROT8RLBMKpbJXrho2h1RySOj3dxh0hCcAOJ2vq80RRCVCDYU/qFjFr4wHM3Su0Ll0pUrBhnzo/0JYt4yHJsnMUVKDIITkTtH6eavEhXK/VY1hYEooaeFhWH4+9tfbs2f0o5Fenu0DtX5ExcUKcIQpDb1KQU2NdiQVpdb2y4B9/aYxdwB6l4Keknbs/cF4AWC9owzKobd3z7No2uFlba/VaFiHAI9fCJ0gL3JhfCM7Ny34t8l8g4k3dWOC93j5CSKAfCd1OfAS/qKjk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7+GYk9vWOqQA/QnTrDHt2v0eZhzEjybHGRrax+padwro6xe6fiMVb2qH65ya?=
 =?us-ascii?Q?0MC52Yw546cLkmawAo0D9c5jls4+U3iZO6FTYuszlevgbeL0321l83NP346g?=
 =?us-ascii?Q?TmrQTmwidutBRNkNDto3sts1dMzAhbUvvS0wJYoy6wyMZW7LAO1SZ6mJU4qo?=
 =?us-ascii?Q?bAGWYhVgBMuTrUMpBh9VZWC1iQsCfY31QYpCe6JO3mTYL0IRSgMn8MagWqlU?=
 =?us-ascii?Q?SzBM2cIROVirIsCY0UCFCghl5XnWAvyeFS1EVeX4C5rupGASZn0hlTTnycfM?=
 =?us-ascii?Q?vBeo9v1LKyal21+fjV43Nkw8mwzdRq5cSBu0XMjiUG5KkM6YOUzTIubBqinQ?=
 =?us-ascii?Q?MNsPkyuvqS2Q667dTdfZ2Sd+TtTx1+74M7OZiDikbXnjRa4QaEb1ixRvXHzM?=
 =?us-ascii?Q?cCXecpkYV+ch82qisu+oAuKtsMCOplIfk1Kv7D+O9b2Xbjg6S42UsLIucuFr?=
 =?us-ascii?Q?AjQIraeFCglgWwFHChmPtOUii+lRYOVgMhKWlQqvvG4eDVUFPS+04/b2LcV+?=
 =?us-ascii?Q?BV6EL11iXtAFv6eeCxcYoatG3uvN2SnYhnyxfCMauL0ISvRhq5ysxUK6fV/4?=
 =?us-ascii?Q?OtgawQ4a/6iZygfIia+RCP9bNwrCIiy3OrmzLXuum6UEflw3KrM/VT4jG+sJ?=
 =?us-ascii?Q?LddBNJnbvJLjJ5/5NHEuQ7mCPmZ3r6VP4zTMpfdCdFZqyHsJEQPVbj9u0su1?=
 =?us-ascii?Q?H2/dP+QqbCmlQXXx3Cx11gHWkz52YbYmuXF2f5sXI4Pz0ow9p6LFZ8pfEGs6?=
 =?us-ascii?Q?b21hQq1gpP2Rz67TIGNN1Ydk+KwKfWDI2LTGLSaxxABVOYBZGNplGzbzgEEX?=
 =?us-ascii?Q?ns0WO/Uc4FnBtC1Iy3T9iA2z4YM9DQm0a0hOFR5hD1X7bDwLWLpTP+pdZ9zo?=
 =?us-ascii?Q?EK4A3UEIISi8mOh2EnS+k0oYZNZZGx4OzmtwVtg0GO+k1lhjKkQTNYUb9pP7?=
 =?us-ascii?Q?gpFYwvuRyJGsaykSb458jzv+BvuDQXKtA/3SOg1Ozk7ThY7xv2LTI87Nq7Ny?=
 =?us-ascii?Q?phN9AMlTxmfVVje080ugyS10TXeqa5rJupHbxVgjDaxOnmEYreUWLpkmVsnQ?=
 =?us-ascii?Q?VnXDrMTAK+LwNE/VFG7kLBDGMHu52v86bTSv/Zj1bq1dzs/Y+SMnKxoW8PNz?=
 =?us-ascii?Q?/MTY+a6bbWJncEHnQq3Cl8KowOr++6ApUK+meITx/lde+r9e9UQyMRnESw5x?=
 =?us-ascii?Q?YjYDpUSp7tZWXxLZWP9Zk2D+0ALz5aKFShOgNB8VQhPijNcVlB2Ue2QIAzJJ?=
 =?us-ascii?Q?3am+3GXWNnmkvNrsJms/0cgu3X8KkHjEm1RNyRtwQUVWbU+JZ1KFe05lvALB?=
 =?us-ascii?Q?2Eo0TJ+WuIq7ZuiRyBPg9qoct5kjE+TPtJG6NyKW7IQK4aihUEoQ80qaLnjJ?=
 =?us-ascii?Q?S/jDUerR6VE1eilOQdUaKvjbRD4xjMfx6ShRsQ6bYoDlIuHgSeMgZUXO32/3?=
 =?us-ascii?Q?GriQgshGLsv1QfwSTTWtV8za6sam+19a/+jP1R8V5hRlf1bVrX4l94vlXppg?=
 =?us-ascii?Q?9egF8bbixuKybBstWB9XXafIziZ0V+KT3OZywAgLz0y3Ct3ciCS69L4b6Cfw?=
 =?us-ascii?Q?ksY8XgspQUItYVEGtrMTutJFfbUKmyYkNZQoJenrN9vAZsTb88IPqYiih0Sa?=
 =?us-ascii?Q?VBGclcB/wcgcMI5EgI0gawOSZNwBu12Mt1XDDdKQnXSclWiWKbj/NvhqxyJr?=
 =?us-ascii?Q?E7Xsc5FNYPbT5nWHQUl9aNB5SuygB6l6adKnmqaIDyCJthkA4QMrL3bKIH8W?=
 =?us-ascii?Q?oSyXXbF91338n4SR1asl1DDKVNGjsiOng56evEJVOMAfFnydJKsg?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d1db152-9851-49d0-b7f5-08df5ac3e78e
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:55:56.1948
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XR/qcx8Jto3oIqRoaWoQjdkIzKMnLqNXkEsExVIlkKqmBNt/Fpe8sDnX5bEsGtQFquPfI+liXggiOh6iwImDDpRMYpDE5/P22MIcv2yXb0M40CmQ0Vj+tlBpC/qvHmmP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10212

On Thu, Dec 10, 2026 at 02:16:51PM +0100, Andreas Kemnade wrote:
> On Wed, 09 Dec 2026 21:01:14 +0000
> sashiko-bot@kernel.org wrote:
>
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] dt-bindings: timer: fsl,imxgpt: mutually exclusive per/32k
> >   breaks DT ABI
> > --
> >
> > commit 0f79b9b4644f56016fc1863eb440b09bfbd1bd8b
> > Author: Andreas Kemnade <andreas@kemnade.info>
> >
> > dt-bindings: timer: fsl,imxgpt: allow to use 32K clock input
> >
> > This commit updates the i.MX GPT binding so the second clock entry can be
> > named either "per" or "32k" instead of always being "per".
> >
> > > diff --git a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> > > index 6d41fb1203793..df4e28c27f531 100644
> > > --- a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> > > +++ b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> > > @@ -53,14 +53,16 @@ properties:
> > >      minItems: 2
> > >      items:
> > >        - description: SoC GPT ipg clock
> > > -      - description: SoC GPT per clock
> > > +      - description: SoC GPT per or 32k clock
> > >        - description: SoC GPT osc per clock
> > >
> > >    clock-names:
> > >      minItems: 2
> > >      items:
> > >        - const: ipg
> > > -      - const: per
> > > +      - enum:
> > > +          - per
> > > +          - 32k
> > >        - const: osc_per
> > >
> > >  required:
> >
> > [Severity: Medium]
> > Does replacing "const: per" with an enum of "per" or "32k" break DT ABI
> > backwards compatibility?
> >
> > mxc_timer_init_dt() in drivers/clocksource/timer-imx-gpt.c looks up
> > "osc_per" and falls back strictly to "per", and _mxc_timer_init() aborts
> > timer initialization when that lookup fails.  Any DTB that omits "per" in
> > favor of "32k" will fail to initialize the GPT timer on existing kernels.
> >
> > The peripheral clock and 32 kHz clock are also separate physical inputs
> > wired to the timer block simultaneously, so making them mutually exclusive
> > prevents describing both in DT and encodes clock-selection policy in the
> > binding.
>
> That is all a bit corner-case here. It is not describing the timer hardware.
> But it is a property of the hardware that such an usage makes sense.
>
> But what about doing the selection via kernel commandline. For doing it in
> userspace it must be done too early.
> That would also be an opt-in and do not need CPUIDLE_FLAG_OFF.
>
> Do we need to specify the 32khz clock here at all? It is always there, and the
> last one alive. Or do we need it here to have 32000 vs 32768 distinction?
> A lot of other devices just assume this clock is there without
> specifying it in devicetree.

You may just use "osc" as clock name

Frank

>
> Regards,
> Andreas
