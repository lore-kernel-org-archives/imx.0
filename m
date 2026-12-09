Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796837099;
	b=xvQXUH8Q3W1AshdSRghZ49GVkddU7D3uYDdwmWESrymM6U2zp3DbJ3t9JR0hKmh0bixf
	 Uk/aTzdJpY6WIjRTGEqI4FrmdxCTkLdSKSyjbcD4P/8nYqawI4iZc/fLwWhi8f/WLkBOP
	 Z7lB5cgKEVPXYiw0ClKxLf0HNm/eOqeLMkjVAT48qvnYzVIEPOBDt3TGMm9IKGFM2aTpv
	 d86HhJBrhZi5zXEhzMpHX1NzVBg8FS3FVuIAO+ZygfjXtdsq2YjwqBnHDZbs+Tq2exOH9
	 NSO52FkefM+57latSzkO2T7MJCO7//2UeH6S3Wtsat6QEM4iECTkSGMfE8ZGXuY1ZNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837099;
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
	bh=h8SMm+qRhlCh4PzxeTdksZuhEUwl/5JwXeVaFcIr2iE=;
	b=zFmHgyRshxfR5qSUtvsjtpxAvfLu/65ZRedwT3r/akD2eG+vl7y2zrZNh0KwIyHkYanG
	 7zrVndgHhq81VWUPmOnVDLYFpBMuCkc/Ika3vmabl/3fNR2DbDpCgEqkGL9pfOkcfCDE6
	 001sUKhetVyyn2fTR75a8HTrXGGGj6XxCCFBpsxpLusai/nZSoMNn3vMW+5bsYjQAGJ7l
	 jdCMIuF/bJI03lreZV/M5xV+2h6lKCeLAdXMm1T9hqEqLMCk7niRJz1c/r+ayB7Yu2mbJ
	 VxhQ3VKFhCqgZKYfWltFMo/uNfwEvi3NAX8ehfls1IR0DRE6uhsB1rPQ1twWBJSiReA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="awlgCZ/y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.6
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011006.outbound.protection.outlook.com [52.101.65.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182A3606A338
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 17:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182A3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=awlgCZ/y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GXp/g5fkmPqgSZ6YVWhqscpGiQGRPxtSbVBziGIrSSA9R302Rxg5r5uCtvboUSEEARQ6hymgCS+3O8w4KC53qBjDp0CpzLtPIIBFMN1dGjuXvDHAuygiRvQ2Wv2Rx+vHN1V6fz8OWv2+k6D4ElFbv3jKmr7AiD/JH59mLyc2UnY46VY9bOqKPEc6XogsUono7i2bpeC5wCOy2PcZyU9CFqvoqseZnrFNAczgu14MV7d8z0CQTvJkMENkUrnR+d/G4sFnJe8IJjoyN433BnuLE5s0b0UbXZvcvJu65+o63OnjtAZRxyIChxXhZDz3YBBVNQiY/RAko02Uz8XaOETP5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h8SMm+qRhlCh4PzxeTdksZuhEUwl/5JwXeVaFcIr2iE=;
 b=FQFGbf4nWXS+NoZGnk4MUSQLBUVFGCQFYyj8m5fYX0S6c0p0Wo4biLvxHHIc8KRFiyTgWmnSSA1BGIi5XFF1FW6AxNx2qtZNVJ3BKbKdRcL5DVZApx4f6fZWODlnPKkXadrmu/vP0Cl85oHy4aPF/Wbk3y67WYQkXWGrBcq5JY3IcgiKKobeijAT15vl4NEduKcjexEoriZDXwMdkc96NIbLoDEbo1IgQplE9zXiB3kzHSFyZGf/87tIuO7bgaVH5/VAnnPJxKmpz1UF07b+PgLURI8XKuDzEevSBoxa2r5a82ofjyWDDxJD8KeCWFKT1x/ARaCQpzzCEPvbO1KQvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h8SMm+qRhlCh4PzxeTdksZuhEUwl/5JwXeVaFcIr2iE=;
 b=awlgCZ/yKqUkrvtntqRcD5vzDHTigizbdHEBxgYibeE/C2XZWiz1JQ+aaqcwSEhFx+kl/T4Ez3SicyhbXU+tVSkPHf2pv8vTzSQexs88P07QSbvOSID8hh3M7EVSFRsod67pT63kr9Td7+K+ih9xfmv7G/erlO4aWE9+w3MzG7t61jfbCADXtmYqVsiz8fb67VXsK7qri2tRYQwYUDwgHenzAObzjKe1SzhgvwFytCI3ypmyeifitR1385xQbWDIfFkBw5ewIta/1nmHktz2lMJ3wd2Uw0DWBkxDhYDYPNcTMxhqLdyPBLo27Wc3D8tGaqWtscAnjlWfQqWF6akLKA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB6942.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 17:24:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 17:24:53 +0000
Date: Wed, 9 Dec 2026 12:24:48 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Junyi Zhao <junyi.zhao@amlogic.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Frank Li <Frank.Li@nxp.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Clark Wang <xiaoning.wang@nxp.com>, Jun Li <jun.li@nxp.com>,
	linux-i3c@lists.infradead.org, imx@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i3c: master: svc: fix clock balance when runtime PM is
 enabled
Message-ID: <axmO4HPrw0578Pkh@lizhi-Precision-Tower-5810>
References: <20261207-i3c-bug-fix-v1-1-01a303d92417@amlogic.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-i3c-bug-fix-v1-1-01a303d92417@amlogic.com>
X-ClientProxiedBy: CPCP307CA0011.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::6)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB6942:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7a15688e-fcf4-48b5-ab13-421525d8ee77
request-id: 86025d18-8600-467a-a3fd-08df56195667
X-MS-Office365-Filtering-Correlation-Id: 86025d18-8600-467a-a3fd-08df56195667
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|376014|1800799024|366016|261021121427099003|261009221227099003|261009223027099003|56012099006|261102123227099003|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	kLiZz9+DOp7C18Tb5+teN6GDyburueh7Hw4oXMVYygDJkA1jLO5g44TvmJ7u8XN1mo/Mfj7hQMVXvZULuOStCiF5VCwxBnS+654WS/6sTVL/w1jHq0Um/qbQ0bRd/8R+IXs/3WFYE06hmO0TkM9DX2n5YDOBilakHT8qBFKyalEBGR7+QGJ112GmDLNQG4A47FsQJvpk3BahPvcT/1C2BV7l+GWbW9XvOtPfXBseVuKCxqaTarPRbNbgoWfYJtcTTATOc/e+kunHVfRtnIKXQjsCGYVb0NvsCJYZwwTCpFF941obLxCajHyAXLI1/m8bc16FYRHmQNz5QLyvCyII1NZgQphQlUFsX2IIJX0RuIfRfXWH/7eQZWHHyWdF/UF/YtTbC8YlcRJ34YJEVeVDmkd3a9nBT9sP7rRz1oAbxD3lwmQ+CXvlfLbCJc3cMZo2iA+pIDnpkofqTiN5fvX1LzwD7dYhpy0JxjQAZbuGaBxxaWcHrvnXOrZI64avDupZa8j03k+Wveud0YLXz5hnv8rsbPJYAOeae2FCLdufxBULbtddtqB4Xl6Ai2mT6DRH6ADmqW4hzTa3WZt1qDGbAgk7+KHs/aqc53ysAXHLXpDbfWb0KXh4xKNHn4C/knC4/nZamqL62Q3Dlux62Jg0c8YVu8IHv5U34Qb7igjJrvE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(376014)(1800799024)(366016)(261021121427099003)(261009221227099003)(261009223027099003)(56012099006)(261102123227099003)(11063799006)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZdvnFie7t02bPw+9OAzygIGNy6oP1JDaMFgNWfugQYyWGxGn3wZ87tT8fAka?=
 =?us-ascii?Q?O25yBMTdBe876aVmYI2cq5gJVzLAbL5jIL/I9C7F3oeFp3VCUzIwxmGx3Sje?=
 =?us-ascii?Q?kSrTglhBGp0LxzCTc2GFxVhdWg0k5EwbyZTIqqlxwMM6aZ0+Ng56iz9ct2Z0?=
 =?us-ascii?Q?qv85DrSz6QwZJwCkoBGKc5S2abGKhbG609atm4Q4dnQgnwcXmQTQ+y9k9JsX?=
 =?us-ascii?Q?pU0vXeWin1SDzIipvmOhIvWJ9ftZ/Gwb8YykT41Gwn86LeaCOiSXqHhGEJmD?=
 =?us-ascii?Q?A6qoK//MK3cyuYAEjilJZYT155JyW1eWp3DfPs258o7mwIQZpCYk/O/WORJR?=
 =?us-ascii?Q?bmFabxAjhSG2amxov1/qI8xXJ7jtBc6zAHxXrzVLaM7/EinfdRoJg7ukMB9H?=
 =?us-ascii?Q?uH5A3/0LzmDOwP8wbRiS7PmR6lHAKt0RpPWi6+837AE0OHXux+shQo/ULP3E?=
 =?us-ascii?Q?rQ5FdV0NjKc+id2YujbAiNMJv/JZBiNlzDPfgdLPGW9AD0HNjhbYh4Xq5PDx?=
 =?us-ascii?Q?cCzHks371gvHm1K6qybecIevI6UeXgYvkhgEUQdf9sb1qhj+h0BVLz79racd?=
 =?us-ascii?Q?daLVZFVChLr26zdove7ry7L6rKg6qbP0kD92A5cXxgPYWlsfAQ+5Jc8Ri7Mk?=
 =?us-ascii?Q?K8w3i6wzR9dmVzaqUZkTEcURnVxmyJKMqXHuVJdyL1slCVf0U1lSLRz5PLXg?=
 =?us-ascii?Q?UYdTtTemK07tcvpL0z+mGVSYI6ilLuzdGvdM/VpBdPAO1E/OroZFlN1s2HA3?=
 =?us-ascii?Q?RLDqQWzyTjeEu+2fj0lgXnSoVAQOgTfwmu/huepmXZ4D0JXVLg5VexI6Mqya?=
 =?us-ascii?Q?qODNYi2TsCg2ZbQEgAXfr9sBgcOT6AWmsGM8o/yEQXNmFmH/KUZsOZFpys+X?=
 =?us-ascii?Q?xl1qcpJs+dDAwXSwOoxX7fe/Ljr6fcZztk+2OMvX4pEdtUA2quD4UKchhtQU?=
 =?us-ascii?Q?sTf3zk4qp/pma0pSC9P3FPep+h8oYX4KQj6Mr48LLXcFvYEbdK/hTa1CXw/9?=
 =?us-ascii?Q?pQYp1GCEOysUP0jDLUoKxc6cICu1/L7dAqP+Ls4bsSEVkKQnBEZZyPnBBaWm?=
 =?us-ascii?Q?qqkLNLuSPBf2ufW/aKV5jLagsI4FuAOPqQb/wRNZMHzmIhpaNgZxOBFiZAgk?=
 =?us-ascii?Q?ASpzHT2dsMhwGuMSyagP/MMxWO9TbEbxdjHWYhNgmaDVwHcAE/gs2aBNoyfv?=
 =?us-ascii?Q?Vry6aBxg7m+H2r0BBuYbOrtmyPOPfS00pu4rK3HPUMdv2CqK18UOR5gU/ME4?=
 =?us-ascii?Q?IAkjcwGEbnKGZ0PfYuiP2rbycgLypdUnvaG117FNDLqf9MLeDhhmh5291Fry?=
 =?us-ascii?Q?6f4omsKQcR0JPBLXQ35qT1U4IGENgVzy3YoFtG+IKsl6KvOE0Wtd7t3rmLIu?=
 =?us-ascii?Q?zFBNmbgmSphnCc8tVi2SHRb0r1YBQai8dlq1GarBDxP/ETlcTyUJo9ykXAnS?=
 =?us-ascii?Q?qTmzAv4Hhsy8fS7h+YzZeCVdP+7RzuSFGKII1dccK7oq5ocxfVKeoYjzarMD?=
 =?us-ascii?Q?hXDwtzB+Q6nLA44QewpJI5o0/CAOzr4ys9tM6b+iSjIJiqlMtmNJnmfUgTQj?=
 =?us-ascii?Q?B1oSYT4A878DCVTQ6k2a26LDn9AIrE8zRXgQF33No4fZfpNen3n1LH2CIP7I?=
 =?us-ascii?Q?ktm2j/dvAMd5YK32oFmvvcWwKr3+TgpoGI4QRN/1KdGASBZTmMMn3+wymYij?=
 =?us-ascii?Q?LT/TRPTbIP52d3RXLaN2+f9k1+CeftqtJSD1nUY63tPriJhKZNIgNB1tpw2r?=
 =?us-ascii?Q?+SEYDxgtt//kyZeA4TII+99kORH47FSSMak1/F12pz9LPF3XjfyW?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86025d18-8600-467a-a3fd-08df56195667
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:24:53.5364
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mS6LI15HrdcEBA+ul9H+WyecHsRztj6sLsIVQ9iaNO1NWHtpgObbxFV3GifcL2esEobFkTx8a/0ejDyxJ9RO7YAMMK+A9A9hCz68Q6IbmZOv2h57fYD4TuVXTGyqacAU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6942

