Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797599672;
	b=NF6btS+f4eIFHjQ6U3j6DKU5S/p8pV3WiAB/iO/lJb0jF7jyXUjgFUHlhrpikAkUEwzN
	 PDHF4YDHffr8Kj0AyowN3mj/OXQeKXfX2+ZEtqSz4VjClfWG2z+eFQsv4T5s3dnMmNPbY
	 3BmVZkfjmrlBL88dH1VU4fyaBDqbhbqAf5eqE8FMeezuPK8f7+8IAle3dyPfHurYPtdP/
	 mO1ZY91B/SCNG+UF9033mxgDBRkReGaPwA5/gcNXgo5T3/flKjlkOGWEdpLSLDbR/caB8
	 mmx/rtQhYXWzu53S9qLeS3daFCGEge+LbmBgQzKJ88qnP+iNfVlKu3q/yjfsH4w2T/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599672;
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
	bh=pSbz5fWHr+HG0pWVXdhp+jFeN9VvlrQXO9y/fWBUq1Y=;
	b=E0kiJdWKuh1Qg1EVVVZT7CHXlVk1CXFSiCH2u5QWCQaliLpwuOoz4cV2iHIHR6cAkWcC
	 hyRkI+IXIEifMrgspyQrAUvro3XdqEOKvqDDRJXht5f3Ir0/EUcz+pOF8ji038NUGSjqK
	 UB3oN0Un6d59BCYpOJ3F7FtDg1CwjK//h+WGfwE8aRE/Gn/FB8gpVcoKHoKTonzkma26e
	 NUarLGbODX9+JWqjNHt9AS6qgqbpVTvamtAiJqt4FHPdAWRWwi4Cbg1gCW38Q73g2EMMU
	 M3UKBShj6ZWr4nZ5AScICvtiuP0IPQ7jdUyzWUhu5L73DCFnACvziMIgs7Q85wuVAJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=POYiZ2yk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.31
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011031.outbound.protection.outlook.com [52.101.65.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B124606A32D
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 13:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B124606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=POYiZ2yk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cdf0FNh+UkCqEbNpQDtE7ywvUjKJWFbSWMOjgVrOu/qc4oShQyDeatJAv34IOYEkYqYo63z60ZDF5LMM8nZVPF9clXYCw6yaBEEMke5WZIV8drLFk44paB/lqOZsMgqxbcteOAi64B36ZQSB3WuIPhi5cKWM4txIsfcAR96dpiJ7xKcW4snIG9VuYLB26R1Qv9ntX7Kt6aNchzBmoudv1Pl/ioyZxkTE4T/cvn33lgR9KgFY7nNhBosbH+l2cSLetc8FgRRcoDZXTdDtgzXz4nScrGvWasEyUmjnCELJe+IVSEqQAC+4DuA8LjVrOWMv8mPh61UrMponiHEYQaQAOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pSbz5fWHr+HG0pWVXdhp+jFeN9VvlrQXO9y/fWBUq1Y=;
 b=njNvXZpof6jd33yPwBsTil0CcU2V8yqu3RN8PYCJwc1BEhW5M4a9W55q7VDkha6LC0OZ117eMJDg+fHD1ULHuS+pkDcTdYL5BB1bZqC4Wj3qyYmEOdvTIKZddnpc6XWNvYgXarzmrGsyZKeGPGM8WPz4SSrcnaQwiJsLdEBHv/Ev+TAS4TnMfXEOsQkchnI6IYrDg4WTwiRWaLgh3gbMK7PZafvCORGYgQmwFFBlBizFxowVoe1pwtcWBbplWU/6Ckv/++NwzxOfT4llSHm5cSLza+rh6M39tY5vJMzg5/S80qWfkPKVSyA7dRPbOONS0lwUUdV7XF7Dfq9kZ3VbPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pSbz5fWHr+HG0pWVXdhp+jFeN9VvlrQXO9y/fWBUq1Y=;
 b=POYiZ2ykx8fwgWYvYb+8FR4b8/6Z8F48D2WfU3G75wMk/3HyEgtw/GW0+FVl6b7eplxEZ6Lokjvf+g1dd4L/4M9cJtvE/T4NlY/XHbV2Ev08jcuRlCb2tk6B9bgTlfKulH9JwUG3skcen8vX1YYfsfWOyJV8RBXF1IhN2MeEGFE4CuNkPe7WsPEGtUxYEXP3MGUY51mx6809CeS5RtWMMFklxePQTkdae6XPicRGRZR5tPTSH06A36ClfR8E/H0Nk+fqmnkgQK+HaO7kCME01679pOuDOeV5TjWmchK95k/WVg2ygoJctsE4LdQMVQn/5Fc7N13cbz5PuHhfFQ4JLw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB6991.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 13:14:28 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 13:14:28 +0000
Date: Fri, 18 Dec 2026 07:14:18 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ming Qian <ming.qian@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>,
	linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/6] media: amphion: Avoid waking cores for debugfs
