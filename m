Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797599749;
	b=mlEg4grfmdnWpjc7AZvMOOCScbTTcCbgtTORYejGx+/54UBKqA4qWlfD5/GoZlG3nLUv
	 26GxRVJMoEor8WyuDsH7eFbGENCK8gqvfxm6l7aUpPVv3g4Miym7iRBUIqT9Y/dCRzxsM
	 SzTEakoJ/opMkF744RTx3iixB2TPgvyfK8XqeQPEokYNMhxpRVFsCxDG9u4fvxaHUVI9L
	 ACGzHK6n3x7ZqF/hWySF59NZj6oTih4g63C2DkcqSlSzgshWnuoamZhABQ6s9GDRSZX9V
	 XwCuEYkuiNwKAGuIWTkPWrRqFSKw5zS4H6iUjIaq3JXeou5OMU2W3tDSIrmQ48X22MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599749;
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
	bh=gdyLbRQiFY14S2JYaMiVXik7NjTBaIE/IjhILajxadE=;
	b=f1UPmbrXn8sMqTjki0g7WzG+bg4XjfxEBytiQIA2bzI74PtApS206j9xmiTsNt2pE8gq
	 ljjMCika1tHZiLJ5OSsFnfkNdQ5Bu0YZDqrmgIC+zGvnBgzxiL7XcKokT47NaGTGrLiVZ
	 l8YmvyCkGs0Ekx4UXbP364REQ/dBYKMTS/Ved51RC0bZnXlrvNwuz3GxeSEa99lU7wLPL
	 7wZS76gGrnxTOrykAv/XXGIm6nhQjPoOf0Y9SDGF5rye5nujc9zxxtS1ELN2SUbRKka2O
	 9kalo7Ux4n6Z8x2hmVAWvRjXDmngxjTmZKvLwiF8WD5GQLSIlG6tjjq41FpAma95PKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=X7PKTpMe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.27
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013027.outbound.protection.outlook.com [40.107.162.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851E1606A32E
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 13:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 851E1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=X7PKTpMe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rRMfiSY6SYQ4ZAkn+ZTgcTnpcDcEvlw8/DJGEHVBrynfnwYpxd/dm/9Er1PNVVRGcGybWsuYuxE0G1jj/bZDNzvHmsayonHNXQqX+BYB63zrt2vR+aVkbj2V5B/nN38hnA14UvpD/OW9es5WAcS5T4l8+9v0QrTAj+HaviiXn3nFzfAdx6tsZOR27Zwzri4ApQotEMoul8sRUzQmdim4UHMQ6oxNxXFtovL7JvTkjJ5kuOgO/dO0FTdj6r8sKlAqkJXwuElG4hFATRF5slOVZeX4enjZuqN8MOLn1yz18x3vScVvd8sO15B3eSP0VbX1VQ7kOkma/lz368A7IT9ECA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gdyLbRQiFY14S2JYaMiVXik7NjTBaIE/IjhILajxadE=;
 b=e6NoF6C5CuFP/tqDMazRoRfvIbYm3JiNJH3eP+EyqsHKRXC1afnLRYqGP1LVxQKPATis1xh1e2uo2V3uQz+bfxiKFbMmOdZpLIiETcOW9GzAfrO2/1kHj9shXQWEh+VQvozPWczlh+xZltOj3j6cZusQLGoXkYbpi0V4qCOO5P77pdGcECJg+UMvJYh0WCmWrQPLOKpUPblUet2DXOuz4xpHaSe2YbyOvfKK8kFAbhvgZNdYaB1nO96TFk2jGkDmZTlAp+hXxqGVSGKMQSQ+ej52rXZybLrCuf20RdIA5U6Pf/wSVIQfr5B2jOBk6/4JUhpmstEekvIH/+yORaYbVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gdyLbRQiFY14S2JYaMiVXik7NjTBaIE/IjhILajxadE=;
 b=X7PKTpMesvRfjZnVMr+g8dUpWkCM191X1K4k7lxf3H9Vfvu7SG+pOLzW+fuyFVwTyoVOjFeNLzZRrfLYQoVUvfSCr0FaQ1nmrpmUMSC925dq33kLYPIGqiRO/8O01ry5B8AururXltumjeU7lv/eV9fgpfM5XC9H4BnDPhWZEoFZt16hiDfK+SdItqBjlV6xk4uhTIbxZ1LlcRZ7Vi2DiRf6Z+anurvcBHTUkBcfXOlz6WR+fMymEUak88Uf2r3TD8HCTCriwlxgHKBy1xEIpdheUO1toZswxDGRnOP+28Ym+KHZIOfVEwXBvAYNoe7JK8Sht/3WnTtDqt0Z2LOiPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB11758.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 13:15:43 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 13:15:43 +0000
Date: Fri, 18 Dec 2026 07:15:35 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ming Qian <ming.qian@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>,
	linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] media: amphion: Remove unused core shutdown hook
