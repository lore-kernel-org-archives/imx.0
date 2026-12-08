Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690629;
	b=hJhYQ5fX9wD6Iq3c/gUarjxvmOc5VC9cf8muU6/XYqa2DuxnrqPOgz8XFIqD1OUwC5SP
	 d9Zwiln2elGKTfZxQFBecSmouK6AamHzlNcw+zKV0wAF92RW5lQMpUOSV2hweqnyd3BFK
	 rVB1UOi9v8qNvYCaHy7mRxg4FfYJ8OiAzi8CpX/uDB8HX+F5MGlvFE5ac5R9BrVzK0BM7
	 ODP/H6jbaiEold9R5w9IAnu8H/0lI4ZB/fi/tIMHWUn5n6YtRWei0e3F0YeErISJAFEJJ
	 1HSaM0/tPYbNGcPKMJ0YaonZ7kexD5sgjNMg6IQqxBCcE0Qr8aDMBDSfy+v88pbjDww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690629;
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
	bh=MkAn6jg5O0PcwwTFLdzbiuvkZ9w3GPgvwfvZJQB3x9g=;
	b=gGykOWmSTOoA99EvI3pvvjjfN1jEUTSxjgAAT76quM4ydzo50EoJKOYfEQozzV4LaTSL
	 WR31Uh0mjUuEBa+MT81NU3k1ZLqYtWn2PX2M5eY7Ug10c/FNyuvKubGqq+ORsRXBUQ7Rl
	 Jri7angxLjoGKyP1dpCnIk+V4eHM5eMtjTbHeBDzH3K8KgxqSrJhvKRgJoOkr2LxfZ6XX
	 eQ9BrrQJRiHqzRqmJZs+07DoTV//yiMLG0r9OmGndlpqfcTm1u2jD4OTTsvarQSBKy2YI
	 rQ55ZVtl7XI3K++EQap+BCPKEWRjSIolrHzzxZwwU+quN5Lwy4fw0ziH3G+IEzd1LQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=Xw7TZOll;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.104
Received: from SEVP216CU002.outbound.protection.outlook.com (mail-koreacentralazon11022104.outbound.protection.outlook.com [40.107.43.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C512E606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 00:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C512E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=Xw7TZOll
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i5V/zpEGwV3u03EjqSD0Lj5+5ICtM8u/Hr67svoxl/bvWDcedZyQJjOWCmHyFrfG6xd0AL1VsCbXcsrBnOelgABjKs4ojkLzB0CBY9/hon+aaM4pp9IQVZSESAgg810I73ARpjnTSl9GNqW9UlafQMYhbSrmL6P4tE3k7Yv4wEmhxYTBPP3gTvl4Ljdr/Ky4L1JNRFMqSGx7JJ2dWTc9Ath4wniN8OvtpXga5pPKCmUhPqpD979F4/NTvyqmYxiyUMYd6VCEl8Io+RRhAIGzXwC9og6pI4TB0e/g1qGCXIcVwqI1a8C9kguIiD3nZHolqVIM6rQ+0KpX8v3ni2iXNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MkAn6jg5O0PcwwTFLdzbiuvkZ9w3GPgvwfvZJQB3x9g=;
 b=Pmr19zKUo126UWgRIlgDfzjXTCf5wSE5/1LmXkmZC2+zOwIt0EnE0ONTLEz8IkKl7IuympE8elWW/vPqbQGlDz2rTnbCPJ2Gj8dFPnkEDhd9JVbzYvJ5e70mGF7eUy4VHk/NgwocgKHO8yG48xPyhgA4011fBzJAkk3u5KQ6RCn7IKAvhnwiM/RGbX2OM/cOcMXB68zeRQWbUqV9UL47zWpEo3VAWp60Jn4TeVE4nwyLKO+JBAwvf1mFhOfuOT6oinDdfPueubOKAPSqIR8mf4UAJme6nh4sqKj1YeXE2AwMJFzQmrIpZTODzxH6CPMK9+9g4p2zacJ/09/tEEg3qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MkAn6jg5O0PcwwTFLdzbiuvkZ9w3GPgvwfvZJQB3x9g=;
 b=Xw7TZOllkUK3l09MgJKu2Mg3NAlNMGl3ZJQjCWySnAFyJI5dm4Z18kVBMH5NZCOPYFulTFj2bU8+qeF3Js/O8DaB2xaHn+5yT0ie2apOGUdWFiWR5CJmJ/A9aWZ3OznTnHgGNQ1KYAcmEkUbbEymFnWgWPI5my3ucVZ6LVVmAugB+mQISGATjc5Rro/4DRH8cQesxrzdmhR26uLYcEUOu2TSJ5oQr6YfEGfTDexiYQQxokycjjs16/RASi3hU62s2LWm/Gv+1BYze1NqfuW4ZzZvC7xNq35xKunxohrIyc6+/IgiRtjtk9f1zgholt01O5oIwUcbBalsVZxltMo3Bg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM (2603:1096:101:1b9::8)
 by SE2P216MB2851.KORP216.PROD.OUTLOOK.COM (2603:1096:101:28e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:43:44 +0000
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232]) by SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:43:44 +0000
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
	Nas Chung <nas.chung@chipsnmedia.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v9 01/11] dt-bindings: media: nxp: Add Wave6 video codec device
