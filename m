Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797599101;
	b=l3sfzcVEXTE4dE3rzUVXC/CjJfk1GbmC5Y+eqX0+iicAAfeIUjyy1ISgUZ7oA38QRL2D
	 FMgzEIseRpHytbse+/69QKAKDYGLDA2cTTevvhE0vKgwtcGaTAlWfWpMSW7T1dwarMReP
	 eGIH2BSc5r5EBFGjK77KUVw+qOsHEQn2xlBf9iGNdINQ4GrzCjNE0U2Iyeq0JRVbNgsBQ
	 xqHbN0opPiwY4FTQKJsN1s8tKC9vdu3SVIZfHShB06FXpKpERAg7iWJOhThcOulUhTX9H
	 8W4n4dQgnNeizOjszqDQQysyCoJPqtYlGwhT9K5/HZGAuGCqp9cLPgm8RzmYYaNk7lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599101;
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
	bh=8bLrr6IrEXTcuUtTa65BU1xHmpyrmcWRITJDtfkdKRk=;
	b=MY3DOa35pq3F4FQq5M+ClG1xSPuvWxWhd/tEJ0SVWn0qQgRxdm2+8rB2rlO4dWkJbIBc
	 5r2qVd9HYpe8f4TWnbRqbA/EY0iL3x34gpTm7tohD3l1gdWl9jyupX3r9Aqo3qD99eCfj
	 yuo2rQXu/INIuSEVvaeQMgLN3lgQ/xlAHtgq8EEEleEy8aW9WNDELoIRQn3cRX+Xn5VGH
	 yDGetsaajDmS8Qr095SMkSiPPWglFa+Hp1qgKjeVkb4gYsUbT/UjaCJZ5mvnXOgRtvl9z
	 bghfTPO6fH30xlDekQcOrQjsdDXoRtGmJmnPEW/Gh6BcQ54rE450SwcMb+xKZWOTJbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aJZIe2zN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.11
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010011.outbound.protection.outlook.com [52.101.84.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C8B606A6BA
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 13:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C8B606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aJZIe2zN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BetdwtFqvlHZvaAyb154o9SEpiHDzGP0Vqm8NtBfGsHfybLy8xpkUqq1x1ke5E45cV/qnwdXIfjTFbMC6bBAIxR0NRIeHtIgvmbHWGJLMLuBm1pbA+hRIhkCoxZlk+XRZuVhu1ZAiKdeB6DLPWIjtQ7R+UNDjpjDJsVPD14OR2DhAbeUbalWR6C+IkAKubCMLJlOnqFbzoK9sbUn9AtgwK5+mZLU/rwLybio1ETVRLsz+OdbsXODmAv3HLrKG3oWCUPO5maYCl48svILznAoi3yEdNFxajSMWygr8G0uD6r/ufyYWNL8oV8XQWaGphoIWRy9O790jO+MJDxOubPgMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8bLrr6IrEXTcuUtTa65BU1xHmpyrmcWRITJDtfkdKRk=;
 b=hFI11IWfb1kjZAyvD7/NH2iWQrZRWgOj5MOqpqXh+dGOSZ21TMD8ia+y92GtRO5K84oO3beTa7DuvNDGddxNMEDy3IB3YEw7Z/V+PLXa3TeJtg+5iaK5EgFHA/3tHm7UOKCI9Fp/g3NWlEwZNsjhrFBMIoofUxs2t3kUJtlI/Bl383VgiEWFVtD/tPu9+3TahBW37cfdyIMrzA775KC8VLUdnSjXe1D2GusIStOQ++CVUejT+03Ks9XWdxuVpNDEJimhwztpYh3lkw+IdALENc7qy/SadLjUSvK3l8l+4s5CvxT8D/KzMXDTBLyejZxyQIV6tUfqcxjAF39sDjJUfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8bLrr6IrEXTcuUtTa65BU1xHmpyrmcWRITJDtfkdKRk=;
 b=aJZIe2zNCmUX4d31++CFzBJPE7ogdI725jurxdXd9DmRvB5F6icudPXaqdH/Q4Bc0e/g54DY/lxBG1sQebWjWbWSPUhwvO3UhkYW4ptwmAmKcCNWS4jmr0etW6JrAttMzyvwGSlwq8hWnT/XwJwShKZ8CFU6qb5/ila3FQ7I2MgfVzpZWbG/7Pr1crIOGLzosuK+i81N8mOa35SdzFNd0lUaSBNzB8kF4/xblS+DxH/6KCM79wY99f+4GP7MYF9yWL+WhOoQmygtWSyHPo5eIi9NKIHCaJYR/ciWFxW77PLARJCXYzgkXU94XPiPKpj/sDGOF8yDPHA4M9SXmw520w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB912432.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 13:04:51 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 13:04:51 +0000
Date: Fri, 18 Dec 2026 07:04:43 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ming Qian <ming.qian@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>,
	linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] media: amphion: Power cores before checking state