Message-ID: <ayUx97-9MsFx5yrk@SMW015318>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-5-280413ab07de@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-amphion-pm-v1-5-280413ab07de@oss.nxp.com>
X-ClientProxiedBy: CPH0EPF000005F3.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::62c) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB11758:EE_
X-MS-PublicTrafficType: Email
client-request-id: 43064f4b-8f8f-47dd-a1a5-5a70d2cf778e
request-id: 4b12f37e-a79e-4b33-005c-08df5d090550
X-MS-Office365-Filtering-Correlation-Id: 4b12f37e-a79e-4b33-005c-08df5d090550
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|1800799024|376014|366016|18002099003|22082099003|261102123227099003|261021121427099003|261021123027099003|260925021311599003|260925021911599003|260925022911599003|261022105027099003|261022075727099003|10067099003|261028144727099003|261026121527099003|261026140227099003|56012099006|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	G2DZ9HGzfBIncX4LC34Tc8SIIXJjn2ttR4mfbWZfwhLiL1gQ7PkaNvwkxy0qmeREXmzoTdQRWwEz0MrW1lAZf0b6rAZTeb7bVRUWQOA4vTJiUg+ZRBUfLW2P6SosSkM9av3Jcr3zG3akZKSoS8wG9GjHjN7EmAVK+2tR/eL4+ui89ohAuYCauTHykf9ic03VyEb/AFebtoNLLRKggv08Yuc4FH4U9j4RJL4yX3vS8dVxq9HaJa+SdlY9bJLvHE6T9U73+FERvCwbLObeIvdsO701p+q+VziUckm1KOUTANv+wdEpb8QWX1rZUITl4holM2TlrrmgDvXbzBcKdUCsNPV0P242DitAcmYPtovDOjKQMNHw9Co2sq2wGFDs1rlDRrIMWnS4PdOSmk9D+ESkCr8zWKJwDvBkVxIeEn8Df+mV+fASHRmeWRbVnOgpgIz5UQutzcYVHNZetXb2bo5sfi7Er0HRDYvupqrNc+EichPpn7vXEDlKmqOfhAuzcUhKPyPBVtVvbci12LDQiSHoNc6Wq9ADikfWsEHLACxnOZ/ZkRFPVLiPeqRawMHa6MjRgb8Ml/M4lCvibNG9nevHkiHZYRRtCpKitpEgdyQ+9da8Rwl2QoYp8OSR1OLwbvjJZ5/Va1YmGq2i3IeuDQvDkgEbFtozgNNtp/Y9YThFasQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(376014)(366016)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261021123027099003)(260925021311599003)(260925021911599003)(260925022911599003)(261022105027099003)(261022075727099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(4143699003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7FJ2InLE7TgcBS0mhIjv9xaiE4Mvgv9TqS1GJK6HXuc7J494n4RIfcp/RCma?=
 =?us-ascii?Q?BmsORC3kyqcpXvLJjEgfVpgD1DZC4zcHxfZ+foIBoOxEuaQcspp8EsmgO/0g?=
 =?us-ascii?Q?mcG7PVuw6bnsBwjU59Wu0u5MdpLWEKqHh+3T59mAzghnXWjxf3mHvAVnjDJR?=
 =?us-ascii?Q?ZkJ0ScRpM7/H9xBqCERkHe1m/NbvbvkKcNqqmN7kBynx6JC9Ac/pY6pcav5e?=
 =?us-ascii?Q?oI0wIIg336rQg0ZAgOaXTxluSF8X6qS1g1YW4oMABntVrqFBVm/ytVH1XP31?=
 =?us-ascii?Q?Ij1DfhbMg6peu6Ogu+psWUqEcdDHQ/s5Bocr4e4EnO6W+9hR3jJwkODrAkW/?=
 =?us-ascii?Q?6WoyVryc/c6iOvFngXR61yGP48n2WQtgvEfnLrRB+X4mY67PF/bRgSXhdgqR?=
 =?us-ascii?Q?GME7NkEhS2Vr4T+NM/d+V+SN4eWjnmlVUrPHWcYir+ve9rli0YBguXs5Uo4h?=
 =?us-ascii?Q?dRpnfIdmpaHELFpA2hEfZ83Q6ubIg7QcX0BkbAFfgjCvj7MzSKS2eRW6npnO?=
 =?us-ascii?Q?dShXC3WKAxaJ2xbkU/j1bJgcMEoNxI3jnl4NQDope9U6ZOpgfQEcXgQI7cdg?=
 =?us-ascii?Q?+DpP/XtG3DHt0Lgr8FFaqM/fAdDNtmecoRwwPhNSl9OxsT6ADDvuQLRBCavV?=
 =?us-ascii?Q?BV/XzIT8WxSFFSLqGF3adHy3GUrZozP3gveKiADRZ+D4GCVihpm3q9OZ9D5R?=
 =?us-ascii?Q?akSIFO4INPePxCCKADzBF36dtsC0f+Vi++aCe/0b9oMuqHay9OLDxhVBKNCp?=
 =?us-ascii?Q?KjYifRgPdfuPPFlwhDVM8/nkat/fxJ1LrIeNRG6Sm/Uk7OkJ7Dsg8tcIeNj6?=
 =?us-ascii?Q?42wlZuHYh9NFv4R7ksfGmIJGyt4t4UmP3RUN6EPRwgkOh++Y63RRmgo+KfaR?=
 =?us-ascii?Q?1P44p1mx1rSPkP1PzRIUuuShfmJwLJeDCSl389nnrlANev+lzQLdW4Qy5P77?=
 =?us-ascii?Q?cCnV6tOCDHciwAks6LrCHpABDTKUDbSggUpiTloAGqQC/Pc8vwzFsFDxeOyh?=
 =?us-ascii?Q?0aUgsbUvzvTQxsJUwgIUCntDn623vr+6kiQHrthpnLenHShMGDwFQy0JdkV8?=
 =?us-ascii?Q?DLf8POiPNmqHCzzV1EwOfWgrJXll/2uWQc/ZbwsYYxtQCV/KaESTsAUK6Ytv?=
 =?us-ascii?Q?HYPxLe7M1f9fcZH94PFYkoIuB4O2InlRxvRi5CtsLIWDmcebsXmUXgmD8dLU?=
 =?us-ascii?Q?zcHXRMAr2oQNFelX0knlI0nhSPj0Kk+IQ/pRViFMD4suD+DpO7ziJHAbGYHz?=
 =?us-ascii?Q?HjJ5vg8Nnr/fKihXeEkUbgMTrdGG7khjFZiIbnthfPhlaHrNfJMP8t0YqM3a?=
 =?us-ascii?Q?PLyMkKQnb5lfaniLCsbcEL7CwL2YF6J2tw5GSZ67ld46LNDVdpO3Ae0BG5BZ?=
 =?us-ascii?Q?uZFuJ5mKiMkniTC5dM5CgMc9ei2TwaypCYiFwHfjSgZV6lzkix/I6v2BTlAv?=
 =?us-ascii?Q?zXw4ornCMT7DQ/hOKElm3Nx/wrYOnG8QduyWLbDR+Be0NKK16FFj8HqlyFvR?=
 =?us-ascii?Q?kgHCTteQRnjQFq7FsIxba55TS08Kz7kC37k+6kLO7OWIXKx2gXieJNNPT+YD?=
 =?us-ascii?Q?vBGH2lumIKE4tknLKXKA7Mn8y96TQs0pnCKqtW+xYHrn9cKra6jezSSgmKtW?=
 =?us-ascii?Q?35MAiqojmULr7j4m8LYKHTh6po2sPdOva4v+1Emk97NI6VUPffoEVWqmeDL3?=
 =?us-ascii?Q?eTDRzeVeizICkkh3ov0O2YayRGz/g1blwiO38t2XW9i538d8Ceg6jqEGK3Aj?=
 =?us-ascii?Q?6cKdQ8T8PBAANXj62PUCRSOr1vQ391FMYDV+AjnEP5poVbbcaw3N?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b12f37e-a79e-4b33-005c-08df5d090550
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:15:43.7752
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5YSEGdZNOkMO33tFSmfKv7RRUpi4iJUrSKkojhI3rCMtxcBqo/gWlpsCUZdGgnvnN1hCEiC6xKJY+ysU7mrgfvYm/mJArwLr5fBbbAqcbRsNOR2YAZ3SG0seftnKTmGm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11758

On Fri, Dec 18, 2026 at 04:27:10PM +0900, Ming Qian wrote:
> Core removal can resume a suspended VPU just to call shutdown_core,
> which neither the i.MX8Q encoder nor the decoder implements.
>
> Remove the unused hook and the runtime PM calls made for it.
>
> Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/media/platform/amphion/vpu_core.c | 11 -----------
>  drivers/media/platform/amphion/vpu_rpc.h  | 10 ----------
>  2 files changed, 21 deletions(-)
>
> diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
> index bf090fdc753f..0734d731480d 100644
> --- a/drivers/media/platform/amphion/vpu_core.c
> +++ b/drivers/media/platform/amphion/vpu_core.c
> @@ -122,11 +122,6 @@ static int vpu_core_boot(struct vpu_core *core, bool load)
>  	return vpu_core_wait_boot_done(core);
>  }
>
> -static int vpu_core_shutdown(struct vpu_core *core)
> -{
> -	return vpu_iface_shutdown_core(core);
> -}
> -
>  static int vpu_core_restore(struct vpu_core *core)
>  {
>  	int ret;
> @@ -721,16 +716,10 @@ static void vpu_core_remove(struct platform_device *pdev)
>  {
>  	struct device *dev = &pdev->dev;
>  	struct vpu_core *core = platform_get_drvdata(pdev);
> -	int ret;
>
>  	WARN_ON(!list_empty(&core->instances));
>
>  	vpu_core_remove_dbgfs_file(core);
> -	ret = pm_runtime_resume_and_get(dev);
> -	WARN_ON(ret < 0);
> -
> -	vpu_core_shutdown(core);
> -	pm_runtime_put_sync(dev);
>  	pm_runtime_disable(dev);
>
>  	vpu_core_unregister(core->parent, core);
> diff --git a/drivers/media/platform/amphion/vpu_rpc.h b/drivers/media/platform/amphion/vpu_rpc.h
> index 7eb6f01e6ab5..1e1684086343 100644
> --- a/drivers/media/platform/amphion/vpu_rpc.h
> +++ b/drivers/media/platform/amphion/vpu_rpc.h
> @@ -45,7 +45,6 @@ struct vpu_iface_ops {
>  	u32 (*get_data_size)(void);
>  	int (*check_memory_region)(dma_addr_t base, dma_addr_t addr, u32 size);
>  	int (*boot_core)(struct vpu_core *core);
> -	int (*shutdown_core)(struct vpu_core *core);
>  	int (*restore_core)(struct vpu_core *core);
>  	int (*get_power_state)(struct vpu_core *core);
>  	int (*on_firmware_loaded)(struct vpu_core *core);
> @@ -153,15 +152,6 @@ static inline int vpu_iface_get_power_state(struct vpu_core *core)
>  	return 1;
>  }
>
> -static inline int vpu_iface_shutdown_core(struct vpu_core *core)
> -{
> -	struct vpu_iface_ops *ops = vpu_core_get_iface(core);
> -
> -	if (ops && ops->shutdown_core)
> -		return ops->shutdown_core(core);
> -	return 0;
> -}
> -
>  static inline int vpu_iface_restore_core(struct vpu_core *core)
>  {
>  	struct vpu_iface_ops *ops = vpu_core_get_iface(core);
>
> --
> 2.54.0
>
>
