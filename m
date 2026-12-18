Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600416;
	b=E6Pv3OZj/3m84P6+Vr6cUvVvyAp+mG8MgcQLc9j4Cmat/aVUHrNIngMlwluUpQ/kYQPq
	 AGky9NvUZhD0cC9O5V8MLaGNSdSwIM5oD0g310infacioN86i8xCqhvGADRCadBmcTQQE
	 WW/QnfLgWe0N6m2SEwlMcuO9S9MCv8pGGy7t12iXg5jNU3nmFxuOy/YB0VMsVTZwDnK+k
	 zhQ5grbcuCQSw8eK4ezTodqd+ZLTwgss9fyleNWmR2qzibhRU7IPhvMIxkizA9DhKfI8W
	 HblFcgQOr1ZEdZm73bXPJni/baalwOI0WeZappk1daYhpMVRjo7cdQj4Ux0WlYSwdxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600416;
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
	bh=o2BGFWwW1KmdTaoIrVPFYpWlIgIi55aSZ1KwyJGizGU=;
	b=Ro4KiLcZM7TtxLYBOzgwIfQ+Ioz5z3RZJlGgVsn9ZX/bWxg8zhVYThhaK4UUWpHBBxU0
	 zrH8IammhyB0U65VufaYJnyi7xS8ab8zD/6Cb67x71TTpcQH7Go9ywDO7wSxbrtzY7W43
	 smu+UUQ2gANk1OLljhVpL0evpc7HMCAV7QXzl/7lEmVE0RsmNv82X3TfVku4o4NIsd4/y
	 rJtYoiRZtCBufiOBClvJySYmoePtRpthBRpV+Cf9Gl5bxee/B8SkZYPru9gtmmeJNeHSF
	 IniXe/WLU4M37u4NcoUworedmVSo6xjyqQodULCUXedHdisj/zmOcnCJaqyZGTQ/y2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RgHxEt+V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.42
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013042.outbound.protection.outlook.com [52.101.72.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E622606A32D
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 13:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E622606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RgHxEt+V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kcLsnUl42Svxz7TwE4iU309w5kRoLlGSNBY2bouyD80Jxi5yD4y04SIJipaMPvPhL25DZy9mFzBUQsQREnl1dkCDIspqU4XAQskEk2xQGTxLnvi1gvlg8QDQYU5PEbz5yRb2Pp15gFzC5EXbgI0mMRSZUazhZwMeJ0QZZIVyIFMNjwBdjw+NqVjbRoC2SfzwzzSNgSYFhZ2qAQCztoBFlSCUTP9Lwjuke3lzUSbNwLDmytOC08WMPnv/zdvhEBypFel7K0tVP+TfiKleoSqimnegx+7Ysq1lZbxIJv6d4N6djG7jaJZWfmsxDBTI9iietLLlK8wUkBKf8Bg8tUsFgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o2BGFWwW1KmdTaoIrVPFYpWlIgIi55aSZ1KwyJGizGU=;
 b=OXx05uHvm5a73UEO2vZba7fj1sU4TQWLEiik3jEbxgeaO4lBVjXzKHwp+oOam/PaSIRB/OrJ7Pi3rEr4fsyLbA8vdqud3ns4pnMhU3+75YVuquwPNrwE/RuVRFgY3amSZtIq7yFPTyv5aBhQuUHurzBJm9jGlAjmV9uXL/hdICM5jNvxYAr1R1NIUBzgagrPm/KS/L2Q1Re/HkSgiZuyf4z5nHYsMrztEa3SJavk4F0sK89qvmnJgnzfvz4z+zBrm4RVp1YansSRtr47bKFK/ghZz5JKvb5nNQ/uMEgo4TQoyYM8KjVwYOjJUTdwmhfx7UOvTulvYRqX3RND1ogHzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o2BGFWwW1KmdTaoIrVPFYpWlIgIi55aSZ1KwyJGizGU=;
 b=RgHxEt+VfAAGcN4vw/jiMITeH44tf1IgRmr5DH8GVx3zVdh5vXB/yWyb2LpsMXUqsxey56gibfGEziU7gt22Bj756OQJxLo6c73wDUEQ/Ux2q1pDT0d366wZ8HD6gn+TScomYh4XDerLAbE50+Z3SwvLGA9dvbG1ABxOXUMe3zNDaF6V4/4maDnMZP8X8IxrNiXrApcZg3cD71eD5Uu4lIgEPFAibB4D3lvnKRSRoxwPcqeGZTRZgDm/qhdPzocoOU4+0FnfdO5l7eW/5sWkCf2MX9bp8tIVu/hESZlKMdMUH309501NcgrfnqCLLcu/+Q/sRmwelOagqmSgbV+XfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB11822.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 13:26:48 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 13:26:47 +0000
Date: Fri, 18 Dec 2026 07:26:38 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ming Qian <ming.qian@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>,
	linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/6] media: amphion: Restore VPU setup after power loss
