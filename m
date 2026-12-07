Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635690;
	b=iaAqyURJz8/MwvFAECNVWCI6JwaXfjRjWP+JUiHG7am/iNwwhKn/RRdjffq/goeSTUKQ
	 QyZBRxYkX7O4n3Nwss3Z0emJEKmbylk9Yoq8RnhQFC0PHKGhdYuhv+UIUJYfdKZWqoIfS
	 knxmax/pSaXn72lCXVrnPIXypi2cyUf6q5ivVqn7IbtMXCt7b9j+FpN5ER9PtgSMWkUo9
	 TF3P55yEmPltyDhaSIJfXaQAXLYYLc44aF+qlKCXyQrxDZ85LHQZLCBXTecfQ+AL1IKUt
	 ZeWH74maD17HtQ0wOXW8jATzC+sUrR4t58eaOaX4ESltyq8BS2GpKDS1XN7awxSUz/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635690;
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
	bh=dZZQP+lgATkYJqHAvgVRECKdf+V7Mk8rXt92H7nXni4=;
	b=4zT7Nh+NKRdrJNG8GJ+9B+YLnUMxoSJ2CsJqy/DevXsmycRb1gGfoC3963lICdt08lv/
	 ssbQGV86JeYA7LgnjKPvO/W+KVeWal8iWDU4hIVqJ5p7/BRBAHTUsVyrfNLuSN2Ki+yMa
	 E3Ps+6dzSYgLvFNzbJgDlUUc7CjtZ6Uo6fFZc6aIRxOtmmkhsN5uaHFfQQw6Wg84GdjcM
	 0o1hh5Jv8BAek1RR93wzd4yaQtF4ME8wkM69RzJyuuxy3+FXYHCLpz+5hSUbmD7wzJ9Nx
	 /YfSnYCTF19Xgv7Zt6rZLDHNt6EKBaVNZC7y/YLExpSYyWuEFmHZwDlv7Vy6brBEERg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UevjbRUN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.51
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013051.outbound.protection.outlook.com [52.101.72.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0157D606A322
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 09:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0157D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UevjbRUN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HJgvEqKagW9gO/l1XNoCiy/efboFLjHXyjvUHR1dc+D2+bmuBcNZaRB0nRFJ5SqYSCWItiE8QnGv8zfODahJdfPiKNLhMt54mE1Nz2xRuu3IL9VlzLDQ49jk0kFXz459itkFXAIQrLZXEVg9EpZ8bZHMl1xRIdm8y2FyyxHFovMu/oM3ZyGGDEuYCAdl5EcfOlDMyuDs1l5CWowc2B/8ZIZbT9LMZM2RQU++TbxzD4gYt7JY/cJrV+hGLle2V4+OyeK7vs8lOJ1qA8DBdFGlsMHtP7pO2YD2pVvKd3qhNWeEE0O0D7L2D+DntgkWWWM7TJPteFaeFrehtzDWWdDmpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dZZQP+lgATkYJqHAvgVRECKdf+V7Mk8rXt92H7nXni4=;
 b=RxdQ0CtYjkrpnewhIv+KCb+f4FC/hdGFjMRBWsMOiE65MWBJbolPzr0p+0CwFY5puQbofJxgGukxXYaMvV3VYb5nFjn+5G0a40RGAynwmQl4HCSUzeaiqGh5udFCNe6y7/XAIZHw5SlSXZC4C1XU338a69zer/C7c5+Y39qR5DvN6E0ynk38kMmJml+c//5+AyQrLHXFmFbY3ER14lfnRhWhus+8EjclzK7X3bJJ4baJ3OZwW5G/VqLqi9yqcdivIqa5rIDhVLGGck1YgBXHna6zFXMNNA4N5HB7L67LfzWIr89AGg9oTm6PEmXcfWB8uxaFN6bG6RVgxt8zTlsftQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dZZQP+lgATkYJqHAvgVRECKdf+V7Mk8rXt92H7nXni4=;
 b=UevjbRUNGL2P/kzukry28RhYkKdLsGyJ8la7JHtcFn/xU1rQQvprwlh6Wwxh4QR+fUsCwXeV0zxB1m/2BC8IgoEPzK1d6K2zN8wL3kvS1zqG8qjCvQOpY+ym5VtR8hhkfyZa95xmvGbbpvdW4OYy/jOVaYj32nMZFrCiDH6itg6mFURVbUcKF6VEglpNNvxVYPNpY+wx9NEIHIx18VfF31XszGQXXLNDee6x6pW+KRfU6OijMX05xImkPjmac97/oxnWRbIuPb2R4/5DlvvhofAJz4nLW08ySGtvcOW9nCuyFhAY1nFypI5JkRL8cGrYw81NYNXrig29thHrLWxnAw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by PAWPR04MB9837.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 09:28:06 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd%7]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 09:28:06 +0000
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
	Clark Wang <xiaoning.wang@nxp.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH net-next V3 1/7] dt-bindings: net: netc-blk-ctrl: add compatible string for i.MX952 platforms
