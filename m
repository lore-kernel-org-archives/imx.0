Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797922937;
	b=e/ghYyGS3cUllCkuJzU3+O/jcqGFxoyKN8L7nBOeMHXz1KOPcDfTj+bi7E0v61cavt3k
	 f9TOVNmh4YegOisp4zV+naxKhVj4Hjq/NZUrqvbSPCP+bKoUkOMZDhpqlTHt2zMcvqbMa
	 xUXV5CPXVJFXrr2MfikFwC7QUNGHiqPPB+LHc80+XrfaKhmSRFOkf8jQY1Rpwgo360w5B
	 HlkbkrgBN7hgJOdKZiAZIMdplTqmCGlEXZI1kNL+3M1CFhbp7RituxxdRH3aQ2RxqGo5E
	 hMWffivaOAnAvYFaOPcSRslM+Z+jJ4gLulW7/7ytk54MhXwvwNeads+ApYS1MOlM6Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922937;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=mOyp5uCri/nU2+6RLJ/pd1+BEV7C3HpTv3DZ2g+TkKU=;
	b=dybo7indke/MM9kSCNOf20dTgrwAmDFbeVQToO5lZYz0Nn04fYAVHDChIU1xwQZVckQr
	 0brWr0dHBANnYJz6ejOdXmkQZLgwPc7tf5QWaNqLmT9ImGBDN7WyN7otklN3swXDNx42f
	 l9NhWUcBw9LGgzTct+tXD41giuQ8JEHCp1+g2CRXRF7DKlXFw3r5wBiQZ9TQebWhFgOeT
	 fGgow84kNXY8p8isbQY233YOOBP6SXTySVarRR0Zp7J4hL3lcf9wKUxUN+c6I/urt29yB
	 D2edq4q2jqoA7474BBo4dmVslQWmz8fxOTgqEAY7Slk6iXHSo7PAkO0FOjzko8D3WjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FvjVV6hN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.51
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011051.outbound.protection.outlook.com [52.101.70.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6733F606A333
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 07:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6733F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FvjVV6hN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3jTcm2krMvsAwPtePFA5cHtl3El7SmmVrm1hLDrm+pe8gv8E4+IuTfzUyTYtuK9Fdkw+8jW0yDUoFxQyR7fjBsGzDBRZUt2A2+r5LGkex5iDIE6mO2oJg6+al68hXnAuNva5ezFni1B3riNQG1+DuJCe9rTV8pvvetYEZCz17fpiY37Ab7JVky6XtFHHm1Kauk31ltZkFgvSP15URXPly7oli1fZIH7ppbLlzOpoxRetyw5C48oYgFGaITaQsS1FWPLlcOxfEmhmZAR94FUUz/eC1RNpz+yAP6w0ARIYyZH8XalL1R12kywxCJ1a94mNeg+khre2PC21XUYj60rMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mOyp5uCri/nU2+6RLJ/pd1+BEV7C3HpTv3DZ2g+TkKU=;
 b=VqV4+SzUTwm30/qFp2BfWqC9pOtjB9Un7KFVZ/BOMkiFjPDSTCq+KtreezFuuacdIociCUwLwPwr1yhGqdO1q3KbYM8+JZQdEQBaMpL+q2uTx9j+a0BrSFPuWNcfrVAsooKKQhHzakiU1cHJ/hkiPo9Syy49HYy1lyY++Np1mYp/G8iZWTebmj+Y4lberuXM0dUjjBkuI79WbirejyRuUZJYmzx8jYLbgAe/NpMKDANJzCgETVGLRfG5OrHJ9KoLtwWsEF+Jpf3E5vyGbxcildD9zDlRqMGzkUq9/6AEYY/2aWvjp7WT+bZPLopYy+ziYk6TfP0TJpRUHn95lVkssw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mOyp5uCri/nU2+6RLJ/pd1+BEV7C3HpTv3DZ2g+TkKU=;
 b=FvjVV6hNeOr4Fz39Fyzoqw+Fmv9Vmr5xe+FXXQvDU6uZr0pev3FiRw4VXk5iGojECIufwwX/PVkD+/UQXzr87/E6X3nuCkqT/IFbRsDR1PZd3lx8YmwUnDbYyiv9wDOhu7IeH+HpP6TPoXizA4YvI+zpmVbfvGcpJWiNyy3sJEQMnbLxZ67Xdyla+UzWWjTY2AIUG1cOKmCY6Jga3NwrPe3F8mcFUlxsylAF0pFgDSBV3NoiPOhk1gVRy4dXq8fdTiMihExPwO/5kaeKJMEPSbTqh0x5r+cGgNeyzzdiwd7pjThtHErmdJTNRi842121DC8SQ2tKZuW1QwntF9D95w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by ZR6PR04MB505964.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 07:02:13 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Tue, 22 Dec 2026
 07:02:13 +0000
From: wei.fang@oss.nxp.com
To: frank.li@nxp.com,
	shenwei.wang@nxp.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net] net: fec: clear staged TX descriptors on SG DMA mapping failure
