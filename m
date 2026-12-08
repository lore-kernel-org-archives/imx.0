Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690638;
	b=QoxAv6K/4ElxR3mBsjP7JgWdse/jXmCQhmqMfEJn5Xa9iiMcJlhK7nHcZ4Z40Pw2XKLk
	 WoDFa2XKqBJVftZ/GV93lQLFQbc1gpuoVLHxDcpdMGSjZroA4r7MbdgeVvuLYw7MRWQTs
	 kCCtL7fQnaPO3nLibBNX9MJLxQj95tUc4Ffubr3vYJMvFV78uDqInc0tKSXkGVPGIPShz
	 IK/+xpM8YleOFgzBjSYplifEmWj9bCFyGVMNnDzC8bvX8sD5iD6L+8BZRuVL7RmRfEv07
	 GmnOimBjfqIgmLj1xwGUnSWWHVNHEUumz1ABzoQVh+Q4zbDmyKBzqROU1EW5Mi57exQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690638;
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
	bh=PmlAwRgUMuBCk9jv7K+Z3wVu1geqrUY+j5WwKsB1Erw=;
	b=OZlHyzX88RlkmGo2KSTPp9PEdk4jCoK/6ZBb8RbdC+9X4DlflD89yJrNMaJAzIjVNV//
	 yglx2Lj53ouJoDSZWZh7PmWokv29n3cF5oI6dE5O2K8oNx23/I2S36TnIxJU9UfxVpBqm
	 GZcB0cYRNN4L3YjU6OX5N56uOwXyTM1Wbuuy5SUjDY2mzPbRUe87chfVhoHyrKTJuSy4N
	 y0YqHIMdbGHF5Jul6+jSFlcbo6LzGmARRJkTTv7OjkpgRql+rjI1BwqI51VyBSht+KHtc
	 SrdKDAKgNxFJN59mGCVe4tHUQ8f+5ucfWm4LCYmbuQJC95NOQMqIDAXTLYpkNcSjpjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=V4TgqPiz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.81
