Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796215101;
	b=vWFVI3M29jX4ckvgLvxLLLIkArIH9CAdQDkFoQJfkYUedqXEQcyYbPjjLBBdpVDQmV3j
	 Tuuar778gF2gT/ZjO9maNpDZeWTokBDgyELh51418R7e/d6sCElqBqfnSxQC0QEcTfjUM
	 +EKgCGJWfvDBV2sUCAFIhjYUvQ4b4lydCScAG0GdRvKp1koQQFcdDUzPvHEdHImyxkrsW
	 iapQeo+TC74hY5W57YRcgaaDvu3m3gA+fQUCEEteAd9mED+3uONL95CWIrDAfMu72DG4K
	 HkGQltsLV3PYL37SWLGJyoKRCzsdMnC+MYmafL1nb3FQ3sxYGpuj1vGOunlMyt31WGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215101;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=xT2IVOX0hTytbcR2+/ps2tob+OZuwG7gBzmqmDkWxKo=;
	b=dSxAqL1Rs9btvkc8T9qE5qK34MBwsIgzNAHWLQbO4kle+xKL9PMhd9ttTD0BHB8X4kKk
	 HLAhF0d8572JJsMI73Txis1ewxAtfFxOay0ZiNWv48Ej1FtslYO9qEKykr0zQ60hVo7fn
	 C/4lg1+5JIaOCrC7KQxvViwTqEqA5zpB/S9AjMAXVIBtP6F+wopesph4OqFgLdqJRk3T6
	 kumPyNwjHuXBI2iqan9G3glMoIk2ryVVPMbx2VAPDKOre7v3wSIgRN4SyEBkLiWHVHHBH
	 gDgdVMx96rjhbU6astUvP3QcFhjogBVdPMfTUoxyRteyw1OLf/dodvdfrqa641aSnYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=c5q5x53B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.5
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011005.outbound.protection.outlook.com [40.107.130.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BD3606A33B
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 12:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BD3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=c5q5x53B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lEgUjCfnyaj/Rd5C0UrHqDHnXsbjACMrBll2ZIfHqUBsUtvH+7J6H4gSbQgCHjzYHIHGnQzHP2qs8QLDxhDOv/hM7DSSK3G7JKmqZ4md8vbdIBVryXWUX2QktjPFPukYnCigzhKdnKJlTBdt9Mokr1YB0SFjazGCSrKib3ZWSCDOxHtE/xG9/Fp9lCUrt7x3iSuWJBYfp5+ayVNZDpHaZV6rxiY+d2oBeMfowsJ72P3m217V+VMGAlSa4PIYtZ6iwgeHSStGtxZORcoxu0Ypngcev6SP+3IcRqtoiCOZyMFJhK548itKyQVBbX+nB63NkRhep/LfhxTayKn9HsCAWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xT2IVOX0hTytbcR2+/ps2tob+OZuwG7gBzmqmDkWxKo=;
 b=pZvtdmXYih2sqJVLg/U1KatKRc+kheR4Kql6S5X8+M9ffQJ7zqBCBDwpNUvN+azkfYDuCiSvHOPFymkJK6p5cHQYr9ZZ6dybCZBWbiysl2np85LtwIoViuGL48pFVLzGZJGbvCflBdgYd0YbwT2mnN2x3KoHC45iXuAbMgoRslzxCxNKM6XJFSteqn61egdDiCzzFrKnfWIN9wkioliLovaT92TfEscIl7TdVzUOtv/fX6gXBm68yrQkgpzF6GFZYHjQ4bH9YATBdS0bsZgtUcToQbMwTKH8HPvx9yChp8gnRj8g9b5wu7hI01QN6bGj6pae+24b2WP6y3YxLRpZ2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xT2IVOX0hTytbcR2+/ps2tob+OZuwG7gBzmqmDkWxKo=;
 b=c5q5x53BNLfiVK7IYRV1TtZ+C06HaI8VzTvihwtNxoRbBUdXmXZdXWV2BSOTGTpVc5cw0mNuSyy8RO5o8ca+oqOxMr/IXxi9Qtda1fwUdkOB6j0igkhGH0MPCiNDJpZZdhlUmeUtve9SGx6AeNhpHULf/kuhVVAseW20/8Hk0PAGRRK7eG+yo4hGkpm6PbwCkTry8ePv/dnnLIELrPy/etpjtbHFmz9yjE2AD5r0PzRqH9mGf8+yrXjaNVhuRSLopANhXo6Lnh9sb4Z2kL4mJDJWLq67aGFxibs2ilDDHehc2xqAkfJkB7pu2rGAT4RuzYy32JIHPoSuSCqqBd3nzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by DB8PR04MB7081.eurprd04.prod.outlook.com (2603:10a6:10:fe::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:38:15 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 12:38:15 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Shawn Guo <shawnguo@kernel.org>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Richard Zhu <hongxing.zhu@nxp.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LnxRevLi@nxp.com,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH 1/3] arm64: dts: imx95: Add fsl,max-link-speed to PCIe EP nodes
Date: Wed,  2 Dec 2026 14:38:04 +0200
Message-ID: <20261202123806.1212541-2-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202123806.1212541-1-stefan.ghetu@nxp.com>
References: <20261202123806.1212541-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0374.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f8::6) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|DB8PR04MB7081:EE_
X-MS-Office365-Filtering-Correlation-Id: fee491f8-9daa-4028-7313-08df50712295
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261022113327099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	V5UfZgZy+4Z+Fw5ZD3ohylWEkWj7exW6oXb1N48sQPwkxjR9VGK3eu5npzK5kVxKDIEQkGFqFIShzH1zMvVmLExpfpolXu7OSa385/NpzH/ov4iWKfjBXxiKO8ac5XE0hlSrO0tttEFt9Ya8tqUb+CcFzsbJnz1+R1ANAfBeFzOz8rQ2RYFgpEBdt5tvV4EIKRECQb4HnlkJkUqHA5evTrQtOzwSQTTnU7kWpFKyAUkWYI4/hkuVlpuyx4OOK6o7BO4VgVwhN0ZCGEWHsIN7s+PrsP/zrdAi2gJ5RJtxlEyyxTUlZc45ZPyuwZaPsCganUdi/o3XKdExQKyusFww5IOzJ62oZVN4OtjLV6e8II+Z71ivr1aPEk3UA+Nz/fmtVG2HthLX7+ObGxtB7jvhX1DpcnmtjYgqxUvdpbY3XoGcgAUClYijBihnWIyVQCwExnCyov7mSKkgj38GWCxqSknOoHvC3O6ACuVPKViFLogkha0tySlMzQpIR52d0kysoD74rJ4FHgrjRzyN+zGTZaWQdwroX3oICcPlHRZ/78bYZVORF6Bi4VJ1CsY1P0scBVsg0vfbAb15R8HhheFcmWT7kAr98Kr5+ueg7WHo9qc/fgjOvBQzeodJHWv8SWUTTcqLdcDZu3XgWpOI9chpDHNhnIsKyaQXdiwRc61wy8w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6PR04MB4472.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022113327099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?A1m5FOXCEoSVA9wQEgI3L+dpuHZXbG7DNTffv1y3GhAWUSWy1eJw4SJUgaEa?=
 =?us-ascii?Q?mSJLg/j2rhakOOIXjuEh54xcyOaNjAMf8QsBS4LtAgBXj89HlryI6UBThxB4?=
 =?us-ascii?Q?Ef0JzjNJl6BmqK0zg92Cn707w8qgKZDxGKNACtFM8gXftsdKrgbPxNGBUmAN?=
 =?us-ascii?Q?HcJks2sjTScwssvlLXi6ZtJ23QTvoi3wpteklrtwuKRRFQwMKDFePNpblHtT?=
 =?us-ascii?Q?+Jv6cz4ROxGZb5vW+JwlJB0b7NvbDo2dpF5y4A+GZrezuIU3C+UG0PHP5Ov1?=
 =?us-ascii?Q?5HKRjPCNLcBOcaGWz7FNhCkoKi6XxC7LnYGQXSKIikFk41odY2icvZOdwKvt?=
 =?us-ascii?Q?y3GYyGLpfvmn8S1PglAIFv/PmdF2Lo04c1lBRpJoNNcnONA3SZnK2tZ8AQTL?=
 =?us-ascii?Q?nJycaB/gyJLA+YJRodrNiK3sMAV7CQ6BoW5WzVMEMeC4WuYW9/W6UDC/xpTb?=
 =?us-ascii?Q?TvAKC7thSOrVtmIcbQgYdq/eU/HgCzSY5RqZD3y7+2t34KXtBgs53pziLdwP?=
 =?us-ascii?Q?5DfHIBp8qtAhq7o+pSJnbP4l1nsvrWJcNuDl9AmEjCUb2P4pCK7u5hrORkp4?=
 =?us-ascii?Q?m4VA6I8lGLXrsIcWzmY88XwqLvfuaNAq9hJG+dK18aOsGNpCLoPocohBd8PO?=
 =?us-ascii?Q?xbPPHMG7kpwsZG3QEYP9wuamcxUB+pD2x6aWG2YNux0dV/EJ68QvKYgKeQBW?=
 =?us-ascii?Q?HFrhSSxzAGJ9TVx2zWqjzZUO3gtOSOdfXmmAidHVcxmH9b6F8PUONh7Yvu28?=
 =?us-ascii?Q?kAkbBkhMLazt7GSscAlymbUExaCWmzf3OPEjCY21KjXM1QNd42709E5jS7od?=
 =?us-ascii?Q?JV/+w44C3n/pAfihIYsc/vlwB03Ng+dBu2rnU20wdFK49/Di16c9zleV6coR?=
 =?us-ascii?Q?B6EATFTdpKajDpLBeLtrg2U6+Wk6jAJzDJQvuCEzduhxbKhcFrtj86jXaOT0?=
 =?us-ascii?Q?rVkSkYzFcHfdpWcBTSGemNiCNeyET+iHky1opkREzy0QTAY20/RKMwtS+LPp?=
 =?us-ascii?Q?yXJlR++QPkdA6QKGtw+4D7bZr0loHrJiiSu6ZTdMo58JZ0yM8mPCm4nuQvEs?=
 =?us-ascii?Q?N15gQZNh7ljrzSh3sEONrdlAQYiBbZcuh7a44jVV9k4xnjRXPqjV8DZTeaPM?=
 =?us-ascii?Q?nnlNgzrnYl4wmQ1B/MoF7GkNevKkR86Of+qkeZpYQVP+lLWYKfK+12nCVv2+?=
 =?us-ascii?Q?6ukPeRY68avF+9FhvSTdsfxf4C/rhy4KswckW6RPFpR6px3NGsvUevAbMUkA?=
 =?us-ascii?Q?XO9XNUPltX2w9WnBVvvY07C1WyR4vcq/0RmvIrfoeKvF2qEuu/PHodlZRmzF?=
 =?us-ascii?Q?624/WQ7WlwE4+pW47N2ZVaIGsOzjrxkuHtDih+czg+POxiurmEWn0coCKpe+?=
 =?us-ascii?Q?WkuT7ooRguDyQXrApvAn7Zixt+RzhRNU4F933CA9lWrmN4PoMJf7wJkf/Djr?=
 =?us-ascii?Q?/uDeRw1XTqcnkoUXfr5VBgrmvp/GEr7b3oUQpn0oMhKQahQIS0DW74S2MUEP?=
 =?us-ascii?Q?udGIaMs6QT4x4MCnuisqAjyrSV44JmUyrVTy5h80VED8D/LA+i/7AA8ELW1v?=
 =?us-ascii?Q?LOpyZf0kdyDhF+Dq0dGVLtBpTHwNjDhqLXduZZHkEzYpaRoToN5lGDhMQ5I0?=
 =?us-ascii?Q?I+hkiLH2yLwpam1R8GU+eThhJpbsak+l96qgcmyDbRJE0YReMDqWmjCZcF9K?=
 =?us-ascii?Q?pc2PJ4A8F40tPD/B0AWYWA2tqWOz5z/M97KteplniVZOtexe?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fee491f8-9daa-4028-7313-08df50712295
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:38:15.2910
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v1vKmdTSiZFXHKP8vhxYp7BPnUK/5KPW86Nveuy5gpbfesn2fdM9fVHwqVTm++Mx7DzWqJww5Li5w9/kAAbGRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7081

