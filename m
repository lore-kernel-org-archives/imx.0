Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347105;
	b=Dc+xGMfBBH40KvOAvOJL0nuDKC2HiKHhpeoyj1wGPv6zup98U15648FF+1iH51LEb4FE
	 mh0m9aqKyFVJPzOlOCVru7yG8bFVoF7VjqDVRTaA1DEIhLrA8mfvhCYEbZvjWctWyBSlT
	 YVKTqdZnt1SSQsOsidjlTQCAgw+8dooRi4c1U/PuFg7P3XEbopquHE8snn9o40BuyyGR9
	 5V1DN7TqlKrGTfjIgsxAl65bkh/F9tdJS58w6OnH5W6G0AjR9OMKOO1DOqNSWwP6dz4Lz
	 NfQB8x0vFDdCHRvakhqaWgKjT/XgoZ/wTLXGnDo2AaaUU53kW7lLq0iR2M/2dlAueNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347105;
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
	bh=fglFHq/gz1ztc44BDc/HYpcJEqB4Y6Ob8eyIV0LYKzY=;
	b=tQ5XsXUmJXjxghH3su6ak3RVBzGgA0V7+1yZWKhIzaV/2YS1LaNTTna0eId90TVxs06e
	 xXpVMrBrxmokug2U+Cz5GMxUrdyuRQIInm/ijxXFXwKXWQb4Qmryl0WwiWf9N35h6S8Rm
	 YMRS3Bheb/R5q9a7Z77IdUVPa9eGoRVOwYd0IY1tWEB0xLYZmj6WLnwSfcLJ8BnXF4mSZ
	 /sDtnxUgYKkLEFu0AgUUFNGfJC6OjKqMbup9S6JMXhN2YpsOWj4LweLWM2EUHrbgV/JHr
	 5OpAi3KyALGLaPBlWPgJPeAlO4MR/rm0QgyAlbmMSMG8oEB1BgP+c4yP2VBihCHDkNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Gd36m9Af;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.33
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013033.outbound.protection.outlook.com [52.101.83.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB584606A324
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 15:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB584606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Gd36m9Af
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MakG9wYFKbWTC0f17CKiNSZOtW33FEQ6E5lUAAZOIrS0gwkjHJt+gqxFHtDnOsPTka8sjO+/+pl5TPHRIPcGkpz1g2XKi0Er6CGoqL5c8xvo6145e1Bwnu/R4xhHWl1QsPjcLYuEaSQlJohL7bmIrQDgGlMCdCmsLtULLsA87Vl/BEtYXVmjsHLn+Dr+yh2rfX1Uhtc94kWteHA2c8MZ/wC2Fopo4W5gu7Xlhb2h6juC5wzjCV5wjPuxuK2Nok/SwbcFuudtkq6mJ0nB7VNWleEEdbRvg0Wg98xWrFqE1ZksL3EFHIghX0rQ6EbWiXytWkyEUgtWI+xueWgGqoj+1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fglFHq/gz1ztc44BDc/HYpcJEqB4Y6Ob8eyIV0LYKzY=;
 b=oURTADpCkHapnBvBerTUaBHVYLuzmdzRdia+pMHQOlGdpcqeNXcTZJA7dkK9Ho3XnH1xgr3bEy5hpHkV6TnSQJ92LoE+PIu0Q6hNI8Yx+HWsFVpaVE6jaxKF2J8z3Rjoij5uIf0Fl/9T9MAthaaZz/Bep+Gtn0H4+IRY3H0tf71DSEfrfbH/bGy4/fGBnffX0BpA6JhGZxsU1aOTrTIy1GD4j7S/MkshTz89pZJSQXyGHo6XgrBxVtnddtw1PHi5+ItFs/nzlUzmmgfoUflExeOIVa8pG6I6w3oq2rUV1rkfsEzndBfVJsI+6icFlWIknZjiyNRHQKgcy5LD93oruA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fglFHq/gz1ztc44BDc/HYpcJEqB4Y6Ob8eyIV0LYKzY=;
 b=Gd36m9AfJSfYPxZox+cHesngT4rMcRSLsGHH4ncm4zzL++1XZZh9KOo9uiHkD/avUnk4tBIeppVNoSIxiID0IryevrsvlEOARXjkFfN9UVE7D+I2y4w+1gTVNfwfm6R1M+n5Zv5kJAR/IX1Aevh9W61uI7nUo409DHFZAJqZdYGzRIBejhLyXhBOP8/hP17wN/3PMHcUj9HmDy5DeUfx5BbZ5YwncR4WGGew/e0rYsLmQe4tAYSUr4L9YgG6+5MUidcaNhuHktOPZS7k+sFfoNfQWjYUMjMzbd9siRA5aOnwwh3YNpCF6My+T0cK/5OfEFEsf5qYC2NBEIhdONYKZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU4PR04MB11361.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:05:00 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:05:00 +0000
Date: Tue, 15 Dec 2026 09:04:53 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, Frank.Li@nxp.com,
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
	linux-usb@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	jun.li@nxp.com
Subject: Re: [PATCH v2 1/2] usb: dwc3: wait for the port to leave RxDetect
 before xHCI reset
Message-ID: <ayFXFS91caAzI0kk@SMW015318>
References: <20261215111009.3748103-1-xu.yang_2@oss.nxp.com>
 <20261215111009.3748103-2-xu.yang_2@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215111009.3748103-2-xu.yang_2@oss.nxp.com>
X-ClientProxiedBy: CPBP307CA0006.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::16) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU4PR04MB11361:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0f437264-8cec-4dd5-8002-555273e8f7bb
request-id: 20280557-e3b8-4635-c91e-08df5abcca38
X-MS-Office365-Filtering-Correlation-Id: 20280557-e3b8-4635-c91e-08df5abcca38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|11063799006|4143699003|22082099003|18002099003|56012099006|261022075727099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CvR/1X0u9Dl05141u1PJN05tVSKq+sFkdo+A1X5SvT/jhyzZYvzbw7U7By97pge8Od+F1uOG1oTRRTos6XxWgNI7FZu/P2rjT5fIOwQYEWmyrlSTnE5ddBCPW1LIpJlcPaHLNXVE//jeNs3EExgvYkux3LMCzj65v7KSSEE8CQwyMYUPkwF9jJ9Ll+GDrix/5eojbK6ohDDD+vouGI0Kco7ACG15iJy1sBOOAe/oDIKsH94g0aWoBHxAyvS4Lltku3BwTa1Oh27RblopGoS1/AJaMKrauLvcr21JnFTXRyOMn5N77aSl1ufVcNBFGKzKPQGYYp0QJ1lCZVYMQ1/aaDlkVD8SW0vbioxw4vbniI64viuiWj8fauyNQR0CADXn/1FxXjbjgo5tcjQ8DC4MGyIpslbZZCa8gMUcbMnoSqctKVhkdURfO8AdQAKWokOQvO9tUdcM45ORiVglKQsv0Nmi8ly8sBpQ5X4ixTXxhHnu6ByDv3vADDdfwQdljNcTK+MKMxo1sYEeTnlSP2jP9Q+e+UEeliC0wJ+ThYEvm5oYNEHgU5n7+i0ZbDz6APBeqZYT2iwnBQUoxXOEO65oBU4ZiuYLkaUGDh+gwXy+I0oDYhxeq96nQ8osJxpzidkimeinygIrmJjr1OIhhl32f92y6lw1I6YTCQtcZ43nhC0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(261022075727099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QszRDmbiGEw/PXgi7NOdsk8xOlvEq1vT6hwAs5OF+YOC3hWuYh0qr6xH6ECS?=
 =?us-ascii?Q?rHYsRIWLDVEHxc2/+AIyc9z2m1qRZD5Kgr3vy2A9osQ9MhbOs4EHcnGVeu71?=
 =?us-ascii?Q?NUO4etMbYzqwWPZaYgeP4OugPRwfSqTpuLtBDZ0Q1lEdkaFuEMD1YJOYq+32?=
 =?us-ascii?Q?KcpawpaRZl6s2w8fLPW2faNJ7DFHwh9oRlpAhGokdoZ3HyxqtshrkvcsbF/D?=
 =?us-ascii?Q?9dG+SLp1EMsUhoCbbSWREVhPhFb7NImKnXGuLAVeGQmF+2n6VuXycyv9R2yB?=
 =?us-ascii?Q?T2DkzZo2Bc7mHbujc9Lg4vjkiiQuVD0t+Cs6Mtz5Z3+JuljzRRI78WfPUllS?=
 =?us-ascii?Q?lhKMJ1ZvhMkQNIa1A/EAs3OiuVeXP1H0cU6A3y4i2i7bZA4WkAY5A84eaxwO?=
 =?us-ascii?Q?Gq13yX/iY2Lkt3mXekVqUiK5W/UYP7CzAfU4+4YEcJoqT4pev7TGnx1o1rZo?=
 =?us-ascii?Q?DGrsJC3evD1Bvez4f+RR2qkvhKp8uhNBABmFLtPkQQDRyNB9BNtaWuClQA0I?=
 =?us-ascii?Q?UEuOu4P8WtS3/hRDWiZAOzDxmwRsXwiU0K6ISaogyIS/pyzojjqsqzZulk+z?=
 =?us-ascii?Q?fRp7Vk1U3856I4e2mKhoDq8wmPiQW1IahnI/TclaEbGG3iA4Xw8rwxIxf80f?=
 =?us-ascii?Q?JQsYoR3Qwz8LqQ6rxmYqFK36EDNK4VSx4RnTa+QSnKJrVIfC2GIzwKnKpEQ4?=
 =?us-ascii?Q?c7Bo+GfdvFJBXv5O+usewvrtRvR9erAl/DzgFu6BL7edVPl7EpELkRNGQ+s9?=
 =?us-ascii?Q?2oklhC87lHkY2mVLkOUk3ezGmJCMOWbuiVUL0gNX/IYsSHq7nD6EnRZp0MTJ?=
 =?us-ascii?Q?XBf7gJTeKxjxW8sO+rTrfuJcr/bMjPzJLisQKzzxgcPJPxxSshTQtcZYBK+E?=
 =?us-ascii?Q?U2hJPm87e+zn8zrXZMa+MLyjwMb5TPPqD3V6h55tM6qD6PKkcxhwXNhnU4pH?=
 =?us-ascii?Q?KhLknoFeKMecoT8aIpdlQqANl0Lw7I2urviGiA2OI4Y8wmBsd4HvzY6VfeHG?=
 =?us-ascii?Q?exe8nqdXDreMDeOV4Xc3wROdMvsSghTGm8DmjFHuvmgHi0VFuUWwtSCBPNno?=
 =?us-ascii?Q?YDaQsSHU6PYFqyAylSCTQR0gEA06ZblNIb4yQ7MUB64e1Rft0UDHHBTJaCMr?=
 =?us-ascii?Q?b7BO1ncxLIto0Az8zD6ab00R95/hNTiFO+yjhLtxRkSBUN+6MiCnAML0YDZJ?=
 =?us-ascii?Q?wiPxdA+gtHqtGxlHpaTwddEGnF9RXKLUzp8CdHQM4yih40ULFP11gpVgiqHW?=
 =?us-ascii?Q?ZAxCN2Ep3X1GNeE6vwH7FPOlMNiPt75t27rMHM0q1HTnlDTzUIithIbsqhiN?=
 =?us-ascii?Q?ay5Iwo6jzecpl5PEvJ+BUQTYwVgQwzCQVbYN3HsFHQFoEtncQ7oVYbrAmz1b?=
 =?us-ascii?Q?RIEiumlwKpxF2Rgs7tKwPDURrJwiLnhWOO8Q/obQ6pHmbLf3D6ZwUzEVkyKG?=
 =?us-ascii?Q?YkaxYqHIZSq40Zh2SuJOnpByWkbKZ4fbPJgzsVQAAoBzRydRCx6XlpRdSp9Y?=
 =?us-ascii?Q?P5zk/O4qBS+0+xzFUajmFmL7C/pxm1kuKPmUSy6FbFGjB2yLSrNX9Rb0tEVi?=
 =?us-ascii?Q?MAVdS5EGnmHHCaPvWXyvJwHdICkErr9zX+WfmLMVD6us4JD3Y7+VvHf7doPz?=
 =?us-ascii?Q?/GfDVdLYjYMB8oKpf6OVIEQpYL7/LXALFbPFGKuIhaFIrfYmp0bSXbONiq42?=
 =?us-ascii?Q?xcFKzcfc7f2RB74RK0f2pG18tnaYbDuu1Nu1wYQ3hXQmrFAdPpLUGt4itWxH?=
 =?us-ascii?Q?9pE/ESPXKaS+0NSyKQOUfnpZZP/5vNadYR72yfhpnUEIgs/iTWkt?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20280557-e3b8-4635-c91e-08df5abcca38
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:05:00.5473
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /A6bMdXANdHTsPPRLlM9aqNmQScbLwjrNBsXqWmHx39gR3HxBzQxFraIAdc4UmPZlKn2pKhlgEYD21ktYpSIQ6wBBe5ilLjSPLeFl2I9GL8rDRI5Uwa9AZHZMEkF5agc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11361

