Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796263472;
	b=P8SpyoHYOpex/yv6NSwgz3Weuo0X2ddp/EiG1JOCGeTzW4JgcaynjNrmdkeBXgNH1HoQ
	 g91ytpC0XDix9zPk7GRxYP6x/3ko0mMU4gQ9c6fYfF6w9W8Crw++bp8fZB3Tr75tvCRPO
	 6nwPm5lWNclE+bIQcq+KpqBZlxgaLwP0obZdvHRSH0sNs5fcXmecBFyefEjRw+FL/gdpo
	 jE5KQM1WoJ6A9oQp3utJjP5GMUwWz/JnodfJh4YtSzAR0nCrcoRoRYsu3ZrFKhN4l5Zop
	 JGfu7MSwl06mdF5oH/q9wlmFZwF2uN4X4hNrzojsf3GqhGr2+zdeYlFi2LFB5/GDOHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263472;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=u/CJr+ezvcioEw9EtaPDKZLGlAz3ni/K4DnvdFo5yyY=;
	b=GpK9XIakew7KzuqWdM/fa90KRl1Ql2LZD+ohYUX6Ypgz2ZQwqyQI/JUrFxcuVknt+a6l
	 mx22c/V5BozntqIOFaY1sxOTJT8bf/8JM3C7FBBICT4keoDd+fVNO7CCQMtqn+f0wJnli
	 IwxoUudH+usfJiqxKrPwjFjYMt6RQR5VYAXbgSDPXaF66O1Y3kvA07c+oCT8vy4TntvUZ
	 G5+X5pHXcxMlCxDaRw+9ugzM/1ZETVQTZXZsp6HCXFFQOugWyjFK5cowOtIYxlP3GN54T
	 vrebcTkAWiKVt+Kr8i5+2gjGJDuZVVHSTNhK3CQBLcSBg+OFGwo6+hrsYZZr1LL3Fhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KIiE2bsF;
	arc=fail smtp.remote-ip=52.101.65.20
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011020.outbound.protection.outlook.com [52.101.65.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACAD606A322
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 02:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CACAD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KIiE2bsF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cb285kix0nbGhf4ZK32gyY8udTqTJDiZCmlP1k2MsGpGrwmyQsfQDOKnUME28aXK0XFlhNisCPZSd9OwyI6gOvIfV3tg3mw1kZqEsjemSdJR4gDXHlKXiS7UhhN+QoKhDQ4FSaIl1XkVZyakM1AmHjLWy5RjU6cZtR7iSHr6lfxFJIDm/S+MEkMAdTdfWPilRPocEnYBkD2wbC7IiwCRngeEX9iMOUaoh+9UOvVnwHhY6auiiU9Ngk7sHqjsZAqPY5VlELSbdtLjXsE3SUZ4Y9S5LXxf6P40atiysGoL5JRAoqx3E0ccajWB/omEmuPTdkXSIPQWmHZaFoOWhRs5Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u/CJr+ezvcioEw9EtaPDKZLGlAz3ni/K4DnvdFo5yyY=;
 b=t1MciNmiIdulG8fyRfHKjrl0HpdRHkSKplJliSlTx7BfHNHnW8b/oXWexR6CE7OklNS/cHhDOmxlRTYHid9bsDN6bqI9W9qCUt5nB2Y0gpzqWtAwe6o7BypNotPDO6O7hEysiVu3DwIkkgVVCiFP3qzz8isOA4FbYriMab0JKcp7yYxAhvKRQNHYRETVz+bo77BQlHKgZ5E32z8WIeQ4TW4tCe4AQMr0Fdq0fCNufcxYya29+UG9LLWL3MPmbCu8mQYOEb0guNFMaABtl8tk3zd+Pd4XpNVX9Dt2UUdlrctnsN3zqrpbu+DUIo4vLexWh9SG6wlTkJC3zN4RjfnMfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u/CJr+ezvcioEw9EtaPDKZLGlAz3ni/K4DnvdFo5yyY=;
 b=KIiE2bsF6LLpeKvJKj5a+tNV9s8InY5UIJE7EcIlZ0VZcq13lDMiMy450WKWGz86GoIQk9GDJWNaqagfhGjm0oFrHZPHuOTcbETSQzlT2ZxV0Bfa5KZNFQM8XyQsnmtwBnGpg39i+5+FXi2nNs1f65oiDwKOpB6XaDb7zhesOkAwilD2aqqaTXAV41OBc6tadQZEd8GBK7fadYEgEslMoWEFTErcJXokvMhx0IW3m4S1RZ2IkDQSUGDmrihF4NMmJ+He21kGlrIkAGeZCaUuJzsHBpB3XQw0iX0oQwpfbwXfu4dLG0G5W4zr6pbmQtDoa53Z2fqc653kspuuv5aTSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by GV1PR04MB9514.eurprd04.prod.outlook.com (2603:10a6:150:20::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.592.8; Thu, 3 Dec 2026
 02:04:25 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0662.012; Thu, 3 Dec 2026
 02:04:24 +0000
Date: Thu, 3 Dec 2026 10:01:10 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Xu Yang <xu.yang_2@nxp.com>, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, Frank.Li@nxp.com, s.hauer@pengutronix.de, kernel@pengutronix.de, 
	festevam@gmail.com, devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, jun.li@nxp.com
Subject: Re: [PATCH v2 2/6] arm64: dts: imx8mp: switch usb controller to
 flattened model
Message-ID: <wsvzr6sl6xg3j7oqn24ohjoi2shftat3lxc4nl5j4gazax2ham@oz5c3jjyboxf>
References: <20260427082728.3641872-1-xu.yang_2@nxp.com>
 <20260427082728.3641872-2-xu.yang_2@nxp.com>
 <xhkdbcxrj51g8.fsf@mkorpers-koolstof.csb>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <xhkdbcxrj51g8.fsf@mkorpers-koolstof.csb>
X-ClientProxiedBy: SI2PR06CA0008.apcprd06.prod.outlook.com
 (2603:1096:4:186::23) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|GV1PR04MB9514:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b550ca7-3370-4a47-97b3-08df50e1c0d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|1800799024|366016|376014|19092799006|11063799006|261028144727099003|56012099006|261026140227099003|261021121427099003|4143699003|261102123227099003|261021123027099003|261022105027099003|261022075727099003|18002099003|22082099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Sxv9fw1JAIVaXvVns4lnjD1w4yA1JVBwxbRqg2GPOwFwKfOB2oZsVXN3V8Frx5zHyMRQONQ71kOVXC+PCHq3MN+n2vaJOQGlfU+x+9HQsmFq2ejSIUkf16oYBDtthBCASwo+Fn+f8zvKknf85R1WSmmH6n99s2R5ZlwwtU+qZZv2kQsBjd3Y+QTRvVb7K5MCy2f/BOjNI4YBvyZj14JRcDa/j9Z+nY0ifjLeNXwd67eXp0HsvBUTV/rq1ZopVPFvbygeKwUHHMolmn12wFODhbeMpZXq8h6TVX+SEGq7lc+beyHAIWIueCElhfelBliWTylZvtMKu/7wvyuqT3W4zxLA0TcoxHyu60WC5yAbYj7xaCFtHcgiKrz9P/EcOFRvl//mLq4ygMlERiBE1MqeCEQyr/nBt3PkmFou+odh9UmYkUoKCDBKfztIZp/f7OP6/jV2pZ/uyJGC2sQcpIh7VKmULLESEf2s4dVu0uyI45mg9stdoP3ipPvf/g+hg5YErfRRLoSDlRbT/1OvlyeCczrptVfqZ6oQckoXOFPeIrn9362YJrWnKg9Sskupm2PcrpaapSw6FH/fN9V2tylKUZoWT9uhj8SpAjf3sjwWQZIoFGWLrgzXyP5SBOuhmbfeEyu30deaT2syE72z3teZ2hgas4eElkMJOhFXEQu5UJI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR04MB9422.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(1800799024)(366016)(376014)(19092799006)(11063799006)(261028144727099003)(56012099006)(261026140227099003)(261021121427099003)(4143699003)(261102123227099003)(261021123027099003)(261022105027099003)(261022075727099003)(18002099003)(22082099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Sx6jjNNGFJixm2p8Tz6zjk94NAJanHTBZaVfWjVfvIFSv0UQNPIQWnJ8w1a8?=
 =?us-ascii?Q?BcfQW3gRbO03aLt1LfJykFn0Of0v0bQcXK2fJBgJuuQ33Iyvu1oG5g6SaPVe?=
 =?us-ascii?Q?l1a9onVxw4RXQ5I3V3d4nv9hZHj8FuiXJE4zeZ8T6G7xaZ1HvPlW0wFZR7Og?=
 =?us-ascii?Q?ZpWgS5Ew7Dib6cQxj5WAPAFXYGz1A+LpVPJI/ddCfENFaky5kLV1tRpfIsqJ?=
 =?us-ascii?Q?LXKYizRpysvSSw6qV6VkStourNJkpHuKJcrumkABV3Icytmdzr5j2iR58ZgI?=
 =?us-ascii?Q?XCFnVn0OqB7/U5oJYa94ucjxiHcmXQqTVhOseDhlzPfM/Pw6dE3PeuCgu+eY?=
 =?us-ascii?Q?BaBqzJUqO8yx6ReyERyeeq2y1VyXglC+7TKN/AztIB5Ly/GT21aAOH+bJ04O?=
 =?us-ascii?Q?VwMnqhPWKj7F/NmjxW2sJDOsBoTnLJ5ES7SdMlZMRz+DrqnEkGxgQvBzFG30?=
 =?us-ascii?Q?C34CfX9UR8PQ0npK3G+MNpOZOx9zD7N7HYOefRcq8ppR2u4qaqgCERshJRRS?=
 =?us-ascii?Q?V2oqy6yamenpN3/2IrW5Lk+cSM9FwNUaC3dJ46y3d1KAosyOAiJqJHj8EvTK?=
 =?us-ascii?Q?67pTwyly48kpEel/xDSEXLKyVNtlf95ruzKgVz6IaPyKG60DLsp2KrtoSaQf?=
 =?us-ascii?Q?4VLT/yMddOKp7g/+LhSOZuF/hApVQYH+o10DMkxzuRFhID38VVSjc+db7eTq?=
 =?us-ascii?Q?O8ZX9zMx6KdmQeigb1qleSps4ll7iO5eIn8Kd2jdwMlM9mE/lpbvJuOcUQ4r?=
 =?us-ascii?Q?FJS25Wh0jTLFDrVLPwfv50pgOCkK+Q9DLFbixA8Tm6VUYfGcffxQGDLJS/bU?=
 =?us-ascii?Q?dUSTulTTPwIKZyRXc/pJFZ78Xy2EQDiKpxuaTaJeOPo1jwbrYKHP9/0+YaPb?=
 =?us-ascii?Q?8H6Aq/8D1nUJjYzeDnGrxrchdpKRt8tAvbShx0Ocfur9eO8FkLGhXWDk0zF8?=
 =?us-ascii?Q?6CnIEyuOwlLQV5duWd0/ATl9sM50Gt1KPwoMfqEVQv7m9Bynfv3pJ6j2FzUk?=
 =?us-ascii?Q?hvY/sBjXgzqsSXva/fCPAzazhayHi63l9rge4cNUSC+8+O94YQX8Tvt6SifF?=
 =?us-ascii?Q?n633AV8vyXDNYlu/LHPsHdh1Fx+0EQ3oMZvE6ts1ckr3JchKgWl4oYGyqMTc?=
 =?us-ascii?Q?XuLUPG7kri/7n794Zhfgnq1piXdiyfjWmjX8MGeWkA72EetvDYJOZWGJN9DQ?=
 =?us-ascii?Q?zdXx+1jyTo1Lw3HqJvycYLVRzuKWiZwTDP49LRNy9cwHS3CC1ZTEg6bm0B7u?=
 =?us-ascii?Q?59h3B21N4mPzi96F59PXbY4uQ9PigL2QhPgW8b3hjXnrX3ADkoRiUqZuHkba?=
 =?us-ascii?Q?5CPrFcfKRVMrByJwAtpIWJXhTdKczHxx2OpdytEA8fkOwDA6oZ+07HYjsCXM?=
 =?us-ascii?Q?ggDjpwuVRduFydNTkSt2uEC6/bDZ0h9GQhNLsh7TqamYx/SvyQ3i8GNC4EdJ?=
 =?us-ascii?Q?pD7Ih8a8+AbEy3gNhm+lGqNg0M81rzRj+zxq7Q/70llsH/++42Rll7tu8d53?=
 =?us-ascii?Q?CMXPttAL86x0AbXgVbL9XBklRAgLN+8iYr8u9sbX/hOM2vdtX6WZ3yfrIPGg?=
 =?us-ascii?Q?wNqXY8nbP8iPE1a3KLspVVv76V5JOR4IR2oTBh+GuC6qtTWyMO4nlp7w15nV?=
 =?us-ascii?Q?6K6rI6u3mj7StAJQa+hK79VgEkp/Z4p+PoIvgeINduWY6fojVBNsypkxyWih?=
 =?us-ascii?Q?2fyEWO6o4I+mKzYhonu6wrEblKgwBLfYNFPrkp+cFlxsjG4eagdiSjuFnuia?=
 =?us-ascii?Q?C856RfmnvRaHOcGdC06suPogN9u2wBKPtQVKDRl9reKUpmdjO1Jy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b550ca7-3370-4a47-97b3-08df50e1c0d7
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:04:24.5032
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HvBna/EOTnRag5BQGPqQNQy2D6RmXIfLL9si1DtRwzkNkGecc1qRyAD5VRoCd1skt4QuOuMBFJNpFQNuETChLJMy/K1pN/+2LKUa88O8lcwD8ENe0cShfITpBW2GDNED
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9514

Hi Mattijs,

On Wed, Dec 02, 2026 at 01:09:11PM +0100, Mattijs Korpershoek wrote:
> Hi Xu,
> 
> Thank you for the patch.
> 
> On Mon, Apr 27, 2026 at 16:27, Xu Yang <xu.yang_2@nxp.com> wrote:
> 
> > Switch to use flattened model for all USB controllers. To enable USB
> > controllers with restricted DMA access range to work correctly, add a
> > simple-bus to constrain the DMA address.
> >
> > Note:
> >   This changes the USB controller compatible string from "fsl,imx8mp-dwc3"
> >   to "nxp,imx8mp-dwc3". This requires a kernel with CONFIG_USB_DWC3_IMX
> >   enabled; otherwise, the new DTB will not be compatible with older one.
> >   See commit 76fc9452a6bf ("usb: dwc3: introduce flatten model driver of
> >   i.MX Soc")
> >
> > Signed-off-by: Xu Yang <xu.yang_2@nxp.com>
> 
> I've tested this on linux-next (next-20261130).
> I've applied patch 1/6 and 2/6.
> 
> On my toradex Verdin iMX8M Plus
> (freescale/imx8mp-verdin-nonwifi-ivy.dtb), I can list usb devices:
> 
> [root@localhost ~]# uname -a
> Linux localhost 7.4.0-rc5-next-20261130+ #1 SMP PREEMPT_RT Wed Dec  2 10:42:27 CET 2026 aarch64 GNU/Linux
> 
> [root@localhost ~]# lsusb
> Bus 001 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
> Bus 001 Device 002: ID 04b4:6502 Cypress Semiconductor Corp. CY4609
> Bus 002 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub
> Bus 002 Device 002: ID 04b4:6500 Cypress Semiconductor Corp.
> 
> We can see that the new flatten driver is used:
> [root@localhost ~]# lsmod   | grep dwc3
> dwc3_imx               20480  1
> dwc3                  221184  1 dwc3_imx
> udc_core               90112  1 dwc3
> 
> So:
> Tested-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

Thank you for the testing. Due to the compatibility issue, we give up on
merging this patchset at the end.

Thanks,
Xu Yang
