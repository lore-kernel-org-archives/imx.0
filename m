Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453396;
	b=PCFsJzac2TGzcM4sTiGz78kOLV9TNcPWh7j+c+qzDSm9tPdojFW7CQEYqr+B7wNI9hmL
	 AaP1u0HmyCC1yOOYhrudB2Bffj8YWRc/cs9eD3SKEIxz8MnqRKYy3hYt+dsbzCoh+O07d
	 be3zs7m28I4WAbcyxKDCn535yPwNApD6REDEjo1hWW2OydomcsI0CkGFWD7lRk6xMg55A
	 eQRdHYg/7mj+UlFoeHCecw+eBBb8pwsmSxhQ5b3z7Guon+/wCkiGkXISfS+WRC3gl2G6i
	 m2CLb62ZPSm/S8Fi8kt0n8b/ooTnNnPoD9ZRYXoyOdJv12w+JlQOCHad5U7cVTPTJ9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453396;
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
	bh=FcCwwIeqF2E1mGgLF5Ysti3/6dQgXQIT5YyU1MZXwAM=;
	b=CkdJo12ulbqiDdn38lA2tjlUdrA/N3mi278VgtyxI97Y8Utdu8YCf7ajHobEaHryTS33
	 EW9UivJ2RoqqyPKIdW3wNizhGu4x3ACwlCNEEnVHavo8rKywgJtBTnGtvvw4/WW26Q7Y2
	 n7Obu3+EUUF+WiV4L5yoCPzlxrNDafCzUC6rsx6hkMK8pNYx2memvTbeBuXcGEuoXi31i
	 Wjw5VpRyOIsTNm4vNvtyvleOzmikOBqv5XgmpiW0JIZNwxPm0L4Io1O3gSzTRZnNI9dNa
	 5fE5OnUtPlzWYjFrCJZqL1TCpjaP8A3mVk+hETi949K7KOmeZL3WYYcwfqgMN8FZG+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hOLxgi9h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.54
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012054.outbound.protection.outlook.com [52.101.66.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D75606A33D
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 20:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D75606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hOLxgi9h
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oY+3t/DnxzhtTARz99hw1EZ9yC3rPjipx0ZwE9o8c879JpdmPz9taCSnrCEXxyi+ko0ClgwXfXiQdtG3uwz9G6vJrvp789Kmf+konRqpAxJxD89GCemx2TWd3YOql2bTPKmMff0Z6BryY+WwYfNzUcmYW5bpAoJ1Cv+opfIff6bn5M8cV0TB984QkdDlVnWHUNGYHmWLzZniWYkyyCpaD+dKLRqNGKTwhdDQjq+LuSLKhCmp6BPdahgRgJZqOzeUoZgcNcHPIQyBWvd4L4DHmtLB5cxddQCvWbiZkXBnwuNcnnrgMOm7XPUNfbfEfCgJo67EhoUbKhO/N+JU/cSyrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FcCwwIeqF2E1mGgLF5Ysti3/6dQgXQIT5YyU1MZXwAM=;
 b=x6VnzhzSxuh05N6inqxuQiMLxyXjoMQSlW90Y6EGV0qC3S1cDyyLuLhofECi8ArxybuewB56iOmaloQm3Tpij85KfviV4Nzhx4+ZpMVSCua5mHbOJnTIkhH+LnIjmhzXPr14zSUW5mnjUJoJ5pF48n0lxw8Wpq8qefjic77alz9zNZisQ0sFAGsdaaCQ7d3kkPKCIWds4+NXKwyRiT+dXfxFNUht2GjhVfrxkaHcauN+B7rxHRA0H2V7SH9IIHMkBBd6ecKk9iFmZtV0aXjwRfvlOGGhw8Hbsqb4t/pG2vFGYLUmTprOCy3vykEgSDQRcnFAW7TSslqyL0Img7LawA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FcCwwIeqF2E1mGgLF5Ysti3/6dQgXQIT5YyU1MZXwAM=;
 b=hOLxgi9hXmoIZXRdzygvhpZbdOb5pr8qqCpIvp6e5sxHpRDV667I4/b3VnBL7CirN5bJ63nIcA4ANAyIiTUFK3LeUWt3ylPPKeF3EIiTIGuJCY1p3H4wf756K6meR0rFulD58jq9p2GmLH2xvPHXDbnO8OZhAYY6MJ+YDxLJwWNCf1Vx6YrTpRjpTvxCCUvOOEqiwyjuxpyDddEyhE8aMErNWroq/gDGz2yGkU7hQJDfidlYrolqLI7VKPpIsD9sLdZWJMcM4n4CqEtPg6lvmdMp1N1XqpZR+G8GvsswqMD5sxnPknlEj3NQYqy1U6LjmnGQLJ0ee1o9tRSXXtP+xw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8426.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 20:36:29 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 20:36:29 +0000
Date: Wed, 16 Dec 2026 15:36:20 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Anatolij Gustschin <agust@denx.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Frank Li <Frank.Li@nxp.com>,
	"open list:LINUX FOR POWERPC EMBEDDED MPC5XXX" <linuxppc-dev@lists.ozlabs.org>,
	open list <linux-kernel@vger.kernel.org>
Cc: vkoul@kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH 1/1] powerpc/512x: lpbfifo: use dmaengine_submit()
 instead of ->tx_submit()