Received: from SLXP216CU001.outbound.protection.outlook.com (mail-koreacentralazon11021081.outbound.protection.outlook.com [40.107.42.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C22B60A261A
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 00:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C22B60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=V4TgqPiz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BDtYv/3yR4l0LxONj+dGfE3CphB0Hy7/yp1rr85PGkqhOyuCsuM8MVpN7b9+UgmupWIfEylYG4uMUiKI791A12Id8IPlSozJtGDIMRD9Z2nUsajOvQCXCEJkeis/YcljgS5fwS8bK9qW7/1AKCCnW1qDaN8z6qZNoZGFpFh9ZiYH3cJ0xGspKYi/sc3QNSyUMxAYpFCyONz45z5Omrgya2IhZ3uG4k4YRsYepqvWUuvUq9+34KH36tb6cQe6iv1DjPRlYVzKEV2dECHRTnPjAWSSeFj0rkVRs2fUVKN/uSvNLQuC/GJwsOqR1v/K18OINkR2Bufi24yE1MpVCgTuAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PmlAwRgUMuBCk9jv7K+Z3wVu1geqrUY+j5WwKsB1Erw=;
 b=PwIinq+GpRg6ng9EvwN+kkcqHB/SOtxo1ceU0URl/+srmYKXNqJ+UXrfUOeWJ5D8jgj149kZWRxGy2XnNl62Q65st/oVl+8ULZBsSMv0CihopNjBp6q/Flf4vfafOuH6gw5o+7Uau3xBtextGGYxNsw7MTS0rmaMSstFWI5RiM8uhMzAgbJWeFiwW37ixiUlK7yZck80ntwnK2bKNDQl1KCFmKtReQP81ih9qm5y2rX1oqBPgt6SQ5TJHsmBVkWQ/EOfuoXMgxSccLhNf386AquaOAKg1ZwqEfIhP2+He8n2IQgVN+hKatr9j/6ofrF4itLZfO4VJDxKzKc1XVrE/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PmlAwRgUMuBCk9jv7K+Z3wVu1geqrUY+j5WwKsB1Erw=;
 b=V4TgqPiz99Lt0pYpA2y0+/sPwWRU5Twp04X8AWrgHKVQI4iI3NEjcLTI5R/czj2ZzSTn2SoiYudP/7mta2WRruaiFVB5UtPmNxo6LxRHX6nHVJ4PIp8FapkVfgZJqtAYPSm6jaOfhP7+C4W7FijzWLmSRiWsVzwXDMHAs9MiFsefB2Aw9hsjBlN4uUfHC+L4wgpKZNsAfuHDrBtaKl8Ek+JtNapzjX6Igoo3HZEkU9wUe+gRUyjRBGB4E+5E1ApBhMGHdvdWsEKRpYnlOzt5Cd/Cwa2M2J+zCRJtMOfyMJ+92Jmzafc7CdIEjJHWzW38Bo0epiGf90YRMrTGtlAo5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM (2603:1096:101:1b9::8)
 by SE2P216MB2851.KORP216.PROD.OUTLOOK.COM (2603:1096:101:28e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:43:48 +0000
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232]) by SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:43:48 +0000
From: Nas Chung <nas.chung@chipsnmedia.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	lafley.kim@chipsnmedia.com,
	Nas Chung <nas.chung@chipsnmedia.com>
Subject: [PATCH v9 10/11] arm64: dts: imx95: Add video codec node
Date: Tue,  8 Dec 2026 09:43:22 +0900
Message-ID: <de4ae69d795ebae649254e9778b52ed3860b358c.1796632836.git.nas.chung@chipsnmedia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796632836.git.nas.chung@chipsnmedia.com>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0139.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::7) To SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:1b9::8)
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
X-MS-TrafficTypeDiagnostic: SL2P216MB2441:EE_|SE2P216MB2851:EE_
X-MS-Office365-Filtering-Correlation-Id: 814fb8c2-f097-49e5-6331-08df54c4521f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|52116014|38350700014|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	5E6IQHh2BSYbWKkvaZy20v9LWWxsbHT/wu/vWJVGFCnaMetzmjJTCwgHpCfkQG3teT99+gewI1IsMhUsaVlB9Hewon9FuMFcaf+EoSP8qaQ+DbQmkidH9cyMFkJY5FwZ2LlTfqAPdwLYkQKugeMRiSRyo/J5IrUSZrxjlFbPIHdjvb4hUq+yPtzcfz8vq+Yy46t0OkEdii3HO//MHle3mY9Aliu0bQkuM89GIUqjXVuEu0h4maqN0gGkdHeMYkXz2zZEmTXAbgkqtlK3KmocPUywOclZG4HZ2mZHeKGnRu46lkTs/SoKxXlyQHExD+3YNGYTTk6W24IQymE9So9hG4liyglDiqnQVDHro3CoUe4gy1WhjSAUoB0sVeEzpYyahjwYRPyqQ4GN6DbL9uGL0nLd5lWcRp5t4C0GsYNjSBI2IPA+JXZE4Mptx7cLLysc1cNlwTJnuJitJ71s97IfYhmMNcJUME1LY791k0xk6NTWGmhf4vNiDX/yQtR1WQS1j4JKj7hMgNsqiaggHRl9THAaQaoliHrrpG221NnZgoSV6CtBu91k5cXQTPM+rfPZlaEvv9QiZvqKEOhPfzl/1hVks4DSvLmPizKBSvk94oHx4ssdIt14Thvpg6CCy1840yW8TCbKGRtHY/fp43cIhD6e1/km6onty48za7miRQAbeuxaP9tkwK5XN2W0LDrwJs9AQRcJ5dqDTC+yOIdkW79OnAHPy8Cq1sIV5fqsYu0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SL2P216MB2441.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(52116014)(38350700014)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ulZ/y/BDx1sEcZzIDFqadMrHLmrPiY4KRenurJ3WgVFojOzmbO9j2XxX0GSI?=
 =?us-ascii?Q?0rlL8+X3n7/WPxU7+7t4vRHrKPp6J4colJUmxIqYdhMrRpPQpMqWHIohWJ6p?=
 =?us-ascii?Q?bbprUmLAmpmsz+cBA2B6xnwATP1MmMxn+NgMnTSywxwPP0cGZw24+bBIigiY?=
 =?us-ascii?Q?Fe86EUPG6a9/v4mvxEJ1fwl4Bxmgb4W/8iNN85NgV30IbgoRxeQWHJLiDb4w?=
 =?us-ascii?Q?WAzryLAcewtW1gvkUkzlki1EUMibDvvfKmeITqQ0lq9vYNpZ9JBd6PnX2FyK?=
 =?us-ascii?Q?LviJ0p1bW9LSfXhywDKeNgbrZQ/j99LHm1GrwAELw00slbTKOZwWMmW0UUOU?=
 =?us-ascii?Q?O6yd3VTELraXMgvLXfDkeJXukcqlbVNXhY66spyFgIAJ8DRhaEWkFd7OBjqb?=
 =?us-ascii?Q?/y52zRr9qPPi1s4HkII8zEdxOl2tiaIQPxFPxhJkvDJCRjtfyUbnzv3UPM7+?=
 =?us-ascii?Q?0ZkBDxKWsBkP5PyRD5K4BjifGXfTV6UARFjHmWsvdKYs5sAmkT1hDbrr+XxE?=
 =?us-ascii?Q?sNoRheGhwnVsJULW2u22wGeBs0X2PQgggZ4oGAwDEQejtrRaNRvNycBNkwYn?=
 =?us-ascii?Q?A4DeVznpbaAm/9Lh7PK+OE5sH+9Oh7KMXifPPjn5lR6lvk5pbSBwqBFZnIwD?=
 =?us-ascii?Q?1FpHWS8mIRNqoIAfIsB+XSwOdgBBKPurw5Cl5d/rqhuTmi0AElFctIASR9OG?=
 =?us-ascii?Q?tYFfxprTdQvDcoHMX74TlPQOIkxZzhpCoDzUbNjo1Zr/Z/F6jCXg62EIlZvS?=
 =?us-ascii?Q?NTjzRN7ybPp0opN5C6mEw31SySvT8MrGx2LD2Yl9d7KfDSOLQvj8yVZdYqDY?=
 =?us-ascii?Q?oL6zCDmfVblaeawN3XcvVoxUulH9WJzIA0KQRcWjyDrQJwY2doJwAQPOLJg7?=
 =?us-ascii?Q?yoTEi5Z9gRekSpt4ebBOXzcS6jMqtIwi5HOGGR9cT7y/nPf/z8u/zTNHrYO9?=
 =?us-ascii?Q?fRoJOXy+4vHbTf668nSfUXM1U7YgTX2taap7Nf650jmCEQVEcU+cdmKxXPip?=
 =?us-ascii?Q?ac5fh0a9xuT3/uKJwiM3pqdA9b9ifNZx1/ukhpYVm8fkwAXz8P1TkKlmqgP9?=
 =?us-ascii?Q?EP7tAv1G6tqYZopy9chUh6AXcjDww1AyUL6CkkEEz0atTSWlv9xWK1DBLx2d?=
 =?us-ascii?Q?SkhwRLLJwcX21ek0WSL1kz1Ci/PwzncERWZR+48o+BZ7k795+oIIgpwtW1ew?=
 =?us-ascii?Q?wwY/IJgqjwlbuwDoc1LgLIf09AMFoXAsOj8UYTiDnS1kUg6x9bwCXkA2Whq3?=
 =?us-ascii?Q?s5uZPkd16EspjBGtCZKVYNEUmJrvJEwt3qZ5f1PGR2T/Umlr//9DVDXHBWbL?=
 =?us-ascii?Q?516C5EebetfVzvEFzNVSL+lAMJurHVF5RysD7K79iUALmXk3R/t6Sg+xcBqf?=
 =?us-ascii?Q?qzJjxHo/1MLHCYIoch2EjQEumuRdpAX9YJFtU9mRDEGDcd0GcZIk/DQJLgIT?=
 =?us-ascii?Q?PYAaEvVO4Ief3S4YVMHY2XTEBINqNMBT8kuqkaGtr+B+Pf2i6WMu1hT6o/bX?=
 =?us-ascii?Q?XL1gGqREomqgqwaUvVACIiNJcordoynseibxcim/3U4R+P4xcVVjVn5zyD45?=
 =?us-ascii?Q?FxhKlaRzW6uEsbL8K9DLxelvOrxa38Vdg0BrGy2vvqo7J20m5gJk+S9/aw6r?=
 =?us-ascii?Q?020meYeQuBVjii0BD320lhjOPW5a19JzU/mCc4+n76fMQeTStmhclsX2p3xZ?=
 =?us-ascii?Q?5kslkCcH/zYrpvYlISIt6ycW52XZkhUo0c7wEhZUEQoMeiyjqUTLqZTGOfIR?=
 =?us-ascii?Q?S/La0AThJ+PZYrFuIple6+gAx3GDzt8=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 814fb8c2-f097-49e5-6331-08df54c4521f
