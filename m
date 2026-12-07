Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629607;
	b=Dpu3r54++vSNIYJ45PQzV+50Dx5B4JAQ+rOA82HpcxSWCE3osFs2JcLivMIQh7S6TEGD
	 pQA2rszvsYaQFfSK3Vt2bbM2sC3DrTiC0FZaWEPSvUhRy45+S/pyy4dxvNdcU32b9zydJ
	 WmHAywh7M+pp28voPYFQboC84nFHXB8D1Uvq4vnctnNmvBo09PNjQZwdAB1aNDvePj016
	 7NR8xsF/C//jLHdmZIy2XJE1mwqrRSBdKzJXUkRlVplR4YSDDcrXgTNiCTU9coN1XkYW6
	 ZrfOQr9u5ARvsU27Bfy3ELd9/yUGyh5mI1Nq3DlqmmkgRqSOxE55jDaxY1uX9WyZRiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629607;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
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
	bh=ABPsm7zmGUxYwKMXie7yAtaZNBmhcBaCxVqQ24JEGKY=;
	b=0XwxCBcX6f0eBH9XbTEPVW9kkpZRIh8FDr8ezRa7hcX2Hicifaz9WA3nVqDE/r0rYRMZ
	 LcMVV9GobjldIwnvOQ2W3Zq+hksT2hIB05XqgEgr5CTv4gxZxM/6Bw2AB/V8pyoWnxKuM
	 Um/lU8+MmfjBnKoKI5W5QpFW+WF/pEeQaaJlZsqZF8Bzp+BEwfJQ+5qnp/mbf1k2xRdiD
	 o9aG6ifCyKZGtHuemepzx+lEuR/TIkUOGzTG3gqNu5l1fX98sHos/9YrrrkYl5SBnAQwZ
	 dILwo1Ycj+5XMM3JnbrsZSricwwv092nZJs9r/Ka2vZ9WdiBJRifHlF5yKHdUiGO3Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c2KEK4C5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.8
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010008.outbound.protection.outlook.com [52.101.69.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5616606A324
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 07:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5616606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c2KEK4C5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w5xP8DnI6k+RuQIjkd8dnwko32HKqrHbdwC8zxPUUc51QiW4V1OGNTPO3lbsvPOn53WKzLf0nGZihN//WafS3E68/eblqta1boG8u5vffHg/NEdPSakH/bV4wTCm+cjGk+T7IlwSdzgqTtrKEuHrsPdwTJMKppnKX42LWWgsYSVbvlZxuZX6GB5waROkUH5xuaqCTTLW8BceiLz+rTS6HWYlm5OpFHsJe6KbxOLJeNlhQ1fR0d6/0BZK8d12o5P6OVWD0ExhGOwrMqZy2BxuHqXCHsyvOEquCd65/nO8hZC6vqDqi3B74yPU3SFzOg1x6vXs4D0vGdBdJQctnLNRUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ABPsm7zmGUxYwKMXie7yAtaZNBmhcBaCxVqQ24JEGKY=;
 b=hdbTBzq8Cm8QqDU44bk/MI2yoC68ShpC3+91t0MBCwzVhZ9cHgbREo68ldm5ykbj6bHSn3i08UfyAeQeICZdAYYXH1Y9lqYFB1V+rMG7+4xlcDGy9/gsKQE/9Se9LT/0hYry0ZsbZLodGzcmL04jfXdzb7tpzAEs5eeeQflWb0ioxiIF51lVNw3xW4HGqKBxIFnrDQSBZJlSuAKfsNd3Wd9hK9BBvvYb7GW8pGa73WZ4b+we7R3S0E0tQ7jLVDTjb4SO4QYThrKp0Az6MwaU7tZwVHmTXk0p6kNz9JaqG6SHipslsQPsJrPSUqDXiU1T88bgbxom2xLsLE4pyEGB7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ABPsm7zmGUxYwKMXie7yAtaZNBmhcBaCxVqQ24JEGKY=;
 b=c2KEK4C5Q3tDssH31jweSp4fP59XjERmV8bKr0T1h1UMRjs2wgCO/Ovm4uM1IegR1VbfyCGkbHOwMac8MKWfacCTu7xP5Xx/6pf/DjobDYBVO1q1peikBCkE7ZpbMngz8ggHLjU4nR4krgN0DDF+wOLgN3VdaiftmQKya0kT/pyE/DOHlF5Bu3I/1XfSZrve39CXwlrI+h8GuLPXqgBkMwqJ6qMNoY8YbwZgVbvS3TcuXQvRv+tR0muLfFgV2BMFOSeuEDmhpGYjoXHvxWEXwM/0m3KOtH8DDeYy0enVVf5sYas5uCz4EggqRMreA2E2Xv82n9a0BcnEljx9+qUPfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by VI0PR04MB10662.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 07:46:43 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:46:43 +0000
From: wei.fang@oss.nxp.com
To: xiaoning.wang@nxp.com,
	claudiu.manoil@nxp.com,
	vladimir.oltean@nxp.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	chleroy@kernel.org,
	richardcochran@gmail.com,
	andrew+netdev@lunn.ch
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 net-next 07/14] net: enetc: decouple BPT logical config from hardware wire format
Date: Mon,  7 Dec 2026 15:51:00 +0800
Message-Id: <20261207075107.1711731-8-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0003.apcprd03.prod.outlook.com
 (2603:1096:4:297::13) To VE1PR04MB7216.eurprd04.prod.outlook.com
 (2603:10a6:800:1b0::22)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|VI0PR04MB10662:EE_
