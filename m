Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797317981;
	b=Nbk7kPo7NTD0zvl+JzwOiLBO9a27z7F9winzour4IRSr9xgxI8xp+u48J61G6gJzfbv3
	 O579FHYqjy3RHQpUOEqnptU+Jg2KouwJT4gfdA3H7YA1uqV0r9623r5cMILEljIZLvGo3
	 ZMfmlpEscIueam0yqJVZG12Q2dM3X5tLNQUj1P8M0ahnJCrezYjs5aWM1ehi+KDiq2bUm
	 gJsaZy29aGZ1Iba7bFVio5qSu3J7EN8uSDiZ6vvFL9sT9PmCQoUzfHW7NF6HhZLbnpsxm
	 v3P1KUXrUU2zfazYhvoCwR1LGEoSKXJxjLAXxgSAnlYtT62Bc3b41LISBtE2MRugnHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317981;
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
	bh=OqlTCfTlLeT4zbFYGs0Ev5k9RQntrMUttkliq1z9868=;
	b=wbHawzfWzJyMytmE2RMtIHAyrjPMQFrCBzzI38IBR781imDa5SdLXoSRNGnYnCtQG0xI
	 ymUYpT1Q1aHI+pmk9E5+aqO6wK9pup+Bv/q+4NnPs00G8zfxzxWCyrJLZMpf/TqvPk9YN
	 3MHXR7jzD7vXgmkXzH/mH52yHU5YcC1M2a/PZMAuZvktKIko1Ixn8xXw3hf0sHgogHcFE
	 O+vdLDMfMMwbAeh73TH8rIAl4oUpj7vJsnk3bFG8SvIww0Tc8JXiCe7+35W/0KCF1aMMR
	 7SNw0/d94qTHs13nL9w2u/PXkdlZB3ux8nNsiB+IQ/qaryj6OI6LTYHCrooIsfhzmlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oZ462BVL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.49
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011049.outbound.protection.outlook.com [40.107.130.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0D1606A322
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 06:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oZ462BVL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KjV88rAgU43sJ+ubQAkDQeyYVS6qRNX9tC2Ixfbk4VWbcRSYmsITfbV/q4mpkYkLq0JVqkaSUxt9xG6YUTeDU/Pvs1pXWLqo9ttfcrzINtRTRJESpreUvE2OJUPZMz7vIYIPZWCBR4qSY8bJ9reCOTeVfR3zfLvc2IGh0pg9wJ/Vn5Dzj2GBueLjsKB8e5iQ54CpQdIABEtZUNNjBwIkqQlER7NfGJH8TZnKin7IuYPbsdCsXRgRGk8FItawdGmpe668Fsqw6+tRTVG2/0jCi3aBUUw8BJtWtt8iePErJ9U8VJPs2BWMUJcX34QIiTK4n1U3W3OpS0Gz+grd/tQQ6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OqlTCfTlLeT4zbFYGs0Ev5k9RQntrMUttkliq1z9868=;
 b=P40ivpRxSIVzMhAhHBcFtM6A22NuAAtOjCb83EASfuLnClunu9gsBrs2vSB0BAh2vhNf5GCEet010VdWMHwgd3zzskYwBgfwzJdQDX42wxQFSsmBbhMtXwvAlsnkusFPUhmeDnE2wLOB3VwxFuUH5+bbJgHT3i5b3EwkjZMcfMme16UNxrYtiiFxemPCFIVuy1m0dMCj/GZ9oo2mucAEQRWLLhkbhj1lLBxPlkmZHAzWSSRohs0tHaRJNFeMSVPvDucN/Ha9syhNdZyCzyWEzQeMBU89EsZ1C3AQFzNqA6cJ/60DbXL3nuXogifrIYFuMOc6dUGZSkKjfKE+76a87A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OqlTCfTlLeT4zbFYGs0Ev5k9RQntrMUttkliq1z9868=;
 b=oZ462BVLP7wgdVUL4slH/GIfTJG6WBob5EEU0oLiqYUZXEutNDQq1oD6IC3g4DLDDLJD0w3Mqdtry9AZKrVDeTOVuZBr4+re5MLGkZFifd87KlXEd3gQ9cfHPRud/Qe5gsvpNqw1orlsCtfrdbo+O1N00g54KmRMdkMCHijY7zQhaoof28d9TICRbzYjq6vL4/PhgOCFLrv8maTfr/LLhDHxefveEXygw3BSvVboHFdDrjYIEUuB6XL6hQPSYZljjo4xMDz0BiW7O3R6G/ZzZQFS8BVuKfXWLkjoCuHaZCpYWfzAcOEcxjkMc7AOIZEmJhzUxRwYqbFD7Zsx2zYf0Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by MIWPR04MB593562.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 06:59:37 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 06:59:37 +0000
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
Subject: [PATCH net-next V4 3/7] net: enetc: netc-blk-ctrl: share ENETC port MDIO PHY address config
Date: Tue, 15 Dec 2026 14:58:42 +0800
Message-ID: <20261215065846.3525103-4-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
References: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0130.apcprd02.prod.outlook.com
 (2603:1096:4:188::8) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|MIWPR04MB593562:EE_
X-MS-PublicTrafficType: Email
client-request-id: 210333f7-0e32-4686-84a7-bccd338d2ef5
request-id: c856b995-a34a-4db1-9e04-08df5a78fb87
X-MS-Office365-Filtering-Correlation-Id: c856b995-a34a-4db1-9e04-08df5a78fb87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|7416014|1800799024|23010399003|366016|56012099006|11063799006|6133799003|22082099003|18002099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UlBgtAGI459lYqKvgopc5IRz4GZgmzBlJrBokM5GtDwdZNME+UpkmheSHrwY6Jl4F1lKc6nohR8r3vOpgl0DS4X35LO+WDOtDgdYWaDCB1V6FFXuewlkO0NoLHJ5gh3jOupQklxrZ4zmh7REhVmVfH0/KrxGJw0LG4lC6cd+GiDYZyvwOMIcFe0JmYjh7F/L7BTUEuKBmLkZfFnB3JYUeinfEjuz1Da/hwfiDn7F08JVVgbaOPF0HAPIYDwTV+MmOKdETZxcmJoEQ2/H/A8bPF/U2yy3qoDyiQeko0FfO4+OSUL5ukMUBMYjYr6JiBBXvYGAl2pX0ti6428cf1lKDskNJ27uxT2zJSZDQy1Rc9vADheoEQoCKKAC106IqwNW3zuXJgvlCoztuFKYfYItnA7g4AHJpj0d1jFok8QzxAAMvDJ2VOIxFrxfYu2nDI8QJCCNppCafsp+gt+RVbreGjPVTePNAvuzKHEQtnZ0uBUfzCaqkDmzA2UoT6IJmxGxodo3tRLKq0ozSCij1SgGy/+YXx1uxPh1+fuLtL9Xu9KdZDIf9V6D7bqjKJ5ZHlrHJk32lU8zrAu2j2rIXNCpzixQvIQQbXR6DbICvzlH5yagF38nVdglK/cuJ1WZF/uYZ4ve4U9LtnsAWhKNzbELBYJBp5iQoxpp1vSF7UJsVgM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(7416014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fZZs0Bb9dHe85dq2DY20OJl/fERopGo4i+QdtNsWPOuTo6qzsbnpmIVPa4Zg?=
 =?us-ascii?Q?dZh9dLVqKDdDMqn9Dws/crZMFAHvbYSkcS6ZuT/wPhtLNR2ZgLnjaDOGytDN?=
 =?us-ascii?Q?vlIMakNQSdwU5n32mDlBAc1AFXg1NhSkDNAK5mdmOjw6TXz3FqO3qEwq8vwm?=
 =?us-ascii?Q?ij9yxLghLBGfoxgAeATHeIlngKiHY66jvBWs3v359Y0J3VqOHY0FZ2bAvHxz?=
 =?us-ascii?Q?Z/2n1sEP9qNwm54sjw9zz/8a7OrH0lSJYV5s7qgMJTjqdaNgWhPx5pgcuuy3?=
 =?us-ascii?Q?DjCcAMF6Zd2BHbwLwFvTvoSKKR8Jf3Eg1wDuN4wB/wTci36yHeFdNu6fWUb6?=
 =?us-ascii?Q?EQ1//67rQxirqLf9o+Bja9PfGeLPPcs53sKGDEnWBLps3YTdHaO0wvIbMe4o?=
 =?us-ascii?Q?BCWpROE2EU7O+YlQek2nlF01Vd/HkRR+qKSwxVBpv+LWmQFBM9brAZ3oLB18?=
 =?us-ascii?Q?QMYqRNWD4Zt5oRclJ3WNc9dnM1VzZSspTjFbaVrfcgeCjkY54Yx8FP5WKZ7J?=
 =?us-ascii?Q?VEYdUPZ/X5V6+8leQGfMkK1+A4eeGVgXGC6/5ZFtclHgd4WNhVOLtgB1cF03?=
 =?us-ascii?Q?iYxel/2xWYFCRWWDLnOlyn/XKP2gkx1uzZ5S2VH046aSuwNWnzKFJkZ7Q4ia?=
 =?us-ascii?Q?osYSVOXMlhSlxV2I+yofnm+SGUSuhqxntooCG+hEGRqaoCf4w2EwOv9nRo/B?=
 =?us-ascii?Q?9UAMnyndTGGcSkEkeOdq+hVrRFj7zzuT0PD5xe2vFBAhuQ1hHSHKA6RaOLyK?=
 =?us-ascii?Q?r9GC+OQv72igQqNXoooXGS6e9NOgw41nZS4wSEqfZOeFPT4Nr67C0M7RmwlY?=
 =?us-ascii?Q?M6vvN5XfbVNc0ZHYNPeJ1+DrTiC2JKXkpOEXdv1yfXRmZaxyIO3W9sPP8kBt?=
 =?us-ascii?Q?w+7Ang0FUomPtdkHjf/t3znANJ01NVKb1qsfhxLAUneZQ8syfOyA9pueuTjF?=
 =?us-ascii?Q?xTITk/O94ppqSYO0uppxe1e5YKcyW4OCUa38rUhFyiFmZK1FlQRndkrkQEH1?=
 =?us-ascii?Q?00rTzlkjTlkooNuLIbZ9wfcCHZk2AFJWDjkDg9lfimzoH4WdMVBiq/xQqsZl?=
 =?us-ascii?Q?5qQYIpLj1RhkA1JDFFe1X4YQiIZRhH4NW3y0p34qzXGznnMosrxBbNZeE89I?=
 =?us-ascii?Q?bMydFcR1CSH3e4bVH3vWd2vIPdTBQkFbCd4+15WVh28zwJ7Kdys3yc5xGe2k?=
 =?us-ascii?Q?CP6e8DoJWin97wsm/0QQZyaRcq6YyuMECenw95jAdXMd0YkNO42UErMqofoM?=
 =?us-ascii?Q?VdWFG+rf0Bx/GOBFPUpQVwR4WW7E5CbuljjmQpoZpIz+GebbHn6CamzW8EoU?=
 =?us-ascii?Q?CIUTQlHvHkDPAYJ7enUDhqTavjmXD1WGdF25BBTZq1Vj75MHXvMDsbQABNH4?=
 =?us-ascii?Q?jYbQFnNYmsSpRJSH5+c360RWe6Yh0q3B2gNS4+zb4iG+5X9kzK7EkBXqLL+k?=
 =?us-ascii?Q?oGoty4iptGoetX0uSOu0KL64Gt69t9XVhhC1JjlDVwD3hmsz8yhDq5aQ3NM+?=
 =?us-ascii?Q?NuVdZaHzKs0QFJEA170gFIEAgfX3TGKZkheN37Xkf4ndqBWnX3xHAMxM620K?=
 =?us-ascii?Q?1KxrPKKpm+Tccn2TCWAAtqswdKezTPwAW0irzCnMIXubmLPg8CbHnCf82niH?=
 =?us-ascii?Q?SKXZDo3gr14c6uK6iGGbac7eVHLTAKLE393aW40nZ6z+K2IFaBhzEOfs/4Qg?=
 =?us-ascii?Q?1nKsBJn4VNlt94D3eGWg0+Tfht2u5iTvdVxYRs7GT26JRgyZZIHT+lDJbuFw?=
 =?us-ascii?Q?YEGupEl0/nSs+aqIHzbiRzvmjO+Mkx86LyORrq6gRx1arhHJDj0q?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c856b995-a34a-4db1-9e04-08df5a78fb87
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:59:37.3300
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W8YxhBqkjAqY1e067eXxgpz5xBd/QsyJx7LfEX246hNiPD1cSD1F9YDNpfMnQ6PahzgeEsWuwF853+zIEERny8pOBGQK1iKoNzmScrqXJ+mBnnt/zDAasJJutNva+DU2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIWPR04MB593562

From: Clark Wang <xiaoning.wang@nxp.com>

Both i.MX95 and i.MX94 duplicate the same logic to parse an ENETC node's
port MDIO PHY address, validate it against the central EMDIO PHY mask, and
program IERB_LBCR[MDIO_PHYAD_PRTAD] using a platform-specific bus/devfn
switch.

Share PHY address validation and IERB programming between ENETC and
i.MX94 switch ports. Use netc_of_get_enetc_link_id() to map ENETC nodes
to their link IDs, and add netc_ierb_enetc_mdio_phyaddr_config() to
walk ENETC nodes on platforms that only need ENETC port MDIO PHY address
setup in IERB.

This prepares for i.MX952 support, which also needs port MDIO PHY address
configuration in IERB.

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
---
 .../ethernet/freescale/enetc/netc_blk_ctrl.c  | 162 ++++++------------
 1 file changed, 53 insertions(+), 109 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
index 8b04bfd9dbc0..e3ccc03f4d2c 100644
--- a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
+++ b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
@@ -476,13 +476,57 @@ static int netc_get_emdio_phy_mask(struct device_node *np, u32 *phy_mask)
 	return 0;
 }
 
-static int imx95_enetc_mdio_phyaddr_config(struct platform_device *pdev)
+static int netc_port_mdio_phyaddr_config(struct netc_blk_ctrl *priv,
+					 struct device_node *np,
+					 u32 link_id, u32 phy_mask)
+{
+	struct device *dev = &priv->pdev->dev;
+	int addr;
+
+	addr = netc_get_phy_addr(np);
+	if (addr < 0) {
+		if (addr == -ENODEV)
+			return 0;
+
+		dev_err(dev, "Failed to get PHY address for %pOF: %d\n",
+			np, addr);
+		return addr;
+	}
+
+	if (phy_mask & BIT(addr)) {
+		dev_err(dev, "PHY address %d for %pOF conflicts with EMDIO\n",
+			addr, np);
+		return -EINVAL;
+	}
+
+	netc_reg_write(priv->ierb, IERB_LBCR(link_id),
+		       LBCR_MDIO_PHYAD_PRTAD(addr));
+
+	return 0;
+}
+
+static int netc_enetc_mdio_phyaddr_config(struct netc_blk_ctrl *priv,
+					  struct device_node *np,
+					  u32 phy_mask)
+{
+	int link_id;
+
+	link_id = netc_of_get_enetc_link_id(priv, np);
+	if (link_id < 0) {
+		dev_err(&priv->pdev->dev, "Failed to get link ID\n");
+		return link_id;
+	}
+
+	return netc_port_mdio_phyaddr_config(priv, np, link_id, phy_mask);
+}
+
+static int netc_ierb_enetc_mdio_phyaddr_config(struct platform_device *pdev)
 {
 	struct netc_blk_ctrl *priv = platform_get_drvdata(pdev);
 	struct device_node *np = pdev->dev.of_node;
 	struct device *dev = &pdev->dev;
-	int bus_devfn, addr, err;
 	u32 phy_mask = 0;
+	int err;
 
 	err = netc_get_emdio_phy_mask(np, &phy_mask);
 	if (err) {
@@ -499,43 +543,10 @@ static int imx95_enetc_mdio_phyaddr_config(struct platform_device *pdev)
 			if (!of_device_is_compatible(gchild, "pci1131,e101"))
 				continue;
 
-			bus_devfn = netc_of_pci_get_bus_devfn(gchild);
-			if (bus_devfn < 0) {
-				dev_err(dev, "Failed to get BDF number\n");
-				return bus_devfn;
-			}
-
-			addr = netc_get_phy_addr(gchild);
-			if (addr < 0) {
-				if (addr == -ENODEV)
-					continue;
-
-				dev_err(dev, "Failed to get PHY address\n");
-				return addr;
-			}
-
-			if (phy_mask & BIT(addr)) {
-				dev_err(dev,
-					"Find same PHY address in EMDIO and ENETC node\n");
-				return -EINVAL;
-			}
-
-			switch (bus_devfn) {
-			case IMX95_ENETC0_BUS_DEVFN:
-				netc_reg_write(priv->ierb, IERB_LBCR(0),
-					       LBCR_MDIO_PHYAD_PRTAD(addr));
-				break;
-			case IMX95_ENETC1_BUS_DEVFN:
-				netc_reg_write(priv->ierb, IERB_LBCR(1),
-					       LBCR_MDIO_PHYAD_PRTAD(addr));
-				break;
-			case IMX95_ENETC2_BUS_DEVFN:
-				netc_reg_write(priv->ierb, IERB_LBCR(2),
-					       LBCR_MDIO_PHYAD_PRTAD(addr));
-				break;
-			default:
-				break;
-			}
+			err = netc_enetc_mdio_phyaddr_config(priv, gchild,
+							     phy_mask);
+			if (err)
+				return err;
 		}
 	}
 
@@ -569,7 +580,7 @@ static int imx95_ierb_init(struct platform_device *pdev)
 	/* NETC TIMER */
 	netc_reg_write(priv->ierb, IERB_T0FAUXR, 7);
 
-	return imx95_enetc_mdio_phyaddr_config(pdev);
+	return netc_ierb_enetc_mdio_phyaddr_config(pdev);
 }
 
 static int imx94_get_enetc_id(struct device_node *np)
