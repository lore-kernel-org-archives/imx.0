Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598398;
	b=R36cmTwtD0R4mFdlwpww8sLlr3cf56HSxH+tpuklKO6zWpsIHqeayecs8yyZpvd2GJZT
	 zuBjTgdCxtyTYvyuRCbmcGHoqCKkLGmK5bG0E17TRgscAEdnh9GR2jRYIKfDbxNTyEDs4
	 B3dxK2pFzCcMpbPidjc/sckJZD378UMTvEh0T3alDoR9HitMr+Ds3l+PWfnn3N/f+PoSg
	 gf0XhlOUbn8aat1xsO6fZZeTkNQ5bif6dzm+8GBlLc2ZGvb8HBgmap0yNtCg07pZFGTbg
	 3+NLjMwCQ20FfBAAU0mz++VLcAYJj1GzrbJAK0J1g6oHAEN3SL46gqgCsu/hyKopUJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598398;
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
	bh=aTD6F1eP/2zWytZaEbJPqS0xMyrFCJ0qdMoF+0ASrIA=;
	b=gZEVP7xpgaO1W+hH/PTVWZlQTadJzV2QbeKOVxOOEo7I9WJpcC891zKx+BRZ1I+bXSfA
	 kxxfAfj9k6u5DMJ1c3D1uhc4o/zKyfMxsTnfPIYSqvIpwdodBowNUTzFRqsh2sQtJiTji
	 W+TNX1hEelkAgQlZUaqAk/PSHbvlifTwwJaSrFu4mxq/tSj/wnQS+NtjgzaMtPLbDo+dx
	 jbH97bXY7/R5SlwJDnG1kV7xZD+Bd9/0KmakpyBsgcrvzLblH82Tg2BffJX0ocOL3Dos/
	 GmyBIobDnPRxbFQzDjF24kdT8+tDQiI5isg1/yjzGMgRftFZcn0qdXmA/Q9Qn5MvfNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cv89IdxL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.59
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013059.outbound.protection.outlook.com [40.107.162.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F0F60A2615
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 12:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F0F60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cv89IdxL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZYpt8aIL9Z3Km96xaavdTRUfitUSBevhnyYsbI2vjnH6O+/mJOGfXFfZsK5J3jiTg3LlKiVI5mqYZJtI31WxftQElEIhKh/pxoj35sDj7Hxmd5nu8V8EPE6tkMNxf67KTDqD5Igx284quGyqiz5QGQpbgpyOuZAu+mWxrF0aaN3epsPbYZG9iESjf+KdBp72IL1heTrA8NaR69URkJk2Bf9ikbrUL7xspulu0I6g4DLUVPqZCTdLHgvvsuyH1wD6pMZ+wvEVTHMrtY+c3NcnHKIT6s7Bu1uW9ypolklkVYgrT9IlAVonaKwdD/i33vWRjxIxDh93WyjOV6L8ZoZg8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aTD6F1eP/2zWytZaEbJPqS0xMyrFCJ0qdMoF+0ASrIA=;
 b=r1rptCvXxm+S4RXtDL79bJBYb+xcdVFdWXSLq1/O9R/P2cRwkXeq0HAJVQaAbRGjXJMiEyWtphG7oXMPOPmlDRCPCT7+7ec8OgKsgYG83AOK3H0N59HgP1abpJjWfyKexZzjH3TTe0WMoZLUi4aIGJx2snMEzvUwJjcZ401t5BZX5ndhIztabHS0JfHb2CYwXUA2kqLJPWGbrGqy1VXUnsvDslximF/VokUNW7SeyNynxCzUp4Xz8Ni0kAjKD9Q1CJKcQzmL2HzVVer7uFDL2xL+fSFJFKsAIbS3mqil7XJaXckNjR2MEknxcTTn9SSQQui3B1S6EZSsg85lo1JoSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aTD6F1eP/2zWytZaEbJPqS0xMyrFCJ0qdMoF+0ASrIA=;
 b=cv89IdxLGLbX99ZXVWd93wWBEbvTUNO2IB7LYOqLMO4P8VQDbBzkfuBhRPcpv+U9GSdEVrNdJ3e01AsYSRdMMZPU1uueXUpGW2CXivrxCwRsBw5NqnupZA9aSjBgJUheIGltfig+Ms1zQ8ajsyblUJoQaFFp0odjBdcOJbz+Whb8lirWpE/9p2jpiOSdZhgkf00Ii7LPsBZz+cBG+vThgAfP+HfclcUBm8SBm5WuS/p89TT4s51Iib8OWnqEJ0C1pJFPTaazNV2W3EYaRpHl5PxEuB2xTvawrJjK4VDYarbdzAD/bWDCiK5fsGuhpNG74NBTfZLviH8/7vDiywbkeg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA6PR04MB11806.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 12:53:12 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 12:53:12 +0000
Date: Fri, 18 Dec 2026 06:53:02 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ming Qian <ming.qian@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>,
	linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] media: amphion: Require runtime PM
