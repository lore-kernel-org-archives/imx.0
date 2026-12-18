Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797608734;
	b=Rl1QUoLyNxm8Ghh2g9MdqeOIh2QjLaddc62/DBRLSO3hRlmewTnSUfzHq+urcTmnEOAv
	 0jIegq3bFwclTsEvISYQx5ZznUUvJ87tCIXWbFHuaIfTMcfaDclM6PYv5/fReqQF9e5zn
	 X/HWk3vR+x8D7ZPDvT54o0I2gV6Ett7/HCpXH06q6LB+o5rTJ0saE55GLCUh9taVjjwhW
	 iUb8KnEA/OlwU1kL4mAGg9VK/qgwGu2AlAVXAFkIurfu3LJq1lZ9kaPwBXizKe47c6kWB
	 Csb2h8hxansOQZ4avkuo4VFKpT87xF9RL45FuCxnv8xZ4SxIHvS1wadNooCPpDZmz3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608734;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=iAfTG07+eac1l0bOvG3b183+4MEI/nPCjql4eb4eYLU=;
	b=2lIcDs5kylAgFTaMw2ktvSymb4z5KayQ3tdwZL/Fap8E0IQIyR85todYLAvHYgLdsBKv
	 ngwxVCcW70cVBbYQQKXCEwaQRIMMcTYqKvrt6Qx73kdfTpOxVVsIMwwUOa34Mncz9xk7l
	 ybULZNJiyDzpYPpABAd4gzj3hv1xc9xLXQ56Wh6NwFcz6sSG+IZpFQaBMvngqFTcU7H/n
	 51gXYuwSV0wyLm/jZkmVeT9jscBMaFrYpYMKv7Oxt9UiMvEzGifFhWWodFLW+gKTXIt2o
	 GFJSbSSsP+qLW6JmSW1CQZ9qxgbcfnouxHdIDrUy6uzFMMARlvb2GnpaDCZ/PXcAzyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Kx1rtlVE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.30
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013030.outbound.protection.outlook.com [40.107.159.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E80606A331
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 15:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E80606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Kx1rtlVE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jEXnqlEnzFKwXDLJL0WURdHykV1HjuqEPb69uxp8Fb205nY7/L65E2/GElp4071TiDZqSmr+LiU9rCTSjInqP5vU9cauw9gVIz9NpIrDaedgYQxCDxvblhzYNQ6u8THeZy9yUl6yi2KxOWkZv1zVEbo3dhPzO2czurdF1vIXiK47Y1psZTHM8iEqsg09VE8F/JlvGl8PXdrqodrwkJDwag0oDeRWg39tC+cZHM4Fmr2Q6sZIxr+s+HWQwejRuhLivwSr2SQs+pk4VxrCc1CCoLaMLmpmw81HfKOelQtmbdP05JuCPdexsBD9eHix62nSuBrw5UJpoYdj1WprSyOBjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iAfTG07+eac1l0bOvG3b183+4MEI/nPCjql4eb4eYLU=;
 b=bJ+wVJnk2ONRaHCI5PPcFGJZrjikCGLEjawj3e+CnkcGvLGacUhh0dr0m5D2GGd6HDz02B8YXY0dOJNm18uOEWkFfUzmjYpEMgCzbyUhpnVc6SlJP2IBU4xYeJcx+9hsmuGSeIh9fZqaM6CFSR12vZWnP/5Fs3Y5X8rZptM9M2nczYoqDLLGJZczEFbiR/Ms30llhVHNppRN2eUYyXvoVI0IGMG4wb/1zJ8V/nK2fEApNJkSWq9XYOK9+SszrsaY+NMeBaNP6xM+YXgFefOCGhU6O+2CMZMQWEVouMZV8Zy3bpeTs69G+V2zjm2qNk5ZfKJvgEOQmWlHSl8Ct+x2dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iAfTG07+eac1l0bOvG3b183+4MEI/nPCjql4eb4eYLU=;
 b=Kx1rtlVEke0hJnsPB0hLYGc8rDwvLwCYKyJbhyzbbwHp09KX7M/mpg+CmkLKX3Wlfjh8j8uXeZ0J5IHiVpu+FNYl1JqnH3b34XxUpCxKyid/2yrnngFI5Assj7FY6i7SaNVKLB8OshjU/secn25cGpO9/BRCnJhT22b6KbGCOx9jq38JiLp0Xoo1qXt63Q9ijusU1hwcibJvGPtLYL8g93qAa3Ip7JGqh5Icf8Tc9GoGc5ulRhNWWxtPzYMKT2Mc/fAiIlSg5kyLo3gPvM0flSSxD7AjAFvKnUCAN1FtPSwFaj4HVxbo9fvSNQpjN/7mItj5fkZPyywhxjdQtfI+Ug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB6976.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 15:45:30 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:45:30 +0000
Date: Fri, 18 Dec 2026 09:45:23 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com,
	natasha.k@variscite.com, Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Subject: Re: [PATCH v1 1/1] arm64: dts: imx95-var-dart-sonata: Fix TPM reset
 GPIO polarity
Message-ID: <ayVVE-caCJdOhiLk@SMW015318>
References: <20261218100350.1485761-1-stefano.r@variscite.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218100350.1485761-1-stefano.r@variscite.com>
X-ClientProxiedBy: CPH0EPF000005E6.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::63c) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB6976:EE_
X-MS-PublicTrafficType: Email
client-request-id: e710cedf-af8b-4d0b-98fa-b2a8261ccc16
request-id: 58a29402-0e24-44cd-d38f-08df5d1df1a4
X-MS-Office365-Filtering-Correlation-Id: 58a29402-0e24-44cd-d38f-08df5d1df1a4
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|376014|7416014|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|10067099003|261022105027099003|261028144727099003|11063799006|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
 XLZ0BjDqz+x+Vqp9uOI8yAvKFJcUVahtL+gZzFH1YAPZcHWlMPDGoceWZAhgn4l5B3uKzT6XwIdroYGiFg+DN4rpiLk6QLaORUPP52GDbQbewdTE3ZxX0tMy1RhNhsq5sJQrDNJbuP0qvhAVoBlSlvbMUWQiLvXuHgdpAYmhLPkRYG1rALhLa7N7Zefqywa4CWDk57S+JUYxoSDePKuOlW+FUoWiu+yKHuhAgcvugOCEJhWCPN7vaQm1QEgRJaSRwr8Hx2D5hy06SXvMY6sva4yWLH39OdB7xe4WhkMLYEQ2GghQ74pK+wBtfwdYl3la530ovjzzn4V6duDN37K4iryVch7C3UCoJaCBrXv6ujAIE7mTvLhJA4SRs4mMa+COkiRHfsPGpcWaCYsgPaSxZCWdws2WgLryg6l1Wc5kVb8GG7w/oEoC8dYB8mxy/gW6BH08HsVsqgG1eCvo0att5xgJj3W0nAsqYKjBS/ezHFVadsaEPORicKYBgMNXd0oJIz+hJs8D2b/9XoRXHXpUbKWyx8MjrOW3nYTO43W2sCQpRrfZEUztDrjNKjvwyLlonirCRSxBJz4i0XG7TNtZgL7vzwPQWqaXaP0hMXVj4SSF8E633G+wmF1I4YKMq1QD42eyXM/vQxh/buD/ArafuTrgf3Ry7ynYlPLhh7WgjXA=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(376014)(7416014)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(10067099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?vvQfm/coRTEOVN1gTeiIy2YfLwjDQa+3bMYUzzSZLon/1FaPJsBM/YGwOEj9?=
 =?us-ascii?Q?IU52KNdWVYCBjsI2gXaWn5R8cH4SzfGh1fQPwLEsuZMqwy8Z4gl2fJ8qifTq?=
 =?us-ascii?Q?W8vOoqBGiXHxPtNkZgJX1Ix03fueMJOTF30fxG9wWV0X0Arp57ebR1rjgzSP?=
 =?us-ascii?Q?0X8dVoRYoFKzojDwshYG6VAVKsy80BJy6xNqcHrv4pLL9qWVaaKYqErBT0BY?=
 =?us-ascii?Q?j9L5s24j9tkabzb26zMGoUtxV9bkXLu/LdLdeuF1f8W4+Cl1O3DTYm5Mi3Sr?=
 =?us-ascii?Q?vbl2ZwK+LPlyp3LTIuC/prCwbqHx8xkP7wuTs/QGOIVvWQ2zY9GTtUfsvrXI?=
 =?us-ascii?Q?OEQHUchJ91xF9CPRBpWHODbhZlBMi9bBVhPIv0kPAokpIpSvtQ5rRfSmwULu?=
 =?us-ascii?Q?QUPPGrnrPzdByi3OFaluPbIxaa5I5Ho/4QDXfxZiCNcEGBVRNSC0CbTkQzBG?=
 =?us-ascii?Q?Agc6FZYKS0/ceGi5ztCH6R9M20Q3wsP6uS36LutYoRZdvj+2HFqbkpd+HHu8?=
 =?us-ascii?Q?TQG4l2HfyeuzmdtlkN9nwfKES13XNUDego3GeQTM5R73XJCzys/FAbfv0wBb?=
 =?us-ascii?Q?hSpLMFefYzz4N8S7bZooSNGW7nqujOovayk/99H+MepGrEmfmZ0PaFzGJGzz?=
 =?us-ascii?Q?PwykVdky3AvkQ5tG0BktDqORuUSPk3dJCIbHpvv8ZiAMy3WY4ygF/7dzJw6k?=
 =?us-ascii?Q?SG8gH7K6mx64WN+x8DocN3Yrkx9nOGayzo4XxXtEqi4qJGFznnIoN01WnNpY?=
 =?us-ascii?Q?mtirWncwTv9GTQNcaxX59rfzt+eTNNKymNVppJ/FdCEOhiOW4K2/H+yh7aRG?=
 =?us-ascii?Q?Sv1waWnY49zLdE1qz+YHRk3yUKuTCOL07geOYQ3ELrSxRYr76SCrs+FyoTr6?=
 =?us-ascii?Q?dwvfY0tVZfo99KzJsA0tw8afTXpCBauhLU9Nve/shsu9GTndz0gEMDGQbkUV?=
 =?us-ascii?Q?un4OOCXtMaSmID3NCYC1P5i3KHAdR2T66GBcU4Np/RRChGeMU2w3wXUenjtT?=
 =?us-ascii?Q?Sf7XVUiItNGQXVRpQz/99Q/kZKoBqy56nRBLkX12h92qrnSqsU0757GW7RYX?=
 =?us-ascii?Q?pWJidIMx4qn3P+YmRSjrUOwsu/FnyR0Q6mNKsg1BJ8o0scBme+SlGocnD9xN?=
 =?us-ascii?Q?IC9oTNUKpRe+JhZ7fbwtoZ64vjVByvfzRwPUB+ic+A3UrqHjYYEihLvX/NqU?=
 =?us-ascii?Q?QZLUjch/t4H4Gc5e3HkxO88ad+iBkMCfMKqLrE4eaOSFkARH1MvvBTmx//E8?=
 =?us-ascii?Q?E6yhoRBVoUQDE5JQWdRLc+kkd480K4P7FF5xZBiGAJpClWdz3RISEMGmoWb0?=
 =?us-ascii?Q?pycUikthiyjn53k9UX0F3C34B64l++eO/MtJBhNEvQjvsM3hxmQxMcxkxjJj?=
 =?us-ascii?Q?rLYmOO0tyD5ucSsvzn8t+8eQPRPCtU9OPOO6NPhRvTbB2d9w43rydmnC07De?=
 =?us-ascii?Q?7usJ9em15zjc3QxjRwcB0mf8cbHRl44daKCLYvVI/4zgpWUtoTEMNsdBtP4F?=
 =?us-ascii?Q?L+yCCDvZhYITxOkC9w2llvtf5xzx+tZylYi6ckIBdTX/M6x21GKFT/w0P692?=
 =?us-ascii?Q?Hkt26OooKHjXzBMOs63UTcmX+Mv/QXh4Tus51L8+kUiicdBRdMip+jnjy6Tw?=
 =?us-ascii?Q?hobZ/okyH8lrPuUjFcIQsuq0LTAfuHmRbljajD+BBMm+3OM+2o+GBlSJDjF8?=
 =?us-ascii?Q?wM57CyY4OKX7htzWEAuLw9YZKFM4bIxPSfGmaxAvbVJybx0dxLyA5kKU+X7n?=
 =?us-ascii?Q?1pnEO8swT0+vhUFlm+c2UrG+5Q5+yB+UllhpKSKCZZpJfA7q7YC1?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58a29402-0e24-44cd-d38f-08df5d1df1a4
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:45:30.1636
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Uuy5aNfQma8oIX2dQzoFfdrEJnIXxOUfGicWOiYsBKA0c11tY6mfQDFATTeL5bsgvXh3KZTh8rAFeY+zY4tTau0vHPJD8tdoRb5lIeRuI/PSqxmomdBa0fmKjJg61TzU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6976

On Fri, Dec 18, 2026 at 11:03:50AM +0100, Stefano Radaelli wrote:
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> The reset input of the ST33KTPM2XI2C TPM on the Sonata carrier
> board is active low, but its reset GPIO is described as active high.
>
> Since commit 95ae1ad34565 ("tpm: tis_i2c: Deassert optional reset line
> before probing"), the TPM driver deasserts the reset line before
> accessing the device. With the incorrect polarity, this drives the
> reset line low, keeping the TPM in reset and causing probe to fail.
>
> Mark the reset GPIO as active low to properly release the TPM
> from reset.

Is it critical for v7.5?

Frank

>
> Fixes: 7122bf640f67 ("arm64: dts: imx95-var-dart-sonata: add TPM reset GPIO")
> Co-developed-by: Natalia Kovalenko <natasha.k@variscite.com>
> Signed-off-by: Natalia Kovalenko <natasha.k@variscite.com>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
> ---
>  arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts b/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
> index ed3e2e1b995c..549f1e9b1c5c 100644
> --- a/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
> +++ b/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
> @@ -302,7 +302,7 @@ st33ktpm2xi2c: tpm@2e {
>  		compatible = "st,st33ktpm2xi2c", "tcg,tpm-tis-i2c";
>  		reg = <0x2e>;
>  		label = "tpm";
> -		reset-gpios = <&pca9534 0 GPIO_ACTIVE_HIGH>;
> +		reset-gpios = <&pca9534 0 GPIO_ACTIVE_LOW>;
>  	};
>  };
>
> --
> 2.47.3
>
>