From: Richard Zhu <hongxing.zhu@nxp.com>

The pci-imx6 driver initializes pci->max_link_speed to 1 and only
overrides it from the fsl,max-link-speed property. The i.MX95 PCIe EP
nodes do not set this property.

During endpoint initialization, dw_pcie_ep_init_registers() calls
dw_pcie_setup() through dw_pcie_ep_init_non_sticky_registers(), and
dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
PCI_EXP_LNKCAP_SLS to 2.5 GT/s. As a result, the endpoint is limited
to Gen1.

The RC nodes of the same controllers already set
fsl,max-link-speed = <3>. Add the same setting to the pcie0_ep and
pcie1_ep nodes.

Fixes: 3b1d5deb29ffd ("arm64: dts: imx95: add pcie[0,1] and pcie-ep[0,1] support")
Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx95.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx95.dtsi b/arch/arm64/boot/dts/freescale/imx95.dtsi
index ed5f4759f05ea..5e039f8d8191d 100644
--- a/arch/arm64/boot/dts/freescale/imx95.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx95.dtsi
@@ -2024,6 +2024,7 @@ pcie0_ep: pcie-ep@4c300000 {
 						 <&scmi_clk IMX95_CLK_SYSPLL1_PFD1_DIV2>;
 			msi-map = <0x0 &its 0x10 0x1>;
 			power-domains = <&scmi_devpd IMX95_PD_HSIO_TOP>;
+			fsl,max-link-speed = <3>;
 			status = "disabled";
 		};
 
@@ -2117,6 +2118,7 @@ pcie1_ep: pcie-ep@4c380000 {
 						 <&scmi_clk IMX95_CLK_SYSPLL1_PFD1_DIV2>;
 			msi-map = <0x0 &its 0x98 0x1>;
 			power-domains = <&scmi_devpd IMX95_PD_HSIO_TOP>;
+			fsl,max-link-speed = <3>;
 			status = "disabled";
 		};
 
-- 
2.53.0

