Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657761;
	b=INdNe7YO4lyd0xcPzQevpzrZTx0eL1LNYJeoaJ0UOJH8Sf5cex8n/LbIpcNhWHx1pC3d
	 3vWutyH0QtGbihlZtsbyxkOxX/SLcW0icd3M4yq7KuGrU+Fo5wahNyqu3mL6AdSFiGQdM
	 BnAL+sskdFY4oJP8uudj75ui5/g4Fzuv04RRgPok2oHcNBr8EMvJjn3HmkScPJOEIMw+B
	 dgKwmMWCMmSoq1T5lCv4ypL08MdShsR6hpXJIsfnZwpoyEvh3re/mMhmltNrTpQJ7av6H
	 X9nI5d7sTwKvMqXscAHXrBoUyZE6ZghiThxH4NZs8V9oaJeHiZNJnDxDtURmq5P342w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657761;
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
	bh=o7EE0LDKMCj4ZbMpkqo8OZwgEVBE+DW+/X9KuKG4JAA=;
	b=xmPS9vIHb8hiv19UKqXCyn12rKKQw9kugCWvmW0yCAt0eXlduXg18EDH8d4CQOf4YSHk
	 r1auN+S9+npje5zbpQcxrCLmHyNgtxAMSh/KrfMlgQE3YstsnJvdYZNTuypNRmbjPOu+O
	 Q8kFROQcOb8YI6qWoBQcS1C8uwGHPW42qgwj8IX1iII5TtwaSGu1XFCmCdPKY22ToIs/1
	 AsvkbS6co6wl0h44L/DP9/qR9WgXaQyuyU7aFdP6PjoM7xisoK3lmWvN23YNwTqtEWj6x
	 uFuKdYGbIM48B1YZlXm8tv9yt4OeQschGk7v2vhjZF3yEUB5Ui3gWTOK40PJ/qwSiXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xe3VBfFo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.49
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011049.outbound.protection.outlook.com [52.101.65.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D419606A33E
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 15:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D419606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xe3VBfFo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ohojz/VdjqnSLUI/GylBaWy7WPhnfqOtejjvwHOCysT5TS0w6oSU7JGjWEBprlNQBNucJO5pCRtuDQ8svmQzbqepgwoJ0ME0BxVaG/Rp0eWaT5FhpxTQPqhm5XDyCUBr4ROX0sRanj7OMn0kWFdSOB/brUwBk0bis6ajtWfFi5fRFbVeZ1EFk285CFiMxzKKGFd6oeTewbm2UvjCif8kEMZaS3SPRFCz6Q7+3TPI7oA8j4hXRB5SgP5S3d0boB1kNOFJHbQ2c9jF4nb/xpelvoUyHz+CZ8QenjC1rdtpVLSJPljf9jHVsm1/ajb201lGnVcxevDs/cMDdHQypcvAaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o7EE0LDKMCj4ZbMpkqo8OZwgEVBE+DW+/X9KuKG4JAA=;
 b=Z6FvQSTeGbDhjthNky+/S0sfeZmHKp4ijS7m9b2luLQbYlmQ+G10fePL++nWQgITqy4D3R3PdnPdLW+J+G/rDF6HIhp+spTPK2eKYx/Ym6oTtvW6/N0LOBsT8/JkFYEeuRXAbIZQeVT1nen4hut6WjRGnfJuUQMNOIe8hGpfZ1FcuXiYQQoztR5zf5p6YN4Xic2wVyp4QPBqcwlehhY2hcn5byrqS7YUkk0PsXmkXC/dCZ3pyZyZfUsU/8SHYVqWsH5WsQbOivLXT0mx59i9QpkHQbtL25UbefIOzgbL1/vlnJabzxXAAjGpU4poBFXAIIp8fFl54gps1rgpB3CeWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o7EE0LDKMCj4ZbMpkqo8OZwgEVBE+DW+/X9KuKG4JAA=;
 b=xe3VBfFoOXPX9BMuaiEKYJbCjqrnAq7e2JP7Udek810mCLczUvBmJMywi+YC7HfzBaq7HL6KxlhwDFeUnDXQUso8gDb/bqHf94LKkOKPrgZuwyRSybCMeBTiCpZ5h5y+Xpbwu6afE9AC8uBRisrN8FE4gXMEvmxUguOEBpTvBR33/su4j/fSxraVnJDns2pkQwSHi5m/80YYGqL0DeaNGNSvV6UZiDkFm7sML56QK8hhpE8/cW50ByrL2o3Hvv1bDWYksybMbdoYwwNhXjkz7ifN9d+LIMse+cSKVs/1UzA2y9Ip5pyzokGe/zLwo16dl7NXt7hkgmTX6JXZDZM1Hw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7252.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 15:35:55 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:35:55 +0000
Date: Mon, 7 Dec 2026 09:35:47 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Roland Hieber <rhi@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Richard Cochran <richardcochran@gmail.com>,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl-icore: fix 'clocks' /
 'clock-names' mismatch
Message-ID: <axbSU2cqzgITV7PR@SMW015318>
References: <20261207-dts-imx6qdl-icore-v1-0-60c8aebe9891@pengutronix.de>
 <20261207-dts-imx6qdl-icore-v1-1-60c8aebe9891@pengutronix.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-dts-imx6qdl-icore-v1-1-60c8aebe9891@pengutronix.de>
X-ClientProxiedBy: CPAP307CA0006.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7252:EE_
X-MS-PublicTrafficType: Email
client-request-id: 14b84812-f098-48af-a80c-0e1e3b1803a9
request-id: 03cab451-a2df-4c55-fbe9-08df5477c881
X-MS-Office365-Filtering-Correlation-Id: 03cab451-a2df-4c55-fbe9-08df5477c881
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|7416014|1800799024|376014|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	a/3WiXv4Z7JTMhtMofnmoAkExxk3uorQNNuVZbve73sDzcDWYE+x68nxISozFyaicdaUMd9hSA+Xlne2Br1tNBPq19fMoRqqv1U1+S4jm5N0Zb4wFFeWJPNfXvyw/dlTKrScRSZX4rcyoMcXKNtwp15LwEL0JRA7SgKCvSuhzeI26NYHYLvjvvqmkr3VUqw2FYB3b9ZXai6oLxgJcg0lMY2NSfrJVoXla6kLyyFxdwfKR8Xqb8dOzSvoXKNulRh5aY400WZ0xb03byIAQcT/VsihNNKXGUDQQ/ov+CnNqAsKqWhneCHPwxJaHkDV9NfebBTZI75bXXhJThF1USAz7TTn4b0JUkz8C9E1fQPcBEmOvr3v3HB9E7liNBzQskKGw1jREowiWupZ7sIBG9DNaQC0ZbtJwg018tF8AUab94gVMlbsxRVtw+XJSM+pTOmkeWyCNLA36c8GYPsEY/jeKFn9QxKwUY7TBsV/nb7AK8zITRCnJx7mpf2C+hTQpZmjELumKPRWoLw+PqSCEHYVgySA1q4Wd/Dztz5XeHS3hSqhbz+iG8niT4obLyB5jsR9bqavD0TqkLMrjnE//vrG0v51coN/NP6ok5Sdws6dHlmD2btBAQlVgKlTOa8S1iDPWmMHg+XJ8PV0foSaTcW5Gi4us1tpBE5E5CKYWFM0j6k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(7416014)(1800799024)(376014)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6DpL+ZkCPSl3NjB3CBuXloqCQMehd1szg3Go2O1ORrSSU+zmkqbvDhLni/C0?=
 =?us-ascii?Q?CGHyfI1uQc3zA7KqRABEzbS7ERn9qDXVcS/np9SSMbINFutlyWmOPn0M9bGP?=
 =?us-ascii?Q?RmtJImmmg9LeqOaPaT6wWIUBk0sP7UcoRHDvyH7zbNZvo1/rbbfuu/pSrGn/?=
 =?us-ascii?Q?QYiyvx60wiAzTyr9lLlgAcH6HnUqJa8YJqvuwMIq2mWyyMrVJ7bUYCCtjY0c?=
 =?us-ascii?Q?gj48zNCD6QqOGbY42iRc5bKmR9hP7zyhKOJEihsuRmEIa/fud7ji49wbXsV4?=
 =?us-ascii?Q?t1b7KWJegPYUZvZ2TE/GJdmRuM3R7dy6D8QQrNbxAjnD7o/9Yi7n35QrKOGb?=
 =?us-ascii?Q?VKe+qSY8zBmpSP877x52Zam48Rd6LYs93M2oqX8MBSezmxD0p11KIbnXhg9f?=
 =?us-ascii?Q?SZQbpvybOwELRSYBpuzgtejSss8jSywrm1TcUBopcI9FCMjdkCujrcp0xzJT?=
 =?us-ascii?Q?46IoXUhlaF2YL6GnzATLzQUuMCvY5J/wDzgbhrGYOFuE96lO1zbbl4tSQpmW?=
 =?us-ascii?Q?yRVUvvqOm2VdxV+QXe9RiF0PZAzRPmKDWdsvZJjD+OBJvhEC37+hfcCw+8b4?=
 =?us-ascii?Q?QQljRVEvEPXeF6VhYoWIfqp7VLddVmfD9r3rQMmQXBAedPMKRHLaC6yDSIQI?=
 =?us-ascii?Q?4x1+OY3so4j0tueUBiMuhogcRRtOyl6ZVl0UdQkPCJDg9vGk1JLD6xAFtd1u?=
 =?us-ascii?Q?ZjMcnZ68vTmMSg4EMRY1U8URvvzp0qw9gi7R66FO+bdWfPoaQwfKabVERspF?=
 =?us-ascii?Q?rUrV9QzV8n8l+KT3jxjBnhyBRLOtVTPZi4z/GmruwzS3md9AzXz0mTxZFVTi?=
 =?us-ascii?Q?T+a0/MaPURugEEWdNOOEUFmm4xSv+/FwDQvfL5ZaXpViZfiOY6ZjLVNXZu32?=
 =?us-ascii?Q?/iq8fC/icsx1wf+fxj2CbP28LtIYdbXmVIsioD0275Ui5woSIJmuPZkxUocX?=
 =?us-ascii?Q?2J9XOkHXdqLEkPDNYQqgat/H9hWVqLGFXHpjVj4twI+G/bVEwUPIJzcQLxsw?=
 =?us-ascii?Q?H6dhy/+iIbAw/HRCMc1hDQjBgsY7NdfC0y6b9E7NF4upEG194COd52lop4iT?=
 =?us-ascii?Q?B+lsaJ9P9guwB0dBdljNqYmt0F1pqmpdwEI9nNRK4aJKiG4Ji4SLkqcmZwt4?=
 =?us-ascii?Q?zp4aA81P5EjuDSTIHhh/caZ794CSwOj8VDfhrWEMOCk2Nws5LT5YhmpuUoiX?=
 =?us-ascii?Q?B+DBRIoU0bU44kIREnEerOlnfaqLNIS10n3SxdkKAyxvPndYamA1gjc16I7P?=
 =?us-ascii?Q?mYhYnEjD6/3mZGq/gkwYX4aZZbiKpHKHNAUpJkkbV5kHewS6a2QeCTmnL49v?=
 =?us-ascii?Q?TWAl92f40w1veUUq7m5JU124Lw9Clf624OuLaUBaOUJCowudvJ2aQlPnvNLX?=
 =?us-ascii?Q?p85EwDQmJvPIJkm/osiCnXFIh5aKrTH+kP76xO6fJQxE5LZIqLC9Y2YyXQW2?=
 =?us-ascii?Q?AGBfTmv59GJTtzo7BB1UfA2WI3kv/vjJPCaQPMTY8SsSHuzEXvDgGDAN52Yi?=
 =?us-ascii?Q?Qc5C0YU7gq4cfeKVscSmrerOPmO/zdoWYajB07IP/EU57oD8EiR0kh2J0l0B?=
 =?us-ascii?Q?qIAD7m3oDP3w2oEkYOlPBKwVL/yyJjsIN1f2rzFPJQ4izfBnQ5q5yT1NJEHv?=
 =?us-ascii?Q?/DvXv07PgHQCh07GE77Fe0hy8GeZgG9mhUEZ9WJAR4rZetZGbx4JdIlFCHlD?=
 =?us-ascii?Q?24J3dGIDqqUmw/qoPcxfRqZqcX6xckT0idv4fQoI86I6HThicfHOqXDCPqU1?=
 =?us-ascii?Q?iBKqAT5a3W3Ka8tK+XTua2zrQxQU01TIsZO5qu/0aTJc70mwMTiY?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03cab451-a2df-4c55-fbe9-08df5477c881
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:35:55.4334
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QsKXGmzc8ALONEjuiFECPYzHVKEZnv/oqbmZn0Vr9om1yoT4ByEpP0wm0vMMux7Arxc2cICHY2gV6LEvV+8gH+pBPDoRsXOMd66yQ9MQr/Zv7Z5uYqMXM7IamkInBAR6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7252

On Mon, Dec 07, 2026 at 03:26:51PM +0100, Roland Hieber wrote:
> Kernel commit f3e7dae323ab ("ARM: dts: imx6qdl: add enet_out clk
> support") (merged in v5.10-rc1) added the 'ptp' clock as the third item
> in imx6qdl.dtsi, and thereby moved the 'enet_clk_ref' to the fourth
> item. Make sure that imx6qdl-icore.dtsi follows suit, using the
> 'enet-ref' clock as a suitable provider for 'ptp' like in imx6qdl.dtsi,
> and therefore make sure that the number of 'clocks' items matches the
> number of 'clock-names' items.
>
> Signed-off-by: Roland Hieber <rhi@pengutronix.de>
> ---
>  arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
> index 9975b6ee433d1daf4ed24bf2b91f167fbaa398ff..104b4c897c53a0af02bf733605001d883f7fe9cc 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
> @@ -150,7 +150,10 @@ &clks {
>  &fec {
>  	pinctrl-names = "default";
>  	pinctrl-0 = <&pinctrl_enet>;
> -	clocks = <&clks IMX6QDL_CLK_ENET>, <&clks IMX6QDL_CLK_ENET>, <&rmii_clk>;
> +	clocks = <&clks IMX6QDL_CLK_ENET>,
> +		<&clks IMX6QDL_CLK_ENET>,
> +		<&clks IMX6QDL_CLK_ENET_REF>,
> +		<&rmii_clk>;

Can you add clocks-names here also?  clocks and clock-names should be
paired eventhough informaiton is duplicated.

Frank

>  	phy-mode = "rmii";
>  	phy-handle = <&eth_phy>;
>  	status = "okay";
>
> --
> 2.47.3
>
>