Message-ID: <ayU0T5yy7gcjdIb9@SMW015318>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
X-ClientProxiedBy: PH0PR07CA0112.namprd07.prod.outlook.com
 (2603:10b6:510:4::27) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB11822:EE_
X-MS-PublicTrafficType: Email
client-request-id: 36486502-2572-49fc-9fa8-405ba50c2da5
request-id: 05d9a779-85c6-46a4-e7d4-08df5d0a9128
X-MS-Office365-Filtering-Correlation-Id: 05d9a779-85c6-46a4-e7d4-08df5d0a9128
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|19092799006|56012099006|11063799006|4143699003|261009223027099003|6133799003|22082099003|18002099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RpUSsbtEFGcdDrl4pm1AyeEkEpCH1SEuAN4bWA7/6E+Hf/geI0zWESfHFVaJc1pR9Rbo7M6T5sgs/rRUUObuLaE99LtvAlhyVxKUyKROhqAd47NJC1yuonVBa58oqWba2b5wjx8L+dZD6SuxstAeYFF8xGjPV7/cpS/j7e8IA3pOFEcoriO2RWSD0Wl1UcOfbDNSiYLw4Mofm1KzAh5mIFnLre8MjjUpY5Gst8rzPCtZv8HBPXOjpNPRGJbiQwoC8cU9pM42QXHeNRpCY8K6MkLdFiKzv5jVYt8y5ujApr6mTrTMK3pO+MXrII8hlYG5FSsQ1MbhqBwQt0V4L+XQgN9Ud8pwyWfOW+EwE5T5vIYdjtJ9rqRjvgbYFMFLhOdNrSUX85T5rbgdL6T0SlQFmbJh6asBaHTXbdUVAk68ctQevFlBhS1MLREKkUb2mwtObN6Mz64Jt+KGW1lwAsMzY9Swf25ZckKuvtL6FeveFTO0l0hNk2MRNaezXi46jhml5QVnQqAfbpyhvIMEElo/9XKyn0XlFyTHWtvYhNNDkNs/tlEmItKo4yRolyl2K9VdB/5w4tPxVKhvek2dMQz79F56F6rMhrkWxJUD4JTY3+qmb/E7pxQSPt3g/z+ReAGyHxl0QnWXHKed3VuHhrI3b4eZ7+YvVwR3w9blt+V9gqs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(19092799006)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yfMjNu9u6vq8b7yzf5dngaXDpDHB2HWWWwvREj2cbYIN3MlUFng2OaN41xFi?=
 =?us-ascii?Q?Svhd61BKfIQ+LCOnZRB4uaif8WTQmH7llNSyiFqPpUR/f3ubidlSLtp6qW0V?=
 =?us-ascii?Q?HfhDr0tJpVQHQWswyhXJLGzn3ROBGUFjFKPgGCReD35JcvZWFAdfeu0w9Yo2?=
 =?us-ascii?Q?znqEj9GCod1LMVmnHhRVkTVQvhluw76nsKaRQRlaTrifoCm6KzQPxyVvlFbV?=
 =?us-ascii?Q?PnPgQmt9U5jaqYJBrl+UtFAPNFTu5nHOpjuRM9Ybe/YkiAUTyzi2m96z32T1?=
 =?us-ascii?Q?0YGI7UtFQvJs+Efozd+Ig7g+38KfufceF7/oxlsYkivMzO7ad1oMmSvwTdyc?=
 =?us-ascii?Q?uu8W+0WrYB65bu8fQv4vgib0AjRdnLJc1VmLjuQAgLA3p/NofD+Vthm1zxBO?=
 =?us-ascii?Q?74XFkpofne8OzRicoXZ+v/rQvR783mnKRHZWaS7Pvl15XtJG4K7icr0l020e?=
 =?us-ascii?Q?BARPmarjbhxxbtkAsZR8gqMztMgslykkWTH0jqAsexy/1ymmIxgvAqN70epI?=
 =?us-ascii?Q?N8uKxLqSGzev0/0YmtHVCNqUK00fgxP9tcJeyJztMrp1AhXw69TIaZZ9Ppwn?=
 =?us-ascii?Q?qPob6rzR6EbeHNAy+g4OrcAbk71JbgrAnVH/9eY+E63Mu6VSNxpLefsq0T8a?=
 =?us-ascii?Q?igqTQcvyMDSQYyA6R4wiADQihZ1eyPL9C+UNSP/scxH+RR9O0+0XJmkjGj+1?=
 =?us-ascii?Q?pYDxAbNLEER+0gxK6975aA0zScW9H8VQtkV3odVco3dnoSMKkcUQHbALVoPM?=
 =?us-ascii?Q?IrXrmYqP2svpVj1RRbdvKVPT3GVV3bwvWpzLrZ4m+GYV7AwYB2ka1msCB3Ql?=
 =?us-ascii?Q?go6H1wo6HgMmY0qLPoqaJaLYzldT4CsZpGeK5FKiqlAI/CDnMAcfD4BeQ/yD?=
 =?us-ascii?Q?xT60a0lX3svjzGKQsCumYS1l5GiZFihTkjU6iM8yfgHBnsFG4GhSYePXJISR?=
 =?us-ascii?Q?fMOXYkhHsfJkM04+J3y3K6nwn3aVnO78U2KwDYw/PkPCImXtYKx0AmjQxzov?=
 =?us-ascii?Q?47SSkGPpUYwWBt2jZuGQY39kUQnjkB1xvk1yMoe1XBzOKyB3Bxs9XIRncevG?=
 =?us-ascii?Q?TrR5Od/1GYkW5r+zd/I8bPaBR9QL2HD1DJloyQ61CgFw/4yJzajxOh4YzX1l?=
 =?us-ascii?Q?TuByPHYPLdrF1/eFqNjPUlTUXPshkaqZLzuI1oD1aydK1f5sY3tVdEKemk3y?=
 =?us-ascii?Q?QNphxK4T6FxrESx7Lq7Va0OE6R8JDQJGT4IzoQ3uIDxuDAK4EiracVf7wH7+?=
 =?us-ascii?Q?cEJCDKBbKNkQ3abSzJ4O/pY49e+Rlc8YjB0TOPr1hkLQQ/FaedyDd/9S90H2?=
 =?us-ascii?Q?dFrvOOyz5kSYg7PptQCge8xLjzuSFNn6pDKi+BAdoEtdBCQCuurUS7g9957s?=
 =?us-ascii?Q?wD+yXdpaFoLcjuaxM1ktJvSGhEIzbjYETKznXu9cTU+9pbqSZLvjxRaMUeK3?=
 =?us-ascii?Q?EwLGw/cW47AoY5hLUYa2iDm+yXjeXOh5hvlbYMkCZTKY1PNWzaIubkCe+44o?=
 =?us-ascii?Q?dPn7SjF1EEightBA3BPTrNHHfTRXrW7SwY56xzPQF/c+N/YrIyVAiqCxcu03?=
 =?us-ascii?Q?XLm2GG+NJW76FT9e34RsWbNwRRX/KsK4W9PynmZh3Q4SF63pILg9NXCgoDgN?=
 =?us-ascii?Q?A6tPqwRkBivZc4Q/t4CRRynd5Wwf4OITfgyqGshyPZGrokWNEt1oukNzHPdB?=
 =?us-ascii?Q?F1o3yelxE0Q5fLSCgdKkYpTpDAcspkXKVkX2lrcYSr3hVqJG6GMg22hJbFa7?=
 =?us-ascii?Q?r7yXwBPhpe3xVX6Hb3VylUKQG18uaIq8Yc7oD1cwqhPOuBpwQCqF?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05d9a779-85c6-46a4-e7d4-08df5d0a9128
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:26:47.8623
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iUw41O6p76RONXR98wfzAiHPzhFWAOb+WINXzMdQjYOQYTMBmH61mNG/AJ4CXf2X1TAVb/2sfl4zUfrpr2cTcw/Ks3OPk+rgQLHh8Scv10f7bqbM6D4s9VrBoE+JPZRS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB11822