X-MS-Exchange-CrossTenant-AuthSource: SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:43:47.9919
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g7SjFDndVBh0Hfx4nOiaWSwUlb0VAiX531ufGCdH2DmP58H0t62KngW71cisQSZDMnfvIjZFTslZ0w34igGmu79x8llOEvjSGr7kLLQmetk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE2P216MB2851

Add the Chips&Media Wave633 video codec node. It has a control region
and four interface regions, each with its own interrupt. Keep it
disabled; boards enable it and provide the reserved memory for the
firmware code.

Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
---
 arch/arm64/boot/dts/freescale/imx95.dtsi | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx95.dtsi b/arch/arm64/boot/dts/freescale/imx95.dtsi
index d20c2498b9aa..b6323e527ab7 100644
--- a/arch/arm64/boot/dts/freescale/imx95.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx95.dtsi
@@ -2139,6 +2139,43 @@ vpu_blk_ctrl: clock-controller@4c410000 {
 			assigned-clock-rates = <133333333>, <667000000>, <500000000>;
 		};
 
+		vpu: video-codec@4c4c0000 {
+			compatible = "nxp,imx95-vpu";
+			reg = <0x0 0x4c4c0000 0x0 0x10000>;
+			clocks = <&scmi_clk IMX95_CLK_VPU>,
+				 <&vpu_blk_ctrl IMX95_CLK_VPUBLK_WAVE>;
+			clock-names = "core", "vpublk";
+			power-domains = <&scmi_devpd IMX95_PD_VPU>,
+					<&scmi_perf IMX95_PERF_VPU>;
+			power-domain-names = "vpu", "perf";
+			sram = <&sram1>;
+			#cooling-cells = <2>;
+			#address-cells = <2>;
+			#size-cells = <2>;
+			ranges;
+			status = "disabled";
+
+			interface@4c480000 {
+				reg = <0x0 0x4c480000 0x0 0x10000>;
+				interrupts = <GIC_SPI 299 IRQ_TYPE_LEVEL_HIGH>;
+			};
+
+			interface@4c490000 {
+				reg = <0x0 0x4c490000 0x0 0x10000>;
+				interrupts = <GIC_SPI 300 IRQ_TYPE_LEVEL_HIGH>;
+			};
+
+			interface@4c4a0000 {
+				reg = <0x0 0x4c4a0000 0x0 0x10000>;
+				interrupts = <GIC_SPI 301 IRQ_TYPE_LEVEL_HIGH>;
+			};
+
+			interface@4c4b0000 {
+				reg = <0x0 0x4c4b0000 0x0 0x10000>;
+				interrupts = <GIC_SPI 302 IRQ_TYPE_LEVEL_HIGH>;
+			};
+		};
+
 		jpegdec: jpegdec@4c500000 {
 			compatible = "nxp,imx95-jpgdec", "nxp,imx8qxp-jpgdec";
 			reg = <0x0 0x4C500000 0x0 0x00050000>;
-- 
2.53.0

