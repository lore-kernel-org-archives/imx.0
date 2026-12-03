Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796270169;
	b=rSGS3aVJkL+MaPGY5gRafpLnrSOLspFtVoTcsLxyOXAvbaj4SmrCimxnUKvAf+CcuRAw
	 kHwvWCrjqlElJ1YKzceVtfryVqriP05h6r8XQDEIDA6Pm7DbBrfp7kRi6LmGzGUMG9isy
	 zLm1QKmjJDXndjRXymjdLePFGGsmD3y7oc2GYNCveH/yuoxQcLgfA9w3tRXHzPhoKhm4I
	 nHD2NnFRLE2FPTc7GzI7EFIVWG3NVpwq8CUt8ohF38froWmfkPHKOy+hvOQCzlM+SUiUa
	 XkwtFLdFZRAm4HBAgog/V2mWHxQ6mzqIUhmSPBAOjoLb6TXesUhJP8H7cZ2/u7QR9NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270169;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bHXvDOAa01O20sgk0Cz8U7sXTxzlDqGM8xmBCCrTRdQ=;
	b=jN/CAkZi5vUI+nK/+Tey5Um6lVJ0T/A/hpS9cFD/d5IWL/2+lwCKfyRgmYH6BPrfDiY0
	 Chl46Jg0L+CnrpURhEbScQkV2qGjB2ZAtah3MkDJcMRuGooBH7uYtR1syOnrk6EQ8bGhg
	 1/NorS5RZnEcf9DSvW3320xWbUDEhz1hzuYuncDVyMInZ0pdKg5pTMnkfvkwfvwuSONq8
	 EdVxZsNQeSCTHnY/NVKRFrKjQhmMoX+1Fs+ijZ15fd6LHTqAGNOlJOaWhXoy/OrMIZY1I
	 ykafxk4KDQeCyoaQB2W+B6nFpR6uzREIrayw2R0P1qCUeEDgAbQ1djBVoMhb7dVRRrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="M/kUAOhg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.55
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011055.outbound.protection.outlook.com [52.101.70.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D338606A322
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 03:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D338606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=M/kUAOhg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=omLhTLzYqwsCFG/ZaEFF28/ozQhLkn+NHoyAu45ULqsp2BAK4AhxGnquonxpSARUA5pAg2D2yLP9H0krWlfmHluObo0UT3Lhi4nGbHrdV2LPruRhx7bzYauzuogou8t56OTPETUu17NEPtd8g8PdgQ0cP9ErGp5yEziABSel//Qnf9kbVb9tQ96id269h7KGJnnsnbrzv6jgj/StUABCvbnbME/HXO7FlcPVAGKRj9D3YzsoWSGFBg7n6iWpp0Eo6PYkq5ANIaUgZ8I7NXzGmv4oPZMak2hpCuHPEYcY8z2xnoQQTAAgWr1LLM7JxCgPKZnWK8c/h1Vy2OoJ7faIdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bHXvDOAa01O20sgk0Cz8U7sXTxzlDqGM8xmBCCrTRdQ=;
 b=Z5be3Nfs/ZbSTzNzwrH1mOxYIOk7B7YqLUaIanXQ0SQUdKL18/BjFEI9/OT87CJR7J2KO1RtkOztiJXFzMM50DShxvToyoHtiXkHaNVN8y/YZjtQZjAvKev2yHW2ydGZePG8kJIXb5S5z/ic219rR2sOD+MM9nqByHxcsjnhIYh66UYfch/xMVXFet1gEPuCv6lwnszIAWbKq/tdw/FifR2JnU987AExCvYZjft2EwM9DRdkvqzgDyqucTGiajS1UAhUT0ppT+JKf91wic0HISmzDGmessPaEAigOqk2dmjaKFNMHFvhzv/yyRhMDOsw1EJmv/0J1v/Sr61xjwGrvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bHXvDOAa01O20sgk0Cz8U7sXTxzlDqGM8xmBCCrTRdQ=;
 b=M/kUAOhgYas1nYdCdLzkkkWfgwpvn2dHKYFtQcns4YF3vsDkadKXn/DHODe92OQC6BM5CrVp5bKT6pXXk4r4DP3G4SOiu/87F3ATM8y4MvhIgnljlj+BTzekUgTZB8F7jPjdq2nqhQbq4txQslEZqDPXtQDs1YEsEpWp+buKphZJzSfEzdmlG2BfJPXQnbrFuD4cUQYmvGa8w8LD7OGmVOkW+AAx5hXRfIof/kLCgZfnY3uVs33zb6T6nCKZ250xcmXp2xNMthfTUudrHDWi8DOo3p25/CZIlUJWwQx4koll/8EShm5Q/h1swuE25Dmi5COd9ecU65dqJKlDkPQJaQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS4PR04MB9506.eurprd04.prod.outlook.com (2603:10a6:20b:4c9::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 03:56:06 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:56:06 +0000
Date: Wed, 2 Dec 2026 21:55:55 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] firmware: imx: sm-misc: Add missing slab.h
Message-ID: <axDoS4TrRivw69DL@SMW015318>
References: <20261203-sm-misc-imx-v1-1-e9d31dacff0c@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-sm-misc-imx-v1-1-e9d31dacff0c@nxp.com>
X-ClientProxiedBy: PH8P223CA0013.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:2db::30) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS4PR04MB9506:EE_
X-MS-Office365-Filtering-Correlation-Id: d53e91d3-deff-4ccb-4340-08df50f15b5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|19092799006|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261102123227099003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	XQAx6YgKebOF5LQ5axX3Te/lMUagbhD9dOxdtL70DpQqwMD13SEN4axLTrL3KlQoTEhWwgD9AAraiEXUdfPKs11Qv1qq2q/d0mf1YpzeRwFtV66gBRpTA3H+sDUrg3TXNV5ckwo6UbBejbOw4PLmLHMEfeaYaBS+TPcLTAi2vGuodHwIbkttDvN8LbTgjpL4w5bEvZQ03vQEVnCwfyBUfMfgie0ApBxB7YTjEbKA2n//3R1Z5UXqRtUZNk0gORK/YtE+7s1txGGX2XIZlWbLFD4AlbsUyENVvqKNU0rkp3Zs2vNfXHcNn25Levg5BV6nryVUof1uPNSLxce8VNwG/V9maKSZy0hv1REkJ4U9gyNfU7MX0j0MIhmjnu+JSXZmquwReC+I+tadlg+vMBSKBFZEfq1jfkAiaOpeAUoc4DOVdX9sNd8aHAlV2e82Ajx3ZZAd/k7aCvHBj50nMDzvkJTxcqGsfVv80aUJHCJfCFrb0ExeIGpfUUincqHg15BizUPuW2R0pLDcAgrK/Ohzp0ufJjtY/4N/7D1HolQc0FBV3x/fTh+cM/gfGMskjKn0/phNp106g799rg5sU/OdlHvJG9bfInwNtntTKjZO+vIdEN+PrsXhw//kbeQ3oiget3x/YZaBbBjtct4woWieJazfR3Y2pEtLP//PK2Mbgcc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261102123227099003)(18002099003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?B50XlJyTPj9K5PRgBSIWXgvSWjRwqPcEXLoyKKuzrsimKn0vgxVsboTVP5eJ?=
 =?us-ascii?Q?8lGwKOsscHXuibYv1Oe/ZWGh8+IC+Vsb+Itf6hodC4ymSVNjMYmricUI2X+v?=
 =?us-ascii?Q?Qfk1qJREzx0coxX1xOeJlwfY939pHKPJl5m4a+yTy790LJPeSJh/hnASZwV+?=
 =?us-ascii?Q?IkpRs3pj9lSmSKqHIz6fkGToz1jJXTq58O4rX/CKQdRNE4HNS0A7HGA6fEv3?=
 =?us-ascii?Q?bPAHTWlldkV04qIri7z4Wf/TiK8fmnHqE//EbauOWxFS2O63GRslTm2xqoK2?=
 =?us-ascii?Q?ocgYt7vBkjs49yX+k+N57LYW4u7BzydWgJMczI6w9R/a7kDGab9O8kLpGw9q?=
 =?us-ascii?Q?zPLtq+CCz/6PLvferME4hQQh3G4XOsz1JJne0yGAJtWqd7WNyAKnQnNsQy/s?=
 =?us-ascii?Q?wdzGHCS6y7oTtuydYGbXFG/GeM1PKZTljFI5afV3PJN9KjAZcTiTOCSRXlnU?=
 =?us-ascii?Q?wlSkuhvSdsI9d2rhUEp2GqZawnM2MO0g2mnU6x06Fuzy+XPuj5wyKSjQcgLA?=
 =?us-ascii?Q?KDcmJ2BBkMOoDRmpRt8nK5g5GYIdldHVbwQYYn0gkXs0cAP3l9hg+jgm3gPz?=
 =?us-ascii?Q?i71qVyLFIA3JY0XEeF1JWh+Wky+cXgpUJmQvzukJV2hld99krq83hLXdRPR9?=
 =?us-ascii?Q?Q9omu1Rb11HUTTs8Vm8FIflFXex2c3uoVgb/R+eJ4uTZVZcKeBjp1C9sDWXr?=
 =?us-ascii?Q?VjGFLyjsfZLaUClb0NMniBKo8i7RxAbWJ+AHt2p0dU0r/j4CKBgVF+z0QuJl?=
 =?us-ascii?Q?9NLIAApgaGnjnzPvThRFBXA3JMG843lOcBoI0qHqsV99ykNBLZl7swZi0AoM?=
 =?us-ascii?Q?bpqJIUN8VBxsEeQ0roBxb9moHeKUCuJChLSk8aPTpibIlO+2T1fsfIUK7Q/k?=
 =?us-ascii?Q?NCSzsOYDZqNy2brNQ6LOLAs+a/0Ce6rVSsWA6xwfbm0qW22k+2rifSUAGkGB?=
 =?us-ascii?Q?0qSSlfmD+LhcQCmGImdjFKtjdgjJw/eEICA43CobKUFBeuFMD6MreY87j2UK?=
 =?us-ascii?Q?fjcJgKi2LCF68ZPdG7PqFCQ5XQj0qvg19xipwqmGwjaecqWabQClSMEQV/Ih?=
 =?us-ascii?Q?3vOwyxlgtKEckVWiYzdohPOHLOikulMiZMrd5gLYTv3pVNyR6heeZIW+985M?=
 =?us-ascii?Q?Rve2YRE6Ks6XWM+l+xOgQmJA1s/Bwan69rTS2DK40JE5HC2k31LDa8Z4BnhJ?=
 =?us-ascii?Q?4cqBbrWiiDPQmMufDig5btiHw2oxhcLx4IlqqbIFx5mnYOSLXqy7fEDz6Gzy?=
 =?us-ascii?Q?+3itHAx4CiU1lzSV5rrQheIAvsDJ5xDNi0X1fDA0s8EQCjhb3wIcCjUd11XW?=
 =?us-ascii?Q?ZBz8qk5mxpclbBO/gbe934nkTlPbQogPzPg16oaCV72JQMxJ8EpbT+V8ufax?=
 =?us-ascii?Q?osp/NvzwK6NecigC2ohrv4EdwHqhtZjmc1utz5bB0pg6wKcpxeXOsQwm92kw?=
 =?us-ascii?Q?57hS5pthvl7e8ZsB1mj5D7e5qx/pbFccH65pbHUFofuSOX9rhMraNw166fc8?=
 =?us-ascii?Q?+GVej2ydlpSG3Fdygl/pibeNoLSWNUfNhzcH35RarFqMe5fWoIXxaOdUnByL?=
 =?us-ascii?Q?uJXz8RKNafbx9BV28Vs3ftSChnK4prpMDLP2Dd/hPPruIkv3eatFomtSV5/z?=
 =?us-ascii?Q?MbjQv+zYjFkQDFjMkTts6kVZxbj2WFihoXbd7xznMM/ZZsCC6Low5P3jH91I?=
 =?us-ascii?Q?himGVj5YiG5XV/pI/HYUcDDH3CBILHgOTpBSBE0d6/VZtHo4jFFtNjPinoBO?=
 =?us-ascii?Q?30W1orqPAOSgwHVZKTlTT8mBunjBKCfrkoj104Bo2lrgJlTi5c7b?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d53e91d3-deff-4ccb-4340-08df50f15b5c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:56:06.2168
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ihtato5dbTrIbQXs60gMhfa587wznonfNtd9UeLrsuyNtHHETz0kR/Nh1egJxaadeZMVdzMQss86fQlm0rRjunHqBRj4tP0gt+dqlk50tJIBlZR4cxTS4AWypN+g7TbW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9506

On Thu, Dec 03, 2026 at 10:55:37AM +0800, Peng Fan (OSS) wrote:
> From: Peng Fan <peng.fan@nxp.com>
>
> Include slab.h since kmalloc is used in this driver per the Include What
> You Use (IWYU) principle.
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/firmware/imx/sm-misc.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/firmware/imx/sm-misc.c b/drivers/firmware/imx/sm-misc.c
> index 178a3f7485b1..aafbe7ec4eb4 100644
> --- a/drivers/firmware/imx/sm-misc.c
> +++ b/drivers/firmware/imx/sm-misc.c
> @@ -13,6 +13,7 @@
>  #include <linux/scmi_imx_protocol.h>
>  #include <linux/seq_file.h>
>  #include <linux/sizes.h>
> +#include <linux/slab.h>
>
>  static const struct scmi_imx_misc_proto_ops *imx_misc_ctrl_ops;
>  static struct scmi_protocol_handle *ph;
>
> ---
> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
> change-id: 20261203-sm-misc-imx-24e20cdaa8b0
>
> Best regards,
> --
> Peng Fan <peng.fan@nxp.com>
>
>