Date: Tue, 22 Dec 2026 15:07:23 +0800
Message-Id: <20261222070723.1173791-1-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0039.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::8)
 To VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|ZR6PR04MB505964:EE_
X-MS-PublicTrafficType: Email
client-request-id: a53c23cf-027c-44da-836f-34208187b698
request-id: 2155e260-46f3-4557-c74e-08df5ff98165
X-MS-Office365-Filtering-Correlation-Id: 2155e260-46f3-4557-c74e-08df5ff98165
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|376014|23010399003|10067099003|261021123027099003|261022075727099003|261022105027099003|261021121427099003|261028144727099003|11063799006|56012099006|261026140227099003|261102123227099003|261009223027099003|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info:
	RG+4KOGztPX+aEpSs9Yo6Wdejy2HquZ8DbQ/oi/pa7kfkPT6WgDGeNibuSsAuoZBCCGYs6wWOE6H5LkpFLY/JBbpjclrkQOkATfs5m5cO4mZajZ2aCDVEsa7BUtoV0pxRRRh7vNRZEYznr/DNMj/2M9tJsNH5KcOcYK11T1YjN+ryko87GcDRU7N6YEHxBm8L4OLO7BSTT9TjYWOGd7XvYU4PDFU4slVFVCH6S6q4puWjPzNdHHwkDJHZPwPNnSlf5x5Q25vGTJev/ufZRxiTqvU+VYqQ5alU+3JUgx0OoSeFUJQT85h/ivLHCD/2eh6xs+Uid8bX+PPkqN8+nCJ3Jfl18ayGrIjEEwbotU5+G6IAd6ioa7lOnDtfvpha7KTa701Crei78kvgJ4xQ2mILo5Gn4ghaL1iaF30ARg/JH0FmF9g2qzkTvoijBob6ux+yG4V5wpBvcitgJJJRe6EQysj04pbBVFQXzNFbDPzHeW43N2Lsn6+PownLUMzEUUxOlsC/1IqHcYBrlJJdAdsLBRG8W7nVIcugPyQGsqQDwaI7ksyImMSJ7+W/bFWhegV7xL2D0Gr10idV5NbcNRjADLDcmceAqpZmqeOwl07BeDpICUjx5yqufA1B+D8zo9SFHsJhD22xnme8EFCRNItHNdxMqjrrZ+KEv+T/Bru/w4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(376014)(23010399003)(10067099003)(261021123027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261028144727099003)(11063799006)(56012099006)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hK1rO/vpd0IHs10NHP/pQeExATumXJ0iuzRbaRNlTSA1ZmXsmQr1XkXTf4vF?=
 =?us-ascii?Q?adq5G1nLCXW6nLWyQNg3W+Yyhn8eKdyqLSb1/b58CvxZjt1OLag6txukevQO?=
 =?us-ascii?Q?yU9YsKqVYlX2u0ZSDqLtEdhWCQktdXWrs95HFkPrrBbNQ3eEImeGuKemmw6f?=
 =?us-ascii?Q?x7TugqYNaNP0umanMg2j9q6dP1+SBA+HpxlqfO25X0IH5AlFnmQVp8jm+wdi?=
 =?us-ascii?Q?FC8EQCRn27REsRnWwYbqt181Zp0vGLZf9tVg5BbaFouTAFFOJW5O4MYVcuze?=
 =?us-ascii?Q?my77bcuEA1jk1gLwS9ytd6sNhmsESoAHAn3G/VlpXxiXJHWoB5cKTlUaK550?=
 =?us-ascii?Q?bmA8hsapGuSX1THr/+n2Kf4wUAWnes021kDLUhyJC97L+kbm6aNCbCvtjtN9?=
 =?us-ascii?Q?IFwGWjp/Oddk2w6yDpz3KrHapRoDSkocq5YzpZUjpoHEQ/1fnDnlHWVhaF+3?=
 =?us-ascii?Q?s6uQq8ib9QrnVk6fuAsCV84J1fSzAIlFdl7scN6tpeKX24lEOVr+5WO/XnXr?=
 =?us-ascii?Q?rR1c5V8VanjIWIz6ShpX8KUDhpN8CLucE5zcMLvR+AzxGqPKiZdldKTFwVlE?=
 =?us-ascii?Q?mNN/eOP0ZlhTjyaL4ytqvH/QqpILxt71tDUiuV44ZYuKHuRmvmD11C9nsfvQ?=
 =?us-ascii?Q?GtTZwpN8Jb7SO+WxSwf/Ul6kaRtPu3qXjp+fEMtnSDnVpEjtwJSdHSJY9B9n?=
 =?us-ascii?Q?AJl3xR06zUyEwTMFWJaUbFnXef0ApjPeX1PiXt4qLTZ/TmF2hUZhJk3UjaPP?=
 =?us-ascii?Q?9mxKrfKWv7yrfJPbjhmMqoObbPPV1z+7LWV0oLQXum4KqLWvpwL/TMZZdsWp?=
 =?us-ascii?Q?OSuOSVWqBzGxuRdDIdV+2HSLpWtKq9VqghTUDhbjfUJGkl6U+ec45ps4wdTV?=
 =?us-ascii?Q?3lJf0fzj6iu5JalIf8gN5tluQbvgI+ieSZc45QHapdIfHDlrxUZVJaNv3G+n?=
 =?us-ascii?Q?2dmUh0VlzVCcQcIyGcNPN+zgxZZDdpq4fwLNPz+3B1Q/M4OJWJcCkGQFpQWk?=
 =?us-ascii?Q?9cLtnar8uQbqHgZ6crbeOzN3lOImVZSBfbCFuRGthAT7y3ks10rGyFJ2gqEX?=
 =?us-ascii?Q?tLqyt4HfJkdCcW8LKNS11zDbUm+sNLKefm7eIDBAr5qB463uNvk2YojL7b9K?=
 =?us-ascii?Q?lgiwQZ9sk8iCS9taxyOz3qF87f7R++vXu00QGGecU71p7mPwv/ETnsaUJE8T?=
 =?us-ascii?Q?RBwzGICX/n8Xf8nsTwyc7glxzp/JpR+pj4PPxGBPNUkAfjBN6CmZYxKWcR1E?=
 =?us-ascii?Q?IZp+B1GwtrTafVjs+bRE3nHfMJ/obwEn2FGjQi2uV/vvTh7B+L2dqhmyBIip?=
 =?us-ascii?Q?KDDYfKiifkIflquHJ98FayASmam8nZo+PxxR7Uc2twmubf8vZE4YgCQVCLUm?=
 =?us-ascii?Q?0rIel3SIlXe1+QjXS4A4LLBJFAWNu5C0R+h2myWavNk2ibwkbiZG+QWUQnad?=
 =?us-ascii?Q?+j/noF1NY/iSZNmt/CEXNCfbiaBsrFOB+xGdGyl6wcC4yb+yX1GnXH01TGq3?=
 =?us-ascii?Q?6ZFv3xgtmjuN7wOcOaoGQQ6p8BCVbrdMSlh4byrMQEiBSNik1YH+GdpHTwmb?=
 =?us-ascii?Q?C5SOE/5ZAcU+80Y/X+yb3t3qTcbRRiryGocb6BW0Ee8e2uoFr5QN/EnV9jaN?=
 =?us-ascii?Q?9Obrhck3HjrZNoM6TAM2ZsLR2rtU/E3H1IgPYQ2Jjx9IZxoc7+UkVmauEYAZ?=
 =?us-ascii?Q?sC2H+hf/mRymDGve6jHYLYZtojsmgNuFrvz1RPh9D/ngATlkHr3xfkezGvDq?=
 =?us-ascii?Q?wJZqB5mXeT4zrXUAYI23Hd7jHzURVWEISdxz2KmnfEwhmv0Vd1tF?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2155e260-46f3-4557-c74e-08df5ff98165
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:02:13.6555
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vGtbplRlmbuslGmpQLOI8URd7xFD5cjrP4f8IJb8Cz1FcKqrIzFWqPhvAtvIW/aD30E5rRmhE1VTVkmF8vh1lVN+deZ1JnkDuWV//lWsbDi3oHPdcde0CmD4Jv0Waw3m
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR04MB505964

