Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744573;
	b=Uz37OU5/vOWbjn3xuB28OBm+FcG3I/JcELhv+mm25nyd2n6UXvoQm+LT7a6T0Y4iqZwr
	 66J7m58/DWvKWgyZGRspLk1clFdDLwZ3+iNO9cD4A31Op1vvaGAWhOoFdE5EQ3w1QxTFk
	 AbkXUoHeqe6HdugQVpnMVgsYcvYeLbm58pRfTAw7S0Ey+vRbYNfCvixsfJ6SLEmnOHdNu
	 YSBnG4Wl6llx8s0a7jO4u61M/BWoLw2fcXu0ieh5Gez8e8DuBMyvGVmEn72TCASAKIKj3
	 433JnxtISnt9KzWeZ6bkZV78G9IqW2oS9UTj2eukyR3EfsPe+aPKDGmIQanzt8w26KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744573;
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
	bh=drUL+TMhzN1V7dPfTVb3xXz69wHCbyCqbE/6tqNGi+Q=;
	b=jbEZKtXHTQ7hSBLcJLZKZDRGEuYC+bsVoO7dnMbfgyMFa6t4Tpm2ogIlsEpUaJEhQRZf
	 Gi9p9SguFFtMe2CGnic0qwd6Qvsqh5mOXC7N5DwvSyZN70sp0KjKnazegOmraAl/CnUGz
	 mRoivjB+YfB0MVqXMVxPDDbAyNxBXzQGe0Cn3z30c8Xso+8f+Ef7EyIIR7wq0/3s8UpSO
	 HV7mIqkd9nYFlenf/OFYWjebtJjXx//Rz0ILfN5TAdshz0w4Py2GfzxpswvtK3oNI4fgV
	 pPXdZxqrDw99RNDoSHnFvJ6H1/PtrUqqK3ZmUassKJzvmm3lVqr1mH7PqcCd1sBrktw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wELw00iY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.11
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010011.outbound.protection.outlook.com [52.101.69.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8DF606A32D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 15:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8DF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wELw00iY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LnhDIu91cdEWjpnRZ5/fZQOJLuHGYqw256kw0ZnASuWvJCooD0PIJb6kdKwEHrpE13RigDFus2CZTyAB8muQnpwHfax/ZQREWjlmB/p9qZAN9lFe5jGUu8JAcevB6nZqOU6hUgcb1NoCvTaqm9SIwRsPjTFRtC0DqgwCvO/bKdYZLDZxYxo/I0+xhZ1nsK2Fnn5N18/U68zT7z4bVc+Vq5BdNVvDzjra8GPheucDXXU8Qlv2qZ0NNB0tKhgG/Hmiv/4F+nC/UATEVGnOyGEJr+uzI6uPvbhQIY71Xr6CqPi/wnci1eZwo/bDUHvAtxNsuEj16iOFay7Hacx6o0Ww4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=drUL+TMhzN1V7dPfTVb3xXz69wHCbyCqbE/6tqNGi+Q=;
 b=wtOHhQ3uyph+8bCTiXE+9Rb/+1RQ6vl43Y+LUlS5K3EZd7/gcp0adlcXBhI+oE/yDoyDvxQC2REex4Kc5rHSAEUMeL4qi6iqM0ixIOxVLHNTEHIL7frqZZzB383vflRAH1j7N9PtLD1jgUWYYAdD8PNsHsT+8FsxIOyoFuTyKG1TPf7+sF9MkJYS2o2fpuBvJDzYW0hAlKbfk5eBGyQHDHFXCL4dKdnaKpFRvSx5h9tNO8T6X6AyTOn9K3MkGkxGTx39CIpVl/R1wanTaN2iwnp2CkWjXngdzhNthRDaa7qA06SmNZX93fJ/EjLeXpQGIbIPivBQz5edpfuuQGvv4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=drUL+TMhzN1V7dPfTVb3xXz69wHCbyCqbE/6tqNGi+Q=;
 b=wELw00iYWs4SNB1i1yHnL9c5Z6fX4gvAZkQXxeu+3MUIoU6jIVmBdXXWxiTugywW2fY9Q4SDzih7u+k+q7kKHB3+3gxk0ZxdXTLsdos3D+JMGL19G4DKeIeGVL2O62v1K5WZ4wtQ3H/TzsGL7n07AMdo3LF450vE6Yd6d319LB0US5AtoEHNTpIIyWtmftsNuPoj8+I/2uaAz5kzVjh36zsRw853WGbMnjwfpbYXolGMrIL8On5Ghz3+jKkfleI2HMir1JUkfU3ZdsMx6wjdyR0dMI7efgS5EGqM8K69Y9fJ68ilx3QabvrHcL9QFHSQj61DsKjqMtd2FF303W79rg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVSPR04MB157375.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 15:42:50 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:42:49 +0000
Date: Tue, 8 Dec 2026 09:42:39 -0600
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
Subject: Re: [PATCH v9 02/11] media: chips-media: wave6: Add Wave6 control
 driver
Message-ID: <axglb7rsk_dUmnvl@SMW015318>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <17d114b1eaaec96dd2fbd95941f9bce9ca4d9c06.1796632836.git.nas.chung@chipsnmedia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <17d114b1eaaec96dd2fbd95941f9bce9ca4d9c06.1796632836.git.nas.chung@chipsnmedia.com>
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVSPR04MB157375:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1312ea0f-e198-4b18-ba2e-e9a9aca43936
request-id: ac5dceec-f8a3-4d75-06ff-08df5541e9f8
X-MS-Office365-Filtering-Correlation-Id: ac5dceec-f8a3-4d75-06ff-08df5541e9f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|1800799024|366016|23010399003|4143699003|11063799006|18002099003|22082099003|261022105027099003|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	FUYrj6b2ovArA0IIN/MVdaytNFXbSYfB7QvZbqM8yoopzR0itj5m/l6d1E8IY/V2HIW7qkk5GxfbeYQF4ErggX3hXPcosyDudH0MgUlpEUAhTLsfV23CXuTWU794PspnNHLzpmKw9uf/WjI1eE2kd5k2CqSgA0Qfy/F3Gf7hnX/fLsZVCH1FDacEv3HTVpQeU0cNz6d4AvRU1qcxFrdJqudoIvIdB1O+VyUVNcG7IjEj4CDdDyOpWFvJJXnvQFIjRuALDEzvbPKJx0PFiHZUfbBhdZyttQm3Sr49MQSoQMaxDez609xhm19OnCH5FKenW0+Qbv7JL6Hy1UWS13EWi/ExcyWLlpLCVwC8nqmYElvpZHeabDoFowb2Vj97bStv9wuZ9cwWbxuPMcGaF9RSKr9gcfijFhX00gZDaQk2UNuO3EjL04ZKyfJSk3KYTKvrT4Mts7pXjI3ZnOWy7YBNUJnVF7MjFi9YgA3t8kFR8EBpePN8BlIffkHH8jdHbnJlipcx161AGiHXy2YNM+C2O5f1ZlmFb9mzTrSuPf02E4ltQrpnjWwMSiSdlKkVuuXMIY/1Y+EbkmggRnrY4ecJgkXQt1qFSEqLxC5CrzpKiXbGP/4z4oEcCY4lPKVBV/PDiTHY6tyF4xHqCFqfLM41WybqJc1W8krhQJkrCIXby38=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(261022105027099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ycGGCxtCbTf/xIyKt88Uau97pvwLRN6RDM3rcj0FsYwjbLS+sAYf/2gSNsoi?=
 =?us-ascii?Q?j+JZkYJYHdP+uyU66YZs48gxz38+2xW1gWV3TsS4tjbV7kp4uevb/Ol5l33/?=
 =?us-ascii?Q?xAgAO5z7zk8/3eEjkqr0ihf7FR1nU91rO/FprSL5NXixldRNX2fdYDIIfNmA?=
 =?us-ascii?Q?a8+3+CDHcu+ePKITT7CtAK09vdu5tN3O5l/sJHiwDpWo/CjAwZzKawbt2Na8?=
 =?us-ascii?Q?zS+2RFMUg+4a0hb9dzJrBANru1ruf6nV2zdOJT+H1Vydny4QS0kE+S9nN/1V?=
 =?us-ascii?Q?9gWutlhUMrNhg8ZyilItY3P3UoQ67nqIK9IhrQSHzKga00+cRf0T576hxLG5?=
 =?us-ascii?Q?Vl/tt5H3VjghdgVb6sgV+bLs4HusrytqV7x0mNrrAOmjT8RVBREk3DQBrgWy?=
 =?us-ascii?Q?u73lQt09iQH3vkjKkSBVM0/X/c9xqx0qtq+OIlLr4Uil4pAAd40q+fZhDbsu?=
 =?us-ascii?Q?2uNXz7q75B61FdT/PhFRpYSLDmMitvAAgtb894SXVvAW+8D3wXlcYu2wMSYm?=
 =?us-ascii?Q?n6ZiBqlnpkvQwbkes832p/OQuy3uz8+r6b2P03UdBlk6qsbk5xmrVk/tlpZO?=
 =?us-ascii?Q?s2I6K4faOjVoABBb482xlqw4mUgxQvzTh/Htp+skrczVvWc6XfrTevPwhZT8?=
 =?us-ascii?Q?VZGWusO9WHSMg6YRPoZYW6fS9Gxvx/n6qU5C2uwv2Be/Qp0InbjcAcWWqNMP?=
 =?us-ascii?Q?GxD/nf68DRpJ8v8N6ZUgKsM2zozo9YFp3yYG6a4DbbeSfB/8Jf7Zp0jXpDYg?=
 =?us-ascii?Q?GSlZ/mtDWARpCX20MwFzZUDvYf+QE378OmvVNXJ9Xo3uXm3cA+4zFG3zc6qr?=
 =?us-ascii?Q?iR7sLxGpvs6ynWONsWsY0+UvaxuC0Z2dpRlOS4GxI0Io9sI8PvY/4NpZeDS2?=
 =?us-ascii?Q?wo5A/VtrNDmZRJuxjoWQASguyYIinYOnFR2iduPUgsTb5ZPQSBptLnBFHzAF?=
 =?us-ascii?Q?5YB4BP0ZntckyaWy9TKglKKP/IP3Rh5avgeCDwwRb0gSMgvxehKQ2/tCdnLS?=
 =?us-ascii?Q?84Kbo0xiCwlZLBxXwKYUAgSsnrNU4M9UHA3KUT2cfrO0NLcxM3nTKwxZZVjl?=
 =?us-ascii?Q?jcq6hQE1U0fC4ILdapWoMf+J+rtDUCuhJYPXTUe85yTTPnGxvtte/svx3yIJ?=
 =?us-ascii?Q?BYxRRv/1hPxgbJJyhz8UwB+5UbPMd4pDYs2gB/8ni+oQpKuD5C97BPp/pIEN?=
 =?us-ascii?Q?C0OJDObesPmbD4DYqpMt7jlXzl+zks7+aNUGi1ClBzbepB6uoMwfkzt2VkGX?=
 =?us-ascii?Q?2ha0OVjA/wU8KS76gf0pmkWq5KHQmAuZiVuaIlMB621MDbVQdHJJ3//OBx+0?=
 =?us-ascii?Q?ajv+adsBVe+qwG60PcJJo7QspicEMDaK6LiktpF6C+zll9tj6Ypwo8QrNl+l?=
 =?us-ascii?Q?f7ML5LuQtJvPKqtgXL87utpreaODICCcus+qn7tD2hn7SC0jcz17mLKm+02N?=
 =?us-ascii?Q?aNAHjNVyY+DRjd5MpW58LmfqodoS77IfCnDpjm1wAWtGy70i4FvdwkaFG8dj?=
 =?us-ascii?Q?Sz+hiEQ39TCJQ2jNWH78qZznbuQSElUdF93SlV6joK8Hq6AqyxRDnKbvDDCT?=
 =?us-ascii?Q?w17lMMwrA+N/TGs82V5fFymU9nzzW9sQufF34rzh4j09SxG2/LBt8oGvxzIP?=
 =?us-ascii?Q?w+HhH5BqRx3yC+xRR3rhbrTkEqC5sWtMveTo4Lfsg/iX0aB8F9jv6wlyOkUo?=
 =?us-ascii?Q?ZVLqiDUml47t2oVLzhwtR7MIqYgeM3iobkS2+rq+HNBtYTmVFCvqrwzLYKsO?=
 =?us-ascii?Q?OYGrik/K65H6FrSyfVOPrMbFJEjoh+a1UpzpM3eMKA9HHenu1gqx?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac5dceec-f8a3-4d75-06ff-08df5541e9f8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:42:49.8602
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jSo5ziuqDjdD1X4QfasiEURgeXh7mPv1/lIFmbCH1wS3LjuDpwt1oPr6Ej8MAKCUyCkWrMNWyIqe9JL3q4zQ8vsYcufqHL/KU/xsPV96QRzIF5Q3s4oKol87+vcJch1k
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVSPR04MB157375

On Tue, Dec 08, 2026 at 09:43:14AM +0900, Nas Chung wrote:
> Add the control driver for the Chips&Media Wave6 video codec IP.
>
> The hardware contains one control register region and four interface
> register regions for a shared video processing engine.
>
> This driver handles the control region and manages shared resources such
> as firmware loading, firmware memory allocation, and coordination required
> by the interface register regions.
>
> It also instantiates and coordinates with the `wave6-core` child devices
> for firmware and power state management.
>
> Tested-by: Ming Qian <ming.qian@oss.nxp.com>
> Tested-by: Marek Vasut <marek.vasut@mailbox.org>
> Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
> ---
...
> +
> +static int wave6_vpu_probe(struct platform_device *pdev)
> +{
> +	const struct wave6_vpu_resource *res;
> +	struct wave6_vpu_device *vpu;
> +	struct resource mem;
> +	int ret;
> +
> +	dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
> +
> +	res = device_get_match_data(&pdev->dev);
> +	if (!res)
> +		return -ENODEV;
> +
> +	vpu = devm_kzalloc(&pdev->dev, sizeof(*vpu), GFP_KERNEL);

Nit: now have devm_kzalloc_obj()

> +	if (!vpu)
> +		return -ENOMEM;
> +
> +	ret = devm_mutex_init(&pdev->dev, &vpu->lock);
> +	if (ret)
> +		return ret;
> +
> +	atomic_set(&vpu->core_count, 0);
> +	dev_set_drvdata(&pdev->dev, vpu);
> +	vpu->dev = &pdev->dev;
> +	vpu->res = res;
> +	vpu->reg_base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(vpu->reg_base))
> +		return PTR_ERR(vpu->reg_base);
> +
...
> +
> +static int wave6_vpu_runtime_resume(struct device *dev)
> +{
> +	struct wave6_vpu_device *vpu = dev_get_drvdata(dev);
> +
> +	return clk_bulk_prepare_enable(vpu->num_clks, vpu->clks);
> +}
> +
> +static const struct dev_pm_ops wave6_vpu_pm_ops = {
> +	RUNTIME_PM_OPS(wave6_vpu_runtime_suspend,
> +		       wave6_vpu_runtime_resume, NULL)
> +	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
> +			    pm_runtime_force_resume)
> +};


Use DEFINE_RUNTIME_DEV_PM_OPS()

Frank
