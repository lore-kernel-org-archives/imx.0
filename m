Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796215102;
	b=ozCT/J7c8irT02xRPUMsZTcb9tA/ymEeT37o05wgZ5tAeyEiMaUhE1JWoRE7JN8zJigg
	 zk1boF+At/YnNeuPDHDRNyiyPQPL2yZ7sNibjYa/HhQ5ybG8jOB/NzYEbeAC/Oq3aPHRL
	 uQVPS833o+k3J4XMYyPSjIlt1auWVLY84K+tGUOtwOTfptDqnECrZKnVCiGAyPR/FrG2o
	 gfrblyPJ+gn0oaK8Wz9JJoVPxNT9e6Uia8J2SoZunLBuGfb6Iub3BYqukEIpFk9Juweq2
	 wZJ8NGhVvHejqNWHo6UlXMN3XivBZKMmJWdZl0Y5IGrINFR+IPuYbmN/I2HqUgAG3kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215102;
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
	bh=CmF+Lh1FTd+L9Bsio7Rh/0VNDWNuYbNyyVqJJN4MHzI=;
	b=ROk3qNQWFxJGZzQypbaHnUkCieH9nLDkerVMeSxnnvhbkK2rHtzBhLJObdOf6cGPLqGQ
	 d+UPJA9DXi+iKCMSEghyMIQZdy4DRRFn75N97ehZ5HV3hltvsSMvmgI8q7CqRLthcfUCA
	 OloQEEO46cUPYJkWIOZCh4wwXEFmj9UwwQBnu3/l4R2oFeXXrz3Y/bonL/Y4ZlbH+iyY1
	 uOugdiyUwYdmIAkfMrltI1On29CNbIhM+394rpX6D+cbGfomzVQu5Vrn14IcNoKgpaF7P
	 2mq7WCd3L4EQcmSF565d4FJxnwmsdiTt9DI+6yc4I0sCWnu7qITxZlRcVr5IUo7LX+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=bdoKU7nY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.5
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011005.outbound.protection.outlook.com [40.107.130.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177EE606A33B
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 12:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177EE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=bdoKU7nY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uejjmn8Zt56RBG3wiv7RaTFFpRWr71vlIzbNLXgW4NR1BWtI6IWgmJBRVnYUDN1WNTqn2kCmlFeXYlIXzTm8/wsV8A/mhFJfJijLDiIzywgMjKu16rt8mkB7wLIL+bK6F5wWEGzEz0T/woWohGHEDyAwRYQp9tpZh68vfuD9NlbPfq6LFjSzTW/Ap2A/woVfHvlrxwN+PgUifbDfyJEKwQWqm4vXWAQhT3yls35dh+5R0xYIZlXOVzzD9uU2Nmp+FueuvjEKO3Ag/TbGWoltTqy1duSzglSKeeVLXOcngmiwndFmJhl+hJNgc6CCdZs5BX/I9H9mj8VXc33dtRuXKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CmF+Lh1FTd+L9Bsio7Rh/0VNDWNuYbNyyVqJJN4MHzI=;
 b=UTei24H/ZrnGiOqqf89qj+OehUCaB1MBKy8U4E+Qa/sQxcqHICZreHAAh+2TcX26ZHkrggOZ9W2DOnpxTLOGYPnSDpLsx/yf5k1P1Rgtq16TW3KnIpdN33xexQEJODjsoVMl4C7vB3RLXmcitE/knlvgrSUHPiwnijObk8oTKZ+aufHjb4emq1Z41VJARQ2+MFBcDtLVuQuVRQnclEAmi1jCVrnvRyss3/Wh7oeRGhpxAgRMLFqqSx5koXgjPOlZrNt1F+6sMWQ7klDPfXK6VvFA2Z0FSwkwj7mCWBoVxvbIdFGxo74Zcb30wzc4JG/SeA6Ugr74MwgYx3Pxx/FjTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CmF+Lh1FTd+L9Bsio7Rh/0VNDWNuYbNyyVqJJN4MHzI=;
 b=bdoKU7nYUR/eVmWj/3jTiHbHqlkevTKGOM/+goRCAkcNV9Vlw24EtRFR24G1QW5uMMVRwaHlg3HjUv8V7od9uTzI7hzrJHkMgPPVD96AttFjPohMkvTt1JrkoZgvSsf+K1LNrFQUhZx6ssWzLYrB/Ajc/CLdlRyadnAJMP41Fy+DafHVpuMUr2FquEy4Y0SI18Q5d+5l0GP0+oxjUTIF4dOAihgNSA5ULHdzRUElwZZVT21SCj6RpLk9M6EpCAr3Lt1t29Tc6botZkXhovgp4qluXnSgF/ykRCRDzFAKO05SyzpyNjxCSxyi0qLy4KrrM/N4Bv9m5TDWqfllb8XQ9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by DB8PR04MB7081.eurprd04.prod.outlook.com (2603:10a6:10:fe::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:38:18 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 12:38:18 +0000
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
Subject: [PATCH 2/3] arm64: dts: imx94: Add fsl,max-link-speed to PCIe EP node
Date: Wed,  2 Dec 2026 14:38:05 +0200
Message-ID: <20261202123806.1212541-3-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202123806.1212541-1-stefan.ghetu@nxp.com>
References: <20261202123806.1212541-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0327.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:eb::11) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b4483ad2-f4f4-43f2-3a28-08df50712442
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261022113327099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	9whDbjMkWr5YaDHm2STCGUON9TmzKVp6o351TctZRFHvYCT4XrqHqvPlRS5ZAbCkSjf0pP4TrILBwYIh88hImpbiBIWOdHshpGP109HVPRjw0F5Ee3omSMjj6yS+GigQKisR0K5fm5e0gwmpLClK9+o+vjF1/fM7HoyjSMsun9fS/yqrcQRqX0K3Q7IJepl8I67KcMJQCmSOoNBZOteSgW8y0JV0bmxKk+JsyG9Lpdj5wekzziwJhh0ovmNTlSyg27AOh49GSjknqxvEaXAeJjdp93dI5Yn4Hye5OaiJAAMdWzQYzVGbO67bgk/XV5b3SJYByAd2DB6rgb2YTDY3iixhFOUCvI54H6PKPtVf065YpjdO1egg2zmr+gM6vkPOapFqkh5lofujNcJzecbMiDGurCddS4WJqKEXK81O+1MAqlAAHKDpWPA3CiqLFgzo0UP8SNa6aLS5LG9+5D0QBumHi9sReyhfUo1ehDeIHy1VORwPhBNFiSYZWX8GR6kwUunzhZnwKlJW4vhW/WBso3OmrW+/hrU9fwImhJu6/KLHMFOut6gWmVxvhmK0vipvGDeDqkeKCwNAaQkQ6dSP3y8LUvh2zAxJBLiD90OecXtBu9h4V0iU8npSiKQ0w6HGtEeGqHPbQJ33CAEmXjhpvBzesa/IeRhNY+z5pBB5EfY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6PR04MB4472.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022113327099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QDAkplMECeQHHruocPwzsKcqAHJ7FOB3z/rGmbHYfh6zSO+i2ya0+7/lO82y?=
 =?us-ascii?Q?AER2ctXGGQQmqa/G3XRI52RGFRaQAcQfsDf4k37V2BnGq1JG1VyYZeUGZQ+C?=
 =?us-ascii?Q?Oqy52743EF4iad7Oo2fBDwranLIaxS0QmtFPR3csCPIIT1pRAGcXVPbLptps?=
 =?us-ascii?Q?zT2Fysrry/pjU8Q4bc/T+8uRT9P1pdOoD2OpBZsrig0ee3k1HZl9PoZfoogE?=
 =?us-ascii?Q?zJgEXR+GcMxhWSKBAj5cikt5+pLpfddrow/G4X2Tj941rWpqYhpOKVx5Ti//?=
 =?us-ascii?Q?rRiFGv4FMkW7mnFLJFVQWguLB4H5JZv7T8IITCaScOWO5eh8gXoMm8xG0xWX?=
 =?us-ascii?Q?HFC3C4+xLMJIj5RQLJdoJddUBUUqk9ikjlB7RyBGphgVNDdpZs0pcf6Pxhoi?=
 =?us-ascii?Q?kXY3GtqnRMd4TB/gHFK5/I0YtPs+yR9GoiaIVEXI+eOhBcSY3OwmLUHZXQoF?=
 =?us-ascii?Q?4A+ysUpTP8YmOg3CmTAtW/VWmfYtEKGHS9qFcvLxd2etlYr1rcwJUTuSRez8?=
 =?us-ascii?Q?e0X9/ZHOpsNva4lv/a7YRieE46WbAuLsUmdI0qNroSvHP39g2OydAUD617Nc?=
 =?us-ascii?Q?J6N1DYYiHV42gltQoaHXul+l8RzoqGUDXqAaH+vQw+u8Ftihp3m5mhZh4yw2?=
 =?us-ascii?Q?Zr+F4SgL01iXRfya1C6Vbmlwrkh8kHrNgTYm4bwh5HvymPiJ+XEDyivvzj9H?=
 =?us-ascii?Q?vZ5xnk9ND1KYGYS6wx9u4FyZ1v5obta8QqvlBSrSQ5Dzbo+Nye8Z+VWJvwgM?=
 =?us-ascii?Q?ISKmDtgteRi9H5GySQVAcxKT+6v9FlNV7RZY6onoMueZatXPFJ+3kFUiD85p?=
 =?us-ascii?Q?Oo/+QWKYqrQzP3PH1L2xslAKV22+7IC5wUr4G4BT12h7M45ZDy8KEA0xSMrd?=
 =?us-ascii?Q?/NVqWKxkUsfytFtaWRzI2t0Qjxo39sqqTAFWQTxZXDb+CbhwVBUjGC5bYzXQ?=
 =?us-ascii?Q?5QgsBdRamHhLRkHW+7Gf2mWCgjKB+767/veINV9AetmmxOjpqSexxWbKGh69?=
 =?us-ascii?Q?JgjydAG6f+pZymOZaxebYU7bDfUfi/2zvjUMF7gbak2IDSqaIzK3nVF9k3tB?=
 =?us-ascii?Q?Noeml1pClONMIkhl+hGhwcFWgL69nPJ/J6NDDlMnDNcmbwuH3VoH1lYI9gA6?=
 =?us-ascii?Q?/nflWYgWPODsF/75eoSKLJMbkYHTkVSbvNM+4B4sKocE4xh1g9fovh8/KOmj?=
 =?us-ascii?Q?DfVTKCtho87b28MzsCu5z1+EN4J5QNkCsKa7ombW3BdKb46lkhsFBmPYN+mY?=
 =?us-ascii?Q?zopq8SC2g2Cm86foD4AydtddRo1UI5HMvXzEzhhgRWbMCN+XSgRx9jTiJGLz?=
 =?us-ascii?Q?H04N6t9dic5laFBQ/Mke82uGN6dw1jXIAPWxonKsG/9KwGUXSEI8nDdSjrxD?=
 =?us-ascii?Q?bczKG5TXmQRFaK1rqg8xK0bR8/1Y+aQEEJFyQ0IcyY+abC+MdLtFuWRQUood?=
 =?us-ascii?Q?DuE61ptbECKCObwqrw5PqEQoEfNxkAGaG+BhDZmhkt69u9i/E2ROXW9dUI85?=
 =?us-ascii?Q?pFIV4YHjXn4ttgTxiCwX7m8Bz7HFW8cl4m+/BxD8wXGTOYIymrIjEG8zZoXu?=
 =?us-ascii?Q?eX4+tc7lBoCpFl24cy8m2U/qR14DikE4WrsCZQ+kiEuk/3q/gDryG10EjGA/?=
 =?us-ascii?Q?nu+6iDogQth8IcGc70EAQ+e2rYfqHa06pvXa597nT4XA0WrZJf7pZmKRMs5i?=
 =?us-ascii?Q?eAaH+oFoyG7StL5m+UsHmQIUiqriOFRLl9ROfV7b+uY1oHjw?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4483ad2-f4f4-43f2-3a28-08df50712442
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:38:18.1467
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hneyqL3hN65inUMjrGrzKhHvDvZbUgFBoRfJlVeaw0qgzq1poxd4QpL5EazR14Pgr1BB5vYsqR+A5zLyv4PKIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7081

The pci-imx6 driver initializes pci->max_link_speed to 1 and only
overrides it from the fsl,max-link-speed property. The i.MX94 PCIe EP
node does not set this property.

During endpoint initialization, dw_pcie_ep_init_registers() calls
dw_pcie_setup() through dw_pcie_ep_init_non_sticky_registers(), and
dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
PCI_EXP_LNKCAP_SLS to 2.5 GT/s. As a result, the endpoint is limited
to Gen1.

The RC node of the same controller already sets
fsl,max-link-speed = <3>. Add the same setting to the pcie0_ep node.

Fixes: 8cd439f177589 ("arm64: dts: imx94: Add pcie0 and pcie0-ep supports")
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx94.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx94.dtsi b/arch/arm64/boot/dts/freescale/imx94.dtsi
index b2bfe651b7be1..b3ddc7c796701 100644
--- a/arch/arm64/boot/dts/freescale/imx94.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx94.dtsi
@@ -1469,6 +1469,7 @@ pcie0_ep: pcie-ep@4c300000 {
 						 <&scmi_clk IMX94_CLK_SYSPLL1_PFD1_DIV2>;
 			msi-map = <0x0 &its 0x10 0x1>;
 			power-domains = <&scmi_devpd IMX94_PD_HSIO_TOP>;
+			fsl,max-link-speed = <3>;
 			status = "disabled";
 		};
 
-- 
2.53.0