On Tue, Dec 15, 2026 at 07:10:08PM +0800, Xu Yang wrote:
> From: Xu Yang <xu.yang_2@nxp.com>
>
> When the host controller loses power during system suspend, the port
> state is not retained. After power is restored, the port starts in the
> Disconnected (RxDetect) state instead of its previous Enabled (U3)
> state.
>
> After the controller is switched back to host mode, testing on an i.MX8/9
> SoC shows that it takes about 2 ms for the port to leave RxDetect and
> enter Polling. If xHCI is reset while the port is still in RxDetect, the
> port does not issue a Warm Reset.
>
> This prevents the link from recovering because the USB3 device may
> still be in U3. Once the port enters Polling, it sends LFPS.Polling, but
> the device does not respond as expected. After three Polling attempts,
> each taking about 360 ms (tPollingLFPSTimeout), the controller reports
> the device as disconnected.
>
> If xHCI is reset after the port has entered Polling, the port issues a
> Warm Reset and the link recovers quickly after the device responds.
>
> Add a 2 ms delay through the xHCI resume quirk before resetting xHCI.
> This allows the port to leave RxDetect so that a Warm Reset can be
> issued, avoiding an unnecessary device disconnect during system
> resume.
>
> Signed-off-by: Xu Yang <xu.yang_2@nxp.com>
>
> ---
> Changes in v2:
>  - rebase to latest usb-testing branch
>  - Add it to newly added dwc3_xhci_resume_quirk()
> ---
>  drivers/usb/dwc3/host.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
> index 8c38b1119198..4e9278364ee6 100644
> --- a/drivers/usb/dwc3/host.c
> +++ b/drivers/usb/dwc3/host.c
> @@ -83,6 +83,16 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
>  	hcd_to_xhci_priv(hcd)->power_lost = dwc->xhci_power_lost;
>  	dwc->xhci_power_lost = 0;
>
> +	if (!device_may_wakeup(dwc->dev) || dwc->needs_full_reinit) {
> +		/*
> +		 * The port needs some time to leave RxDetect after host mode
> +		 * is restored. Delay the xHCI reset until the port can enter
> +		 * Polling, allowing a Warm Reset to recover the USB3 link.
> +		 * The following value is tested with i.MX8/9 Soc.
> +		 */
> +		usleep_range(2000, 2500);

fsleep(), any register read to check RxDetect?

Frank

> +	}
> +
>  	return 0;
>  }
>
> --
> 2.34.1
>
>