@@ -644,54 +655,6 @@ static int imx94_enetc_update_tid(struct netc_blk_ctrl *priv,
 	return 0;
 }
 
-static int imx94_enetc_mdio_phyaddr_config(struct netc_blk_ctrl *priv,
-					   struct device_node *np,
-					   u32 phy_mask)
-{
-	struct device *dev = &priv->pdev->dev;
-	int bus_devfn, addr;
-
-	bus_devfn = netc_of_pci_get_bus_devfn(np);
-	if (bus_devfn < 0) {
-		dev_err(dev, "Failed to get BDF number\n");
-		return bus_devfn;
-	}
-
-	addr = netc_get_phy_addr(np);
-	if (addr < 0) {
-		if (addr == -ENODEV)
-			return 0;
-
-		dev_err(dev, "Failed to get PHY address\n");
-		return addr;
-	}
-
-	if (phy_mask & BIT(addr)) {
-		dev_err(dev,
-			"Find same PHY address in EMDIO and ENETC node\n");
-		return -EINVAL;
-	}
-
-	switch (bus_devfn) {
-	case IMX94_ENETC0_BUS_DEVFN:
-		netc_reg_write(priv->ierb, IERB_LBCR(IMX94_ENETC_LINK(0)),
-			       LBCR_MDIO_PHYAD_PRTAD(addr));
-		break;
-	case IMX94_ENETC1_BUS_DEVFN:
-		netc_reg_write(priv->ierb, IERB_LBCR(IMX94_ENETC_LINK(1)),
-			       LBCR_MDIO_PHYAD_PRTAD(addr));
-		break;
-	case IMX94_ENETC2_BUS_DEVFN:
-		netc_reg_write(priv->ierb, IERB_LBCR(IMX94_ENETC_LINK(2)),
-			       LBCR_MDIO_PHYAD_PRTAD(addr));
-		break;
-	default:
-		break;
-	}
-
-	return 0;
-}
-
 static int imx94_ierb_enetc_init(struct netc_blk_ctrl *priv,
 				 struct device_node *np,
 				 u32 phy_mask)