Message-ID: <ayUsrtAihd1cIvH9@SMW015318>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-1-280413ab07de@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-amphion-pm-v1-1-280413ab07de@oss.nxp.com>
X-ClientProxiedBy: PH8P221CA0024.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:2d8::30) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA6PR04MB11806:EE_
X-MS-PublicTrafficType: Email
client-request-id: 38d8a5fb-89b3-4e85-99f1-aaf6d270f146
request-id: 13637957-41e9-429c-d236-08df5d05dfc9
X-MS-Office365-Filtering-Correlation-Id: 13637957-41e9-429c-d236-08df5d05dfc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|1800799024|11063799006|4143699003|56012099006|18002099003|22082099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261021135927099003|261026140227099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	78QjcOvCV68a+weGSQrA45Pf2NjnstmbUTSehBROvdmeW1huEZ4dMYqd+lNyRMkKyLVY9DRSr4bCfkQCCxu9snpq5UFoFw50w9pGeoiFYB/DF4PDTORKYhLjV7gdDO+R3wpLE6J0CvibpLlb+5BpDoa6L9k0mnkCh1irVRovVO9zAuvVWgyHmpr0SqOp3ZK2EgdKzk2+JTltei/9TO+1Hxv2cWy3fW2WxIuShK+qFezNBVLj2B5z5gteDWykvMyCyMB+3DZktYxBjzU8ayaUvc6H7gu7aLpxaqU3PRjpHm/wkIHLsWuzaj0iqNFLawYJKJJ1VKgKuB9gjrMNz1IHZpX1fnVtrEx6ss589Yz/c8ZnPiefPEmi7Oe+sQQ9YtJnvXtao+gLdX67NZFASyKPk8wRkQRTPuMwYxEpoAJfMhXm6QrMV/2tcjfThqnx9AECox3dqpyOGJDgjmXTQexvPbg01snIrg7HIvYCPpHGVe1D/VeaTxQIZI/2A6I2wpNWp18ebPsiH0Niel3VrbwePmr8ZmUR9C3dzj/42me6q2njiWuhGBW+okxshoXi9DhtdOPBN2RT8wAeSQlnC4dtC6kP11VSHCokjGjgQgA9mExB6SF37MlgTBURMyAqNvQ2ACShEuAstkCh6wEEtsYDwqrumopblGR4FIRAwjirzA0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(1800799024)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261021135927099003)(261026140227099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FWFPJ+562hHUyfHicFGPQw1ZLSZTM60zkk0OW8x7TqVa0sExIGneff8MtuSH?=
 =?us-ascii?Q?D7ReFeRAISrpAdZTN4y7Y7iMsf6cdp2f1BpUU4XH/974AmR1/bgwtGxBVRk/?=
 =?us-ascii?Q?WptHyHk+jiuDctrlYoC6wmWUhN8shTm+I4KG+nMFa372/KQZxxr7ra6aWj3y?=
 =?us-ascii?Q?H4/b4JmHUIwO9Rp2KEU7qh9EsiLG7/UzyPRtmHB6nZIpELkqB46yJCRa7Qni?=
 =?us-ascii?Q?LdvjrdZyvYAiAdLzHphsXnVz7ZCenlA85WAkpP1GAB6sMUFXgxtoLdIWeeBW?=
 =?us-ascii?Q?YTAhYnarg7gUT72dwgHsT3u0A/fReVhhpRUvUm5UNZKCF+oKSfQzFFFpYK0Z?=
 =?us-ascii?Q?1SulT7gPQXLA1irTC6v7IZDEXgmU+Em3GPkpdBPIShANe5EuXaMKK1sQeHI7?=
 =?us-ascii?Q?bUI20LHabXp+kZov4o6uFZ7EpqMO0pvQJsrYT/RPNQlcleavnwEIqojlXCH2?=
 =?us-ascii?Q?8rDnz68Imc59X9Jn5SaYdz6CuhIJ1/AvUDIPXFlfjlTa+XzQ7xvzjN5XEHFq?=
 =?us-ascii?Q?XOHxfrzJ7woUkP4p6Ad+LzB9VmhQRwpQ8c21oUfjDAHIDNTjNwMUgr1I1fUK?=
 =?us-ascii?Q?JzvGdZgz+Bcdp4txzpTvHv9RCC5zGPmOMpGFSVkkgunrCNmgi1Bil6ZGoUwK?=
 =?us-ascii?Q?+RO6Iqf5XJlWVAK5egvLkld/SFSmr5Z5xdLjfe7LJyzPfbRXz/2/C8+Mf/AO?=
 =?us-ascii?Q?u79YFShFf/+8AR1t3wDpiUkU1Nd3fqvq3oNjwrXCfF5ybxcl+oEnzld42p4Z?=
 =?us-ascii?Q?4evYEOd2051/MhYc9JGqhHe3YpK/9soc1TC3gNCyrF3qNA7UQKkQduCcZQK1?=
 =?us-ascii?Q?UF171d6eYPDoiYZb96rYw1AGdAVTJ74VczFpPc1PPwNN+mZcBcRQhkG9tguo?=
 =?us-ascii?Q?FZiwZoizrtKFf5iqt5fj3t7QzG/VOiEEWKMXKWyr3EkanqR4zQyp4NtQXSBL?=
 =?us-ascii?Q?bzHcrouM+lZih5S6VFMFpKNQIIL5MznOWX4/lhY78Evt7fap5rNxy/XdFEst?=
 =?us-ascii?Q?5K5JejSn8qAHXMbPYl7TDMKyqz5/0udBjae31I+KLjo7GaxOe8B4ZzZJHly4?=
 =?us-ascii?Q?ar2vLyulGv5dFcmJmbeGZS6FjOPikEhS1rZRT8krxL2mUQRbKz/l3b77P3Bm?=
 =?us-ascii?Q?yWplLVWRfG8c3+XXW9QRnXDb9FQCyLnveosFnhj7fWaLJRuSXPPSorcc+nPu?=
 =?us-ascii?Q?s4XSXmwf3DlsCKI0ye/2Yc9pUyTYDn4hK+prGWdOU1nVC2id1NAyLygRyPKx?=
 =?us-ascii?Q?ipGEttLx5JB24GTL/09EYw5dX4Lw1I4V9zRHynAnXcXXb37UeBzEbKIZ2rRM?=
 =?us-ascii?Q?K23gy7TbaMkZJbEriK2WSum0Ps2AsifGMzc0yP+RcKJWxmfm2THM3XssMmFC?=
 =?us-ascii?Q?DkxHGF3+ef3MJIco4IcyFj+rs52k/xlRcabbc1gjtXV1vM9pC4WqBz/Gw87x?=
 =?us-ascii?Q?oYtAO2mN7tWWENqUq6taD5zk2+cLZ278ZvoxuZw92NYAXT2ZQStSBlsrjlHl?=
 =?us-ascii?Q?5mhLHu8RSQgNTQdc10LACwdJfM33okszm57semBpSup8s5dGGgoDFFCOabR9?=
 =?us-ascii?Q?VK9qXm2vVKa/DTEetLpCUZNG8aBTyVgQMOgG3bRiOlldNOIeAc4hmG/80/1k?=
 =?us-ascii?Q?JsYgeHo8eN6iVleDKZxpPs1oVVhjla2c7k3TzY4MvpuagRs0QQ6ME9esbydX?=
 =?us-ascii?Q?ZHTbRoXZTaqtxE0sqI0GMHNyPTk7Zr26adQvk9gB+Jz9PbkwaNpBvZoy0nJX?=
 =?us-ascii?Q?0Ci15WugnOB9OKxqRQuqswQ2V8h4RMoFrUkz4rIf7uRSw2kZcS6P?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13637957-41e9-429c-d236-08df5d05dfc9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:53:12.3350
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oqeoo/wat1xX8k6pqBh8LAls/XGdD4FoX++AIU9yd3y+6XbaG7IZYkBAPqunIzBAror5SqyrU4+JHOStT6Qnw0uDFa1ZnS8emuP9TP4vXjvPQI3qHt4KJq2SKI/fCz3J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR04MB11806

On Fri, Dec 18, 2026 at 04:27:06PM +0900, Ming Qian wrote:
> With CONFIG_PM=n, an Amphion core can probe successfully even though
> its runtime resume callback never runs. Without that callback, the
> driver does not request the mailbox channels needed to communicate
> with the firmware.
>
> Require CONFIG_PM for Amphion. The supported i.MX8Q platforms
> already select it.
>
> Fixes: 42356ecbdb69 ("media: amphion: add amphion vpu entry in Kconfig and Makefile")
> Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/media/platform/amphion/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/media/platform/amphion/Kconfig b/drivers/media/platform/amphion/Kconfig
> index 4a363e07ccc9..875dc480d032 100644
> --- a/drivers/media/platform/amphion/Kconfig
> +++ b/drivers/media/platform/amphion/Kconfig
> @@ -6,6 +6,7 @@ config VIDEO_AMPHION_VPU
>  	tristate "Amphion VPU (Video Processing Unit) Codec IP"
>  	depends on V4L_MEM2MEM_DRIVERS
>  	depends on ARCH_MXC || COMPILE_TEST
> +	depends on PM
>  	depends on MEDIA_SUPPORT
>  	depends on VIDEO_DEV && MAILBOX
>  	select MEDIA_CONTROLLER
>
> --
> 2.54.0
>
>
