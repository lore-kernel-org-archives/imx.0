Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796215105;
	b=QGDfLTQn4HisXn1ZzjvlOr/Ysr1AE+kqSC1FJBVa/quXM0NCq14288ZBeubrkb+2uPad
	 qP3JvSa5My1kmXLBLwZT6b5gPxZYgh8+REdv/7dwUIe6DXK/fxM+CNSN0BPdmihZORv/E
	 ilAFd6lLS+8sKAqoi2JfKEXaSemIfeam1o11/ROOeE0h43jd/44PIz28PDvWxWVhY5YIV
	 PF2RU1AtU/Ai+cabWVQXoeOO9tetk4g7wUW8lEhcwcKDjbqOgpBW7KYJUV1NQOFbaXH1H
	 awPmbngNQAWg/GhJiw9usyWtFq59amxa6BGprxZ5FrK81Tbl8QraqBc4sv30BhyHg7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215105;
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
	bh=jDVup8R2dTFMp0kwjkABVMzbUanJG6YCqs/6Qwv4lv0=;
	b=CGaKtqhGP1l6hIDMEgS1c7XMkIEteWDiqXnJhTZiTAuGXOTeI6YY6xSf6e6ULMk4LoX3
	 hG35DFQAcNWEUHqQVx/Ht1wLajFa52Rx1TV9EN9gbFp4Zv1udEbFvzqeVvkKeH3YScTlX
	 3s3RsCLzb6k4EOxrOzLn/tygBIEaWU5AnDYwu2ZnObkJakyIT9VLfpOeiQ0maZfLTz8vC
	 H07QbBTeZ/HwpKE5Vm2IenP97RJEbaVjqIbm1L71JLJ0BcD1+dbUJtmC45Y/MQjMZ6KZ3
	 SF0lF10SOxEj4wXyBz3t5/iD+5PghJMV1ry1TkIAywFqvOrXR2c/rxhHFL4WApe+HSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=YvxfsGul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.63
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011063.outbound.protection.outlook.com [52.101.65.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD48D606A33F
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 12:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD48D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=YvxfsGul
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VRfnLuLEMCo7ja28Ic7f66f4YU4kJ/Wu1Gf9emlfylw4/rC3ImQ2Ge0f3iJ+W1onvz79eYrBD0YFU+YrEp9vwWJIhDJDh8yWtIk1va79J1aKIofpceuSz94ObA2889iufR02rcfEmxFgQ/lmuBXsoXW29COGhcd/IiFqR4YeZylhnqwTXmDYlr7g0ANROvxyaIrHcAqJTTbGWdlGNFzqbTUlzDJCkbcdLEeOiQt4DmVWsTgsh7p5schfos1jY4g84ux+3AkP4rTtwz9p6yamriyMirtUzeHWgvxYwfiqPwGJDKTN9V5HMoXe+pBk0e4fg3UFWOz//LKiCo5aJUY8Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jDVup8R2dTFMp0kwjkABVMzbUanJG6YCqs/6Qwv4lv0=;
 b=TQHtc4GwbWiXV2St1B/nawFw/WwLjnxqD7jUkQ0hsPa2VivASU+D92aC2ZyHtKboDnMdYWCh78P48w4t5g3kheAY4hY2Gy0KYrr9yPCxGpeA0KN2LDzDXPuFj0KDGK9MY4nZD2ssHQRrsuva+VhNXZxZXJDCSTVJDmwoHVf9y8sg/vBDRfAJ9/0FK72JUzl76kHV431fkEP++M/Vr7vt3hy2H+1Pe6BLFgtKN+0kXtufTG7boCkUbWjSDjYZUtkxfzgW/gsm9U5DaUnigQDxzID92CDZyu4s2FZaRtWFvcG8hPoNFLiDcdIjMgBH319B3Piq9b6PCHxM3MY8ewXzBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jDVup8R2dTFMp0kwjkABVMzbUanJG6YCqs/6Qwv4lv0=;
 b=YvxfsGul6ue4oCTnRWd+2rP/Ri+jnq7QrV+SoYxNlJ72z5u9+3iPpKEl4E81TjziozFQMcLaid1FVToaIhqroABTQXu2UtImiQUzxo6MKlluInbFOVrY5kU5zJLr4hir74iQUehtmB1LYbkwx7KGOiquuukh6pg1rA+uE00coPMoDY0XxMenoboZ10kpnfJKJ4Cbl8YkW79GqkBVYbDoJT+sQNMBRDgkpgPRlQGersV5RNMIj+3uaCzsYMBfPhZuO7gV7lkQnG6+QteplB3VSn2lMOhw36HHB9JVNgCLaHa/NIXWiKOt/V6SFMTIf5Xi9sO8weZo7vZM1JCV677ZHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by VI2PR04MB10548.eurprd04.prod.outlook.com (2603:10a6:800:27d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:38:21 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 12:38:20 +0000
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
Subject: [PATCH 3/3] arm64: dts: imx943: Add fsl,max-link-speed to PCIe EP node
Date: Wed,  2 Dec 2026 14:38:06 +0200
Message-ID: <20261202123806.1212541-4-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202123806.1212541-1-stefan.ghetu@nxp.com>
References: <20261202123806.1212541-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0050.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:92::13) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|VI2PR04MB10548:EE_
X-MS-Office365-Filtering-Correlation-Id: a0ccc8a1-0bc4-4df2-9e26-08df507125cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|10067099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|56012099006|261022105027099003|261022075727099003|261022113327099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	X9tGIW+ensXBQ604d+CUSZEbnCzkLL5iA6dd0t4A4+7A7QS1FugJL3sC2bm31MlCjHRw9/xmHUPefULzGHiqrX8PT+77AvJ5ONT2on+ZvwovXIvl2mKNJ2hIegjU57KlCStMBlaZgF8UgE/2VxPaPhD1f98yqHdeGi9jKeoFOfHBFrNooIToeX4rkrAZU2fIByekhjqLc7F4GsIAvWTGzYnTlF0bI1wKU1TEAdSRYDBBifLdNAuvEy9kobufXmEnII9Ii1S8tuEzCccEsyS0+biUGsqohK/tirwn/shTXPMaCoAK3/82wmWfaF4JfNY9YNUkxHCgJfrTE1law6aTFklgGMsXX9s1wU3Ziw8S78E93UjiXnF1mazu9o/EO/O9+iSHzsuX/OQD1KFhqKV70Q7biXfr83oJTth8zmGBniqTcYwWJJBZMWXRxYB3umZcETPmwZbYXs9HE7JNZtSBr0HA4d8hWw7nVpsOgAAZmYZ8NQqwD3sUzat5qBltctYXzL3jdMra4noGLYiiEWp4RdPCiQqzPG52sf44kBs+Ashmz5ODOhxBBbC6aJIxnGkRxm8pVbelhDMd+TkcQwKk5eB+2G4YAqFSujWnF78c2JaNchCZLzbuVP/NdGA9oXhoClVHynq7zGtSjiRQPI+w5KCPf03kvL01bcDNxo5wsys=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6PR04MB4472.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(10067099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(56012099006)(261022105027099003)(261022075727099003)(261022113327099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+298++jxGwZz55uuyYv2oD5B0vefBASj9C4SxILsDXryzU8GQ/aFDqaoVdeS?=
 =?us-ascii?Q?HmCkdV8R5aJSmbj92ucQu2pLbu+Gdj3J8vXg9NP/zqOhNUvQnQPWI0w8N1KY?=
 =?us-ascii?Q?z4E7AX7u29bnpBnrM3XPDFmoAleLUXHAvzaAFCriGolBpJ+vKNraWokDwLYk?=
 =?us-ascii?Q?y1CySR6TQG8rmXYRTKT+6R3/pKf3rZ6pq5NnDDhGyaM40wyLC0RE7kxtNxdJ?=
 =?us-ascii?Q?TB54MViGCBS+ohC2j5U4K2BLxy+OUL2gNRWSLnieE5oYIR0cfh+xus4ApJ5a?=
 =?us-ascii?Q?tYcfGjwpcWojGeKUg+62+1AAyvwtGHO7dYWVNcj+vyha3nIUBC2WDFiUXJg2?=
 =?us-ascii?Q?UkZYW8JpnSoxAqoQgvnj0DAjmlVgVpSeDJFfZCLjyY390wCO0/Lnte2w9yrf?=
 =?us-ascii?Q?6U2wr/DKYf8RwgRP5idy+1m67mBuKkwuZkO2jCUYmnGpPTDu7bqgAz1+fDQD?=
 =?us-ascii?Q?B1AKnIPvIdfjBLbusVfV44qFnIk4M5uRHd2nLgNlei1wW4WRPbcRuEzHI7Wx?=
 =?us-ascii?Q?XF3CgsSw9KPjU1jOp4sMjAAy+VT/ToofjMy0UyJHl47BAqDl0iDnVlkJrYVH?=
 =?us-ascii?Q?Y1ZEJDhSw+1UNXhfdKPX5X8N9hpzBc1/+EWqgpsYwqKhit7KyBK0/Fgwv3Ky?=
 =?us-ascii?Q?gLSE/KehDZSnlLxLZFEWxVX9mN9JmRXV4nkv33vxbiPWuO611dS0HVxGOZYq?=
 =?us-ascii?Q?pmocRySzdvLaeCjXXEiFdyzl2O0fCQCB0RtIDyi2SuKiME6XvydzfiN/FWhh?=
 =?us-ascii?Q?9hxxqaujx7wDJZkwqrS/gO8rW7XMEJpv4A+7uXZmfnUXte32n/Bdxql/7oAw?=
 =?us-ascii?Q?/t7Q7oUUQaLi3XO1EZyhbNtsgDGuwnzhYPp8A7sl+H2QfYb+j6jH6vVy7b3D?=
 =?us-ascii?Q?ZnWPV0yU5lV/jByJeaKM7fsyHQmrtNnDtilXNX8U/S7Ivyuz0mx2T06NDkyz?=
 =?us-ascii?Q?CdpD2sih8SLJAcAY6TyAVvEDW9hDEaxGRN81n8SZFzBenfyXGPGpS4Mg305r?=
 =?us-ascii?Q?b1gooQsp2rwzYk3eYJNIpWFpheX84kvLoXXatdbj0Ds+OThmZ6uNuunG4fHW?=
 =?us-ascii?Q?xPAe8bQ8pUtLCkaB25f9fu1Om5pKfRYd6hIZXjEaEFmCAo5c9XaWtqWBS+dj?=
 =?us-ascii?Q?83uC4xDQCRK/gIOINzIOOy7MAn53zWAj/ypQHtYBxu3jfEBYcNIBfiW+15m5?=
 =?us-ascii?Q?BOLfCuKD0TyqQoa3Fxulm7QnPUXgSfd+lyyIPPe17bCbAq8ybF0NY/ynI/Ah?=
 =?us-ascii?Q?Ayp1xXS8O7Hmb27MdM7GmIorDXQeYQFzdOWldt/NI5/KnKUj8/jDAvNqrVGq?=
 =?us-ascii?Q?jKclRUk4H6XK8LZSFpB6nc7CVLS5nR9X4fbOX/dHTof8UjPIjlqUQ8NnCpcr?=
 =?us-ascii?Q?mCWui+mKKz7T7PecFO4koFHrSVexzhUz9IPEEY1IchYmQ0Knnq9sB2MRPy0D?=
 =?us-ascii?Q?sET38uWszCRks/jhTd5SOSkNrYS0zJA87zSw/UhiDmRlOeSzgFU5OWNmxrRN?=
 =?us-ascii?Q?qE00X8xfZEvBFDDJb1OaoHp4Sw6+qNtr54jcucCZCiDI+Q0OqvqttGccVEFq?=
 =?us-ascii?Q?UqZFa0rr7RgmcIwt7dAydxjrQCE5zv+XuRKbZIVyqvTym//IGJpq/W6XdZ8Z?=
 =?us-ascii?Q?UHU87MyILAaVNJS9WojrGe6rrc6CMQhvGW/UEYpG9GF0z0MWsZV8rHCxQcMg?=
 =?us-ascii?Q?RMq/vIJYMkQiX366yK2AnDAS5Yxjeu9KhaDFkuMoazqHgAMs?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0ccc8a1-0bc4-4df2-9e26-08df507125cc
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:38:20.7010
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ttAAIQnIuiQB/CyXoO0sdD2lbHNpKJkUcG0nUNqCTVDpCU/VQoow4Xb+CixhKsRwlN8y4M4W3oG7Bk5ZXyxNDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10548

The pci-imx6 driver initializes pci->max_link_speed to 1 and only
overrides it from the fsl,max-link-speed property. The i.MX943 PCIe1
EP node does not set this property.

During endpoint initialization, dw_pcie_ep_init_registers() calls
dw_pcie_setup() through dw_pcie_ep_init_non_sticky_registers(), and
dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
PCI_EXP_LNKCAP_SLS to 2.5 GT/s. As a result, the endpoint is limited
to Gen1.

The RC node of the same controller already sets
fsl,max-link-speed = <3>. Add the same setting to the pcie1_ep node.

Fixes: fa6067fd8ea7b ("arm64: dts: imx943: Add pcie1 and pcie1-ep supports")
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx943.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx943.dtsi b/arch/arm64/boot/dts/freescale/imx943.dtsi
index a564488d9cd7d..211605e29bd8c 100644
--- a/arch/arm64/boot/dts/freescale/imx943.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx943.dtsi
@@ -293,6 +293,7 @@ pcie1_ep: pcie-ep@4c380000 {
 						 <&scmi_clk IMX94_CLK_SYSPLL1_PFD1_DIV2>;
 			msi-map = <0x0 &its 0x98 0x1>;
 			power-domains = <&scmi_devpd IMX94_PD_HSIO_TOP>;
+			fsl,max-link-speed = <3>;
 			status = "disabled";
 		};
 	};
-- 
2.53.0