X-MS-PublicTrafficType: Email
client-request-id: ecda06b3-c738-4f27-ab9b-55cb1aec1e0a
request-id: 3d2f4ae8-8a4e-484e-a054-08df54363cbe
X-MS-Office365-Filtering-Correlation-Id: 3d2f4ae8-8a4e-484e-a054-08df54363cbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|7416014|18002099003|22082099003|921020|10067099003|56012099006|261028144727099003|261026121527099003|261102130727099003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	jIAU1EVevAxyzjdkLIyIQr4EIaRxNBAAVaWFFA1AzgxBTmUQFm7gftJKuiskSbPwv9WTbiHuYLMKXngv5egrZyxTII6ZMuRMgEvKiCUnp13Ootz+Enry/dMJ8HTYb5vvDh7xGuxoMdicb6jbKjBSK+UtQUZwwhxgDff2yk2VGbilFrYPbzndcPhsJ9gktQTZjMpHdtFKRdeykq8jsUIFJbO1UarmRRi353IG2Pct8ThF8chQLA9fTF04wkPotKKgnZSt4VYU5iXHVfoerokUoVsl8Qd8v0QwOWB3ubdG5eo+09/v797EN+hEH0RQwrvUAK7eAyp2GerbffZRmrYS1MvB25bNNhL0PU9uvN7wnXUM2j+kzO6WfW0/6I+FvJ03kCqVLBPgYtnljwrIbdf/tuZGOxhxQktTnsWJEjRMGutnIgpPlFoBY9LaD9/r6jWKn9ymYUKIJTUz2fC3L2S5WTxB+4Ffrb9J1QCByMNdSlJBBJD+/oPSItbqnq2wMBZLp/vESkzv3T8UqZ50oefftX7q67nCb2Xor/YKEHYTEWlVXlVcBoGZJm2VgxjwERcwn1Tcw1n5XeJoJT9z5M7MLG3rgkR7tEPbav7UKqz4FGSW04En6Cyq6eM/zZZApkGXHX3L5x7CIXPTKE99UxSUEXBQ2BmLWIro3VQ4j7Et/YvbtYmeJUhI+a7CE24YA/10v4HSKzN8K6FEpFley7LNhA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(7416014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102130727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RtFGamAYczleJ75X2BFgUw+7w/z5z/EB0h+bjYRi7NFLHfE4Nvx89TpQxd33?=
 =?us-ascii?Q?4X92JWBooLorusmPXvNiobZ2BnUD50L0H+AkhX0r8K/n6CcUI0y5MIXnBPva?=
 =?us-ascii?Q?rYZMAlIxZh+i4BUThXriNQOyLKqfuiBCELlReDeti7Wktj2XMApUOxTTWak/?=
 =?us-ascii?Q?qAoZl0HopFV3bQ2BOupj9arPIReltJKWFaYUkJLkIJE33CuaUICpN5UXhvr4?=
 =?us-ascii?Q?KTCf9WTCq0/OyqgNSH4rbssLj8enIP3XUDE1i0ldCNlZMyvFq4TAJapLHuxb?=
 =?us-ascii?Q?HA3IxtrCQoqluJRPZd870uB9xf3gkPXLR97eurX31OkBQqZYbxQVom7qzY5Q?=
 =?us-ascii?Q?aXevL0VbE4SdpNEi9wdAwDPTc97zzblgM6WXQeLuVOGi3mr7kJpnHkota4uh?=
 =?us-ascii?Q?doenRxrntysDzHXByAHiEqYbOkygMdmyLEMcEd2QzvaD70bThRBBHfHehxlh?=
 =?us-ascii?Q?FEJ8YEIqpyiRGbzQ9DLz33bW9Y5tcWtE7L0Gza7LJ+Mwi/O0U6roskYN2VX9?=
 =?us-ascii?Q?ABBmeVKgC4HLAg3T3Lys6lkrbh7RUm8GNYJBCTq2NCHOGvJm+5MJACcdWfJO?=
 =?us-ascii?Q?zqY2TgzmlQ9tsUg8NYJzF/0HgvHWmH0OeMTbwCbZMeJ185MVauBvGuqs5KEt?=
 =?us-ascii?Q?0a0xjQQd7qGke460TZvWVqVEMMza4bQdSqBTfqquRWQaBAR1ObaUghwerJy7?=
 =?us-ascii?Q?xcBzDLLTznSaugqVQAsEY+0RXVwKujhNol9dxE1QYs4LUbJvJrCq+LCxFEMv?=
 =?us-ascii?Q?gdZBUoFEVOUThNxDOFE6BrTCoQiHRjVTScG5jS/UZibrPNyDC8r93y+OjInl?=
 =?us-ascii?Q?TtPTDzp0BwQO1uraCxblzxQldyPaqozxzjCy9sZPl+VOqLj12C5+ExYay0U5?=
 =?us-ascii?Q?H2Y5xbUQWKknUlKY+Rln9Gsqft2YXV/RpD4dJ1GLHMM0CezmnSMg869l8Y3A?=
 =?us-ascii?Q?sYaFEGUaNuOPEQbAIaJ22whapfs8lMmjSgcROS6FtOEqcki6XVWglce4xoq/?=
 =?us-ascii?Q?Dfrj8Ql0RfBKQ0hJONSFeyG9o/C3PEX4RJDPw8GTNwJgWcJSOV+vuBhud6nM?=
 =?us-ascii?Q?8hmOlediMu1YPW/t3eqC2KwMZoGXgdcQa7Teyq4tjzlDtiMwdOraKSm1bFD8?=
 =?us-ascii?Q?C4elI5xbD6Ej6t8queaq57oSJCr9AQ9m4qhZQzSwSwc02dO3N6E8gvV7Tic7?=
 =?us-ascii?Q?HfYVX9NeUomuOqT632vNZuCBcQJjMjp/RP59Ico7NWN43Dg0IdapLvrjhqTt?=
 =?us-ascii?Q?f5xn/Dn0q8RVm3ngEBvArDFh01IH4mKGVDr1NjEEwMEOpDSQ2HWYFXJWBEB7?=
 =?us-ascii?Q?mkW9PUt/9A3RtF4yrw4NJ0zCVNiBObEnfj50CvMVa2eJ7LG3dVochwjDbWI6?=
 =?us-ascii?Q?KS+8IN5i+v3n8R4xBYwQkM+nl1n7wf1w/8xa/QC33LSMspkqnot9CMFbrftH?=
 =?us-ascii?Q?P6M9KSHd7Y4mewkrKMqohhsFNzsejmWH0fO6uq/EPBueTX0vlCgjEtZdgQ6o?=
 =?us-ascii?Q?nGpYC+p0PiG9eDrPi8OEm++ePoVuhywO5rp89Td5K0qxmOOSxxoMK/8niNi5?=
 =?us-ascii?Q?q37D/vEBmiZ7T/dSCXOYssY3XTSx4p0FjJW95Hr6bfGzcVyXTDI37yCq36EL?=
 =?us-ascii?Q?/TjK4+RZQlls8SAdp4Si8DfUR4OPnjF7kKOWxmzbrxbKa48er3MaCl6hnfc7?=
 =?us-ascii?Q?BpQKJ1D67/hHmd377tzDJ6I5lr+NTFoBM7mQF6boOm/oPVSW2Wb35dDw/iRE?=
 =?us-ascii?Q?RZ8dvUflql45xGxYhlkx65Yl8HqIQgNaoFGbvDu/F077VEl0WLVk?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d2f4ae8-8a4e-484e-a054-08df54363cbe
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:46:43.5873
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7rC9JAcab+NsrRFjKuU9VKBxlYKxlKIwnazwO3XU1+8aFjwQPHNYgJNG61anwqmi65fpGTRcf8qoZc5ZCrQojiEnwRir6cTknZBVRmA4sSIjLXSRcApdT0+k9jXKGwNI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10662

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement BPT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
bpt_cfge_data and struct bpt_bpse_data are the hardware CFGE and BPSE
structures, so callers must know the wire format and open-code
endianness conversions. This interface is hard to extend: once a new
version changes the buffer layout or size, updating the callers becomes
cumbersome.

Add a version-agnostic struct bpt_entry_data that uses native CPU types
and also carries the entry ID, and move the wire structures into
ntmp_private.h to keep them internal to the NTMP layer. Add a struct
ntmp_tbl_ops instance holding the buffer size and a pack() callback, and
select it via ntmp_get_bpt_ops(), following the other NTMP tables.

Reshape the BPT interface around the logical config.
ntmp_bpt_update_entry() now takes a struct bpt_entry_data pointer instead
of an entry ID and a separate cfge pointer, and the driver caches struct
bpt_entry_data.

A future version can then be added within the NTMP layer by providing
its wire structures, pack helper and ops instance. Callers may still
need small adjustments, but they no longer deal with the wire format or
endianness.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              | 34 ++++++-----
 drivers/net/dsa/netc/netc_switch.h            |  2 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 59 +++++++++++++++----
 .../ethernet/freescale/enetc/ntmp_private.h   | 20 +++++++
 include/linux/fsl/ntmp.h                      | 35 +++++------
 5 files changed, 106 insertions(+), 44 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 1ac6ec0087aa0..c8c653b23d63e 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -958,10 +958,11 @@ static int netc_switch_bpt_default_config(struct netc_switch *priv)
 
 	/* Initialize the maximum threshold of each buffer pool entry */
 	for (int i = 0; i < priv->num_bp; i++) {
-		struct bpt_cfge_data *cfge = &priv->bpt_list[i];
+		struct bpt_entry_data *entry = &priv->bpt_list[i];
 
-		cfge->max_thresh = cpu_to_le16(NETC_BP_THRESH);
-		err = ntmp_bpt_update_entry(&priv->ntmp, i, cfge);
+		entry->entry_id = i;
+		entry->max_thresh = NETC_BP_THRESH;
+		err = ntmp_bpt_update_entry(&priv->ntmp, entry);
 		if (err)
 			goto free_bpt_list;
 	}
@@ -2395,24 +2396,25 @@ static void netc_port_set_tx_pause(struct netc_port *np, bool tx_pause)
 
 	num_bp = priv->num_bp / priv->info->num_ports;
 	for (i = 0, j = port * num_bp; i < num_bp; i++, j++) {
-		struct bpt_cfge_data *cfge = &priv->bpt_list[j];
-		struct bpt_cfge_data old_cfge = *cfge;
+		struct bpt_entry_data *entry = &priv->bpt_list[j];
+		struct bpt_entry_data old_entry = *entry;
 
 		if (tx_pause) {
-			cfge->fc_on_thresh = cpu_to_le16(NETC_FC_THRESH_ON);
-			cfge->fc_off_thresh = cpu_to_le16(NETC_FC_THRESH_OFF);
-			cfge->fccfg_sbpen = FIELD_PREP(BPT_FC_CFG,
-						       BPT_FC_CFG_EN_BPFC);
-			cfge->fc_ports = cpu_to_le32(BIT(port));
+			entry->fc_on_thresh = NETC_FC_THRESH_ON;
+			entry->fc_off_thresh = NETC_FC_THRESH_OFF;
+			entry->fccfg_sbpen = FIELD_PREP(BPT_FC_CFG,
+							BPT_FC_CFG_EN_BPFC);
+			entry->fc_ports = BIT(port);
 		} else {
-			cfge->fc_on_thresh = cpu_to_le16(0);
-			cfge->fc_off_thresh = cpu_to_le16(0);
-			cfge->fccfg_sbpen = 0;
-			cfge->fc_ports = cpu_to_le32(0);
+			entry->fc_on_thresh = 0;
+			entry->fc_off_thresh = 0;
+			entry->fccfg_sbpen = 0;
+			entry->fc_ports = 0;
 		}
 
-		if (ntmp_bpt_update_entry(&priv->ntmp, j, cfge)) {
-			*cfge = old_cfge;
+		entry->entry_id = j;
+		if (ntmp_bpt_update_entry(&priv->ntmp, entry)) {
+			*entry = old_entry;
 			dev_warn(priv->dev,
 				 "Failed to %s TX pause of buffer pool %d (swp%d)\n",
 				 tx_pause ? "enable" : "disable", j, port);
diff --git a/drivers/net/dsa/netc/netc_switch.h b/drivers/net/dsa/netc/netc_switch.h
index c61d3e3a366a0..f0a370dbcffca 100644
--- a/drivers/net/dsa/netc/netc_switch.h
+++ b/drivers/net/dsa/netc/netc_switch.h
@@ -178,7 +178,7 @@ struct netc_switch {
 	u32 htmcapr_num_words;
 	u32 num_bp;
 
-	struct bpt_cfge_data *bpt_list;
+	struct bpt_entry_data *bpt_list;
 	struct pci_dev *tmr_dev; /* The PTP Timer PCI device */
 };
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 743d165cad0a1..bec2e3c0a2d50 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -608,6 +608,38 @@ static const struct ntmp_tbl_ops *ntmp_get_ett_ops(u8 version)
 	}
 }
 
+static void ntmp_bpt_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct bpt_entry_data *_entry = entry;
+	struct bpt_req_update *req = buf;
+	struct bpt_cfge_data *cfge;
+
+	cfge = &req->cfge;
+	cfge->fccfg_sbpen = _entry->fccfg_sbpen;
+	cfge->pfc_vector = _entry->pfc_vector;
+	cfge->max_thresh = cpu_to_le16(_entry->max_thresh);
+	cfge->fc_on_thresh = cpu_to_le16(_entry->fc_on_thresh);
+	cfge->fc_off_thresh = cpu_to_le16(_entry->fc_off_thresh);
+	cfge->sbp_thresh = cpu_to_le16(_entry->sbp_thresh);
+	cfge->sbp_eid = cpu_to_le32(_entry->sbp_eid);
+	cfge->fc_ports = cpu_to_le32(_entry->fc_ports);
+}
+
+static const struct ntmp_tbl_ops bpt_ops_v0 = {
+	.req_ua_len = sizeof(struct bpt_req_update),
+	.pack = ntmp_bpt_pack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_bpt_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &bpt_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -1582,17 +1614,23 @@ int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id)
 }
 EXPORT_SYMBOL_GPL(ntmp_ect_update_entry);
 
