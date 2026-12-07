Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796673847;
	b=GODcfUISICusENN0z7ybGJzFWdASgZtuorxnioIL0qtJhBVXT+I5WuWm5EOagOLqmxTw
	 qZ1umr1ldc7egb/LaORYicK6YbxZG+n+gIvrMjYSulf9dU3U0Bnb84nwin0Ux2P5jllP3
	 BsnvJvwP6IbG2n4XgjjCL8HKyfnHySDBZTceRjHWaixXmAlABtVNvFWOQy/qOonUgNaSg
	 jc5pgebkZ4jDLQNlWsmAqzLNJZCX4QiWbkCgDXujNqyA7Ok7F9vPNkF2qWS8jA6c6qUY1
	 gtOFvQw/NvyVkP26RvYjPhyfh6KvR8XNydtCXAIRjjxAIm7vpH5cZs3/jpflV3GzT9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673847;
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
	bh=J8H0ZhFd5p+i++1E4XFBxMGhgJmzNo30AKaKk+VfmWM=;
	b=p9BjqgPdyRiEaPCo1GfNsj6mPBqBMRQhsLFJcqbE7wePgIPoks7LN617OWFh66GOQ/7n
	 hxN37LIIg9r98spx8BMFXUApf0n4LJwjEoT7nwDgAyRwXJMApqaYSlB+zVF1gqpU6cUAE
	 PfOWovwYx8E1R5SouNBSc6Shh0z8N1xoIt02JK9/Ys3JOfQWkg08ngQJwd/V3V+A0rVZ3
	 oFi2bnO8pr3RMJC7LlhRb9Izoz0tKwzSkfE8fUkHOE4YAGZwRe8EjshcoEAxcU5M8nHew
	 MMATYoLJX0YaADttA8ujfdpk/rNy1XGt/16qbApghOYLCX2xjeonUKFsGqD5pmdeo6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="FRlTm/21";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.37
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011037.outbound.protection.outlook.com [40.107.130.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87371606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 20:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87371606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FRlTm/21
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mms+/01x2zPHjC9ovbqpCqNsSiFu1u9SvAZ34wHnmYKaIywcjaNCuSXv1zrauGicdz61VPXX+2kxwWKtmJhJeq0P0WVhn3nDXVt+Jmy55F5aRdG82z37k3mmLcrHD5O2buLE/tnrOLO+9OrmKXN5Y7wq1uoFJojQ8gcOOb53bIoYeyBKaxmqFhYufB1KjFcR/ouEvZXx0LYMLGm3mk64WTdcM+1njIWmh56dykbKaB4tHEeMGM2ec1vVeQ8JKQTHorMhvnsNGC/VjmTZvIPIe24WaFynb+WfbMe589v/b0Xe1hvEeA3od8kK6pl2KSq91vCy7zurzqlD1xmUi6ihAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J8H0ZhFd5p+i++1E4XFBxMGhgJmzNo30AKaKk+VfmWM=;
 b=b3tbkt+T6Io+dUEUbJZhRVObH1TdGKJ4sJFU9dc05nhAazmFImy3KIcBo7XYJR393u8C7n4U1lFz2dKahG8Gx3VjMI7j6wMKetKrrIIukZ3DrcHFs+4QtkJjoBQHZXZ6AjgQfJqNf+KMueieqsnoLP+/TJpWkOzd4WVOvPAgEFaQ/kX5KDoZ1WyB6O0B2RvYQbxRY3DOf4Q7t+XxVoqX566VTlHnyiohvkAax3ElFPC2aDttehCOflDd0dHjzAzJDbmMPixKSroLCXHHW7Zq6zWuIbm1tY+M+NC+SPwAvfQbzkAxH/q4EDBTJljv9baLiF28oVwO9dc/aklxNjxD7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J8H0ZhFd5p+i++1E4XFBxMGhgJmzNo30AKaKk+VfmWM=;
 b=FRlTm/21humiCmsL5G5yJuxp6njpVSvIODzezoZQuKhaeLNGKJw7kDwqBaZNhQG+2fcz9kVjAAQ3nowN6ocsJLuNZDLxsMtKlgknDIjmgJa1Uppkpg8x1vO7F4ZXsekOF2or23hcTeyb33FCmvoXETJgrC357+wSJs1Idfql6grWqZ/Uupr+w1pjuvxoEUcqZKYcolkDlULSrvEylZbgW8AXWXrICODYOMGCdB8ld9dMnmeW3q5hYFVsp73UbNglyFrSkaAom1eCVfRVioCUFxFq6Puv/eXRlcbCSxI/LUtYxvzu2oLLQNRdae0pHSaO2fHb87vMjbhpULLyCNLikg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8454.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 20:04:03 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:04:03 +0000
Date: Mon, 7 Dec 2026 14:03:54 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Frank.Li@nxp.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented
 'gp-gpios'
Message-ID: <axcRKv8CICV28Zgz@SMW015318>
References: <20261207193010.158276-1-festevam@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207193010.158276-1-festevam@gmail.com>
X-ClientProxiedBy: PH7P222CA0018.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:33a::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8454:EE_
X-MS-PublicTrafficType: Email
client-request-id: 917c80e6-ce94-4884-9aee-0c0a1bbada2a
request-id: f0508307-4eb2-4e73-4e69-08df549d3dbe
X-MS-Office365-Filtering-Correlation-Id: f0508307-4eb2-4e73-4e69-08df549d3dbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|18002099003|22082099003|261028144727099003|10067099003|56012099006|261026121527099003|261026140227099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	7gqvGe8fgLfYDxvNj3dwh9DgTjCC+jULfVUUxlKvj+vaaS1058t0Zvih6SXJPtTeu40qJuLWtJQfhBi74YKEKzVXjEyVu0vjWKH4pTvu90AAFkIdNsJaMBBhMLyl/MO++Hs+XOCG7le8vyxmjU9SdxNEZ2JzmoNLyoBlfiGgfmTvEL/Go8SojLKxgNr2dOxyLjBv7z74GwQ52/ls8oZRlZz3k+jp2g0XIc3at3fsDxJLs5/adbo78QrnGVSHYmZvZtUteZnNkQV2rC/YvKmY75Dho+EDCITJyfIm+qJZxKQmY5D3qtcjw32Kzvjn1opplSacEiECDDzvwSYXfmixxewhkJ5b8PyWlQCUVPMrjxtbValyDI9rQSLuyWaUMYzii3i2ONsVr+MTu07zrdFkzrvTyIyaHGBhhLrJmqiS0VJ+4lFsab3v3p0aNfnuM4gTNRYnzHBc59tshsjtUsxezSB1dPoxcxRGbVljGsi89e6oXvjWVJTBdX+24HBO5hZzx74w0348ebMQPNHr7NFZMPw8teLVN2U7fFl7tYCvgonMI14vA8eJ9oojZCQSpIbWAjglwcAkh3eLZyx0bcZUssVR1Qoaj4midvSxF2CijHHaVzHehJdbCtsSbZek+b+U2tRFHDueKIAE6sv6TGovHn6RsT+eLV9eFEVHDa3/9h8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6VB5Q60ceSyRgDFS1BYrqSLgkh2D6eryOdUtFTk+/G8aDStQp2iihrACdOYl?=
 =?us-ascii?Q?xWCK8sNYPzsEhIe9nNKlPBAZWQkQEIeID15zpbNr93cWpzgvgGyDDrgbwpzK?=
 =?us-ascii?Q?X2seRaw7DiQIlLObZGVBHj5ZAzkagwuGFe9FI4R0vBF7QTgNlDPhKcgXXf5w?=
 =?us-ascii?Q?JijrEuhnwjvRIxxIQ+/dteFmI+HYf/HtTI2BgsQ/mgO4wISB60qEtPQRsl1c?=
 =?us-ascii?Q?VMK7UFgvZ5LgY4ueKrIcHQPer7CuzKH6gVVF8c3OgZXrwUNFOXK3plQIUksF?=
 =?us-ascii?Q?Adh5oV1n25WdmZWob66xYtPMpc9bEO7wgiu6urZqpFVB9hOa/YHsYcfIBmBT?=
 =?us-ascii?Q?2iLVHLJpuH3bfxxxa94xAr5rSTA8Z3XoGaixoKRnxgXYiNHDjayDG1Q2QlvT?=
 =?us-ascii?Q?NReIsqfwYd3oIGeaMAY+ysSTNvCtNxkUvTzcYzFMT4wJFkggKn9cGeB60vRH?=
 =?us-ascii?Q?ryGyMoB3Qmw1io0zqk3rYXqeMvw5YAxOSr9m5eqvP4KvUMAklU9QYSquee8G?=
 =?us-ascii?Q?NNHeplGrPtxUq9cIqQQSx6VWUce7qelAwtrRehZWgaN5lj7sdzL69F/nayQC?=
 =?us-ascii?Q?e5LVCkUtQR533h2mxcCDDI1iuGdeWxsFGOvx9RFgrRHNtrhxL4VB5qxey5MW?=
 =?us-ascii?Q?hNso1Co//DolZS/VEb7QfeApQo8suorGjs4LJ53AYg1YGJm/0LYIQg+RquoS?=
 =?us-ascii?Q?0x1yOy2p3UblaviKE6UMcQ1xGlKaJaMXYibo045ygm2z8AucJ5QR6BD0ZMOo?=
 =?us-ascii?Q?GmbRQHOw78O9MdTk9sVeNjEvQQfSwPSFyEfFzHxfMajWYRgn+WkgcsGdU4a/?=
 =?us-ascii?Q?/hHyF/+1rlnU4FFNVGNoFQ7udMUqzEOfnpMvxOvMspHINUj39ZABTzW1yVL/?=
 =?us-ascii?Q?zb+nsOuGIBlw2DfpmE5duVD9ST9R1zB/vqrKNjLywKblqlNUD3pBVP02Eo9Y?=
 =?us-ascii?Q?ODMy9w8vy4cdpxn9+cGfYW5r3keKVp6kD52X0At6+vVszdnZKXee3hvtimj4?=
 =?us-ascii?Q?Vfm53sBB7M1yYpiafl+E94wYLBHS0KUGq0CsHkYGtIzfCrfni1CaXNKWMBTb?=
 =?us-ascii?Q?3zwEm2OfNO+7+9TpgFQz4IhbCXw1io0bYtbr49pnySnykecxYIuUD/JI/SUu?=
 =?us-ascii?Q?xxtNkEHAMvFdEnQ+qczf8SfDOxug+75NjbxXWmkUni/OMad1f5lG1Y5dj7SK?=
 =?us-ascii?Q?gyGyaONCksiDW2BjFjD2GbtB47BtulWk33FJEFrQ66pCmdJL/9uv7Zf32zp6?=
 =?us-ascii?Q?ZAOLr+E2e36HJOxR2b7XPoLhQK3LuzOwzP2urF2HPW8foEv7Fqe8rL/P4g4i?=
 =?us-ascii?Q?1+MpjEvSSaOOvbGknQa5ZuZ7XQXMpp0qHBsCeP4veqcJDxlSIIke1EGi1yID?=
 =?us-ascii?Q?c0XpJg6F4fuosLycayX5RgjUhMHa+2flfomVzfqT0eYSQCq5tg4wqsBcPUSQ?=
 =?us-ascii?Q?c+oB3OaX9aBhRsvRCS4/DeYdNOyW7dLcaUCE1VNjRLA18yWNDIQ7VTtsaN2X?=
 =?us-ascii?Q?9d/O/pSixlguzK15QrUG9qqcK63nR+iBi0Vs23XyI7oTuDR3BpL5iTDFFZoS?=
 =?us-ascii?Q?XsmsKDarjgVGCI3PoSTg5K3qQptlOXjP3pp98f1tia8asPBHBtkvrJRxIESY?=
 =?us-ascii?Q?OlZEy3MlSaWYm87N4TzNqcdGApsJ83wE9BMBDdFykKnrXgRicIJISlFivdem?=
 =?us-ascii?Q?VG44PM0TaXp0QaRz0SKomSdO5mZ3vT0PBxoGfexYFpe8vLCS0Z90RDkwC/ME?=
 =?us-ascii?Q?OHaVqXmAanfffQxUQCs+Nv0dooVvt3zSnE452OBRnqu1awks8tuL?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0508307-4eb2-4e73-4e69-08df549d3dbe
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:04:03.4447
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XEgvJAV+O+RNodYhhxdYKZyzbbB2bKZZ3n+BEs37DxdpjUXMlqjkPOOhfCkFTp4eJJ53TYbCZV/k/c0iBmP8io/ZskL7dT3bsjXA/a+FwFiT0VF7kmsuZOpFnp8fQyqD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8454

On Mon, Dec 07, 2026 at 04:30:10PM -0300, Fabio Estevam wrote:
> The 'gp-gpios' property is not document in ovti,ov5642.yaml.
>
> Remove it to avoid the following dt-schema warning:
>
> 'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'
>
> Signed-off-by: Fabio Estevam <festevam@gmail.com>
> ---
>  arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> index 308db8af7371..a94428e3c25f 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> @@ -366,7 +366,6 @@ ov5642: camera@42 {
>  		reg = <0x42>;
>  		reset-gpios = <&gpio1 8 GPIO_ACTIVE_LOW>;
>  		powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_HIGH>;
> -		gp-gpios = <&gpio1 16 GPIO_ACTIVE_HIGH>;

Actaully, I want to remove it long time ago. But I am not sure that
gpio1 16 control what. GPIO1_16 connect to PIN33 of J5. But I have not
found camera module's schemetic.

according to datasheet of ov5642

F9 GPIO0 I/O GPIO port 0 / AFC port 0
F10 GPIO1 I/O GPIO port 1 / AFC port 1

Most likely connect to F9.

So I think it'd better fix binding to allow control F9/F10, even through
driver have not used yet.

Frank

>  		status = "disabled";
>
>  		port {
> --
> 2.43.0
>
>