Message-ID: <ayUxqsYjrgtPvHsE@SMW015318>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-4-280413ab07de@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-amphion-pm-v1-4-280413ab07de@oss.nxp.com>
X-ClientProxiedBy: PH8P221CA0030.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:2d8::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB6991:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6590cf39-5dbc-47a1-9672-6fa5d161e270
request-id: 8f736a04-1f9a-48c0-34ed-08df5d08d844
X-MS-Office365-Filtering-Correlation-Id: 8f736a04-1f9a-48c0-34ed-08df5d08d844
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|19092799006|22082099003|18002099003|261022105027099003|261102123227099003|10067099003|261009223027099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	ltJALdMGCq7DaiQ2VTQIz3yd2xN3ZYLGIMTIgRW+PEUNVWIfCU0CEJcIIQsCR/jWWWtvMOdjzPHmLUAKUV3B1sDwfrVBx/HEcI+49L7n7nLH1p1ajBJxW5dFfuWXvFazrM8/0uoHFyvU5+MJY7D3nYZqcBTCKc7JaU9n5PXKep112YokcIXWz/aEd0WYEtaUWrqEq+I6spnDPiv9rhVU/6C8W8S9w8/NLps4HjNLZkzrTeq39hWIhkF2Us3M/RojmwQ7xiIwYy9MtcWDlSOORnLjZsH6lVU/Yo4FFsrSh/gsMzZAnySNSfTiAujyT1+Vn7V7u9tr+dec4ThbhbfCUK7ZTs5/7+SlvzjnjN4c2PeR4xv/SjJviBXkLa4zOWsSeaF/lWa/ahgjEOWIYvqgxC5CV8wOlXT/zBWzhbByf7OfHh8feFITQP9+8Jzel62cMzPQgHu6QZqScZ+lDOihQzQvKKmlkI16DvhLSSKVrdHlO+j5VM3lwYvQWuWe0sDj9Q7Ois37FnnGIdltdfEyuAt3DrQYjznD0BZ5MTYhqwzxaVx12tamzrrTOyeYipZKMICSvMEJqSQFbbAWTLDcvADkobp8Heugj6ETqhz05W1OCQ2WtRqTG13iImmZzyXSZASuSr+c/8ZBlZ9CvlbuZhlLIt5wJvtj9LRLlWXICAs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(19092799006)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(10067099003)(261009223027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?36YbVO3CG8XLSFkSC4AEbZcp7V6sxpYyCYOG+Bzz9cPx2GY+xgIkbaygi80m?=
 =?us-ascii?Q?rSmsw0MbyRkKttlr4005pdBSxPQrq1CCPse34rc5XwHX7AMHUdHS1HDaIoaG?=
 =?us-ascii?Q?tcATdEJHiaick08myfvtEjgtZGuo1uMGMAmHIfLdTZzkSwTZpMMn8Jq97RTo?=
 =?us-ascii?Q?liN6G6TZkmBoZ+bCURWVUpJRB+uoUVVjBBP62bfJC9HQPU9zcSofY9Q+46U0?=
 =?us-ascii?Q?i/0VI0nJcq7PkIawhtdsjsy2z+6x2Rh6rEnu358+CR/Fg+8ddy2ZTywFELyK?=
 =?us-ascii?Q?0LWryxHMyjrKTmzwe3n3F1uVi3LRiVylZfgdv4QKLEFa/8b6O8LNXEWBo/0z?=
 =?us-ascii?Q?VcY/+wRZXZ+VWdpVrrcQeJDS5UdNO7UGlOK1wapg+8PetuDAOw3EltEJPHRx?=
 =?us-ascii?Q?lpLAlCZ+ou/xG8OCmJ3I8fPbAYUKFDbXKGJhJ3sbkjfcQSoKDZ4gOEyKlYfz?=
 =?us-ascii?Q?Zy2qhA4O3piUNjYcsQya8kgUYQA+2O5w8X6bPIa2dwmmkLhMw0vrOHCpLdnY?=
 =?us-ascii?Q?OZ2DYSPXbOiJ2KdvR8qMvxnc2JPG3PYJo3Nex4iCjWNlyXLqU3uw7IXHdarb?=
 =?us-ascii?Q?qYUh3zb8XS7IJQrDDa2Z/mOeGiKQo+3Ejj+iYiKW7Sb5QnvU3e4yGEotR4iv?=
 =?us-ascii?Q?g3Ld09q09fZPLRCM+UaH8IHfd8ORewPAx66N0QXZ4Bxo+1GrPkBo3k7gUKLj?=
 =?us-ascii?Q?RaoOWOrcPsu9dq76kBeHkTtFMrasIo3jwzdfGNb/ZZ24uW96+19MuRhbG8qc?=
 =?us-ascii?Q?qZ5iNqfAZ4Poq5AlsXX8VPLUd7dDK2h1WQXMvTlGNq/Ua3jKYpqzZoUo/1sW?=
 =?us-ascii?Q?lq7YFhILAZ6zL+nuMK/8i2M//fJGAufpU3gD3fiJaWqhMWGHD2Etyo/RrGqI?=
 =?us-ascii?Q?QDlGsREuwwgzmoD+8AZ92hpZQY46sdZJc46MAEF6MCWPU2ZhzTNeSxs9upUr?=
 =?us-ascii?Q?1rrZFTaPH3cjdUDNIKWyok4xv5X6v8VHKflV72CiW12JFERq2OjjqAHbldpb?=
 =?us-ascii?Q?9SJyplJgXAURWfGXIExlPfn8IJqExRtMapsNd9poBXx28IyjbRSBrF8c5FH4?=
 =?us-ascii?Q?JroV5JtV3uszgyj1H9Kvh0ecKPyqfTgX3BJ457himUyRCYPQFJGPnHYuGbOU?=
 =?us-ascii?Q?q0UroFV0WT/C1IRODgOBWkAbbGPqKdG3i1Kt6cU0KPK2vrJwo68ca6AuP0Cp?=
 =?us-ascii?Q?s8nYIHWg59n3uWXff1FNVpCjLEb731wFxii8orbS3xa/MJijrSyhjVEhyzSb?=
 =?us-ascii?Q?3mtXQ9uh+A4tGgkdIHOW3Wx93qyIZVfo3yIeuNduprR96M7J7L71LFpJ/AQ8?=
 =?us-ascii?Q?b2vwk2GfwXGBgntQhQXbNidBIfW/3yCbqSMYR8cFbmPh9ANQlacD0LdapMkc?=
 =?us-ascii?Q?1AQ0Iimmc3hgTIkkEugraGcFLheOLRMmo5F9taAouK9anYci8BaihxYdpiSX?=
 =?us-ascii?Q?N2QfrXbs569cj+lGGh0EgsQjUNJDR69o9z41YAuonhA1jEsT4GNq9aBqbW0J?=
 =?us-ascii?Q?PPYwVEirCZel2QpwdGCRSIVZvbIJQ57jxZDp/w8k8Pdh1biJC8DriabaIU4M?=
 =?us-ascii?Q?PvOr7Xv/PUmx7cD+dAfIHq23lHAsdfRrtt+q/YOXfAncPoPykjr7ZtrFHHQP?=
 =?us-ascii?Q?MXsiQV1Mkn4f90zuUfrqBYTE2lEg/Fk+b2znJV2X8BSw3wMjc0oxGvsI38oq?=
 =?us-ascii?Q?0dWXmyLhA8Be0Vyg+Vs5CJTt9+TXrJ+HbkCzBeeS4QrGf30fARTA9px42Lhp?=
 =?us-ascii?Q?pL63vIc7Dsf8n6UgYuxXtaqs3LWEHsnteqzqwbD0Ix2bJcNkd0Uy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f736a04-1f9a-48c0-34ed-08df5d08d844
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:14:28.1415
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tq/I94vwc0V/jcxTzb6/sqBcvQfYBoMlMRoq9gEqcZnzv2IZvd/0mW0szl+wqGSPQ3qdN50XUmwQGVNPR3XOdj203HdBWrP6Ua+0bhCqcuF3oNA5+G6akhba7ea5g3iI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6991

On Fri, Dec 18, 2026 at 04:27:09PM +0900, Ming Qian wrote:
> The debugfs status file reads CPUWAIT without a runtime PM reference.
> The read can fault if the core has lost power. Waking a suspended
> core just for this read would request and free its mailbox channels.
>
> Take a runtime PM reference only if the core is already active, then
> read CPUWAIT. If the reference cannot be acquired, report the power
> state as unknown.
>
> Fixes: 0202a665bf17 ("media: amphion: fix a bug that vpu core may not resume after suspend")
> Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/media/platform/amphion/vpu_dbg.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/amphion/vpu_dbg.c b/drivers/media/platform/amphion/vpu_dbg.c
> index fff4df4f450c..5e7a3c087e81 100644
> --- a/drivers/media/platform/amphion/vpu_dbg.c
> +++ b/drivers/media/platform/amphion/vpu_dbg.c
> @@ -248,8 +248,10 @@ static int vpu_dbg_core(struct seq_file *s, void *data)
>  {
>  	struct vpu_core *core = s->private;
>  	struct vpu_shared_addr *iface = core->iface;
> +	const char *power = "unknown";
>  	char str[128];
>  	int num;
> +	int ret;
>
>  	num = scnprintf(str, sizeof(str), "[%s]\n", vpu_core_type_desc(core->type));
>  	if (seq_write(s, str, num))
> @@ -268,8 +270,13 @@ static int vpu_dbg_core(struct seq_file *s, void *data)
>  	if (seq_write(s, str, num))
>  		return 0;
>
> -	num = scnprintf(str, sizeof(str), "power %s\n",
> -			vpu_iface_get_power_state(core) ? "on" : "off");
> +	ret = pm_runtime_get_if_active(core->dev);
> +	if (ret > 0) {
> +		power = vpu_iface_get_power_state(core) ? "on" : "off";
> +		pm_runtime_put(core->dev);
> +	}
> +
> +	num = scnprintf(str, sizeof(str), "power %s\n", power);
>  	if (seq_write(s, str, num))
>  		return 0;
>  	num = scnprintf(str, sizeof(str), "state = %d\n", core->state);
>
> --
> 2.54.0
>
>