-int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct bpt_cfge_data *cfge)
+int ntmp_bpt_update_entry(struct ntmp_user *user,
+			  const struct bpt_entry_data *entry)
 {
-	struct bpt_req_update *req;
+	u8 version = user->tbl_ver[NTMP_BPT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	int err;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_bpt_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
@@ -1600,10 +1638,10 @@ int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
 	 * which is maintained by the hardware. The BPSE_DATA is not present in
 	 * the request data for 'Update' operation.
 	 */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_BPT_ID], 0,
-			  NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU, entry_id);
-	req->cfge = *cfge;
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
+	ntmp_fill_crd_eid(buf, version, 0, NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU,
+			  entry->entry_id);
+	ops->pack(entry, buf, 0);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(ops->req_ua_len, 0),
 			      NTMP_BPT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
@@ -1611,7 +1649,8 @@ int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_BPT_ID), entry_id, ERR_PTR(err));
+			ntmp_table_name(NTMP_BPT_ID), entry->entry_id,
+			ERR_PTR(err));
 
 	ntmp_unlock_cbdr(cbdr);
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index 710ab88560c7d..c356060a17bb9 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -350,6 +350,26 @@ struct ett_req_ua {
 	struct ett_cfge_data cfge;
 };
 
+/* Buffer Pool Table Statistics Element Data */
+struct bpt_bpse_data {
+	__le32 amount_used;
+	__le32 amount_used_hwm;
+	u8 bpd_fc_state;
+} __packed;
+
+/* Buffer Pool Table Configuration Element Data */
+struct bpt_cfge_data {
+	u8 fccfg_sbpen;
+	u8 pfc_vector;
+	__le16 max_thresh;
+	__le16 fc_on_thresh;
+	__le16 fc_off_thresh;
+	__le16 sbp_thresh;
+	__le16 resv;
+	__le32 sbp_eid;
+	__le32 fc_ports;
+};
+
 /* Buffer Pool Table Request Data Buffer Format of Update action */
 struct bpt_req_update {
 	struct ntmp_req_by_eid rbe;
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 23a612ec0b969..2d09210b2b345 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -242,26 +242,27 @@ struct ett_entry_data {
 	u32 esqa_tgt_eid;
 };
 
-struct bpt_bpse_data {
-	__le32 amount_used;
-	__le32 amount_used_hwm;
-	u8 bpd_fc_state;
-#define BPT_FC_STATE		BIT(0)
-#define BPT_BPD			BIT(1)
-} __packed;
+struct bpt_entry_data {
+	u32 entry_id;
 
-struct bpt_cfge_data {
+	/* CFGE_DATA */
 	u8 fccfg_sbpen;
 #define BPT_FC_CFG		GENMASK(2, 1)
 #define  BPT_FC_CFG_EN_BPFC	1
 	u8 pfc_vector;
-	__le16 max_thresh;
-	__le16 fc_on_thresh;
-	__le16 fc_off_thresh;
-	__le16 sbp_thresh;
-	__le16 resv;
-	__le32 sbp_eid;
-	__le32 fc_ports;
+	u16 max_thresh;
+	u16 fc_on_thresh;
+	u16 fc_off_thresh;
+	u16 sbp_thresh;
+	u32 sbp_eid;
+	u32 fc_ports;
+
+	/* BPSE_DATA */
+	u32 amount_used;
+	u32 amount_used_hwm;
+	u8 bpd_fc_state;
+#define BPT_FC_STATE		BIT(0)
+#define BPT_BPD			BIT(1)
 };
 
 union ntmp_fmt_eid {
@@ -319,8 +320,8 @@ int ntmp_ett_update_entry(struct ntmp_user *user,
 			  const struct ett_entry_data *entry);
 int ntmp_ett_delete_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id);
-int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct bpt_cfge_data *cfge);
+int ntmp_bpt_update_entry(struct ntmp_user *user,
+			  const struct bpt_entry_data *entry);
 #else
 static inline int ntmp_init_cbdr(struct netc_cbdr *cbdr, struct device *dev,
 				 const struct netc_cbdr_regs *regs)
-- 
2.34.1

