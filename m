Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052872;
	b=mplAfotsdkzCEYzOXVrIQqZyzttDybx6QsD/OVJQzpmX8guECrm0ijB2ZPwjfz9WZh+F
	 fiCRNjo5FtUBmUUP8VXkxf9PFXo51wSARPhuVn4KpFI89w8NkZYFbolDRFdm88AMh0pgZ
	 Zb7/Q3ecdyLtL1l4Az2qEIYXEMqZzr5QdTDQy8fVuO0coZVuzoPZNUCSvkSaG/DLEpqXa
	 AKgjeB4WKS/zTzZ9JZ6xj1eGe8UhyULc6hp9hbAOvRIc5ywuSw0uBiF0E3mutI2XnGIRe
	 sWF7EkTzXMAk2oVO/wVz6h9pdaeGnpcQY8q/pmgiJqtQ8NT5U7aKY8n4T7y3K34B5/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052872;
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
	bh=aOr5yPDmf1S8y4FwtNxWSfDzQEi7fo8QOMgrrUfx5wA=;
	b=q5gmYvxaJG4UouK14BmDpqyU1jniges5FH0OOfSocgd1CsMSjlb79TD1s59BIEXZ5omm
	 RUzeLzeER8VjWu59wJLs4rgGTEQAAzbRlMRJ1yEaRRgxplyHfqy5D75yGRzYgcuvej+vy
	 Knn6DwSiy/yh5CbZe6U/4MmKgpBWdIeC5135DRqosGce52pokNwWatuYJtCEWZx3/lcD2
	 aZGt2orIbty3E4BxbzXdZIkP4yFhYxibr53BPgTKdtUbEdwUBVLV9IilkTW0UUvb79L7x
	 lW0D1FilSFr5sViA9SYeEPpbNe575kqOo1I5AwPztCNRpXoSGJlZ95sS4DYIA9mDPfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A0uN4vhO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.57
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011057.outbound.protection.outlook.com [52.101.70.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4087D606A320
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 15:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4087D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A0uN4vhO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dOazhbnI/vcEdKUBrq/BTioZflCJiQHsp60Z7UK67c6czG1woRYa7KkofH4JyMW1OSkSrFLHPxwKN0gPS/fsRNHmrmDyeAMiYHJ9/P3NQQy+aFE+A9jf3v+AlGPvqtL1TN90XDuEqinmzAPpTIu/JRGQqvpLVkm16qvrQCapGaLMGc64Qq3JFbjRIavKmQkaEAa9I+DNPNlepXM8Cq61tpypWdlv5FBNPBx/4AivKuDIQ2XlJm3r5QbDmNG1ZhBEi/lKt6SWZki0VZTo0+hcoC0dCcQhcYGjj2OtRE2TNJmlg7SIgFfms51k8sj/yigabFRxOJH7yzSDwp5jzQrmMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aOr5yPDmf1S8y4FwtNxWSfDzQEi7fo8QOMgrrUfx5wA=;
 b=eVZr3yxsOX3+QWMDe3hnADUVyz4mgLArxF9hl/8PZpzhlOdZHDG0k5z9ARd9pkKcEw/q5tRIU9QKL+ByfDEvl+Lx1ZREkho3+sGQTDXNoET4SQ94dy0n6xV4lUaI56W2FGlBnWD7hpxhlQ7uAXGgL9wd9mXiWugZ1l+7+3uQayIzw8FeN/Pc3eRbdTcmVwltctzVhVat7srMynzvKimYhPgq6sptI45zdrueX1bi/uzSTe1al9w7OrYn1gavmqEq+EZ0B9Be9KTb66b1d7aOuiZWlNSzVxgEe+qTtF0N5B0zaqm2GvSgw5Xkb6aaBpCdncCQqYZzcmzkz4jDr+Rsyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aOr5yPDmf1S8y4FwtNxWSfDzQEi7fo8QOMgrrUfx5wA=;
 b=A0uN4vhO+k42zpvK+83eXh1YlqU2KoYzs8YXQgWJ0UoGDE6wEq/Ad2xUJJXdH3RaBNGvQDBq/HxpSSxM8rCL2SeSe11HbCAV4AXBaGuSL/UjgEcsZuJ5NlVnxsjorQ594bp6L49zNc5ZMZzzGMwWiAt7wuRqtCusMNXIfXNuXnbSq8k6zt+0aC73YfHA284rx6tIU7YnG85e0/zlNX5zkdXkoWZ+HHPxvce+QJUq8VMOCj1UnwbRPb3g5uANxwbeSS2D8rSIarFc7j3/i6N2V0ohLZUVYrWm4NYKswYboKoyDQDduguokr8+9tE2QhXxFCQsDG7v6fHiKYwhJZAm1g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21) by DBBPR04MB7770.eurprd04.prod.outlook.com with HTTP
 via P2P; Mon, 30 Nov 2026 15:34:29 +0000
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06]) by AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:34:29 +0000
Date: Mon, 30 Nov 2026 09:34:23 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-media@vger.kernel.org, Frank Li <Frank.Li@nxp.com>,
	imx@lists.linux.dev