Date: Mon,  7 Dec 2026 17:27:29 +0800
Message-ID: <20261207092735.3028324-2-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0159.apcprd02.prod.outlook.com
 (2603:1096:4:181::13) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|PAWPR04MB9837:EE_
X-MS-PublicTrafficType: Email
client-request-id: fcc87f1a-7ec1-4016-86ed-306c816c12a0
request-id: a876f854-74df-4403-3f1c-08df544466a5
X-MS-Office365-Filtering-Correlation-Id: a876f854-74df-4403-3f1c-08df544466a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|7416014|23010399003|376014|1800799024|11063799006|261009223027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZfZR/bw+8hPpeQxLRpA+AwGv9Y8V8aAWd0P9Qim3bEneVBYyDVSLJmsJ3kQIOd33XJfmo2Pc1PODDB8RjMrgeETtPT4qi+6a81QIF+xlvW/ifj5Cy5FJmOd7S0CrsST9rImpvoV1TXfD9QSexwlVlAP933Nd1T1v9fiy5N5nmmD+6VBjGHRnbMU5QGstsQqvxsW2oxvu0ufUzbU4H9Z8gklMUCk+PR+Pono4prqXn2ULk54dn7V4LhMCwjrzNznHPyXAY5ZFE/CwOL7Au3AYRO0L8BOq5HOKShrMqApWRZApigLBEok64tVrkntYBUif7T1VY1x73bfF1JBo6PwkbtGbL89JwxRX8vdTt8vTzeuN5/4TTzTa1jVHOBaRh8LUXeL8CCqq18dOVGDsCRihO+83Q+6fHjHZiBr8rhqAMLJS75YeO3Ee6Gc6n7Btyabue1x51bXLlbkgnV0FyTE0QyjCg2FpdfHd8mq2zJZTncx6UtKZph9Y3Y+tpAc9IrGScgSQh9xnjBPOsL2EY6Uo5PKxDwSbALuGFAZvkCW/ED8BjDt95nHywT+pH3cfjR1y9fHmiKIydnN2rI7UP+PJqMrmBlAYZHJ1J4dr95HSgNPV62tahhu6jzzt4bSaFWaU86FbmEJSds1bgxJCz7VPUm8mB7LptlmUhf/2u5LBYJs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(7416014)(23010399003)(376014)(1800799024)(11063799006)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?n1TpNxct+deN6NdbBQXSMGzfkV1ZI/SPvhsHw6zKDYinewJFWHZBIJnqpEOt?=
 =?us-ascii?Q?pnv0BBFGzhJ48KiAaI0v+G7IW0B3ge/jwCQAoA456WHimI6RsAM3m9KSuVsD?=
 =?us-ascii?Q?OSt+CP8XdVdHCR3hGsdFRTTgKWjvcIDbH0SJCbRgA3dd3rP5Dk1FX6XZi7aQ?=
 =?us-ascii?Q?mXxTad2eOuumlO89L4k9C/9ib5y8tXZVSFcYhs4sLchqNTecC1PsvS5ZVCh1?=
 =?us-ascii?Q?tdWkoPHhS2uWu/rN6G012sPoh5j94yWd0kbLMk100qH0Gxu9nH2qoDgqSaUh?=
 =?us-ascii?Q?4I1HxuvoMle8xkK++496FIkmj8JZ6cziO1UqoXuF0+0eGnBV0ON7xNtbxcKc?=
 =?us-ascii?Q?120+tPPhYTA+VTkbrD/PuFZi7rMEaInkpNZ+UQZWa4NY/0Q1WS1ThUeDqa7u?=
 =?us-ascii?Q?TQcAs7CxLer0hpmkkLa+OMCz+mv/HO4bIXkDwicfd4g57WAT5HGC+UaWzyCD?=
 =?us-ascii?Q?0wSvaxkXr4DmjoFBdC+9I8A1+DeoAMjicJVp6X8eNDIqdo7Ww3vcr/ZueKKY?=
 =?us-ascii?Q?K7FshE88P+7pVwRjvzQVy+6AhatJrUTPfmoXxnBzTaYmNeqdVktvbu/dvDrW?=
 =?us-ascii?Q?UeN5Pe0XEEK9rdmb9p8pLpOJCYnmNspSqUWSWFric6d/lqbGgqTdvHYV5UNL?=
 =?us-ascii?Q?Q3RYWcRL7Kbpu+b4bKpG3yUEFG/ZZcijn5ajUHucRGQ5Dt7yBvsu0S236Rdh?=
 =?us-ascii?Q?mNBW1RCcC+rfWgWHdCwIF0eEXnh18S5OiwqkVGaXNRVKg5ZWrn5dG6TqKjxd?=
 =?us-ascii?Q?XD/XlyeT9ffaA4ynbqMcRE3QwzL9TjYOPNaqcH+ir1eVUu/KvJr5uTl1fLX5?=
 =?us-ascii?Q?hGnVMVaGb6bW1/Zx+phIV4UpNajHIJIMvUH9RuK5B0TSCrwAUPEMhAVoSCSy?=
 =?us-ascii?Q?BaN6H3sCFFD1+aCVt4dfs9eV92/DnTlfge/B9RPD782bfP83tCH08g0aje7R?=
 =?us-ascii?Q?/09HwUyBYyXiIhNr313xCgm/gTPilywgiBIz+y16s8+yPZ8r98js8ZtyfJOb?=
 =?us-ascii?Q?osOVay/sDuztJoN9huZF132tumNVpo7xbbcdVG+rWv7R/GCZ3KoAOC0uqBW2?=
 =?us-ascii?Q?WC239W57ilcAz8MGHi6Sl/6N+P9n+nFxFP/VForD81QJOV3A3nhR1IX5VNrG?=
 =?us-ascii?Q?5SjHF/a6Gmiqjp+xWOL9h1UK/RR3QtUGPCPSfJ3LhHZQU7qwT3zaAqj3tXEC?=
 =?us-ascii?Q?LeC4jIs+/li27swtshncGG915808GpzizYlwu+p9eumtjUvYBs1qi4Z9NnPQ?=
 =?us-ascii?Q?HKfFe5LYVTF3FXh3fis6StFsE+omiaArYPpADVzocLSc/W6whzBcwDoM6znn?=
 =?us-ascii?Q?FcIDqnacebLuuEN96bgr7/ft7g20tpzEvIE4uuJbjqe6jKbrUIWYhtUCZL9V?=
 =?us-ascii?Q?Sgo2XVXFi7Zrs6rwxGUfEF8c65xIJ1nkYFOZng1vndu3VndbUEEQ106dwVX6?=
 =?us-ascii?Q?gOFofVlZndllOltVDIem2MZdBLerXKpgsujwdRfU7vWSMasDoAG3C1xFaio8?=
 =?us-ascii?Q?6sHXZDF7Ae5tmbmVxsCGl4TEL6OSAnyE4UgnO1DsgTFeol11Q1hjLAxLsjyu?=
 =?us-ascii?Q?uj/JUtIHuRXtgI3fl33bU09c058ORsaBB9yYK7L1gsOOU1NZpd7XxXpna1D5?=
 =?us-ascii?Q?7pyFG0VhKXK4DAFURLIqPuobhl5DZFldi36OkBY7OuPS1H8hpO4vfB5oW67Y?=
 =?us-ascii?Q?daueHcCo05H7p0mw8OWt2cU/+vfqU0BmDjNGnNyH5BDvJzu6a3BsJpXjRaoG?=
 =?us-ascii?Q?TQyvH8xaaN9BlYNDtvvtwQbZUQ395/u0w/d3Lzvl6q8RDlfRWFve?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a876f854-74df-4403-3f1c-08df544466a5
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:28:06.8562
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 09itntRoZIO25R3cSP92lhWzcoilkEgoBJqgcWN0e9RgjNblvor+ivdulcJMtgcvdbdOZT4QM6aujF/hGyKJ6fW1lcZiVa1kYG7rAsjEpISqXel/RNXtuRmoEhLXOBtp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9837

From: Clark Wang <xiaoning.wang@nxp.com>

Add the compatible string "nxp,imx952-netc-blk-ctrl" for i.MX952
platforms.

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/net/nxp,netc-blk-ctrl.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/net/nxp,netc-blk-ctrl.yaml b/Documentation/devicetree/bindings/net/nxp,netc-blk-ctrl.yaml
index deea4fd73d76..c443fe0b4693 100644
--- a/Documentation/devicetree/bindings/net/nxp,netc-blk-ctrl.yaml
+++ b/Documentation/devicetree/bindings/net/nxp,netc-blk-ctrl.yaml
@@ -23,6 +23,7 @@ properties:
     enum:
       - nxp,imx94-netc-blk-ctrl
       - nxp,imx95-netc-blk-ctrl
+      - nxp,imx952-netc-blk-ctrl
 
   reg:
     maxItems: 3
-- 
2.43.0

