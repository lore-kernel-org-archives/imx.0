Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655663;
	b=xaAIUbj1YpiMI9WdjSSFKUVZw0HU+9dkcJ3CGCLtT/pj98NJOGT/7Xo1yTZzSt0dazjB
	 l8S+qQ8pAGvXWmGXWUjN50aimkHJTHj2g5s8E4rnbMM6d63/IRa8d7XpuqNoUgUH3moeS
	 9qRN51GaCz/UrF+zhRM1/j1MGYGEr6DWLC/06UtQ298M02Gy7DL3o15Nl9N/lMAbB7GMJ
	 1Vn37fkoaDDZmx//heGR9C3zcLjDygBojX3F6N+0yx6RhHxuTOXwLmGNfoV7FPgciBKHl
	 YwLdVUEgrZmE+swrpOF5SMZV8C3M7+WLdkq2v7htYoyKBe00109Jr4/JZccBK+8aQZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655663;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=uvdRkD7FtcfzK0MtQXbmerFmZWKPI9tSyMavBiJd4O4=;
	b=ZfMpOOepN1AV4kaOt8YOOZ6AMogBYPVd15fk89/H+do3UNeBphxN4d9tK08lBA3ntwTV
	 isCViVzO7zOMEtE1Ngi9iJTXUoqc9aC11tDQ2SX28H4nS1ZgI/W/PnJfcgyAhaxdN6jFQ
	 rHyTSoCHiztNR0ww3FjJL1/w16DfYL2WpCQYi+WlABxpjI94rmsA1NRX0j8DdeMpQ67sL
	 V/g0lHoh8p+6Aj3qEtjMwm2fhfGqqaDFGt2GvBla9z7MDH3E9yojt7yPVYl1XmjWfPhIC
	 e4DnUruiJkVZVAC6aGc8mj3y8EXscjFpo2QMWjDk+osNrFs7dbyx2YlkLkBO3Tdln6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b="Bqazt/4e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.25
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013025.outbound.protection.outlook.com [40.107.159.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495D3606A69D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 15:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495D3606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Bqazt/4e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XCFnLKzd4EsfvRaKrwWJWxplVOXuQnKpcdCmUOZxdXSSG/2anK0YJgaKAwE1Q/Z7LuxWgrotkUrX8N29WSqbWZe2zGtf2+Y4VWWsq73xQjR+H1urbc4rciAiaL2Lt1/lyeV42Rw7+9WjktIlertdijn6pA9PvmvH+64diuAL/yMNlqh0L+ESMLaGABHGxQyBGWC5JBJPGsdV8B8DkcuhDOHONAAt1/QYNVtx6sTz9ek+j3La9EjewPMowyx8JhqQxoLg31kXiIRIDoa6bFVtvf+PoNv25QmcGUiljLRtmHS99eeKJqmTKSJkLCVrGoaWseK1MKYeP9DuTTMEJcLJug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uvdRkD7FtcfzK0MtQXbmerFmZWKPI9tSyMavBiJd4O4=;
 b=gsspVTBXh5GkAeXK8QyuMtF4NKtiQp17qiADQx3a+ypDzPkzGtvbaWG+taP9yXmwwxw6i53rww6Sg+V763pkGGMcXDI+frddHQywFY0xMttBaoiGMV2enrevzU88xVZyxbrvcDDbkLwq5MA9gfBgp4p70RGIMPMKSBiq1jcfayEo3ydsJ5j7k7JQEBEZn2h0znpN5BlSI+4ZjDzEr2RsNaOwOEbwqqpshan0vjV1evxwuoXXZZkHH5AAuGFnYzBLUmjAor63gnoyQlDXyKD2cCQdOgzVSCN2GeGi2ViktMtKFA5OFhMvLRAByrwuoBdJPPqAvVwXAuxHzJPc2+jvwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uvdRkD7FtcfzK0MtQXbmerFmZWKPI9tSyMavBiJd4O4=;
 b=Bqazt/4ewvLkHdOUWOZKk68UZ7akHTIKH3cHvGCG1L0M1cOn6cmQlFw4srSBEOQAGzsIDro61IQh1SA+gXtjZHIBK+D1p6k7pNxMb29EkEFsLO85hxDQobmoAmoA8MD82YB3PGOtngcPpk39VYI8ay4duXescP59hFj85Og6h0i8Rg8Zggtq0rUwmBzB6OEls1ThmZPmQoNCKLYaU3sJk6m6Nh1f3S/wDRHhvQsPBmk+JXDsWqnGYwy7N75oB72PcM5Qc7ee4ui72yTKrL3sRB0DZGOYFf0QmzcYcGiAfXV/UpGmOtMINgJAYa4cpnu1HmzGzYZaWmZXN84TT8RPIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AM8PR04MB7474.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 15:00:48 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:00:48 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Richard Zhu <hongxing.zhu@nxp.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LnxRevLi@nxp.com,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH v3 1/1] PCI: imx6: Add default max link speed to i.MX95 driver data
