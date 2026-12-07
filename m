Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635716;
	b=RMnZX1pn1qja0WiFdXT8Pmhiz9ut/UMGv6x0fUNJss8QAq7xCNBxexLw2z/aXin7FLeA
	 I9PpGadcZvz9qgBKqVW4ReRf57HYFS5nPtNzLrEVYca1XuldEFByYcG7wOVNe41OeQ2pm
	 fLDfb28M4elmHfuSzcdhz50/Eu7Ne/fASL9MP+QXjPRlK4dZrraYuBxWnigPzO+NfLPN/
	 Z8yI+F1bIUozf8iXOGVYZTExfdFQtJ6KQNWyCZ/jeEhKihugQHgLYdmFNXjmF/JrTKfui
	 y+4U9t//W7wW69ya7paaVjDhKUS7QN4ZrGb8X07z4EFx6qm05YmF+9gkaug0jupR7Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635716;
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
	bh=MHfbIvvMD8PFDKYi97t4ZMw/0mnAqILGWcDYgQ/U8tU=;
	b=xG3x0fIVqRR2fEI/M9jBas1sJGWxAjsIH9zaw94QiVLJDucVTUgOjJEO5rKlIoFUU5rG
	 Qbv789peScuXz89Jb3HUlD+aqrc4xLb8T8DBSfYyWPARCvmL7wQTUtVFQfFfo3KKWKVva
	 nFf+/VHHppcGe2lwtQIt43lQNX61AvC0h//uclIuZEbJugAEdhsLW4bGAQpKD5lbIVibF
	 YfIh/P/NKKMXMBUDAvAcNbTts88IDetQ+lx27NjHth6NVznpVN6DaXThU5jCsLn3A6Zu+
	 EB7paFmFduh/jIRGoIMvxxC6dftKDuIHH+g8UOrmG2pHRLqIrU0Sne4dl22s+AysT6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sjHuWPCD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.14
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012014.outbound.protection.outlook.com [52.101.66.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33ABE606A680
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 09:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33ABE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sjHuWPCD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BWKQ7SpBFQvYoNVjODRZUe2wnXYQ/UKkHqOPQ8roPg9W9nbtMmlwceWcVdqR1rsd3cYoICOezROCRkz72/jJa25YPFan7SEONl0267iu6sbFwz+yMbS/aKYdGIQiwlSQgaV+IL2XRLygpNxrM6n6yzHdHUvCJgt9HJGMjgKkxkbLuqMqKm61y5xmjU0PocSiiCDyR2nEkdKICLyI2aeaMDQAjQ0CrHnapj5My4DrD9VQdemSO1k+O6ect9Jdt6Ww8vb1FTN3do+eKSpFbyqHRKzEfX/i6Xtjt/7j5/yBlF816YgEsqczItRNrPohPJ+BubojTjWj8s5uPz0PdXb4SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MHfbIvvMD8PFDKYi97t4ZMw/0mnAqILGWcDYgQ/U8tU=;
 b=lMHfdCLzS24LBlPLytIIKVAsF6ocivIlhWg2405k7l1T1atjI20vXb1SnhpVasnU5Eu9PC/1CDrrIPizUDvzDa/p97jORoSdUeP5hOPLt/DwFDovvIBp5uy+mhv9kdJnLce+AEPlDYz2iIBuqMwVPDZovShNYffddqXdXgQI5O5wY4Owf6KULOmEQh002CHtkipOPcGWSqOPLEpIwnJt+MmyJlQx1XFvfXyu3xWYm6qSODI3lHawVv/IzIv7mCobrjGZcrSaNXUA+0XtjE5dtdNd+KbKgQ4+iJOpV8po3ySTJB9paj61ikrfUU1LEbDqbTIbTcnx0i3nXVqwSxfWJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MHfbIvvMD8PFDKYi97t4ZMw/0mnAqILGWcDYgQ/U8tU=;
 b=sjHuWPCDEDnrirtRp7MlHVnN9HI92S5t1r1y6anAnLqOlTvYWIb8a+vHswiGgfP3/L3/BMByk9rCfguQRFB1pt5ONKwB3/lm/Nj/k3u30/DGJvmKIRBKextUu8EquK4u1b4IvGLc6j7uZyIBSxET8es3rziK7iJx/dT6dbQ7mYbIQdVHZKNZOl0Kj0xnP+l8hzfJb08eMnND4HTKO8Knbd/N9t3n6OmPWWomX6Rchb6A/B4cQLEfbOlu8pq9p79EsDANFNPQAqrcyc25OKwqjDo6bgFu8YXgJVhfzKS1l7+Mv0/OGtnFgdsey1iHltWmQRC7tdam4VsUD8jwl5FeQw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by DU4PR04MB11754.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 09:28:29 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd%7]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 09:28:29 +0000
