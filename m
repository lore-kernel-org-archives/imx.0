Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748578;
	b=T7rHOavJkdtSb03RICBQcmq6eiQ0z79YdagNU4Yh0SteugGYff9PFkNXKKgFb8F4NoEG
	 /29oLBj2PzywF8bsef7hgvdt0HaOv8fhE9Y/sPaRMN0npTFj/FHuMp//6gAK+9bROVxQR
	 AZb7WkCC88VefMtps5Y5kD9bKure16lMBYvXlTseha8nLdr7a4KMzu0z5xOPVlhrzL6Ww
	 dscGQFlU0hT47MVLy18bxBtIRGNPNPm+78VSojUQF13/6mIXMxuixPy4irVHpWVEfS5Sg
	 P9IaE14VfqJvgze8C+m/KHXJD0+lmslrHu1FDx+aiRzJrI5nfSWZ+NcZs/3R9mQ/zkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748578;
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
	bh=LQaG9Jl8YRoP9ZHyMOurbgdmFwqA7uyZwQHBOJ7fY1E=;
	b=pnF/RiIv/4RUQVpOfitZR2UV3XngRmsTC29DOsnJTF39bBsQsJGx9bJY8krgnLc0q/P2
	 Vxl+x+ikslKaHHpjJ0dyzEt0/mTYQc9tOlHLZeb//24aonqLsq2Vor4Z8APC5ogkKG6aC
	 fxXuPl5T+g2TLvKiazcfdVKYJMgpJ8KRmnElmZCFpuntlqaT4SFMLe+VxcZL0FKEsFo57
	 IIet8JwDN6baIMHV8gda9JgAx6zKJdZtACdrs+4M//Ekn5nUsVtYu5WBb6N22GtW5fm8w
	 RLszNvVYKLsnzBoCvoPqVqjv2/Xg4hvxiimx4Fz8cN7UqkmK+x6PvR4cOBTqtE01VlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="v/1vW7VT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.67
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010067.outbound.protection.outlook.com [52.101.69.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01912606A330
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 16:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01912606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=v/1vW7VT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HlEjC9qtkDbPyrrXKUAxINzqxSdh2tKHzzz7VPUBjS3vPdQ5obVLxkOA5TVZktpHqt7EoPrb/8n4aTw+/1UvNi1v2QyscCkTZs5VdawlU9sA+395neCufiiO4f6nOSIDZ1qeJX4hfcy92jVhQMmta+49dLfLHuQBrOjoqPjQW3+k8OYyHSAnDfH+EgTN4GIN04f5zNie2qNHafAkfCBTvI4wc5XiVcQSeUNoB2d4LVzLRDXYU7l5l22A9vONyCDuePNk8xhIRKT7aneGjseJVtBmc/iC6aenW5VY+Esol2rfeqpReiFa+f2obpMW1ZwTRlkGSv/UfL2+Wb3eJXfXHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LQaG9Jl8YRoP9ZHyMOurbgdmFwqA7uyZwQHBOJ7fY1E=;
 b=d1RjZNMUq8X0GOEvnkhZv3TCPDfB7Q5rhK6hbRn+8BUaBRIDYElxNkJTNASv6WMmz+PgyaAsSNcMhs/5hdgSubpuVz/X/Vn6B6gMgdRTMSSMgwi6Yxsm11p/RuCpYqHGT1w1ok7XfcR/75+4F03lOLMmK1CioX/oH1EOxbdN3ihK/yd0T9XqX/nbESo6UI9qdp2hvV+TOl88HsqddhYuGuCUnUUMAHIOb5kfEg7LY4yMrGyPUtmfPXVvwdgys1tzP9TviOPpVDRrIUgtsahVRe/OShIzRFcy4vgiSnKaXjFiXBkj05gozWTo3p2g8AE9HCjxDUTYLWRUAyqCiNECtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LQaG9Jl8YRoP9ZHyMOurbgdmFwqA7uyZwQHBOJ7fY1E=;
 b=v/1vW7VTAdLSPi3yEtfIPIQeZ40lUSyUJVjQ0GG6foEWbeFyudv3FnOClKkn/Tr2bg676CHXSoMzt8+oGt0r/wkO4NWpSZYX1cqnNvDJi2crLPvombHYvRvXCpOhEG4aJ7gk7mjWZ5W9GyaFfndVyAyXoKg+JWzUNuwWPNndirCmIdXFFiSgy5luRJNbfUHXz3tVNmrKr1uhgu3mumelmmdFV4wFlP6B/jiympfDtPuizASnOckV/vCDSZeaP8B3yeO2LQ1ALef6RTGdxd8cAbvsCuRhbzJRRK7OpS1qFmYtyOhT/hpndpvIx3/esYZbe0AYZ0JCsbPP7ntkL7XYwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10567.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 16:49:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:49:33 +0000
Date: Tue, 8 Dec 2026 10:49:23 -0600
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
Subject: Re: [PATCH v9 11/11] arm64: dts: imx95-19x19-evk: Enable video codec
Message-ID: <axg1E35c-i3YIrAb@SMW015318>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <b9df11eee11a3794ba8b8dc5d968630c36733a8d.1796632836.git.nas.chung@chipsnmedia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b9df11eee11a3794ba8b8dc5d968630c36733a8d.1796632836.git.nas.chung@chipsnmedia.com>
X-ClientProxiedBy: CPAP307CA0009.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10567:EE_
X-MS-PublicTrafficType: Email
client-request-id: 459fc218-768e-4da5-83b2-8a2ec4c4a059
request-id: 04a45c94-e31f-47b6-5150-08df554b3c36
X-MS-Office365-Filtering-Correlation-Id: 04a45c94-e31f-47b6-5150-08df554b3c36
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|23010399003|366016|376014|7416014|11063799006|4143699003|10067099003|22082099003|18002099003|56012099006|261102123227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	brr9xydOPXAO+2LvZ5FASa+QY251DN1Riii7aUw6PGqe3WCsYswjxq7qnCXpug4yW797UXJAJec9W+qSXkanfZd2VWxst30p0Zx9SffyynQognShScoGDAX4EXL8b5ghQIR4lFIsRN4AW1cW6rlmFLXzhzVSZC7+XSpWYnoLHD76vNpqPnEk3Gje21ACYYOnhvNd0DGcv5FWwtAeLCL9CKlGVFp83RTNmmq3FTNvIhbiGRAKC9vWUCnWoHE8iLJXuhVt8jrObjt0hn67FqRsrdcFZdVubxggTuhHjZ8Z1SpBrMltSBnJPKi3OxBGqkm1HFUbvWkzKOhqplUf6uvoTOCNOoBafSxy6aKPakoJYMyikuVVox0j/KAvs/8HinXba5RkmsIu98iKEqvKeQMu5pGBMOO0MbAWvj2muFU2YyajiRRej/oQ7HvRDW8k6ATCGYy7RtSMhtQfMgzWwpMgEhZvv5YzabNAqLk0SeeeuItpdJuZQLwxFqSGlxy6KqQ2Pa39JrTKrRnm3W2BgtIYk0V5jfzOznmIOKW1owrlvR4AB/RJWKMoR5BYe/66LB4qkG6kHGhOn/f8F4l9xwlymSOYb76UQQJnSi5KFTWS5YClU+vCqJrQbscx+bUQmUIIZjDlKuWb51l64HsxCNkktw4+Cyi7/WSqTKsVAqN3Ffc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(366016)(376014)(7416014)(11063799006)(4143699003)(10067099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UlaQKomru5TFf3YuPdnpIMh87KyBhfgWOVfKvs9O1tiSCUBBDm/yTEjPAoDa?=
 =?us-ascii?Q?NZhYFYgBy7qRAXRdmjg3HnKKj7PXrjCocA/AcpeMsprsj7R896UE5jT2bNGq?=
 =?us-ascii?Q?Oh8FcwJeNASYLafg2NbE/UNCkcCuYP2MWuALtXb+RPf++SYXKLwbWRKdhj3t?=
 =?us-ascii?Q?lewPuL9BrTAzTsXJUU+JXc1EAqXKGQj9qxI9BvrWZRowUE96zp+Ay9SP/0e5?=
 =?us-ascii?Q?S8bEu7py/Pt9uOLQG2cXTIjWTRVy1kYtHd+XxVHGyF3R5I6tNAECpcEt+P/Q?=
 =?us-ascii?Q?c9SfTPOEI/QDhYylXR6GWp0Dr2Kw8qerIfyBx2WRtGLuF3XJHIEIAhN3aWf0?=
 =?us-ascii?Q?Ar4Gk0Kv0dZ8S2Fec53gjZHvyZEaqeEywGUx4tcZEIgEpoSWIiamMOTFb5Xu?=
 =?us-ascii?Q?ZZHzCpZpydtTKxEgq+PVt/Y6VgcOuw9w47xuQdlp7zzOhTxXGFHLhB6+YqNd?=
 =?us-ascii?Q?BgpzzE0ylVGenYUMLjvVwAyqJR3MYOiBpIQqE9QdcV5yO0mKuOz11tYHCaLC?=
 =?us-ascii?Q?6n+4CFxqsREQ78x2VnN6eoVJhrwNxI//cIOiMkLy2ca3th0dVtBILtuTgiLg?=
 =?us-ascii?Q?nfQR3P1zUEx51Dbrqbp2+jp2wJwxolbSd5YKVzAiVGCxrJOS0y4kcAig0cMD?=
 =?us-ascii?Q?6vjIDK/Z/S1QqXJtPSTBxxSHVCIe+UpNSMz1eWfAsjydJFcPvBipbdRnTVGC?=
 =?us-ascii?Q?oqmBhzCkJXcAwlFc5zeqMJAdq8IYs6vYET/tkKYia8XDCRQbVa11W+iBwnp2?=
 =?us-ascii?Q?cVwI5nfdjRd+SG3JCJHr9YZyJcMlsGcHmBV6ZXLOUL8gHEfLvJDRk5+HOMkD?=
 =?us-ascii?Q?wlgmASZpg9JSkdAw9h+8pZuBxzqw5ZgWSrX5OQ1WvUSeW2BgX8S5fgDb+G9f?=
 =?us-ascii?Q?uvgG7xKj1RsWDmCsLsUZAGwmrbgyudoj8yDjvUrQ4gkf16lus3aDfc8Eugtx?=
 =?us-ascii?Q?L7WFI4XZeJBNRWDLoiPaTTbQfN0rSJ/z1qPF6KJYE6I7BNEy8fPZQI/PUbXM?=
 =?us-ascii?Q?ODRSOPWodW3SAX8Tdg1mcizBtHuynqQzAaSdbMfOJXq/arKFUHu/+UtFPWky?=
 =?us-ascii?Q?of9I52fTuKPzgQ0VZbM+WkJdwRIUsmoxEFpigEbBlenjBqYv2Yj0S1dbHykL?=
 =?us-ascii?Q?+UrcJYgy9HtT23wZOeA/M5t9kSp3Q6Cc/3MKarD0aOy2/dWRHwz66HHpu7I7?=
 =?us-ascii?Q?DG0Hj685KXwRoRVVIoDzxKcgyp62tx9BPfSqzw2ogdVY2/f0bF5CPh38hfkL?=
 =?us-ascii?Q?gi+rUfevF89M0qIScJ3Jqo6UZDoEZ1SpHhbOq0zrmGANTdcJq8eUhDn9t6Fi?=
 =?us-ascii?Q?hnevC1qGcmumo2vzt/vwKVWTXAxh6YragC5vvuQyKffmAx36g2igvnY0ZSq5?=
 =?us-ascii?Q?GwM+fuA1BbLXMIuUdj2OrpP5aqGnJPnu762/3PQa/GHJZSkDH8cPCVePkMsQ?=
 =?us-ascii?Q?2vpdt1totYvQ1y98d2iBM5NIE+BIV8o1KfqP2ZWdAjFqSmRZuHQYmXE8U7qI?=
 =?us-ascii?Q?32Jccixt3hozo6+Kf1EFvZMIkX1tBdl6J9qrauzZPUWExfYFsQK4NnBY2h/Y?=
 =?us-ascii?Q?e77NXUQNrr+y4n4T9unerPUIDl+l02VpnPAwZpUmMJS02w6bjL2jvgc6pHNf?=
 =?us-ascii?Q?CzBMNuZOpe6DEe8U2CpAtx9L04Xqp0vuL9y5WECEXB94mMrYw7iROaC+Y07m?=
 =?us-ascii?Q?gMoahO7MoWfbSYbcLVnG+2VUn/3G6oIr57vM7nU6tgEBN59m1KL+swReH0h0?=
 =?us-ascii?Q?1xVC29dGqbahQuAMHDBYuVsRco3IKz6efExOPWy+UaPT5chh7OaP?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04a45c94-e31f-47b6-5150-08df554b3c36
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:49:33.1725
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Lda6WfgFBj3illqFsJ3gOBl9v997eIj+WUZbY/ofMAU8Ay18ODGgKha6gZs4QW2yjb68gTeZ3K1NTXDtT2Wi6gTMWKN1G/Yfw1q/xTAhJTQbbTHAKNj1qhRrwoENZ6PE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10567

On Tue, Dec 08, 2026 at 09:43:23AM +0900, Nas Chung wrote:
> Reserve 1 MiB at 0xa0000000 for the Wave6 firmware code and enable the
> video codec.
>
> Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts b/arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts
> index 47ed0ef67611..a15d5b471708 100644
> --- a/arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts
> +++ b/arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts
> @@ -143,6 +143,11 @@ vdev0buffer: vdev0buffer@88020000 {
>  			reg = <0 0x88020000 0 0x100000>;
>  			no-map;
>  		};
> +
> +		vpu_boot: memory@a0000000 {
> +			reg = <0 0xa0000000 0 0x100000>;
> +			no-map;
> +		};
>  	};
>
>  	flexcan1_phy: can-phy0 {
> @@ -1225,3 +1230,8 @@ &tpm6 {
>  	pinctrl-0 = <&pinctrl_tpm6>;
>  	status = "okay";
>  };
> +
> +&vpu {
> +	memory-region = <&vpu_boot>;
> +	status = "okay";
> +};
> --
> 2.53.0
>
>