Date: Mon,  7 Dec 2026 17:00:40 +0200
Message-ID: <20261207150040.2949859-2-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207150040.2949859-1-stefan.ghetu@nxp.com>
References: <20261207150040.2949859-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS9PR04CA0043.eurprd04.prod.outlook.com
 (2603:10a6:20b:46a::13) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AM8PR04MB7474:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6915ea5a-4a72-4c8e-9e03-a1b644e73aba
request-id: 2f4e1ea2-ab5a-4a44-d7d2-08df5472e074
X-MS-Office365-Filtering-Correlation-Id: 2f4e1ea2-ab5a-4a44-d7d2-08df5472e074
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|7416014|376014|22082099003|18002099003|10067099003|261026121527099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	BdeePgM2guXBnOX115RN2hn4wqIFT9O2jmswZtk89T/R++6ULH++bk1/AoiomsMs7b67w3KM/iNbP0U9nUK4D2IVMfEfE6diOYcStzA+eUJJ6UwDs3UqqoHLu5TmUM7YLJ2+FvB329+ExbJWJUF/STVSKltlPpbm0BdMFG4emhLrD91wv4QNSU3mCt5hSsglm7naD5slsnimTjYoFnipstasiRp7bW2hpt29fACQiKXEBialoToUFYjXO1Kfb6TAE/jfKTUCldeVniUnh1q0oIfQaEd0Y8CSn9bS2R9YD9EQVbA67qfLjPZ1NTOXjkW1lDr24i4oIPtKf3CuQVTEDJD77zxaUBlEhf6rA65gGBRA2SudSwxcCQUMPiDLdEZSm1oMccrO3hBpnbPleRHv02SQtaJkHcwH3fXh5x6foJqv98bIyGd+bNC/31bP3d+ltyKN5eeD5DRdSHmLYY024Xwpw48I2bSgLSWxfHkB6RjhfnFlAn3peXKjfe76gR0VlIGu9aimpLoTkdDXBw88824JFUylE4FZ/94dZpB6Dge75HSBwXf7znYnY4tRVt2QwNtDBuoRhenSYHaxIQhJgfSBcnEzS4oMzZmmnwl/ieIpeEZgbzN5Edqafj5zlK/IaBtintqVV8QBJ0PqLqv1MilVzIjTHTRxNyDhLnOSfJ8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261026121527099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WlAWS1q0Ei973u1V4sCCYN8T3rEhLnrlM1Gnq3N5S+lHUgTF6Gj7Fo21g7PP?=
 =?us-ascii?Q?mq7cBeT3Z/9Zr5zNEyVwmYuSbOGF9+5P2g0ohH1GQd6wzIBQOLcdGIgUVHN3?=
 =?us-ascii?Q?o5i8TLzMGm1Yh184dkO0YssSsOz/Reh+FjzL0BjcGc6AN4qkrLn71AuO1/YC?=
 =?us-ascii?Q?oCGY+dqSvAtQUi1+BfbLsRuCdO7Ze/T7uE5j4rg7azsTZIeIEgDM89HU1+gj?=
 =?us-ascii?Q?cwYaC/KoJZr1lFrxu4vYvQdcpmr2xOHL184DYaxaEt0BwrTCPEmCX+0f0dI4?=
 =?us-ascii?Q?OSU3e2MTEpPVpKgoPdtU27GHf8PNd8vvdEwE5Z+wrj4C9a55cBSCyw3Ev78W?=
 =?us-ascii?Q?oj6M4jY8hlzvvwDGctbQgaB8AqstyvYGW9yFQgGY0I+eOWhMvsTULQ8l5lFc?=
 =?us-ascii?Q?ncorGOZyC+KKOawK8XdRyaxZf47KvoqozKgpdTPqT6CEYD98frCil0aDRoK0?=
 =?us-ascii?Q?mYxS4/fniHk4CvLluNhwWdyfYVqf0LrndlE/IUjvvb2Onl3m8DuSoQ7vPJq/?=
 =?us-ascii?Q?JDxEZCFKVwKLgVifRdybC8zGU3Me7mXqAy03958AL8ZkKEc28IL7my6MaeYa?=
 =?us-ascii?Q?hn18sfj+ZqEncgykjvkmoVwGycuFe092x2JdCSPk1h0s8Ng07ErYracEe70M?=
 =?us-ascii?Q?Vax/1WOyQeiz0bmUFeizZjPeEJwrQiElL1xL5J5LYJMPKwoIfOVk/p/sHas0?=
 =?us-ascii?Q?r3kFKPA8I2MOIv68v9OwgI4BOsvP3vopX6rn+eDmgY8AQ61k57F+RodmKELU?=
 =?us-ascii?Q?SuvRJj8Sm48v6RtgedsxBEOi/D2GSG7V3eIR00hpF7mkd6g/LyEKiDIOePDA?=
 =?us-ascii?Q?OeUYbypz6ThOdU8jK5EM4nTu3hjMGHZckpmkGlftvVJXbL9jhR5d+ICS7/XU?=
 =?us-ascii?Q?RmP9eed/cSH+MAt8P6C/nCPJAKoAhwLmOx+kMiG2gk1vg6sacLKn5NGJ3Rdq?=
 =?us-ascii?Q?5f3EjK6VZhdOHS9+hdIsCI3kbFclOTdHVay3y973Hcr1/MbI0Ql94nHM5S1k?=
 =?us-ascii?Q?iZB4lcaizAjoxNixTjEj7ChoUb1up+JL3xT3wNnSYajpBAeJfibd2iP10OUN?=
 =?us-ascii?Q?AKM0DsKkHDBAsxicTQrwpq1s1nsroNsYSKxMpiZjQSJbyaiIjlLA7c0itwDl?=
 =?us-ascii?Q?fM3y+QczzYNIrp/qv7Bt4+ZyK/eMwb/L1pVeTovXudqJM2A8h1y7m4zBH2eI?=
 =?us-ascii?Q?yS0Ecbk+fs5TGUgeXZDn/F0RlpzVKHDwNlqd+DLiHbawNxaCpVHHW5JQt1ds?=
 =?us-ascii?Q?2yKfdiAn4m1box2eM4/38pmdcXf1vOKgIdqN36wHxauOh2mKwVylekygm7K+?=
 =?us-ascii?Q?aFwhY3+fjNgs1f3vpD9XVRgVDkKRCaWQl3+0E/99v+nc8uS36nlYzdA9uUhT?=
 =?us-ascii?Q?C+qbCx81yjNd8IjX+4iUqur9QgiqdrhEqtAHOCqqTH8STwvglykTSPKpxGsY?=
 =?us-ascii?Q?fFzEVI1W19XcVNLG0CRHl6DlDnF1cBlyvKgMGNNgAXgaQQsMLUc7/u2JjanB?=
 =?us-ascii?Q?1+L3ItsgCR/5hgrFnWUAy5owpitChAUWkjvj++vEERB9Qg2defmTbx1LD4tG?=
 =?us-ascii?Q?FjxoGDqxmwKG6o4bvJ8fbwIa+M5+C2jYZJ5F0+i50AYxokr2B2kjwc800U8a?=
 =?us-ascii?Q?b+YyJK0V9OzIU/2LFKMwgbVezcouivNkuKfMqjZ2aonQGvVj4WOEKXhl6vD3?=
 =?us-ascii?Q?NlbbkIrip4BTHfcEUXTi6+NPFkVsBtkhnNM4OXaDX6jsOZBH?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f4e1ea2-ab5a-4a44-d7d2-08df5472e074
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:00:47.9936
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1U1Ck3qYrggBeLUPFnVuJEFAjK0gBhbxMqKlrFuBaxYfEA+Cxng/cpwEudoxtjR4qyLGXGkWFSNPVMqPXmY8YA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7474