Message-ID: <ayUva2pDgYPeCrRN@SMW015318>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-2-280413ab07de@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-amphion-pm-v1-2-280413ab07de@oss.nxp.com>
X-ClientProxiedBy: CPH2EPF0000012F.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::609) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB912432:EE_
X-MS-PublicTrafficType: Email
client-request-id: c1968a3d-19c5-4f0a-886d-1d0bf590a87b
request-id: 49940beb-4d96-42ee-db2b-08df5d078094
X-MS-Office365-Filtering-Correlation-Id: 49940beb-4d96-42ee-db2b-08df5d078094
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|1800799024|376014|23010399003|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261021135927099003|261021123027099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	sthgw/g0pzvAv7QaHfj/ZZTM6A2Z4W02NTtijMqa/vFup1tHSR1hQpDjQa5gAjBy23xqVLuQzlUSrNSTFE1BFqQ9KEqda7oWfjnJAIW5lLmKIbEmSmvq1DcQFm9/MJioe+tE+qZGdyluOuYnV6H6FGa/njhaJTJohilD4YbrUI5YNMlMn+ApPDa6NBAt168nocglQT+tCXhrJ4sj3GtbsBIg6GZK7eD7Vnf0XQoidTshdjRp2oqMuG+XtX/f2TN411uR4k7dG8URte0fcQYJrKqNO2KZoTYtjFWmmLcEPvp9SmaABhoq4/IuTSEwO7uj7SbxjQ0Ny6i2a4Lp1276UXY08ybb4KYypalCGNu17VGHW3Te3kq0qWipQhgAPTID9bfGycQixY1Jf2nbH6mofih+B/eTi351ZLcDVEedA5xGPOvHG8eSVZF+jvaJmeElqh1+xVS2wH4VUSafVx5zOOSGQteDAxs4GLhI2xtkr6lq11sr3LdyVMGGhYuSfzALN+zTRK2ZKzkqod/TI2wRI0z8Q11A55XyupyUvyLUaPVfo2pvzLJ/xx+ldMRAXNYrTd3QmalqVQ4mRg4+wQL843WksFcopRztKgvf5Gw3e77YcnQtpUc/q5WCcX9Hht+4keoHD1XjlaP4iGVsjfWULGA0jBj7INT0caOK3wzJn10=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(1800799024)(376014)(23010399003)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021135927099003)(261021123027099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/Wih2GYy/3igNVEWitxXhwad82LyrHBbRd80sVvRIAz/u9RFNq+D7p9lhSpk?=
 =?us-ascii?Q?JHjjSihElW9HTK7EprHF6dyGIq8nyG6oz2WW5k16mZoy8OG7fkwHQTdODD5W?=
 =?us-ascii?Q?9Wdo7BHeKnyyg/ISHh4yofLJMS7cyhex9LOOz7GmX4XgF6hjIa31dubbIoxa?=
 =?us-ascii?Q?0tFTu1QLPaB0sKekGllP5L0OZ2yCcgpq2cxXDpA90urMer+p9AL/LS5XIf+O?=
 =?us-ascii?Q?OhajlnYcfVu5M5Fxeqdrzp8jk4gBEjkn+Xi//osh/4YEn4Evecim4UirFCsl?=
 =?us-ascii?Q?xiFSGr3fI9UqAaZ0Q5lZljem0wIkHKGGI9JP5zYNsGJbBWp2t2oMSz7EATYg?=
 =?us-ascii?Q?aYQ5PY8e5FQsDb9CFYX8caYyy45+p4hLsQFx9L8x/q03UlURbRZ6UpM960Tn?=
 =?us-ascii?Q?btrfMTXtSvjC0w9KUC8bw+MTxhG2x15NTt/GtF4duj5SfvpYQKWXw6Tuw1mr?=
 =?us-ascii?Q?RK4SlluRmrsoo+SX62/XSojz3WDuUw7rHph5TljM+0cXL6pIK9jgxTjlInTf?=
 =?us-ascii?Q?AHR28v082HrbQiIrmWYqhgzW8FFn0xXEkrp1BewUg025KIvnnNTGxCmKChGc?=
 =?us-ascii?Q?vOi4gUQ3inVqGUuZoF5+p7LKMQFrFosMH0x3zSJDVv9jlGu6xnBDc4xoQ9mu?=
 =?us-ascii?Q?C8aNG5kYF8+Lq+7/AxdmPLj7/8mc8qsdM0TqKtIE0HRJvpGoStyle0jQRXQy?=
 =?us-ascii?Q?qN3EZPfeYIKioStK3Ly4SlqavmB3WWQY2TpmiXgS6JARBI8w0QZcT8VL6oij?=
 =?us-ascii?Q?Xfh+5WjGdEhqmTWxTmbSgbJTPJDDpczCb2WGJ8mNAn2+tYmSaoEbfHGvzWFF?=
 =?us-ascii?Q?LLTIt5L+gSN6ph4lV5VCAWiDmpd2D/WlXE39ohrN6sC7cEmT+VeApsEC5OKU?=
 =?us-ascii?Q?HVZ+v/dnmcTgBvaIwp8nUTmdXC7ho5SX+JtyHh+pOIHl9INmEsNTuMQbuGnC?=
 =?us-ascii?Q?9HLQSDquk3zwz5PL190tTo3xEXd3K3PkHq5RBQLEyYlGVD/AUpgynZOJpWoV?=
 =?us-ascii?Q?1nJf68VXJI0AVVsYNAjtausdvOq9hOGS0hlPctTWgj8PlyH0/qtnGs+7PR1A?=
 =?us-ascii?Q?/na+nkUiW/a5Q5mqQsDfwgJpZ0UMdnEf94hcM7uN2C8TL/F5IGrLCbW2WmTD?=
 =?us-ascii?Q?zRXcRke7/lMdgEGv24E7I+vz4Esja8UGCfz/G574Rd6XA2RgqY67f6hvlQLL?=
 =?us-ascii?Q?59TOHTBzyCbE+ZfeKNi6btRL+2AsiEkmrJrr3Z2oPQaSGKdCd3Q/v2RaJma6?=
 =?us-ascii?Q?0LAgmp/fVm8fZ6ghD4ek07HyCBA9As/Uvb24kEqIhWshyBp69fxWZX+tJL6Z?=
 =?us-ascii?Q?HJ3/pQ+Jq15S4jTe2Dapfm1MsIlfrlfDuvRyJBRVCODpWMXFqALOnl+w5OL8?=
 =?us-ascii?Q?wUqDMmq4cz1Bj4u3tOoF+vXPZuGYZGbUvn2T3HyMXdLLUa6slCdhjBPV9dgL?=
 =?us-ascii?Q?69mdUWEeMa2Vn0t/Ds8Kc8vYYLswDLHEYF2JUav4yZc2Jr6D/+ZXBtjIRdZu?=
 =?us-ascii?Q?fCx4i9irQ2pZA7/99NT8Sosj2KSHXJ3HagfZw1VK2FNO172zZzKPjk3ho+oV?=
 =?us-ascii?Q?q6mQgZ3Kdb+g3Q0KwNl3iCe10kCHptIs55V9elwZOB1Iq3BQNUGB8c0xYq86?=
 =?us-ascii?Q?QfyOprtuI5RcIX6Jr2Ly/Lr9VhYFjp4dGU3viV/H4BXfCaXRE4Y26YllpMEH?=
 =?us-ascii?Q?+bCMyVB7iWiCwaaO6niqTSU0FuLFIChWUFPTQkeRUdDmSjhlVPmbkOKCW+TP?=
 =?us-ascii?Q?Z8laO4+uZS3n7kYNvEApaT5YqHyKce3DYDznZeGcdpXvUyoP8KCe?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49940beb-4d96-42ee-db2b-08df5d078094
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:04:51.5881
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jKyntSBXcs9puHDWkxNl1etF1IPMwtGNbKpJUXFZMcS3z4cEp/pjIvdHh4iCvxk661qgsXr7Wtfd1nA9tc6GvOnY5b0TdSbwr8DjCKa4LdidbjLP5vP4PrPCRrDYuRPv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB912432

On Fri, Dec 18, 2026 at 04:27:07PM +0900, Ming Qian wrote:
> Core selection reads CPUWAIT before taking a runtime PM reference.
> The register remains accessible in the default low-power mode on
> i.MX8Q. With full runtime power-off enabled for testing on an
> i.MX8QM MEK, this read caused a kernel panic.
>
> Resume each candidate before reading CPUWAIT and skip cores that
> fail to resume. Keep the selected core powered through firmware
> boot or restore.
>
> Fixes: 0202a665bf17 ("media: amphion: fix a bug that vpu core may not resume after suspend")
> Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
> ---
>  drivers/media/platform/amphion/vpu_core.c | 34 +++++++++++++++++--------------
>  1 file changed, 19 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
> index 3d71442807f9..8bd546174705 100644
> --- a/drivers/media/platform/amphion/vpu_core.c
> +++ b/drivers/media/platform/amphion/vpu_core.c
> @@ -202,23 +202,33 @@ static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 ty
>  	struct vpu_core *c;
>
>  	list_for_each_entry(c, &vpu->cores, list) {
> +		enum vpu_core_state state;
> +		int count;
> +
>  		dev_dbg(c->dev, "instance_mask = 0x%lx, state = %d\n", c->instance_mask, c->state);
>  		if (c->type != type)
>  			continue;
>  		mutex_lock(&c->lock);
> +		if (pm_runtime_resume_and_get(c->dev)) {
> +			mutex_unlock(&c->lock);
> +			continue;
> +		}
>  		vpu_core_update_state(c);
> +		state = c->state;
> +		count = c->request_count;
>  		mutex_unlock(&c->lock);
> -		if (c->state == VPU_CORE_DEINIT) {
> -			core = c;
> -			break;
> -		}
> -		if (c->state != VPU_CORE_ACTIVE)
> +
> +		if (state != VPU_CORE_DEINIT &&
> +		    (state != VPU_CORE_ACTIVE || count >= request_count)) {
> +			pm_runtime_put_sync(c->dev);
>  			continue;
> -		if (c->request_count < request_count) {
> -			request_count = c->request_count;
> -			core = c;
>  		}
> -		if (!request_count)
> +
> +		if (core)
> +			pm_runtime_put_sync(core->dev);
> +		core = c;
> +		request_count = count;
> +		if (state == VPU_CORE_DEINIT || !request_count)
>  			break;

It is not easy to understand the logic is the same as old one.

Frank

>  	}
>
> @@ -372,12 +382,6 @@ struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
>  		goto exit;
>
>  	mutex_lock(&core->lock);
> -	ret = pm_runtime_resume_and_get(core->dev);
> -	if (ret < 0) {
> -		mutex_unlock(&core->lock);
> -		core = NULL;
> -		goto exit;
> -	}
>
>  	if (core->state == VPU_CORE_DEINIT) {
>  		if (vpu_iface_get_power_state(core))
>
> --
> 2.54.0
>
>
