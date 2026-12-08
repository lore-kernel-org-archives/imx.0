Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796745772;
	b=aMJF03CShvLK28meaXTmyQh2tmFTFolrK8Ei1XDWjchVSNpgGCkeH76hLvfQExWz2ieq
	 DMEyB/rjtm40Opm7jzxyIGd3H/AOlbkZ7NJxdZnpb4JYOFiUrLLIoVXzolXsPXkWQdv1r
	 JnnJ63tfB5z6nc296sWT1Zm0QpZrBTofSL9ZP/0QHxOA+K6PIXtNMIffxwGxWjM3wA4Ea
	 SHJiLacJRNTmWHf9drHtqrGSnHOykKJRenf8smpIWa+pQNPaT+80NayObjoOfurc2HSNQ
	 oyiIM2MUWJGa8cOv4luuv33OChFOpdGg+4QL9dTITBjxHpR8/szMmjd91ZJP+Fxndtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745772;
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
	bh=Cj4Qipwdvz6aGwNXi3ENxRsleqIsoSjkwSQrtsvUgvk=;
	b=Qry16gi9uIV0aZIaTn6i9OElH8BalGYSu9WZcHC5SivdE/JfILVrVs0buysk0Eha80fG
	 mz+iVQ1H6KmkiYXyF9sZEy6w0SyaZEwrnfAufslVmnXZ8WFv/sowuumnfqNqzjYnbJSjd
	 B/zPwlLo1ORPTP0nx7HHApYf0M+YJy3gDK2195Cg7y1qH4gadx+zJSod5oTxld+FltQIc
	 SS8yPwWFJ9v/Y7yVLMYPCYq2c+OopLkkfbh/rlTgkq3QkFAJMrzg/9Q7vPs+FBkLaW30c
	 3BxdhqKcUG1Jfoba9Uwzkzz3udzZwFD6dNvg6Xo7rscEnh4rMyCu+CpBW+4kM/B0zag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YKeZv5vl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.65
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010065.outbound.protection.outlook.com [52.101.69.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E24606CFB9
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 16:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E24606CFB9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YKeZv5vl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=epzeRAT2RHA86HbVJPqGw33AgAuxqzxncO4q5ygkOs/yadMtDGDxZ7GwkDz4FpK4Eokf4FwOM72cqKwsIrXzY4ujICGfbMINhmuIzXMPet8gZGUQu7cVfOtfchB2iCs9rVmasXKku+nDxYgyiPK5fZhBSP3ITX+IZ0r5t3auX9KUv20dZKhT1gvCO6CZVhcXKaTLvYDZUwDuAI0fGOPjsL8bHLORhW48S6NXacCJiEK2OVanoJs2kulrhtlZwaRHR4yzr8k98IhSs9cZbP8vWmZBR5vosGJmfF/eb22UCh4saj2U4vjeSRpBNNb2Y6xOBAvy0bpGzAjFJ1/NjOqakg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cj4Qipwdvz6aGwNXi3ENxRsleqIsoSjkwSQrtsvUgvk=;
 b=FuJujOpBxBA87+YkG8LOFHtW8HoBu1PUNVclszwdkF5BUkoyvVmiH3bordsXIRPFvJjSsI1TiQ43d27GJpSnAnfcJzkat4QkRuMe7utQ5lYRh724KQZ/J64A/xzkQ3X9tizCFNp0A/6tKjBlP1TOyLKeI3hIchXceKixQhiAm0+7nJ8EJMeFAQ4rTTDsdCKZ8vS5ojpPEVoeXUp32fewfu2dam0Ifcrbnp8vyM9ndL6c93oVmv8+Eu0pKYpfvqzsZXJ/wdu4f84kmfd8SqG4MrKsWQF5Q7KD8JLPT4kOIMRMVNQQ0vRumKi22vBygMoXOR7pBPA5yL9Vv3dCvsuNrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cj4Qipwdvz6aGwNXi3ENxRsleqIsoSjkwSQrtsvUgvk=;
 b=YKeZv5vlS5p+9fE0hICu/eJQvVncVMwE0L7VTaEMUXcodSQWrCqmwzd3QRpyty+bUDiKrBQGEc1hWnPVWmMilYUbEuo+eHkLRY7Fi6YMmHB+0SSPG0o+1bfDShUijYZTFm2y7txFtUyoHlXtG/pHWcBWKXmc2Q5CZFgzHhrAvyhIrQ8pxnGrY8KMd8/+CSK510nBV9kr5+kW/CDq6CpQg3iwdipxDpSDEb3MUu2giXYlcOQOrlUa2zOCZ7KpZtdplHsVs7fXc7vn5+j85OhV66YPxpEFFlfP/CnpMDCPpajpazP6p+fwrArqtczYGNd4sQX0xpi8fyx1KGJTMxo6IA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAWPR04MB10008.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 16:02:46 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:02:45 +0000
Date: Tue, 8 Dec 2026 10:02:35 -0600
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
Subject: Re: [PATCH v9 03/11] media: chips-media: wave6: Add Wave6 core driver
Message-ID: <axgqGxHgdHtqtTYW@SMW015318>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <444b6643ebb9e086be6a0d78ee3f22e614363aa5.1796632836.git.nas.chung@chipsnmedia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <444b6643ebb9e086be6a0d78ee3f22e614363aa5.1796632836.git.nas.chung@chipsnmedia.com>
X-ClientProxiedBy: CPBP307CA0010.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::9)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAWPR04MB10008:EE_
X-MS-PublicTrafficType: Email
client-request-id: a4b24521-d397-4f50-be2e-a8d9f9e77b4c
request-id: a7ccfecd-7888-4dce-9f5f-08df5544b291
X-MS-Office365-Filtering-Correlation-Id: a7ccfecd-7888-4dce-9f5f-08df5544b291
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|7416014|18002099003|22082099003|261028144727099003|56012099006|261021135927099003|261026140227099003|261022105027099003|10067099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	z8i89WPKwRYYU2+HN2bcog3p/KE6oIqRerDLmDPyhP0e49cOykl5gGUWDO+IEJDmJsAkDawU2bQTJ+sDXMKBP8a1z5NAJb2OA4+xMvTqF1o3X3136SnoQoO8+6ok2dZFVlcii5IZJBf8SDrZ+fc67Lj8HSehvnLFVHbgPYBZO5WWagqvO/eqydBalM9s1vAGLDq+CmTFzNAwhiW6BQ8bjGp5JjMs1GjAJOZ+01fDBJKT62B/nbSKkhUrn99mVCB5YvVJXLiSOo4me/pmYI21kVIyiOSDSO52rugCkgUK/sRaqftDl6bGiEQqxn3rmlNDfBchHe2Oj63kB8V9Aw/UBhnAZrQqbdlWW7IMaRYG4jeESZ2jVDlcEhoxHCwv565NEJFotSUQZD+l1epmOXnDIO0xx+E94ILSqywBWJlQZGvgbb3gbXeSFd+fTuhVvJnVyQ2NFQ95VoMHR0XM3fQrP6fDzC42F8EVHx8QpL4CXfOid4EYR/Tp0pFuFcFPaiTJrsv0m/sCUOuc1VTULz9gg3Kd0rSnIAy5BW/+jgr6O8xW8Dpshype5x+0iRMAqngMhvjYujDaE7YSoKriaTOzKwahSeHMoKvlTxLhLPbR6F56D6X1WFwkuN1oYJVrPLEoH50gCfpbIPgRTYVBqYV/AbgqITZwngN6ZG2Yq+Vn78c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(7416014)(18002099003)(22082099003)(261028144727099003)(56012099006)(261021135927099003)(261026140227099003)(261022105027099003)(10067099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fUYX5Uf53Wkv3tlM4mKITt7iBeBx82+9/CN1rwM5QoFivEcJdkNNlqOKcU/X?=
 =?us-ascii?Q?k2EaMmMYsaNvpwD7Gx2Esm8izJE6R9tWZ/Lt9/RMPky5vlpxdn5vJhhQIlvn?=
 =?us-ascii?Q?ce8PbivduEPkk4Oe4G8NxbEtK2XL0BQ/L6VzlmLCSG9FjCe94CSn3z4NOym+?=
 =?us-ascii?Q?D9rJ4W176lalr38hbLDZgmO8JPkBcGXVSi03UuDST147by8Mxz4kcClODnH1?=
 =?us-ascii?Q?NNFOykSE0I6YInDm8ioeljRJXJ53KmsT3IRgEdGTU+/qa+xSY5q+dVgR/VMB?=
 =?us-ascii?Q?ZTgn73UsGWaui65LiLb43QFJvcczuY93eM4sbFyObbZOf2ZY01l2FV+wTubu?=
 =?us-ascii?Q?VCRL9+KkYaqhPxJfvl48dBdLmUAossX1aLiSde/ylSRCnByE+eDRB1AhRnFY?=
 =?us-ascii?Q?NJgNHUVTDFD6PmEzoodBiglm7LJ3bVCyM+gW+FtazHwrV7q6mnDkdJNtdx0M?=
 =?us-ascii?Q?oIfFiiBvaDJyoHz4iMi5ecD94Jr74g32l2VmANgGF/M5Qnm8xmd3tC0whxyx?=
 =?us-ascii?Q?dcrWF+gcIINbyqwfDyYPe3JnHviNAA3AShk39Lr6DBUh7ujDDw7hqmBVk99W?=
 =?us-ascii?Q?fJ/KUNvai7T7TRR4T52Tfth9Le6ifj2FSmqvsweE0EQ109y0wRFaVyPSYdez?=
 =?us-ascii?Q?JERKUoHmiC5pEcV39HrZ1mVaum0OXM2Kt0PPu7e4WmDWyhr6c8XFlFZOc+Z8?=
 =?us-ascii?Q?JENIy3xrzvVdSHWMDXZuW08lcjfIt8RU0IxpHKOYQrH7jqWERUMyMxTjAukw?=
 =?us-ascii?Q?VaqlCqqnejRMjJ+Y7Rb8VyeoHoniyw/BpSYgjSUlF920e2bj49+9YxD1of0p?=
 =?us-ascii?Q?uQQT0BW/9fZhIjt8S2Fh9DLYPXXoaDtKI5iRVtB+WZIJAACH0DbXBTPspV2N?=
 =?us-ascii?Q?EXdUji8D8qOBDp5gi4uhlKvcBo2XYELLSF7MGN1NFViUUx+TWXqdK0Gb2mTx?=
 =?us-ascii?Q?LzaWoMtYyDN/xZLC4eqmiQQVhnLFTpRpi13fyf1TRLFRGfhLSmFO2bgojoTZ?=
 =?us-ascii?Q?BvOiie0hQsdCbCtbn1BbCs86yBZYnyrgoJVomg0a6szYdAX1PryvT2JKAK4I?=
 =?us-ascii?Q?PcoqvaFNWLHsvjEmuOczGddL8P7EMl2pv81PSSMfb+fyalB/gLtb2vLs8c8K?=
 =?us-ascii?Q?/7SCElM9eEmwEql/nD+as4VgxDmobd2dVpV50WFXvRbVUR5+QHrkoWflgQnk?=
 =?us-ascii?Q?pUYBXynOIlPTARzk9JKcll1RK65dwUg+2NCp0TM6aY9JLlzPgje/Lw+t/g/F?=
 =?us-ascii?Q?3FAdJV+EqZSJyhggGwjQVbh9doKHnROe17ZcB7qnLX266rtRyA3EcvXuU0xc?=
 =?us-ascii?Q?oM7V/4y/uwIOyZt8FT+JlY9oSd0HpCKyP9cARhfceM1ID2DFiiP11yX2Ymnz?=
 =?us-ascii?Q?B3FgRgX+RdcGJ+Kyn4YQ2cNzf7E0ffoxg7LNFM5MXp23O/zKSm8P6x/+JaK3?=
 =?us-ascii?Q?HIYX1rH+mWv60d13OgczX6DPR6ZpnJAJn9JTIISj+ClMhDoiD1Jzg2T3CH2C?=
 =?us-ascii?Q?FNTV8qAZ/diiIh2f5dV0/UzFPR/P5Jbk+jsO0qm3OE+929rUAoV6wzlfk7Rq?=
 =?us-ascii?Q?PyxbyTpLjm/s1FaDiCAEXqVAIknzfN5O1C0iXQkqCjm1x618ODSgXszZvlDa?=
 =?us-ascii?Q?B06pIcP7zEbXyB9oTqa5eID4athoH/Vh4thEvCrDhIvp1New0kkqDAKR43yV?=
 =?us-ascii?Q?cBeyq65eGYX0zjBmNMNOfkDIl4WthQ7/FEl5Vu1f9bSxogRe58BUT7Ar3TXL?=
 =?us-ascii?Q?1dtISIzcnvYOno0n0rMJK1xOpKUaq+PPSWdFqDX25Et7wY4hATi6?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7ccfecd-7888-4dce-9f5f-08df5544b291
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:02:45.4201
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 22LJpsQKNBM39ahHFse2a+8eTOo4DDNgd5iR9UTpLSUFhEwODapQnTm0pR+13TDrqJ9g+SdV9u9ctdA37kePQ3wNg30EI7KrRuEDlLhM/mebIWf/5tgPaoLilY/Z5CvL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB10008

On Tue, Dec 08, 2026 at 09:43:15AM +0900, Nas Chung wrote:
> Add the core driver for the Chips&Media Wave6 video codec IP.
>
> The hardware contains one control register region and four interface
> register regions for a shared video processing engine. The core driver
> handles the interface register regions, each with its own MMIO range
> and interrupt, while relying on the control driver for firmware loading
> and shared resource management.
>
> It configures the V4L2 mem2mem devices and communicates with the Wave6
> hardware to perform video processing tasks.
>
> Tested-by: Ming Qian <ming.qian@oss.nxp.com>
> Tested-by: Marek Vasut <marek.vasut@mailbox.org>
> Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
> ---
...
> +
> +static int wave6_vpu_core_probe(struct platform_device *pdev)
> +{
> +	const struct wave6_vpu_resource *res;
> +	struct vpu_core_device *core;
> +	int ret;
> +
> +	res = dev_get_platdata(&pdev->dev);
> +	if (!res)
> +		return -ENODEV;
> +
> +	dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
> +
> +	core = devm_kzalloc(&pdev->dev, sizeof(*core), GFP_KERNEL);
> +	if (!core)
> +		return -ENOMEM;
> +
> +	ret = devm_mutex_init(&pdev->dev, &core->dev_lock);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_mutex_init(&pdev->dev, &core->hw_lock);
> +	if (ret)
> +		return ret;
> +
> +	spin_lock_init(&core->inst_lock);
> +	INIT_LIST_HEAD(&core->instances);
> +	dev_set_drvdata(&pdev->dev, core);
> +	core->dev = &pdev->dev;
> +	core->res = res;
> +
> +	core->vpu = dev_get_drvdata(pdev->dev.parent);

It is not good to get direct get parent's drvdata. Can you put vpu info
into wave6_vpu_resource, so only one interface wave6_vpu_resource() between
parent and children devices.

> +
> +	core->reg_base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(core->reg_base))
> +		return PTR_ERR(core->reg_base);
> +
> +	ret = kfifo_init(&core->irq_fifo, core->irq_buffer,
> +			 sizeof(core->irq_buffer));
> +	if (ret)
> +		return ret;
> +
> +	core->irq = platform_get_irq(pdev, 0);
> +	if (core->irq < 0)
> +		return core->irq;
> +
> +	ret = devm_request_threaded_irq(&pdev->dev, core->irq,
> +					wave6_vpu_core_irq,
> +					wave6_vpu_core_irq_thread,
> +					0, "vpu_irq", core);
> +	if (ret)
> +		return ret;
> +
> +	ret = v4l2_device_register(&pdev->dev, &core->v4l2_dev);
> +	if (ret) {
> +		dev_err(&pdev->dev, "failed to register v4l2_dev: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret = devm_add_action_or_reset(&pdev->dev, wave6_vpu_core_unregister_v4l2_dev, core);
> +	if (ret)
> +		return ret;
> +
> +	ret = wave6_vpu_init_m2m_dev(core);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_add_action_or_reset(&pdev->dev, wave6_vpu_core_release_m2m_dev, core);
> +	if (ret)
> +		return ret;
> +
> +	core->temp_vbuf.size = ALIGN(W6_TEMPBUF_SIZE, 4096);
> +	ret = wave6_vdi_alloc_dma(core->dev, &core->temp_vbuf);
> +	if (ret) {
> +		dev_err(&pdev->dev, "failed to allocate temp_vbuf: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret = devm_add_action_or_reset(&pdev->dev, wave6_vpu_core_free_temp_vbuf, core);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_pm_runtime_enable(&pdev->dev);
> +	if (ret)
> +		return ret;
> +
> +	return 0;
> +}
> +
> +static int wave6_vpu_core_runtime_suspend(struct device *dev)
> +{
> +	struct vpu_core_device *core = dev_get_drvdata(dev);
> +
> +	if (WARN_ON(!core))
> +		return -ENODEV;
> +
> +	if (core->vpu_held) {

why not check active_count? so needn't vpu_held

> +		wave6_vpu_put(core->vpu, core->reg_base);
> +		core->vpu_held = false;
> +	}
> +
> +	return 0;
> +}
> +

...
> +	W_AVC_ENC	= 0x03,
> +	STD_UNKNOWN	= 0xFF
> +};
> +
> +#define FW_VERSION_MAJOR_MASK	0xFF000000
> +#define FW_VERSION_MINOR_MASK	0x00FF0000
> +#define FW_VERSION_REL_MASK	0x0000FFFF

use GEN_MASK

Frank

