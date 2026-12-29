Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509307;
	b=BQRSAFjK+yH6zuNO35EY5ztNC2EKMXf9ZeeVfX+8BNF89gvMByXb8Y9SA8pxA7rchYom
	 luD53T3q777Ht3DIMp4HDGvsF5hv2OxbUR+dN1Ch/ml93qJsLdFPk7yuf9GtRgNsqtp9Z
	 ho0Le2OQQax8kqiFqQEvpuaoY/pYw1tRyHDw2rGXWrl7W3CKDBeaoe+2DsP285I+oMkYU
	 ugmhIJakY0nqzHwm6NQIMzuppOiZ/oGmd4ZNPTRhz69CXvuHwtxo/CnJI22O4tdM6OczX
	 B8qaHDDmswOhX6V0gGfICRVEQxsZjqz7ZryUfsp8trXo86kP5FEmICiVY8htEFr8oYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509307;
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
	bh=ohcx0RgVV0VNtwAZU81r8SL/XarPVEAD1Xg6QptPuGg=;
	b=STu9PUfag1njm/+wxJ9mHovRpqP0NDfa7n8YWacOmd43HJ5hcp+ZdPXyeRqm4NWz/xbu
	 Htr/ASspgPI8sE7GpuUADNwjQnK0to2ACXvqMPuSjzE+ot5jBnSjPL+X3/tuAKsydqEu6
	 xGyh1dmlNs+9UV/NwgG5KFYdbKahGsiJ9XMURQNGb/QlPp1AsYOaFKGs8nv8oPJLlUyh7
	 L323Pv11iya7miAC9wDxMW3cXEh/66Gdj4a/b4xqaCHnoxb4fmJH+haPzOoYXvXc+bGWs
	 fg1UB4ccZ4f7+q39McR85i2jju6QUNMN37On9iJUfNen9BRAl2HqTxb1qZhN5iATnjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hZvom09T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.67
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013067.outbound.protection.outlook.com [40.107.159.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B086606A335
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 01:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B086606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hZvom09T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dA9O7lssA8DNeUMtOh2JDLCiZ9KN5yopVTwNtSNHa5yqDoeG4LErBG/If4M8yokDDGE9RjgHKPD9ASdBFQoV+kCkG9sT6pJPuNtYQl6PGz87iOTLfrceaXTvA56VtD+9g0k7wU6UdToZoRVlErP5HHq4DEaqrEBQkUJxbgSx73VWuj/dVkLYkYkCHzrpbM9OFKkPgSVgJjnYY1/ItDEp/j4sYXJb0rIOdGmSKvwFSK5aYpBfBZqPAG1f6DhjwLbDufHCfbIB23HMlgELoI1u9eRQwUAQs3/MqlGOI90aTf6oN0b+gwlyGGrV8FxI7twzD+LtUMfxjySXr6vMPnPQeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ohcx0RgVV0VNtwAZU81r8SL/XarPVEAD1Xg6QptPuGg=;
 b=lpXi3nOfLuId+2m1EqTT6+zUMwgVTmkgM2jZU8+3sP4Z2ZhkKz841xLRevcSTdr6nL1Fmv9CF/GgpxUgkuoQcVE/20FuNOtCChT1mQpv6rwyz900sjg1ri5qmXllcUC478G/7t4M5L8+B6Azd5GP1ke3DotUPO+0vmuOl9mYprKKmo2hNrhG5NTpUGrdGOTLEUY5qCsDFgmR2NMw/2zzn7oPGeM61UjueY9NdE1s8JnH6ffs7/xYIqC5ZcqfpXoy6TYsEV+P1eKZLZoj4lKqocq9d2MEh3HxfAAcdhGVVKFVfxuZDEyywshRxNFz4ihHI5bN8jTaWAGhFS9pRTa4lQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ohcx0RgVV0VNtwAZU81r8SL/XarPVEAD1Xg6QptPuGg=;
 b=hZvom09ToqUzB8zpFGVIYyHd8RIEQYCk9gFA0Vku1FY6Otx+l02nKxoOE5CvRlWdCdcJ7PXL2yR2L+4kHQ8V73f4ilR1wdbtIC+m4FISGmfuBSIv2Pn663qAWmJS1+EVOs84RaPpLrL1Z4zgfAY7cA46iH1giACFzq2OUZorhknkxAZHuZFufmZBApdSP7XRk5eZDiEBbC5bqee2a3fh5OP2lsUKjbDvR1SbionqEF3xsjzcGGZftJVFMrEhbwzF+c1kEOZBKRgUDQV7h3QYZkdXQVu9hrDUBb1obmZgnTaeYvDh4vDyAxFy4pM+C0BfPBzjxpEIqv8MRJBYix3Qqg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by VI2PR04MB10219.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:55:03 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:55:03 +0000
From: wei.fang@oss.nxp.com
To: claudiu.manoil@nxp.com,
	vladimir.oltean@nxp.com,
	xiaoning.wang@nxp.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net 00/11] net: enetc: fix XDP and TX ring handling