From: xiaoning.wang@oss.nxp.com
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	daniel.baluta@oss.nxp.com,
	frieder.schrempf@kontron.de,
	Wei Fang <wei.fang@nxp.com>,
	Rob Herring <robh@kernel.org>
Cc: Claudiu Manoil <claudiu.manoil@nxp.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	imx@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Clark Wang <xiaoning.wang@nxp.com>
Subject: [PATCH net-next V3 5/7] net: enetc: look up VF ptp-timer from its PF device node
Date: Mon,  7 Dec 2026 17:27:33 +0800
Message-ID: <20261207092735.3028324-6-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0034.apcprd02.prod.outlook.com
 (2603:1096:4:195::9) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 (2603:10a6:2d0::cd)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|DU4PR04MB11754:EE_
X-MS-PublicTrafficType: Email
client-request-id: b480c96c-c0b0-4851-8bfa-b3ed703c69a4
request-id: 57d6f86e-71bf-4f79-09be-08df54447464
X-MS-Office365-Filtering-Correlation-Id: 57d6f86e-71bf-4f79-09be-08df54447464
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|19092799006|376014|7416014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	wnS4ALfFeWWp+3HYKmzMqXg9RwElFvtp2c9je0wRU25/KEv4gG9F0IKaxTvA4hHeqfUowGSkTBAFzRAcZd5/rZmYiPHwM98KufeqNDE16OnzwzdtmeztLcvtL/uDudMKRJw0d0WvtxMAsgjKLtX0zjHtx+qEBitXMlb5jOXIMFqIpKX1WmLevmnK9F9s4uZix2aF7OLQmPFkAe63bGVW9IWQTUcKLOSZhS6EF4pK1ythoF2uXrRhQdTtApoo05puj0Qy8IX0yHq9Z9gTBP77ojmaL5/pPI2AYCUVAAPLqU4CIHNSO0qiN3yxfFCt460wZOQPhapgArQ95sk7FWlcyE0O7NW23UQSpVz8JjKI4EwDDTKZH6SPz4U2mF2I4za0SffYClkwG8h+t6HObS3BuC9QvlsdHHNa/z2ltAlePAdGKn9wUCkrUWw1y0rU7gyHMcT5eiyQuYRicQQNf1X2GSpKoRBBhPsNeSGulXqLJPfeld0ddBbvNxJCP0CKA+ymkbK9wNEU0aWqoDVGM85npzP3qkDlLqU6Lww7bkuNetKuzt7kAlzW5vJk+cmg/FIP/jVKeq8pb0TXhgL+7/8ydCz1AA8kpGFl5RX63UbGaSYEw/9pR9awyjPumCPMh905FCoqmA8FE8rj3hr/K2JTfemZQp9VxbDxGUlmCYKnDB0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(19092799006)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qy4nJyM9pdf3d6GV0IKfGPDKDA5vldrFQXN2DPIQUh8EVYHj72SLebzjSnpG?=
 =?us-ascii?Q?Tl7eCp/I3ftLX2bYgzWd54Lfb6du3qPBBWf6DCxQYZH+Lq3RJCIPi01VnqJY?=
 =?us-ascii?Q?RdSp4Q5UEaTmkMK4bW6TuMfpLYtJtWH0pDpV3KLbSiYZYYPHaD8iSW7Wo96o?=
 =?us-ascii?Q?VRUpxhR3KF3pArPcV498qjHLlhWB+GfCi0o8jZx/Uw4gkU5yMGOLdq+zJbdp?=
 =?us-ascii?Q?/CqupJFqsSPkJb99Gom3YrxP4k27xIJODmkRQzwL2S5k757gAhssto+MFHEt?=
 =?us-ascii?Q?NQkQ13DYxT18xnFLqS0KYFWnVMlLUsAAMiM4xTUfMBZjSkb6V3EVFULT7BES?=
 =?us-ascii?Q?BCRCFFxOCa5Q3V0A43IDvru48AXvS/uoQSNQRS6BulGCpSqomfxcEEJs6vM/?=
 =?us-ascii?Q?CE6ybcX6FeFAJJ51ckceIU+zm+8m3pyhcsK+DARBtaETKoqxZza+oICk5Y6C?=
 =?us-ascii?Q?V15MU6Xko/+ETi6BVphZRO9dwW6rIwkknUDykZMiUGPMPNQuBHbilpagawK+?=
 =?us-ascii?Q?WGFjKDswKkD3F6uVuTslDkTi+z16oq0F10zg7kzls17nn9FwWmxOt0YKrZvU?=
 =?us-ascii?Q?0Gh5B4kf5bhEgniLIvg8RbG+cBXocEl4EQeAOFReXuUifwo2i6H3lESzBLcz?=
 =?us-ascii?Q?Z1CtFT1fpTTKl5j1nuAfoWX2iPHv4sLE9n9/FucS7PW1A8PpR5E2LzMEJrSL?=
 =?us-ascii?Q?8vZIq2KcxNKTfLUfpT81v3K0VtgJHcgYTUuGgu0y1sNFUL5BqJwVwzSesyud?=
 =?us-ascii?Q?PNyRwNX4KEMDEpM0DcNF6PE3iiWRVGN08V/Md+7l9yc6JJCfbYvgojVqRlKP?=
 =?us-ascii?Q?F3mxDdOFRbyjL+fdVX9iq1gFZpl6WAgsbMZWB1Ck86h+cIUunkVNVT+joLs5?=
 =?us-ascii?Q?mBL9G+X0YhInEbmaGpMmP6ova/6MYR40MJqYtAIdk2fERrG+GREumNmq6Wxc?=
 =?us-ascii?Q?iLUpg0OxOMdHt9dI/gzayuPr97v1taNyLMszXipH2qwU+DHHK9vXvOPegcsZ?=
 =?us-ascii?Q?ll75wNFAbU92zyfubJ+dd3ntlH3hhN0hHUQ5Y3/VpUn2tN5NY8gexpL6R+Yl?=
 =?us-ascii?Q?kDwCvUSdLcS5ZeMe4hCl0F3zyUtgwNOv5vOocICb2xH0SF4ckjDk2Rw195iu?=
 =?us-ascii?Q?7+fXpZSg12m6dmxRFWRSFRmTB5c+umVZ4Ff4b9HcTDjKaYHtIN3LeTRYgsSd?=
 =?us-ascii?Q?JsJtaLSVauM3Xp9/+dIusvOWkwJWxeTV6KsBNx9RFZHrBe4T0LOz9CXw7aLW?=
 =?us-ascii?Q?MvSb/7UgweQWJA0dDRzLOKU4EzFvcTaqVo/t8xPAt2F3ow4ALNl4Wi2dcEQc?=
 =?us-ascii?Q?x7IzACTM8sC+NP8Nxw5wuG7NX91JrcKY6FgJILNMtJZJBoswP3OoY5cWAQmR?=
 =?us-ascii?Q?l4fhHWr4GjHRcxjKRtYSyhtaudzZs4SYtJXtP+0th12FGNQ50gei/y2ghAZA?=
 =?us-ascii?Q?52htY9f7OEa2QLJQPFgOKKG8s4xx0Zk+C3jRUvAyHBNTFf+VkqJUKDTWgfgm?=
 =?us-ascii?Q?N0K2MskqMQHc/h2oZUZ/CkzfVV+jd37n2ce2GT+EptuqWPSiILOwP5u8IRx9?=
 =?us-ascii?Q?crPhlGSWeMZyShBgQG31iupPVoOpUejNGByicti0nTB09wUsXYNXGM+s098n?=
 =?us-ascii?Q?v8Dy/Kn6FG2hugx6MXLOa9U2x9zRio8Z3hBGwIbH/nE2TUEC1dyrU7uIcO65?=
 =?us-ascii?Q?K6xSHF6YaibrRRyEZM0KCMyXS8MvXZP314M61LJweWQOJzZPk4puuDuEPRnH?=
 =?us-ascii?Q?wlhfMt6vUGF/q4hAjKZyZ1hzJK1++VbeUtF/2NoAPNck8ex0uHym?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57d6f86e-71bf-4f79-09be-08df54447464
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:28:29.7879
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3P2vKytN4G7Qk+2zZJCQP8QGMD/6AmIx4IJ3rlJ7kAnmMH+Lpk/FYGnPLm2xvlSrNmxvE92YzQxWm1ecNU1xwAq/eQQlSKzqf7/HKHrYsY0Elb2rxfMpmMekdmUmIiWo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11754

From: Clark Wang <xiaoning.wang@nxp.com>

ENETC VFs do not have their own DT nodes, so enetc_get_phc_index()
currently skips the 'ptp-timer' phandle lookup for VFs and always falls
back to enetc_get_phc_index_by_pdev(), which only searches the VF's own
PCI domain and bus.

On platforms where a PF with VFs uses a shared PTP timer on a different
PCI domain/bus via the 'ptp-timer' property (such as ENETC 1 on i.MX952),
this causes the VF to fail to find the PHC and fall back to software TX
timestamping.

Use pci_physfn() to obtain the PF's device_node so VFs inherit the
'ptp-timer' phandle configured on their PF before falling back to the
PCI bus lookup.

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc_ethtool.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
index 7965dfd06f5f..dd0654683b09 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
@@ -1168,7 +1168,8 @@ static int enetc_get_phc_index_by_pdev(struct enetc_si *si)
 
 static int enetc_get_phc_index(struct enetc_si *si)
 {
-	struct device_node *np = si->pdev->dev.of_node;
+	struct pci_dev *pdev = pci_physfn(si->pdev);
+	struct device_node *np = pdev->dev.of_node;
 	struct device_node *timer_np;
 	int phc_index;
 
-- 
2.43.0