From: Wei Fang <wei.fang@nxp.com>

If mapping a TX fragment fails, the scatter-gather error path unmaps
previous fragments but leaves their descriptors marked READY. A later
packet that uses fewer descriptors can expose those stale entries to
the MAC, which can DMA from an unmapped buffer.

Write the extended descriptor fields only after mapping succeeds so
that a failed mapping leaves its descriptor untouched. Unmap and clear
the previously staged descriptors, preserving WRAP. Order the clears
before the next packet can expose those descriptors to the MAC.

Fixes: 6e909283cb34 ("net: fec: Add Scatter/gather support")
Cc: stable@vger.kernel.org
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/fec_main.c | 32 ++++++++++++++++-------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_main.c b/drivers/net/ethernet/freescale/fec_main.c
index 65689545349f..c1d779305de7 100644
--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -543,16 +543,6 @@ fec_enet_txq_submit_frag_skb(struct fec_enet_priv_tx_q *txq,
 			}
 		}
 
-		if (fep->bufdesc_ex) {
-			if (fep->quirks & FEC_QUIRK_HAS_AVB)
-				estatus |= FEC_TX_BD_FTYPE(txq->bd.qid);
-			if (skb->ip_summed == CHECKSUM_PARTIAL)
-				estatus |= BD_ENET_TX_PINS | BD_ENET_TX_IINS;
-
-			ebdp->cbd_bdu = 0;
-			ebdp->cbd_esc = cpu_to_fec32(estatus);
-		}
-
 		bufaddr = skb_frag_address(this_frag);
 
 		index = fec_enet_get_bd_index(bdp, &txq->bd);
