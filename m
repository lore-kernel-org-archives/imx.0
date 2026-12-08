Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748503;
	b=BQZB5DOmEfCAV5LgPYobO5mCBbTAOlj3PcG4Dc92xPKU7cJiIaXsQBSsdvPmiktH9hKn
	 aKj9yx4D7dM0oJa+0FplGTfFx6/MQzyVOVxRlyPnsvv+2E8mSHqDT2AVwhI87y+SIr3yT
	 GEe3pLAtAc8TLBcB2f/2n5ErufN+dVCVu9vbrMYDzUS0VsAGjT0Xz4u4w+U90q8DEADZ0
	 csteeWXthCYsh5Ob8jBxAOu8c+nPSsll+qHxFUua4VtVFiKcSi5hRZCoW4/YWRsLbjwCv
	 odXs2xohnqjxAQWkfYulU+sVnouLoW6j67yWuYhP0EcL6UMabRJJIYGy9S7GbAdPZ/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748503;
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
	bh=8ra4+zon1DDU7B29u1UVUaVOrL8hjbHcuzyysnU4iT0=;
	b=ijIbHu0IeXvxcUoDIMmgwDrXsIepqqC8euvW9W8Qcrcf9Zr2HIa7bgr8xSFY6SjliC04
	 HbwDD8301A6yxym06/CgOjt9yelhSYB2NvngnP4mX7VsM9pDXPq9HUWL0yW77t983qjql
	 hDa0qpFyOJAsvIyAKE0nVQi9Pt+bL4/TIr2nXRFP+w7vytSTMse/hR6d9km493dHsHjEn
	 juE/GDGCbL0uWH1aN3ctqv4If7SoFM31Fs4hOL0dYt3kJ9wr4U/BBU0nN4iLOqDQtysWP
	 L2eI3LeElRvGAdFgzQ73rE3ojGz4qYDvjSEnzMLPUp1W/dYiY++hyPYTe2MW4YrnmoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ws0Jelzk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.9
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011009.outbound.protection.outlook.com [40.107.130.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43091606A32D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 16:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43091606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ws0Jelzk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YL8ky7UbpdQ5SmjGzpyrxNd5+faQcdEruEmdypjakk4GO59oPtHX+TDZD0DmMSU6ywu2Pc9psrgAkVE6Bd0egMxjeMGfe4ph/UH58+5wXr/PqOW4o44IQSBBScaFRqHzUsTl8cQVLVu6Zn7KzIpJI+eBDWPx6psvYb+8eNAM1WU+D3idt8plpCCIGpas/b//ItnBix6RnNKwR40T9KnLrYouQW5rMYNkARTZO1nyW/Dw/hyNrCqmcHa9zTAnbRI5JHT1dnVe58/ntQbyNpCMaQJvxOcnN9AcffRMFOidSseSGvhb0hozX4cmUzDiDXbNnfM62Fzsq6dzS4qcQUUliw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8ra4+zon1DDU7B29u1UVUaVOrL8hjbHcuzyysnU4iT0=;
 b=QYygP4QH/gs9hljvuFW0IFlL0ppOoZK1jImfPfJP4Ge02631lRRxM+Pw/ZE8B9EamfLgGcMuRw9g/yED12kTNX3D/SyoQUUg1kejo+teRdRxmgu7DXZrbjJzyzFjV9iZa08wpRxFvb9rUl7pppl3XZve34UFTiUa3WzrSfYejuzTZbvilDSZzSQy7j4+WkjkPhyMdaKW5ZBVD5hWuIi+K4D47UalhCLDFG+MDxfSaEIKOMJOoQwfIqoFgvvFjEsY2kZ6nvxwIxC1NiC50LnkUrXT/rfMD1qk2xfOuhyxtOeIGG89jivh8We1RoDjEFZi9WHWnjP0uxqjBM7b4rsN5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8ra4+zon1DDU7B29u1UVUaVOrL8hjbHcuzyysnU4iT0=;
 b=ws0Jelzkwh2VihFkh73Ud0gaVQJeXLW8bivePTfNx1p4p+xnLory4h7wOcHrLpVcLEhA32ABpvJLhp6xOD1jf06IKJisJP3d8xtetNvVFuV6SUuzK6ifNQvP9PW6WtEmGW/caRoPO3n6jVZbMptsbmiQ02VKt7Ku5TCuHG0Zp68D00TPdOqc3sIYq25Yf8HZGLkRnt8KejLiKQxkMEd9PQAKcYiEfEOfgsYCSs8tc3ueCe9Nw8+NIkS+d9r62zY1hu3GqfclG7KoYBayPjM3PiFzf2X+eV5Gl+BAaX5Tq7qCn+6HVxB1QlVcVCW0EU081O0HrTOIqoPwqhcCJh5E1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBAPR04MB7413.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 16:48:19 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:48:18 +0000
Date: Tue, 8 Dec 2026 10:48:06 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Nas Chung <nas.chung@chipsnmedia.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>, linux-media@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	lafley.kim@chipsnmedia.com
Subject: Re: [PATCH v9 10/11] arm64: dts: imx95: Add video codec node
Message-ID: <axg0xqk8Tkt_v9gu@SMW015318>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <de4ae69d795ebae649254e9778b52ed3860b358c.1796632836.git.nas.chung@chipsnmedia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <de4ae69d795ebae649254e9778b52ed3860b358c.1796632836.git.nas.chung@chipsnmedia.com>
X-ClientProxiedBy: PH8P222CA0006.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:2d7::22) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBAPR04MB7413:EE_
X-MS-PublicTrafficType: Email
client-request-id: 825f5f18-d712-4203-967c-4fbedb028df6
request-id: 25093573-b883-4a1b-eba1-08df554b0fd9
X-MS-Office365-Filtering-Correlation-Id: 25093573-b883-4a1b-eba1-08df554b0fd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|19092799006|376014|7416014|23010399003|18002099003|22082099003|261102123227099003|10067099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261009223027099003|261021121427099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	9rjyhASuPkJDMfz5OzZrwdcdxmk4ETwungwryP+6RQjQbY+NhGDuE5dAz4VjyiFyo2ORJqHb2N92vTL6oj5xmFWZgX8X+ZKYFRD2atu0l5RwlaUIVZXsMnjyy8xvVPIGEVev9wU4YFhpcAzn/AVpdXMu8romx0mg766RbtYOSlh+GOQ5nFutLtopLfSIBk+Wf+1SUb/ylyCoYLdNYjiQgmbz36ilub3ScFy44us6iTXFSKjnXVBex71r5AiT4MFX0SNjScA/IIpGjdMwgDK5C1nCI+3UOxeXwLL5F0r9k2uDWzAnvN8OeyKgE2elRTRa3eX+3PowFP3GUQmSGmUiJYLS+K9MRy24YfjhNOegHgIMnxc9ogtjJjoACyXZ8Nb7ExNbmT4nX+rGG3OSms5PXI19y+kRg7vj34523zPj9BxLVOqZhNF7Mg/Sp2m0Y4Q9RAlT4zWQMoi6KVR5r+Z08qWA+OdIAFM84FCCv/uLmNOfCsWPjlvcAqStr2DdAZX1RWUy3jdcEd/JyJqrZQyCSUDzYrMGDbCX/FFyGDbpHhK//08dL0lIERMkTNMfHinbBRSbAMafHKR/1nAp49H7LRmvZ1YKnSRPd7qANNleF4exd28XjDnyxVCBRugZO5TLX19OpsOozah6M3AvntbksfsYEYTZ66aON4EAib62cFQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(19092799006)(376014)(7416014)(23010399003)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261009223027099003)(261021121427099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5qW9H+5jFsA0LHOpA2MeaU+fhizDWZIiYWcmBu63KEv4+pZGsIMMS3PfnFh0?=
 =?us-ascii?Q?E3twqIWev6t8Dvaav+7aFQEEjRRgrK/C9nMK9b7fkDnPkVkoRqt3Rn9wvCr4?=
 =?us-ascii?Q?g5Ee4vP1VVEPQKky4m4LAA2KIII3HNhU5FroJxFDtgVR+SwpJI43ken9CR4k?=
 =?us-ascii?Q?cLfN8CIgZS9vNQ1ezSwCyACsi8D7PLI4HQ3Q+ruy7h4ofqIlYKNWhgP8HlHb?=
 =?us-ascii?Q?nYTCX8uT8UY6997gyJKtnQapyoJKG7NIHSJo+N2MjGfc4gjDMJSDFBe81wjJ?=
 =?us-ascii?Q?8IMIdlM4ymEuc8Ae+I66Txouby/x9pSqSxOyF4DE5uKJCpobmjJGl+l9gqB/?=
 =?us-ascii?Q?YVeBcFsdyx4b0dnEj3Di9GvrUinEd1EqCVJSRpI+xIUvqxaQaw+CTLu1IMzH?=
 =?us-ascii?Q?xkahAW2nB/LFuCTF2WCe6qnTvqF4pwAeWCmG99YTWoAJkVojRV1AZTzfGyVI?=
 =?us-ascii?Q?Vn2Zo1dELyraveUZs1FkiNkBm2bnz0JRB1GaUPu4XLSLtwJLQDH1vkxoODqz?=
 =?us-ascii?Q?OeuN1uczEMDPWQ7jgHOp0HywFZ6YJO6Rwara+Ar6shaA7pFg9Ok7Zk3OSLhW?=
 =?us-ascii?Q?ic7ipkkkKn9vMkunzu/lcqt4wF97dwNG2IlVCzv9Q4kQATCow6VF2Yg0t7/F?=
 =?us-ascii?Q?bxww5CO9YZXXT9s3c7uZ6AR2dVtYcHbHPvJakwNsNRjac8bot7H22fw1Jkdl?=
 =?us-ascii?Q?W6xZcw2Bi7lFcc3sYI4tMAonTrCJi1zYIDlzxeJiDIVA2rk1tOZLZ3BkhnJJ?=
 =?us-ascii?Q?yenS5KiDvIOCiJvgJdLjQJ08nmwLEH59FLCR59eT/X2PFQxVOig+PUVHvrAW?=
 =?us-ascii?Q?b9/8312i+fhlso4juxQDFx10sdzMT+Bgs/qrHvrWgnVFngP2mH3ZKZjj59HR?=
 =?us-ascii?Q?W2Iu5f0QHK/jWnRZ7aR/Eu12B/rKqidWaezyzprnI5wRRtHPHI4zSIW8twhP?=
 =?us-ascii?Q?iJeuNen8onkDe0M1xujnQknEPxxY1n9r5sX6O7eCdX3tiDbrnQk/7I6lKPJA?=
 =?us-ascii?Q?IisWgsYdTRphSJrkS2ICU4yRo0vCmIiIwTdEozQ45dtcUv2n2BN637eCI9oe?=
 =?us-ascii?Q?J0KIg2W2kjeIDzaT4Ios9uHvMEbtvFJMw7+1lUlV+8CwPRcOVlVU7NUZxqW0?=
 =?us-ascii?Q?QnlxJZVv2djLUjb3PLNisstnq3D2fjRAXkjsdbOkuy7kgBsUs8uMjASUI04C?=
 =?us-ascii?Q?79/nCyKEodTpvfDFuPquSQo15yy6m354IidugeMpEJRekLSJgcuWAdKB+sEw?=
 =?us-ascii?Q?Q7BAg0OzO5wu34sBxCMMo0jVARIgSPR+oFjlCjTdMmrERlUEax00UK22rCVs?=
 =?us-ascii?Q?xYxgnaRocUnpIM0ePa2kpp3Peh0teqAIZUGqlYeTAxZigLwAXu3SNU/dEzlr?=
 =?us-ascii?Q?uDDdsEuf1bMUcaqH0UGQ1bFXS+NxLODQb5fFRF4p8oA/fo6Ir/ga+26ARtAH?=
 =?us-ascii?Q?DfFGtRVeKmX1dM42mnRkGqrk6LhiROw9nI4lngdLDdmVGVovmpYzMDL1ol7E?=
 =?us-ascii?Q?p6gSH3aYJQsQPdWS8d6KuTHSEK0Nqay2qyuAXG6N6NrWNw9+2bmgut7bSdMT?=
 =?us-ascii?Q?YlxoANzN9DMY78wlwTygrt6GBALnl7ArlrPoAVeNxIbyaYBMgZjgq6VwnJbU?=
 =?us-ascii?Q?ob7G5tvvHl4HdtvIBoVfe4PFOakMDNgPCrRzL9176bfEJYmZ+442v5Ze00Rh?=
 =?us-ascii?Q?P58rxPASnBU6VVz6ppAwmLtonGuGWotizC9fF1dzha57d1VZVXcLIBTAoZVh?=
 =?us-ascii?Q?yA3eNnYhSVED3iD5k/m0rlbvOJgveu+V8wUlE6fPUs+b+E5iv3Zd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 25093573-b883-4a1b-eba1-08df554b0fd9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:48:18.8963
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rd84cb0Oe/bfu0IbZoOt0/fIlLHD+PTUjSRsElaW5FpLfdvl7ThJ4Bzd2HEjwFIJeBT40hloE02a70K82eVH8Kvc0n66oe4+krjYPFc5T+iWntlPdrTwU8m1r1b98I4L
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7413