@@ -702,37 +665,18 @@ static int imx94_ierb_enetc_init(struct netc_blk_ctrl *priv,
 	if (err)
 		return err;
 
-	return imx94_enetc_mdio_phyaddr_config(priv, np, phy_mask);
+	return netc_enetc_mdio_phyaddr_config(priv, np, phy_mask);
 }
 
 static int imx94_switch_mdio_phyaddr_config(struct netc_blk_ctrl *priv,
 					    struct device_node *np,
 					    u32 port_id, u32 phy_mask)
 {
-	int addr;
-
 	/* The switch has 3 external ports at most */
 	if (port_id > 2)
 		return 0;
 
-	addr = netc_get_phy_addr(np);
-	if (addr < 0) {
-		if (addr == -ENODEV)
-			return 0;
-
-		return addr;
-	}
-
-	if (phy_mask & BIT(addr)) {
-		dev_err(&priv->pdev->dev,
-			"Found same PHY address in EMDIO and switch node\n");
-		return -EINVAL;
-	}
-
-	netc_reg_write(priv->ierb, IERB_LBCR(port_id),
-		       LBCR_MDIO_PHYAD_PRTAD(addr));
-
-	return 0;
+	return netc_port_mdio_phyaddr_config(priv, np, port_id, phy_mask);
 }
 
 static int imx94_ierb_switch_init(struct netc_blk_ctrl *priv,
-- 
2.43.0