Message-ID: <ayL2RFrxIrgC2vMg@lizhi-Precision-Tower-5810>
References: <20261002192239.143422-1-Frank.Li@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261002192239.143422-1-Frank.Li@oss.nxp.com>
X-ClientProxiedBy: PH7PR13CA0012.namprd13.prod.outlook.com
 (2603:10b6:510:174::18) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8426:EE_
X-MS-PublicTrafficType: Email
client-request-id: 482caad1-fb94-418f-91f1-1f786f2ef9fe
request-id: ef645003-747d-41d5-0430-08df5bb4434d
X-MS-Office365-Filtering-Correlation-Id: ef645003-747d-41d5-0430-08df5bb4434d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|23010399003|376014|19092799006|366016|22082099003|921020|18002099003|10067099003|261021123027099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	B9t8Sm6Sr2O1Bvz9J3k4EJ4m9s/UNXouHWMeowPNb4XoMrv0ZihyOqetvozVXyMQX8Di7uBa7BPM7Zv3Ui0pSM62lEBMYPoB9qD6/9l4RuXhm8v/Z47SHjG/2qFFH60uS0935LCNZnEGpX/gClpShlXRexnpC6IUISwqepDACElOwHwqtQQQEynmv8xksOubkNDf54RouWsC47vYK1q8M82WEVmMw+s298JH0bUV44lrP2vG6itREUNAq+mKT7pO2vr9EUv9d15umBvtL66wvJDT2yI6zcEzGYMi6bUQyfuCBoj8N4W6J9Fx9m0HSKTVW7aC7ybwGglesDoYdnPUORfpE6YXKJJTuJg4KpkKXvGOOJoObDyIzfbMAQgd03Ng9Pmsn2gFvoSgmmtMzq7pDSPHR57L52IJmBvm+TRJUo4hk9Df4CdxEAOC3WojqCdZz5Z99FXZCEiX/h3BRdnVf3GAxpyYmHOhV1EOoYL5Qjy+ywatRuJw3/DINe5yEN4oaOg/pKL+0WXlebkLoiDEu/0OFtdMgxTVk9UDtutqzdp0zRDaYjAJmV81t70gp5eYEPs8XRxvLBMZP6ZPBGTcDXU15BqF4DAl5CWL1KYccEEzdyMHpoHNP0spOgAExMq1Nys+ps52bWhWLtStc119I5Lpa8H0jMslSOs2lvqslRui/NWQHAY9LtDgJ3lvJpu2x8cV7RTx5K7hP3YkEYt/ew==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(23010399003)(376014)(19092799006)(366016)(22082099003)(921020)(18002099003)(10067099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VqyUmMlX/uO1nplMgsA++ixWOR/dpiSrtrMgVAkTyxm9YiaNNGYD+t1XBTUN?=
 =?us-ascii?Q?N9DMN1PwvOSBlg2D7uUeeVTu2+iAwbbSBnZ+65z8hbAsZr2ejueI7Nm0FawY?=
 =?us-ascii?Q?ncwMfJcVZYpr7mFrP5Q4RN8v8kYrIRfVKs9gZ6m6M4fO42XFsjkT6o9ay1bI?=
 =?us-ascii?Q?/qXmWfES7BXeRG3vaqGZlCL41qxp2td7I4J2cPhxwUJcn9JNNp1PjI59wm7W?=
 =?us-ascii?Q?UlyRFDAobnGtWEb9T+akYjyZRHvpJIW/O321MuW+/g6Fnl+bFZqV7W5FAuLU?=
 =?us-ascii?Q?lkZp32gxYcF5AXSZKeIA5gbzzzJlRKmN+0TczHoWshohHlslkwZF4y2b0apV?=
 =?us-ascii?Q?Dj+Ahf5SoMwP5uwYVXrfM+FmVBankyZTmcyBRAXkLVXPXndwOz9DW8YwjyAk?=
 =?us-ascii?Q?qHVDSG8a3EITNOcTWeRMcc2n4zno8OUrgLBMXpmHp7lNc0YcvA1sgzpHEIpA?=
 =?us-ascii?Q?Xnl7qJf1lnSloLZNIzKMwCjPC5/yTOc/1Ey+o/xd0W2OBvMe7ifSmpJT8BmH?=
 =?us-ascii?Q?CZ9ae05eljQ5dViuUzv2ZCNCy2uTbIliGi/zeT3TH0N+9bKG9V8Xgavn8NgR?=
 =?us-ascii?Q?LRhj3StjVZLusiQ7teazWeqadhHi12WgztvL9sHYUX27Q+wOW8YO3fwmN+Gq?=
 =?us-ascii?Q?I5JQ0jKWGqyLOrGu87LHSayZ9ViSpu5tnGJ0kS4cEXN6qBEcYU0df9exRIXe?=
 =?us-ascii?Q?a0YrkMzAGMVA0mzx2gDGVEHgY4G4MxQxG91TbM7z2F3lWfpMyxy1ntxUlFB6?=
 =?us-ascii?Q?48w/0/zQj0VKKus2loKhkW8k5TKrFS5rBfLNGsRLW90gRVzDUZyC+WbIG+z4?=
 =?us-ascii?Q?6SDD9RYgMmuqFuRugB1XJ6wlUVAfiV1U21FtbUzbg1UFDCbqlPVnSgFP7pTr?=
 =?us-ascii?Q?lkKNpUuuvHhKTwzG+wEAsBplEgeg9UxElhjB8GL5seEDCO01pC8hw3oW857Q?=
 =?us-ascii?Q?SS/8jjamr13/mjoyE633DEI3FHo6qgVhngg/zlqjxrI0nu6S7yuJp/GmM9Jt?=
 =?us-ascii?Q?pNiGPq5IfZqbucZEERAdOk86yGH3y4kO/PEKYeneS15mCak/L9ZGZfG084p2?=
 =?us-ascii?Q?cX4PrmfwHs/UetzsRiDwn+ajybzkWHkiG8ItKu0gRUWl36v/AOATTN5clzKj?=
 =?us-ascii?Q?4ezA1I8K0kX1Oo5CxvNuvFZVniexr9ZOIx7zGqTt9LeNxq9WLv4gbBWWUmmO?=
 =?us-ascii?Q?YtqhJODLJNOxgv7/nikuxYvS1cgFAS0NWPdGRKjiVUomfpDmT5RmB4cCwohp?=
 =?us-ascii?Q?aLVRLCCG50rq6SgqJ0I4NcFVqMBLHz+yFRyVosg3nXZ/5g2yOnToChyreSUg?=
 =?us-ascii?Q?eKPpwtIkwQ29mUmZWL0hiVlPtcNTZAF4ATYsnPS361QUTjGjx3r1i/cSonaW?=
 =?us-ascii?Q?sijjXTbVaGGrdoLFb2fzEut4O7y4uCwI7So64NGXql+IdPr2AUQRqrJ00S9r?=
 =?us-ascii?Q?kaEm/82QpOea1c+DS3N+taCuTep9GxzdcmHfD/8pVf0eEfnvvISe445DRQmn?=
 =?us-ascii?Q?G0+qCEjIGyJYrUwzisGk4Ihh6Kqvo8po1r822oJZjFt560VsEgTOdnbygYPd?=
 =?us-ascii?Q?FDZLRSveiZ70Ox21N5rqQKXKcsfLqo0iYotzOU+QE813L1IzSNIuubVdNQwb?=
 =?us-ascii?Q?DvBJGrhsUPapntJkJrmor6iodqeXKg2OmWhv1DEPNdvhat0LSBSA2c4df1m0?=
 =?us-ascii?Q?o90pUCHopk2Tj0YHuW56PD2+Y+i4PFvp30iWeMmgMsJZPkKOfOb9T395jxsV?=
 =?us-ascii?Q?wLlDHU0PG/B8Kqcq+BcdokUdmK0aXhqjQJtQGPgnM9l3iAgiEsqD?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef645003-747d-41d5-0430-08df5bb4434d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:36:29.3486
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HLIw0F++3x+dECKMtBSHY56d3gfX+ekS8MsTyPNu21GCJwZ/GrSIKVUIYgR7v66B5vzG16sUTJTqCnl4uE3Gf7Y4fTVDo76St4sn44GR9Fy1AHPc2KOoJiWmDQeMOBLM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8426

On Fri, Oct 02, 2026 at 03:22:33PM -0400, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
>
> Replace direct dma_async_tx_descriptor->tx_submit() call with the
> proper dmaengine_submit() API wrapper.
>
> Assisted-by: LLM
> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---

Madhavan Srinivasan:

	Can you help pick this one? which block whole dma engine code clean
up work.

Frank


>  arch/powerpc/platforms/512x/mpc512x_lpbfifo.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/powerpc/platforms/512x/mpc512x_lpbfifo.c b/arch/powerpc/platforms/512x/mpc512x_lpbfifo.c
> index f251e0f682620..5f1f8310c30cf 100644
> --- a/arch/powerpc/platforms/512x/mpc512x_lpbfifo.c
> +++ b/arch/powerpc/platforms/512x/mpc512x_lpbfifo.c
> @@ -310,7 +310,7 @@ static int mpc512x_lpbfifo_kick(void)
>  	out_be32(&lpbfifo.regs->pkt_size, bits);
>
>  	/* 5. Finally kick DMA off */
> -	cookie = dma_tx->tx_submit(dma_tx);
> +	cookie = dmaengine_submit(dma_tx);
>  	if (dma_submit_error(cookie)) {
>  		ret = -ENOSPC;
>  		goto err_dma_submit;
> --
> 2.43.0
>