On Tue, Dec 08, 2026 at 09:43:22AM +0900, Nas Chung wrote:
> Add the Chips&Media Wave633 video codec node. It has a control region
> and four interface regions, each with its own interrupt. Keep it
> disabled; boards enable it and provide the reserved memory for the
> firmware code.
>
> Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  arch/arm64/boot/dts/freescale/imx95.dtsi | 37 ++++++++++++++++++++++++
>  1 file changed, 37 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/imx95.dtsi b/arch/arm64/boot/dts/freescale/imx95.dtsi
> index d20c2498b9aa..b6323e527ab7 100644
> --- a/arch/arm64/boot/dts/freescale/imx95.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx95.dtsi
> @@ -2139,6 +2139,43 @@ vpu_blk_ctrl: clock-controller@4c410000 {
>  			assigned-clock-rates = <133333333>, <667000000>, <500000000>;
>  		};
>
> +		vpu: video-codec@4c4c0000 {
> +			compatible = "nxp,imx95-vpu";
> +			reg = <0x0 0x4c4c0000 0x0 0x10000>;
> +			clocks = <&scmi_clk IMX95_CLK_VPU>,
> +				 <&vpu_blk_ctrl IMX95_CLK_VPUBLK_WAVE>;
> +			clock-names = "core", "vpublk";
> +			power-domains = <&scmi_devpd IMX95_PD_VPU>,
> +					<&scmi_perf IMX95_PERF_VPU>;
> +			power-domain-names = "vpu", "perf";
> +			sram = <&sram1>;
> +			#cooling-cells = <2>;
> +			#address-cells = <2>;
> +			#size-cells = <2>;
> +			ranges;
> +			status = "disabled";
> +
> +			interface@4c480000 {
> +				reg = <0x0 0x4c480000 0x0 0x10000>;
> +				interrupts = <GIC_SPI 299 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +
> +			interface@4c490000 {
> +				reg = <0x0 0x4c490000 0x0 0x10000>;
> +				interrupts = <GIC_SPI 300 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +
> +			interface@4c4a0000 {
> +				reg = <0x0 0x4c4a0000 0x0 0x10000>;
> +				interrupts = <GIC_SPI 301 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +
> +			interface@4c4b0000 {
> +				reg = <0x0 0x4c4b0000 0x0 0x10000>;
> +				interrupts = <GIC_SPI 302 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +		};
> +
>  		jpegdec: jpegdec@4c500000 {
>  			compatible = "nxp,imx95-jpgdec", "nxp,imx8qxp-jpgdec";
>  			reg = <0x0 0x4C500000 0x0 0x00050000>;
> --
> 2.53.0
>
>