On Mon, Dec 07, 2026 at 05:23:44PM +0800, Junyi Zhao wrote:
> The clocks are enabled by clk_bulk_prepare_enable() in probe() and are
> only released by the runtime PM suspend callback. However, the runtime
> PM callbacks may never have run before the driver is removed, e.g. when
> CONFIG_PM is disabled or runtime PM is forbidden via sysfs, leaving the
> clocks prepared and enabled after the driver is gone.
>
> Check the runtime PM status in the remove path: if the device is still
> active, disable and unprepare the clocks.
>
> Fixes: 05be23ef78f7 ("i3c: master: svc: add runtime pm support")
> Signed-off-by: Junyi Zhao <junyi.zhao@amlogic.com>
> ---

svc's runtime pm need rework, and sashkio report other problems also.
rm i3c bus is less possible at actual system. It is not worth to fix it
now.

Frank

>  drivers/i3c/master/svc-i3c-master.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/i3c/master/svc-i3c-master.c b/drivers/i3c/master/svc-i3c-master.c
> index 365969fbbd92..5994e5a43015 100644
> --- a/drivers/i3c/master/svc-i3c-master.c
> +++ b/drivers/i3c/master/svc-i3c-master.c
> @@ -2167,6 +2167,13 @@ static void svc_i3c_master_remove(struct platform_device *pdev)
>  	i3c_master_unregister(&master->base);
>
>  	pm_runtime_disable(&pdev->dev);
> +	/*
> +	 * Runtime suspend may never have run before remove (e.g. CONFIG_PM
> +	 * disabled or runtime PM forbidden via sysfs), so balance the
> +	 * clk_bulk_prepare_enable() from probe here.
> +	 */
> +	if (!pm_runtime_status_suspended(&pdev->dev))
> +		clk_bulk_disable_unprepare(master->num_clks, master->clks);
>  }
>
>  static void svc_i3c_save_regs(struct svc_i3c_master *master)
>
> ---
> base-commit: 7e0cef0dcbe0c561f09e8bbb950617ac36fb7dcb
> change-id: 20261207-i3c-bug-fix-9c4c2d4baf8c
>
> Best regards,
> --
> Junyi Zhao <junyi.zhao@amlogic.com>
>