On Fri, Dec 18, 2026 at 04:27:11PM +0900, Ming Qian wrote:
> The driver keeps its hardware setup references across runtime suspend.
> If the VPU loses power, it loses its hardware configuration, but the
> driver still treats it as initialized. The firmware can restart, but
> the decoder produces no frames until the hardware is set up again.
>
> Release the setup references on runtime suspend and reacquire them
> on resume. Serialize hardware setup so no core starts its firmware
> before shared setup is complete. Keep mailbox channels allocated for
> runtime-active cores across system sleep and restore their hardware
> setup before re-enabling runtime PM.
>
> Fixes: 9f599f351e86 ("media: amphion: add vpu core driver")
> Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
> ---
>  drivers/media/platform/amphion/vpu.h      |  1 +
>  drivers/media/platform/amphion/vpu_core.c | 67 ++++++++++++++++++++++---------
>  drivers/media/platform/amphion/vpu_drv.c  |  3 ++
>  3 files changed, 53 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/media/platform/amphion/vpu.h b/drivers/media/platform/amphion/vpu.h
> index bfd171a3ded4..bf6415195609 100644
> --- a/drivers/media/platform/amphion/vpu.h
> +++ b/drivers/media/platform/amphion/vpu.h
> @@ -61,6 +61,7 @@ struct vpu_dev {
>  	struct platform_device *pdev;
>  	struct device *dev;
>  	struct mutex lock; /* protect vpu device */
> +	struct mutex setup_lock; /* Protect hardware setup and its references */
>  	const struct vpu_resources *res;
>  	struct list_head cores;
>
> diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
> index 0734d731480d..e0c3ae311694 100644
> --- a/drivers/media/platform/amphion/vpu_core.c
> +++ b/drivers/media/platform/amphion/vpu_core.c
> @@ -250,11 +250,15 @@ static bool vpu_core_is_exist(struct vpu_dev *vpu, struct vpu_core *core)
>
>  static void vpu_core_get_vpu(struct vpu_core *core)
>  {
> -	core->vpu->get_vpu(core->vpu);
> +	struct vpu_dev *vpu = core->vpu;

This type code cleanup use prepare patch or cleanup patch after add
setup_lock.

> +
> +	mutex_lock(&vpu->setup_lock);
> +	vpu->get_vpu(vpu);
>  	if (core->type == VPU_CORE_TYPE_ENC)
> -		core->vpu->get_enc(core->vpu);
> -	if (core->type == VPU_CORE_TYPE_DEC)
> -		core->vpu->get_dec(core->vpu);
> +		vpu->get_enc(vpu);
> +	else if (core->type == VPU_CORE_TYPE_DEC)
> +		vpu->get_dec(vpu);
> +	mutex_unlock(&vpu->setup_lock);
>  }
>
>  static int vpu_core_register(struct device *dev, struct vpu_core *core)
> @@ -288,7 +292,6 @@ static int vpu_core_register(struct device *dev, struct vpu_core *core)
>  	}
>
>  	list_add_tail(&core->list, &vpu->cores);
> -	vpu_core_get_vpu(core);
>
>  	return 0;
>  error:
> @@ -303,11 +306,27 @@ static int vpu_core_register(struct device *dev, struct vpu_core *core)
>
>  static void vpu_core_put_vpu(struct vpu_core *core)
>  {
> +	struct vpu_dev *vpu = core->vpu;

the same here.

> +
> +	mutex_lock(&vpu->setup_lock);
>  	if (core->type == VPU_CORE_TYPE_ENC)
> -		core->vpu->put_enc(core->vpu);
> -	if (core->type == VPU_CORE_TYPE_DEC)
> -		core->vpu->put_dec(core->vpu);
> -	core->vpu->put_vpu(core->vpu);
> +		vpu->put_enc(vpu);
> +	else if (core->type == VPU_CORE_TYPE_DEC)
> +		vpu->put_dec(vpu);
> +	vpu->put_vpu(vpu);
> +	mutex_unlock(&vpu->setup_lock);
> +}
> +
> +static void vpu_core_release_runtime_resources(struct vpu_core *core)
> +{
> +	vpu_mbox_free(core);
> +	vpu_core_put_vpu(core);
> +}
> +
> +static void vpu_core_release_active_resources(struct vpu_core *core)
> +{
> +	if (!pm_runtime_status_suspended(core->dev))
> +		vpu_core_release_runtime_resources(core);
>  }
>
>  static void vpu_core_cancel_work(struct vpu_core *core);
> @@ -322,7 +341,6 @@ static int vpu_core_unregister(struct device *dev, struct vpu_core *core)
>  		core->workqueue = NULL;
>  	}
>
> -	vpu_core_put_vpu(core);
>  	core->vpu = NULL;
>  	kfree(core->msg_buffer);
>  	core->msg_buffer = NULL;
> @@ -708,6 +726,7 @@ static int vpu_core_probe(struct platform_device *pdev)
>  	pm_runtime_put_sync(dev);
>  err_runtime_disable:
>  	pm_runtime_disable(dev);
> +	vpu_core_release_active_resources(core);
>
>  	return ret;
>  }
> @@ -721,6 +740,7 @@ static void vpu_core_remove(struct platform_device *pdev)
>
>  	vpu_core_remove_dbgfs_file(core);
>  	pm_runtime_disable(dev);
> +	vpu_core_release_active_resources(core);
>
>  	vpu_core_unregister(core->parent, core);
>  	memunmap(core->fw.virt);
> @@ -732,15 +752,21 @@ static void vpu_core_remove(struct platform_device *pdev)
>  static int __maybe_unused vpu_core_runtime_resume(struct device *dev)
>  {
>  	struct vpu_core *core = dev_get_drvdata(dev);
> +	int ret;
> +
> +	vpu_core_get_vpu(core);
> +	ret = vpu_mbox_request(core);
> +	if (ret)
> +		vpu_core_put_vpu(core);
>
> -	return vpu_mbox_request(core);
> +	return ret;
>  }
>
>  static int __maybe_unused vpu_core_runtime_suspend(struct device *dev)
>  {
>  	struct vpu_core *core = dev_get_drvdata(dev);
>
> -	vpu_mbox_free(core);
> +	vpu_core_release_runtime_resources(core);
>  	return 0;
>  }
>
> @@ -774,7 +800,11 @@ static void vpu_core_resume_work(struct vpu_core *core)
>  static int __maybe_unused vpu_core_resume(struct device *dev)
>  {
>  	struct vpu_core *core = dev_get_drvdata(dev);
> -	int ret = 0;
> +	int ret;
> +
> +	if (!pm_runtime_status_suspended(dev))
> +		vpu_core_get_vpu(core);
> +	pm_runtime_enable(dev);

why enable runtime pm at resume function?

Frank

>
>  	mutex_lock(&core->lock);
>  	ret = pm_runtime_resume_and_get(dev);
> @@ -782,7 +812,6 @@ static int __maybe_unused vpu_core_resume(struct device *dev)
>  		mutex_unlock(&core->lock);
>  		return ret;
>  	}
> -	vpu_core_get_vpu(core);
>
>  	if (core->request_count) {
>  		if (!vpu_iface_get_power_state(core))
> @@ -816,10 +845,12 @@ static int __maybe_unused vpu_core_suspend(struct device *dev)
>
>  	vpu_core_cancel_work(core);
>
> -	mutex_lock(&core->lock);
> -	vpu_core_put_vpu(core);
> -	mutex_unlock(&core->lock);
> -	return ret;
> +	/* Keep mailbox channels allocated for open sessions. */
> +	pm_runtime_disable(dev);
> +	if (!pm_runtime_status_suspended(dev))
> +		vpu_core_put_vpu(core);
> +
> +	return 0;
>  }
>
>  static const struct dev_pm_ops vpu_core_pm_ops = {
> diff --git a/drivers/media/platform/amphion/vpu_drv.c b/drivers/media/platform/amphion/vpu_drv.c
> index 9c6f32c5eae9..e63147da4876 100644
> --- a/drivers/media/platform/amphion/vpu_drv.c
> +++ b/drivers/media/platform/amphion/vpu_drv.c
> @@ -96,6 +96,9 @@ static int vpu_probe(struct platform_device *pdev)
>
>  	vpu->pdev = pdev;
>  	vpu->dev = dev;
> +	ret = devm_mutex_init(dev, &vpu->setup_lock);
> +	if (ret)
> +		return ret;
>  	mutex_init(&vpu->lock);
>  	INIT_LIST_HEAD(&vpu->cores);
>  	platform_set_drvdata(pdev, vpu);
>
> --
> 2.54.0
>
>