Date: Tue, 29 Dec 2026 10:00:11 +0800
Message-Id: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0202.apcprd04.prod.outlook.com
 (2603:1096:4:187::20) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|VI2PR04MB10219:EE_
X-MS-PublicTrafficType: Email
client-request-id: 30d60c2c-98e5-4798-9044-c9236d2f69d9
request-id: 0a8a6efe-e420-4f7c-d50e-08df654ec0ac
X-MS-Office365-Filtering-Correlation-Id: 0a8a6efe-e420-4f7c-d50e-08df654ec0ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|19092799006|7416014|376014|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|261022105027099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|921020|10067099003;
X-Microsoft-Antispam-Message-Info:
	MGzQyhaIJJHYY8uqrEpq4UU4uVSQJczo1w9Yy7otCFNPf2Dh2xElhOkfLVdHf5Ee9kOLHsQED6s20w422Lo0FP7642tQgc7Fl9hjiU/4amNAtUBUPHy7YJ4DemtOcm/YJtcNpDWy492s46q0A1mqY3Gu+iI3LIudn9Lbu+6fWE7guwEorAM3ZGBpBeioia08q65BWbVViVPKS7gyUQRvx8ambHbGWoGdmaC6cjT88xJ71PyRz79JfKtGs0XySY6vfXDHIaFzG5Tf/YneySjRT46TwOIAQ3F+zo3YrapQhrUXetjj1cH5FtL3W8wA+nbfzFYGu6BBye5vMURVnNPWJs/Lc9FyJ9YSAeRxO0lyGE76TBx1CcpIVA+9HqI4U2akRtenjM8S/HLl/V7Cp+lWYQj63WfN8XRDxCIzmAqKsnZU0tvVz65WFlFaLytTglxvNzuxh2Tqtzim+dDY/5qmHrwFAV9wBTXADgws45c+VlXjarr8ssbZUWj4ZdYNhJhogyByNxZ95Kd6NRHEi+ywWQByTTEg9hIS3Xn0Jq/A0UHR3f5U6lLvEZpz6s/7a+Bl20vxfcBKZgygXzYmiGJWqAq00dl7xjkyuxki4iDySi6nWojz04yNkqPs0GYyHWzWQEjJ1mRtUKfq/aIrKgVQ1/FDVWFyC/52XErn6+Qqqmuam5Su2XgEmLkUHhtmuOEwHJY4ho31G0EliR2y5mlDAw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(19092799006)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(261022105027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(921020)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2V77oVPunrCvBxyiD8QGCLjMJpRN80RwYOboE7AH05QI73Wi1OLUccbvXpuw?=
 =?us-ascii?Q?ldBJjDE44K34Rax7C3MVqHlnTxbtxoD4mNVLiyPJ2b5ctLXeo0gRyCIyxASG?=
 =?us-ascii?Q?GMf7O+Wr1pl1zzxQcI41cnIebhSLigSn23yGorbbivWMmQfHfZs7Bfmmm9p2?=
 =?us-ascii?Q?8IcSTtZeZJbt8NZox2WiXFBeiwoO2F7G4ra2Js0MOH+DrE+4xt5PKkX0p9Pq?=
 =?us-ascii?Q?zhrBYoNNRPJfVO5FKNGWM+uDGYcoVDsbbpZNttO3iKHo2bhEkzaBKHELsd8A?=
 =?us-ascii?Q?rWCnTPiNo8RY0YT4ALfXJOoj0jkDwsuohtOzCWMf0j5AfGc7AD+sdb0st4R+?=
 =?us-ascii?Q?JuC38L1mU3Wdn97NrvrSctauZKyw7E2LqMYp1n5VI4VwKeJzKOZi75+kGKLj?=
 =?us-ascii?Q?rx7AXIPfqk5UiVT1ELe8ENKGs+qOd6nWb7d9Ip4ydb2r5hzNd1YW6ctx8H4N?=
 =?us-ascii?Q?JVZp9xj7U/Ir+CD4eE3sstIPGFofLlyR12iW3muksx4e71vkClta5EO+Jk0s?=
 =?us-ascii?Q?H1KxHNgafffeKGQsPvQ5d87NhUsCwU7ZYv0myrL5WrYSgue/iJjugl6ZcPAX?=
 =?us-ascii?Q?/FoJy08WpYW0rUyEI7opyJF8X8NnHzwNwfKi+24S2Fc3cj9RsZnQozFt6Ti8?=
 =?us-ascii?Q?s2JRAdEvOGw81cavtkYd5LtZv/pw1U/q12tNbWfPQwEJ3dNfHBjTam4ZUGX9?=
 =?us-ascii?Q?BUq8JBkDWMl3grQNlUPUIJ4CbT+uOPakru6BFOV3A6yBh51twgDEKJspLOag?=
 =?us-ascii?Q?z01Xi3YfkWBw17daIlS+hU+Xp0TOZLkmyvl3Q566n8OiOetsKENvcKqsggGN?=
 =?us-ascii?Q?9UBO1S82tdXI4Gs7KIK1SrYLfW2aUa/RkYUa7MvpoOr8dUsqSqEnMukI5KaJ?=
 =?us-ascii?Q?x6dgrq586vOUhgDglITe8Nhk3ct2f8qPNLJuQF5TiqosyA9zqx04OQC7Jy1I?=
 =?us-ascii?Q?JsoSpJxsi66e7teglAAsLup0yIPsYo17tLBHWSvCs6gbfK3ZCGUsUxR2Bb+a?=
 =?us-ascii?Q?72OrWvig0GToRqACkylyJGsOHxGTQGrNu9NCn2nR6g7w77FIcPhoWpDUPYuc?=
 =?us-ascii?Q?n/Cyr/t87seMzZ0v532tau7dhv+lpmY8JrR9dCkgF4ctXnD69YTrh0jrjQOB?=
 =?us-ascii?Q?NXcgAD6Mpi2SCvO3xwZRUiG8RgYOhuWP7BlxwsTCz+L+91xYi2OnTmCz8Jaq?=
 =?us-ascii?Q?15gHeHeBCO1gNvf17qHpTHu7GRWOq0m7NoXaNDw6sF7C7xbxMmkkT3PjzT9R?=
 =?us-ascii?Q?TX7/V178HLlYC18dHl+7KERp2d9M3UU91D5P15VZQgjpnZFuvp8qi8VQoR1K?=
 =?us-ascii?Q?fWje8SSbHFSIw7dhtpsUfN6soVHJk1DhVblUXAaLnYIZKPbvge5pWEvukqPh?=
 =?us-ascii?Q?5YMCESeMoYOX2m9Egsb+eWrbvKrrhOBVv2EUsf2y85OFT63elGfGSxqjsY8j?=
 =?us-ascii?Q?7tWF5G03gjeTDb3Ivw5ZdfkteHqYSMc9UAMfQfsNqesy+fmYJs3P3AbGM7vX?=
 =?us-ascii?Q?I5PypgyeyiRjOAId8PE/dV822wl6DfMqs93NO8p5ssnqPkxRa4hBDUKR5U70?=
 =?us-ascii?Q?XBObMopzepVJjaRO7iZaH5jjZhSnOxf+10/LHspc5FgAG/bZDVDogt3MqwJq?=
 =?us-ascii?Q?IRO64va4NuzQd3m554Aa6sNXbCn/OcNY1adUf1aL6xsqXDxefNyKD4QMYBXN?=
 =?us-ascii?Q?VWLbgnGlzkas26XI3Qs1DsyvpfKgES02WYGLJmTkfI6912CpYUtLI8Rqo0nO?=
 =?us-ascii?Q?SeI8YEi3cLBTsHoLb62eQ3bYBEFN2GCm2Cfm8LEP+MdZghBGQbUT?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a8a6efe-e420-4f7c-d50e-08df654ec0ac
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:55:02.8687
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JFAO4Gh1u1Ly6vZWS2tuUiwuLagzEL5NuVaznNZB5qkR7z4id5c0gTIqBTc27COsrKrGSdi7KhrUWVUZrMa/vbUKk9NCSrnIHc/vnNJCo8zGN6ZJ+CSKiD6DDgPtBOK3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10219

From: Wei Fang <wei.fang@nxp.com>

Fix ENETC buffer ownership and descriptor handling from RX through
XDP and TX completion.

Quiesce in-flight ndo_xdp_xmit() calls before freeing or replacing TX
rings. Accept redirected frames only while an XDP program is attached
and dedicated XDP TX rings are reserved. To redirect to an ENETC port,
attach an XDP program to it; a trivial XDP_PASS program is sufficient.

Ring the TX doorbell on explicit flushes and after partial enqueue so
queued descriptors reach the hardware. Count all dropped frames in a
batch without losing concurrent updates to the existing ethtool counters.

Free pending XDP_TX pages on shutdown and update the in-flight count so
RX can refill after restart. Clear TX software descriptors on DMA mapping
failure so stale flags cannot corrupt later completions.

Use post-BPF offsets and lengths for XDP_TX and sync the transmitted
ranges for the device. Skip the implicit whole-page CPU sync on unmap to
preserve CPU writes, including those to the other half of a shared page.

Complete RX half-page recycling before handing buffers to XDP_REDIRECT,
since a redirect target can return them synchronously. Keep frag pages
alive while BPF runs, then unmap and discard any released fragments
before processing the verdict. Build XDP_TX descriptors only for the
head and the remaining fragments.

Vladimir Oltean (11):
  net: enetc: make enetc_stop() wait for pending ndo_xdp_xmit()
  net: enetc: consistently track dropped frames in enetc_xdp_xmit()
  net: enetc: advertise ndo_xdp_xmit() only with an XDP program attached
  net: enetc: scrub tx_swbd when unwinding a TX frame
  net: enetc: fix leak of pending XDP_TX frames when going down
  net: enetc: ensure enetc_xdp_xmit() calls enetc_update_tx_ring_tail()
  net: enetc: sync XDP_TX buffers for the device
  net: enetc: honour XDP buffer adjustments on XDP_TX
  net: enetc: skip CPU sync when unmapping RX pages
  net: enetc: flip RX buffers before XDP_REDIRECT, not after
  net: enetc: forget XDP frags released by the BPF program

 drivers/net/ethernet/freescale/enetc/enetc.c  | 279 ++++++++++++++----
 drivers/net/ethernet/freescale/enetc/enetc.h  |   5 +-
 .../ethernet/freescale/enetc/enetc_ethtool.c  |   4 +-
 .../freescale/enetc/enetc_pf_common.c         |   6 +-
 4 files changed, 231 insertions(+), 63 deletions(-)

-- 
2.34.1