Date: Tue,  8 Dec 2026 09:43:13 +0900
Message-ID: <1ccea15272f1e5ea8dee41339dba205d5633b741.1796632836.git.nas.chung@chipsnmedia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 9cd46d36-aca4-46e0-80bc-08df54c44faf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|52116014|38350700014|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	3gq9PgWB7wLr2sp8mMRPSsf+HDghqD9hx00IqX7lwb6eBwExMPkj2zR+5Vy1wnfURN5wGSzeGeR+XS7BQuZJF/ukDvc+LGoRKoiMRhHQ8pxmPGtoSt2MdoM08YcHJ5jfOlgiO4e0emMdsrTD7uGZYi+/+vnrteuSE5E8A6buz3T4ozIQHELgbP7+BnlRa4ySlWm6twWkBrykFHCBksnNodE8swQxX/3nVTlxz+lPc+RVSm5OmZxGey41LAN1nqvMd0N54YhauXtwFRhcECxPL5xhIQcRCnzrMzA9OBgNtt7iK3VwBJgIHAdBMus6HXK8JJc4YlP4PGHAidzBShdIxS7ZeeFo5o63anRpYK12zfhozmVYe1rc/nXRvoKsJDRwLkV+Y4FmK0xeUxB3bIkqItrXqe9XXdJtCZM/sX4gwrrzL3rXUfkpxk/1yYtOSUvPBq7kdVQYrmIeGv5kkgrHSh6U+Rik/C62n+XS90KxjXfIxtv2qZTp/2qJftVlt8fv9jOc5TSfYZgINbBn8jf2CWK23b8yVD9ELsDoFOcwlM9t+gkS3DKunOGicRkTvagI3rAUKivM2SOsqoyNn4r78f/XUlMVZkzg94VjXmd2UB3Axl8geng3kVTjXEpAR97JCwV8eW7SE/Gd1MhXl9IYT1HXQqq0GI0L0yiJXMvU2aU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SL2P216MB2441.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(52116014)(38350700014)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fYxw3j+5yRMS4XPMBzFNo/D0C+2+z/t1/rL3Lh2zrJ9zz4gIZYH4TRZ6Rn5B?=
 =?us-ascii?Q?3rDi7vDYi7Ma2rCV+T63Ejl/MwN8+k6UEO7KY4XSZD1zV/eEpSpXDb68pO5q?=
 =?us-ascii?Q?d+bVrZDUSv0sSTQyzD8fHoAiy53ajpyexhLbZdIbFvVsRMJJ8RSFgdLFqfI0?=
 =?us-ascii?Q?3KNhA5dhKWuWurMF2W+pY/cFLI66K9wNEwMRWs2AiK14mXC7K8dXW6vSjOYO?=
 =?us-ascii?Q?xKmR0K4CJC6xIioNm63Fds3TSWfORpzPXF/mF7JqvOG4qP/84IOHo3t96ne5?=
 =?us-ascii?Q?mK7jqe1G4a2GwYT0Yn7YORy07YehWD67cJedJhLUuz+IFQ/RNk+Wn2FdpW6l?=
 =?us-ascii?Q?AG8q6nX3AQTe9Xj1arO8Q6r4tpvtfHOhJhek5uIFgMtZnA0GQhKGKxMPZ66T?=
 =?us-ascii?Q?qJjPt+9sGXFHR0bW23Act+XbWlshrOA2oWPwufFfkS2hQT1GTeMh9eJcgJp3?=
 =?us-ascii?Q?/LTuhewEcHFbSYJKX1VikskmKBzb+I0KBDB8A3mPitNK/g8qayW9wIqDla40?=
 =?us-ascii?Q?cWEO+oGGvfnXEfXTZhI1TXlvQKXOVZGPJPgJQWM4JoCOEqj6rwrxGxXIGySx?=
 =?us-ascii?Q?QPo1ZtAjMapWCkG6nbjw4SAvGgOUh5YYaDnQSq2O753oeJ5jMXwWUgiLOSRj?=
 =?us-ascii?Q?hUGlghl0A1sDQ9+AdVsndWfgyg77MBe/A02cZv7XfkF4Gf5SsRubQmLwu5rF?=
 =?us-ascii?Q?sB9Bw30BQhpyODYZQ93b8UMdpDaC7c/FvExtUlYpkUgHxrs4KFQcSU5HZxs/?=
 =?us-ascii?Q?2FXDJhrnuSfPnjmPsXZOHDDyvmSGT6MKpafRPqkVftEjH/Qm7m8uA3ry1EUO?=
 =?us-ascii?Q?QJjqHV9VMRWK2qIyEJHJlij9kCYctWs3MM+UuiNAS0sBTO2SlGUxThfzSxP1?=
 =?us-ascii?Q?QTYt8tOV7huMkcjAtbP5q1t6FWvxEyagd4/CgYOxibeZ1rMgiOxQ+OgfZubv?=
 =?us-ascii?Q?A92Rskq+BxcO0vyp3h5haWy3GK+cjRT0i8Zc42dcZ3c6YZ02PQJMFKG/pGX2?=
 =?us-ascii?Q?Uc04ZGIVE7l1wMgmo7uDiSjmCvak/LuG27MoS7NO6wel371KMCWuFW4k7Stc?=
 =?us-ascii?Q?Ij/bAYMD4NS2gRSGKg2SnV7PJUgAQqzQx7PNA/x/cHzFoQT7wQywWf0D0z0j?=
 =?us-ascii?Q?E19MQcQLnyEF2pLOW1bC70nsk6oOIIwzfgqMoozeycm/em/5KN4qmc/YcMpM?=
 =?us-ascii?Q?AlMpd1L5rY+8J2BEuqV8731zuEz77QjRuQELpZ/wtnrx4Y1h1DUqiwz790tn?=
 =?us-ascii?Q?7ULu7UuEIRQEk46v4oLgtsryyMm/LufPnBf32+IMDY6WNgyJdLDdI844uSoq?=
 =?us-ascii?Q?oATYyWXTs6AFpa/JMP2gyvmv3MvGvil/EpqdwpGxtQP7yMGkQHEYVW33ZptV?=
 =?us-ascii?Q?vSq7lsc7bkI94f7OfSZFwnAebKr9chggC2JcRExcemA6N5/y3ljeaNtUthZu?=
 =?us-ascii?Q?upmLBHnlGcJRM9J6yYkirhUM82nYlgwN3G54MLpiIlwvsSUyWqJEc+ISQE0+?=
 =?us-ascii?Q?s3bxkxa5SJUFlPp5BTGyy9sNLcKUgTI3zPnnH9bQAg9H42JBmG5IxYc0l5os?=
 =?us-ascii?Q?M6CYvZ7QiREFw6t89BvBgnH2GWg1Tm27VH6Hpnq/smBWMw7KtnJwiit43zH8?=
 =?us-ascii?Q?i2H58OOL1sxC94SeWyYg7SXVEHaY0BPGBbKdVvu0ay/Fpr/h9sp97LOV2LSq?=
 =?us-ascii?Q?ijMFoVUZ4/JjsBXZx4SDBDCon6HQyqVB0MfWOvndi6FoxIG2mp9RO/RDlEjG?=
 =?us-ascii?Q?6k+Ub/lMD8eDgir16wmR2xhOUnK4O+E=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9cd46d36-aca4-46e0-80bc-08df54c44faf