Subject: Re: [PATCH] media: nxp: imx8-isi: Fix small memory leak at unbind
 time
Message-ID: <aw2XfxAXc7tkhduh@SMW015318>
References: <20261130022322.22508-1-laurent.pinchart@ideasonboard.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130022322.22508-1-laurent.pinchart@ideasonboard.com>
X-ClientProxiedBy: CPCP307CA0008.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::10)
 To AMBPR04MB12445.eurprd04.prod.outlook.com (2603:10a6:20b:75e::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR04MB12445:EE_|DBBPR04MB7770:EE_
X-MS-PublicTrafficType: Email
client-request-id: 86bbdb43-6a4b-40a2-934f-6412fad377dc
request-id: 15a79ed1-bfb4-40a7-40cf-08df4ef76c0e
X-MS-Office365-Filtering-Correlation-Id: 15a79ed1-bfb4-40a7-40cf-08df4ef76c0e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|376014|23010399003|366016|6133799003|18002099003|22082099003|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	kbUlnYrduXIGyxIeUjfVMab8mTOBgzPqEDuxex0leMdGcIFlpO+LAO/oXZ/dBh4q2DBTAxvi27m8QcMokCCkHvukcyol1w9tdOH1UWCleT6tAWGS1sY3TKfvJY6yEk+8OiElMrM1wdQh/oAgDPvaxSTxB/2k7EiTtOUTtcIDbZyncoH37lkMSgUCNnIeUCMYcCSswMp432Kypm0zvMU61IVtcF5OFFKXKG1X6brKnKTpxOp41NaKSUdzj/PyO/PAJLcbr5ZrEa+5OGCRwKY06Ul6HPxV6oXXTPTZaaImJCOZyA3KYETRDUTbTwJ9N6Xr7b+9MJTLYzWYC1GYGa/U2HlbvtztTvzQ+8PMpYs9SaWeJOhzAvhQSVCN1s4sJFcYU4RmgePJcYCfSgkY/ODurCczUCd7lorVDChwV882iVd2V5ljtiD8HIyc4QFhQqMVHfuw0Lk9uiwSGBqWBs8RILc9nifm8AAuhVmz1iZAN1EPgkNam2w6Vxi6vjZbLXDaryS2vT5pIAb4zdDm2QlX7YqitanxHyKJhbnDxtro1dD/eVQmqUl/x93qHw9IRxSf2cQAKIp+HGwndCY3cI9oINQ3vejfzeu1ZTYH5ZFO/nKMoKT9USgbWFXQX9Klsw4M39IWNwrK3W4mczTncuqsEtJV4BS2OmioZzVWViE311E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(6133799003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zHqT3C8r9Jktu4hjChfoNwVdYAyKy32/OUjeDyFIUOvk7i+Lj7pFvu7Iufhj?=
 =?us-ascii?Q?5PJs5nySAbqnV1dzVA5k1Q0YJD+NXoRgVP8/z9YSZqHYoGkaxAnGnWp/93Z4?=
 =?us-ascii?Q?usAGbNheEBCn7QYw8Nc53fTQa4UHb87dFGIcCfBDnbiR+Y7yCxvfYcikysRp?=
 =?us-ascii?Q?fTK/Z7t5ogLdSjuqqpBOSz7ZPRnSgLzgw+a8MDi2fR4e+Y+BeeNyr9P2pjcQ?=
 =?us-ascii?Q?jSVFywwC7HiHU58IVAK27kidA3dGEMsGHS8nAb8Dzr6PoKFf+ax/Vrg0jBdC?=
 =?us-ascii?Q?hhd7lJHjGvSAdGE7iiKsGtbARhckY5INaU+SeEA/HvnmhLYX7yRxLbRDI/UJ?=
 =?us-ascii?Q?8uzKI34y2m1q68wfoAxcCCBCyI1jHhFjSdiI0vjenMPkPLjBvUAwL349tfWl?=
 =?us-ascii?Q?cKtRF0/SwWspp4++sLv6g+lroSiKrTHlRSgyEoqF44Hf0elNrnV1f7YrAhDz?=
 =?us-ascii?Q?qS6QzysHvOcP0DXWsAVFg55JyP4PoD7SRbXOFZBJVWrC3dsO974wGcAeptGp?=
 =?us-ascii?Q?99zVqAgJlowhZMw1GINcCbtKpNYlRn7rQjstsOazWVZ5+uthPlbB9ao7jUXy?=
 =?us-ascii?Q?LFeoaui3iHExtM/eUK3AJSQhC/rIXUsFaZZisYD0OBI3LZGWG/9FZh/pH78l?=
 =?us-ascii?Q?WYWt7P8uakzBCti6/Lx5eZr7GkpjzIOPE5wZl3CB+WM0cY8JXgUv16jxLprA?=
 =?us-ascii?Q?u4JSObSY3y3/q5Y7MsyMTWSVT7iBjYI64vj/wr5LJDvX+3PDtBi2dPgfcjRx?=
 =?us-ascii?Q?FfTAfs2jDzkKlYQQH64+BTgN+TW1jlEZLBHATG81aMaICT3dh8eciMSj676s?=
 =?us-ascii?Q?q8QG2u8gFZCVAaEyw5hibIhlXpTL2TuPSLazO9lfjsyAAGCAtxtt7FeGVexc?=
 =?us-ascii?Q?pyaAslX9c3moWcJmwiBAWqlEIcfHH/fsyL+LF32v29DjjmIfenyso4IMpnrX?=
 =?us-ascii?Q?/5W5X+3yeMbslc6jGK5QGe8MDAGQdsow/ArsTWYmYQvq9ldurAkJPCDrVylx?=
 =?us-ascii?Q?Be+v/FwB0nB/wgGYtKlA9iAuEmQcFyu7awK43C5HShVepA957KO+1baZD2Cp?=
 =?us-ascii?Q?Pw3uXygdrYI1bmid+Dfm16zkcJo0ZdPw4AYDMaQ8L+ddg7/ZLINFySNuzJST?=
 =?us-ascii?Q?Ut/RlwNP/TDEcaQV/RXQKFAPBSiYw0Uu7BTe2SlvZkLxT/oMiFBrxG9DL8XN?=
 =?us-ascii?Q?5o6+TFLa5S+AwM8KQXh/vJbCIDyxis34iqCNwiRqayvklgFCjmoYSgsCOf+e?=
 =?us-ascii?Q?WMs4paAMALIDbjSkSwMna5gaSCF1G6cbHtfjs/DwU6NpRgfh6uNM+NZnMn+q?=
 =?us-ascii?Q?w2xng1YVPdDOKCaFFVIrmHwvqKSGM/2LOy0XOg4WlVocCpGQhkZaBQ4k5ICC?=
 =?us-ascii?Q?EZL3ZBjVJhQNBjDTQAyTmmz/0xt+b82dyvC94X/2wgAQdBNcKdlVYxrsLBXV?=
 =?us-ascii?Q?bxZ/Nzo0llRONHFBittZGSHY9pyKdB8+fdZYSwSMy/115nStbWBxSD7vgoxc?=
 =?us-ascii?Q?D3+PpBgLAnCywSvjJkBydPA5ZuEYhegOdq0JVhxCSWUBiTWPV1EcKH0v9PeG?=
 =?us-ascii?Q?uziZl48AFgf6r9maYp8OMoP3hKy5e9Qr3zSD6Cc1I9S/uWK/TpHPI0t0TCCX?=
 =?us-ascii?Q?nEy3LYhkXyC/IOGvh6ypuO2XCsMTO9mtMDsmgytAbrpN4dnfCqnE2liFO7wg?=
 =?us-ascii?Q?W2cVXtyEbe2IDXCSI13b6tsUIFW0SgbHmzC2W2A8yr9SnU6RydYJPld3NO7W?=
 =?us-ascii?Q?fhAsQSto2aHA4bxbpDI560QrF7b9yBwywl+QIR1hzR27qo11qwBI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15a79ed1-bfb4-40a7-40cf-08df4ef76c0e
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB12445.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:34:28.8804
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4Gjw+BHcCD9KN7ZHOEdVBMFjopqvZLZK/MFsF6WMJCmNREaHqOHUeIKgdWaiIMJs/mr11wx5Zj59vAmLVEw5VNpGOeW8RTwJBezRj/Q0o0UdBcWbs3vevTnj1zLacWDZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7770

On Mon, Nov 30, 2026 at 11:23:22AM +0900, Laurent Pinchart wrote:
> The probe() function dynamically allocates the pipes array with
> kzalloc_objs(), and doesn't free it at remove time. This results in a
> small memory leak. Use devm_kzalloc_objs() to fix it.
>
> Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
> Signed-off-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Not Cc'ing stable as devm_kzalloc_objs() is too new (v7.4-rc1) so
> applying the patch on older kernels will fail. Manual backporting isn't
> worth it as the leak is small and triggered by driver unbind only.
> ---
>  drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> index 0ae5f35e017c..9373a5256224 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> @@ -488,7 +488,8 @@ static int mxc_isi_probe(struct platform_device *pdev)
>
>  	isi->pdata = of_device_get_match_data(dev);
>
> -	isi->pipes = kzalloc_objs(isi->pipes[0], isi->pdata->num_channels);
> +	isi->pipes = devm_kzalloc_objs(dev, isi->pipes[0],
> +				       isi->pdata->num_channels);
>  	if (!isi->pipes)
>  		return -ENOMEM;
>
>
> base-commit: fb8b2c10a588f1384b98280b1c32307da9db4747
> --
> Regards,
>
> Laurent Pinchart
>
>