@@ -573,6 +563,16 @@ fec_enet_txq_submit_frag_skb(struct fec_enet_priv_tx_q *txq,
 			goto dma_mapping_error;
 		}
 
+		if (fep->bufdesc_ex) {
+			if (fep->quirks & FEC_QUIRK_HAS_AVB)
+				estatus |= FEC_TX_BD_FTYPE(txq->bd.qid);
+			if (skb->ip_summed == CHECKSUM_PARTIAL)
+				estatus |= BD_ENET_TX_PINS | BD_ENET_TX_IINS;
+
+			ebdp->cbd_bdu = 0;
+			ebdp->cbd_esc = cpu_to_fec32(estatus);
+		}
+
 		bdp->cbd_bufaddr = cpu_to_fec32(addr);
 		bdp->cbd_datlen = cpu_to_fec16(frag_len);
 		/* Make sure the updates to rest of the descriptor are
@@ -589,7 +589,19 @@ fec_enet_txq_submit_frag_skb(struct fec_enet_priv_tx_q *txq,
 		bdp = fec_enet_get_nextdesc(bdp, &txq->bd);
 		dma_unmap_single(&fep->pdev->dev, fec32_to_cpu(bdp->cbd_bufaddr),
 				 fec16_to_cpu(bdp->cbd_datlen), DMA_TO_DEVICE);
+
+		bdp->cbd_sc &= cpu_to_fec16(BD_ENET_TX_WRAP);
+		bdp->cbd_datlen = 0;
+		bdp->cbd_bufaddr = 0;
+
+		if (fep->bufdesc_ex) {
+			ebdp = (struct bufdesc_ex *)bdp;
+			ebdp->cbd_esc = 0;
+		}
 	}
+
+	dma_wmb();
+
 	return ERR_PTR(-ENOMEM);
 }
 
-- 
2.34.1