X-MS-Exchange-CrossTenant-AuthSource: SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:43:43.8712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e4ejRVzHhx60yu2Yo74KhJQpdsILd5jTLGN/JVmgpLJ9BcqLYDZ6VQ+KtSO/dUuoq238sG1bdlPlEQJOXP2EM2OCSbOrUv6SuT0DohNmLJE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE2P216MB2851

Add documentation for the Chips&Media Wave6 video codec on NXP i.MX SoCs.

The hardware contains one control register region and four interface
register regions for a shared video processing engine. The control region
manages shared resources such as firmware memory, while each interface
region has its own MMIO range and interrupt.

The control region and each interface region are distinct DMA requesters
and can be associated with separate IOMMU stream IDs. Represent the
control region as the parent node and the interface register regions as
child nodes to describe these resources.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
---
 .../bindings/media/nxp,imx95-vpu.yaml         | 162 ++++++++++++++++++
 MAINTAINERS                                   |   8 +
 2 files changed, 170 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/nxp,imx95-vpu.yaml

diff --git a/Documentation/devicetree/bindings/media/nxp,imx95-vpu.yaml b/Documentation/devicetree/bindings/media/nxp,imx95-vpu.yaml
new file mode 100644
index 000000000000..aa7dd8838af0
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/nxp,imx95-vpu.yaml
@@ -0,0 +1,162 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/nxp,imx95-vpu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Chips&Media Wave6 Series multi-standard codec IP on NXP i.MX SoCs
+
+maintainers:
+  - Nas Chung <nas.chung@chipsnmedia.com>
+  - Jackson Lee <jackson.lee@chipsnmedia.com>
+
+description:
+  The Chips&Media Wave6 codec IP is a multi-standard video encoder/decoder.
+  On NXP i.MX SoCs, the Wave6 codec IP exposes one control register region and
+  four interface register regions for a shared video processing engine.
+  The parent node describes the control region, which has its own MMIO range and
+  manages shared resources such as firmware memory. The child nodes describe the
+  interface register regions. Each interface region has its own MMIO range and
+  interrupt.
+  The control region and the interface regions are distinct DMA requesters.
+  The control region and each interface region can be associated with separate
+  IOMMU stream IDs, allowing DMA isolation between them.
+
+properties:
+  compatible:
+    enum:
+      - nxp,imx95-vpu
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: VPU core clock
+      - description: VPU associated block clock
+
+  clock-names:
+    items:
+      - const: core
+      - const: vpublk
+
+  power-domains:
+    items:
+      - description: Main VPU power domain
+      - description: Performance power domain
+
+  power-domain-names:
+    items:
+      - const: vpu
+      - const: perf
+
+  memory-region:
+    maxItems: 1
+
+  sram:
+    maxItems: 1
+    description:
+      Used to store reference data, reducing DMA memory bandwidth.
+
+  iommus:
+    maxItems: 1
+
+  "#cooling-cells":
+    const: 2
+
+  "#address-cells":
+    const: 2
+
+  "#size-cells":
+    const: 2
+
+  ranges: true
+
+patternProperties:
+  "^interface@[0-9a-f]+$":
+    type: object
+    description:
+      An interface register region within the Chips&Media Wave6 codec IP.
+      Each region has its own MMIO range and interrupt and can be associated
+      with a separate IOMMU stream ID for DMA isolation.
+    additionalProperties: false
+
+    properties:
+      reg:
+        maxItems: 1
+
+      interrupts:
+        maxItems: 1
+
+      iommus:
+        maxItems: 1
+
+    required:
+      - reg
+      - interrupts
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - power-domains
+  - power-domain-names
+  - memory-region
+  - "#address-cells"
+  - "#size-cells"
+  - ranges
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nxp,imx95-clock.h>
+
+    soc {
+      #address-cells = <2>;
+      #size-cells = <2>;
+
+      video-codec@4c4c0000 {
+        compatible = "nxp,imx95-vpu";
+        reg = <0x0 0x4c4c0000 0x0 0x10000>;
+        clocks = <&scmi_clk 115>,
+                 <&vpu_blk_ctrl IMX95_CLK_VPUBLK_WAVE>;
+        clock-names = "core", "vpublk";
+        power-domains = <&scmi_devpd 21>,
+                        <&scmi_perf 10>;
+        power-domain-names = "vpu", "perf";
+        memory-region = <&vpu_boot>;
+        sram = <&sram1>;
+        iommus = <&smmu 0x32>;
+        #cooling-cells = <2>;
+        #address-cells = <2>;
+        #size-cells = <2>;
+        ranges;
+
+        interface@4c480000 {
+          reg = <0x0 0x4c480000 0x0 0x10000>;
+          interrupts = <GIC_SPI 299 IRQ_TYPE_LEVEL_HIGH>;
+          iommus = <&smmu 0x33>;
+        };
+
+        interface@4c490000 {
+          reg = <0x0 0x4c490000 0x0 0x10000>;
+          interrupts = <GIC_SPI 300 IRQ_TYPE_LEVEL_HIGH>;
+          iommus = <&smmu 0x34>;
+        };
+
+        interface@4c4a0000 {
+          reg = <0x0 0x4c4a0000 0x0 0x10000>;
+          interrupts = <GIC_SPI 301 IRQ_TYPE_LEVEL_HIGH>;
+          iommus = <&smmu 0x35>;
+        };
+
+        interface@4c4b0000 {
+          reg = <0x0 0x4c4b0000 0x0 0x10000>;
+          interrupts = <GIC_SPI 302 IRQ_TYPE_LEVEL_HIGH>;
+          iommus = <&smmu 0x36>;
+        };
+      };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..e68aa894c055 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30140,6 +30140,14 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/media/cnm,wave521c.yaml
 F:	drivers/media/platform/chips-media/wave5/
 
+WAVE6 VPU CODEC DRIVER
+M:	Nas Chung <nas.chung@chipsnmedia.com>
+M:	Jackson Lee <jackson.lee@chipsnmedia.com>
+L:	linux-media@vger.kernel.org
+L:	imx@lists.linux.dev
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/nxp,imx95-vpu.yaml
+
 WHISKEYCOVE PMIC GPIO DRIVER
 M:	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
 L:	linux-gpio@vger.kernel.org
-- 
2.53.0