The driver initializes pci->max_link_speed to 1 and only overrides it
from the optional fsl,max-link-speed property. The i.MX94/i.MX95 PCIe
EP nodes do not set this property, so dw_pcie_link_set_max_speed()
limits the endpoint to 2.5 GT/s (Gen1) even though the controller
supports 8 GT/s.

Rather than duplicating fsl,max-link-speed in every DT node, add a
max_link_speed field to struct imx_pcie_drvdata and use it as the
default. Set it to 3 (8 GT/s) for IMX95 and IMX95_EP. Variants that do
not set it keep the Gen1 default, and fsl,max-link-speed still
overrides the value.

Fixes: b7d67c6130ee0 ("PCI: imx6: Add iMX95 Endpoint (EP) support")
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v3:
- None

Changes in v2:
- New patch

 drivers/pci/controller/dwc/pci-imx6.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
index 38a59795f98f1..149c1c3a4c155 100644
--- a/drivers/pci/controller/dwc/pci-imx6.c
+++ b/drivers/pci/controller/dwc/pci-imx6.c
@@ -146,6 +146,7 @@ struct imx_pcie_drvdata {
 	enum dw_pcie_device_mode mode;
 	u32 flags;
 	int dbi_length;
+	u32 max_link_speed;
 	const char *gpr;
 	const u32 ltssm_off;
 	const u32 ltssm_mask;
@@ -1973,8 +1974,11 @@ static int imx_pcie_probe(struct platform_device *pdev)
 				 &imx_pcie->tx_swing_low))
 		imx_pcie->tx_swing_low = 127;
 
-	/* Limit link speed */
-	pci->max_link_speed = 1;
+	/*
+	 * Use the SoC default link speed, falling back to Gen1 if none is
+	 * provided. The fsl,max-link-speed property can still override it.
+	 */
+	pci->max_link_speed = imx_pcie->drvdata->max_link_speed ?: 1;
 	of_property_read_u32(node, "fsl,max-link-speed", &pci->max_link_speed);
 	imx_pcie->supports_clkreq = of_property_read_bool(node, "supports-clkreq");
 
@@ -2183,6 +2187,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
 	},
 	[IMX95] = {
 		.variant = IMX95,
+		.max_link_speed = 3,
 		.flags = IMX_PCIE_FLAG_HAS_SERDES |
 			 IMX_PCIE_FLAG_HAS_LUT |
 			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
@@ -2243,6 +2248,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
 	},
 	[IMX95_EP] = {
 		.variant = IMX95_EP,
+		.max_link_speed = 3,
 		.flags = IMX_PCIE_FLAG_HAS_SERDES |
 			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
 			 IMX_PCIE_FLAG_SUPPORT_64BIT,
-- 
2.53.0

