Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635726;
	b=PoXupaxc1Bt8U1XKZbc1A7dT+xna+gumzKRKlOWMrHwPmWoKYGCwFoXtA/GdLV/1KIjb
	 zT7gYwfZyTrGJQAHzguQyjPRcBO4Ykeu31KxXGjbPxhE5JLo3f8PE6t+GQxUGxKiYfeK1
	 VImnjJmEriORcNPfeiuncWfBW0vtcbVINDQQHZUZzhJOlVShy7jedvNbib7mIkR/Lb1/d
	 CweQ99vEgq5i715IHRL6MgaA+2GZi0jM1qY3DXT8A7qng/NvuACJGYCdKJGXRkJbW7t9S
	 OHFuixL3CLNbFR+GS82OYYSfjAIlE2YK4Bl+kQtmr791UXRxpHaP484Fdvq9BiSBNmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635726;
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
	bh=vbFLkaDdcSZBAqv1lkbbH+PFA8bM3sHrPfQlrMrZrUs=;
	b=kjdHMKWnAYRwEeE6O0W6a7yZhymMTgNpawBHHjkT6WGU23zYEUQZ7R3E7en1ab84NJ3A
	 zHWr/HexIBb7rmycP0foA3O0OkrPjecOuvojwUaKLbo+YHWmpRWqOLqJM1k/lbc78Y/+3
	 idJE3R53fQI3Axtthh4Nlpbv46wLNj0inJ9kR5SoNmhHBh5iWJgxOjWBzKI28HHhNI5nx
	 NnaTQptYZUu6JoYrXJDuCJKoKiyyrRGIWZZdPyxFF21OKA8X6DwMrV0wRMgn0CSdtjQZr
	 QBUDh1XWwg9cR2mpiwN4c0/nDd6ek7Yei3yZk+vUqhATwKEEwM9aCDVhOSz+RAbfMYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AbZ7tTd7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.20
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012020.outbound.protection.outlook.com [52.101.66.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1721606A69C
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 09:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1721606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AbZ7tTd7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pdxBVV2rLwcil5wlyoZ1osFD4OV+0VxD5QUQNtjvG3RugtMPGOXcpL4k082WC+w5aOy2GcuLe1Q8m23RX63Av0NAD5NnoyDO5/eSkcLjIMEEsdBbp4SZlGJfR6EPaaZUWMAOglk9eLvLajuPun2WJJVkdhZAaid6C5vIS4jU70kvb+8MT+toCn4fJod2sS1HvN44QAK8In4X0m1VoGkcNrcdOieaeN8/EE4L8H+s2KwBh2HwNa5CuBv2eNBhvHn5NvuiQCcGbbO5H/mShiAmP+pXTCWbRS0V/qLqZKS5k0pzVse7gvl4leL2zy2u6//KTylcwPDXwZd7HsE3Zd/ecw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vbFLkaDdcSZBAqv1lkbbH+PFA8bM3sHrPfQlrMrZrUs=;
 b=toqPeAAC/nPRQ1vNNM4BMugvFG7KtdsAJSr3k7MU5nYj/EY/liGQ5cBb3Ent4yfgXLsZthldDRXVvNiYbvd8mrtOsoq3fktBk/5099erc+SZLApkhWPXIYODfHFWUdUJCm4aJx0UpXwTdwPki/ttf4xZUgre1x6We6lt0xe9g1kW/+q8bLYyzk4xivECBL5I2Hc435AqcgOmjbX2UVUqCGzw2W2BAococ07p97E4gS30aA65tfgDcMSVzWQND3RO1YzDHbHCMrDZdbt1FsO9kY84CRFiwAeVCLH+uWOJnWWIFqs2E5eOAp53i7Qs9wAtuhxXt0j1NZuFEmWWmhy9gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vbFLkaDdcSZBAqv1lkbbH+PFA8bM3sHrPfQlrMrZrUs=;
 b=AbZ7tTd70b3XgeGZZl0m/nqSPOHzqacP2uQGaZQstGcI9SY9y03+gvvE2q2Z0cOZpWINSLNbOVlayAMyHBPRpZ0DJmT2+HAWA69ybXW0jeBNLcVbSbE48xyG3xbxPWmZpEIdnn7v+Hr9lY1MaWvK5aawuTmW/xl65fiPhkFgyoU0VfLpsBYv4gl9mnebM/0Qwayw5INyW0gRAMc9TyJevEn/J/07/UJurwt3180fkLMR86vsrznDQASJVWEnS5TZXs3dXgioC5+LZt8qsuIJZWtTylBS3MIZg2KjeqgYZs40UzA7N+othdGgbqZfjaWvJHMFDb5n1tMuJ5JPgKpGDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by VI0PR04MB874820.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 09:28:40 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd%7]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 09:28:40 +0000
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
Subject: [PATCH net-next V3 7/7] ptp: netc: use 133MHz as the default reference clock rate for i.MX952
Date: Mon,  7 Dec 2026 17:27:35 +0800
Message-ID: <20261207092735.3028324-8-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0047.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::10) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|VI0PR04MB874820:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5346d0d9-171d-4a87-b8d5-c5991de39185
request-id: 050e471d-a0bf-4d4f-a40b-08df54447ac9
X-MS-Office365-Filtering-Correlation-Id: 050e471d-a0bf-4d4f-a40b-08df54447ac9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|366016|23010399003|7416014|1800799024|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	rAKfftkKYYhMLkRg4dcUY0eetnHccUqCTBNS5y2LzE9XlImJczr4zjAClthCe6guVkuUJG+BOT4f2bEbRBDa+L7RL5i0erpTzKTaYUi1e1KqdPaAkjNeROfWFqeIHDxBKZaiBzS0ixKH+aB2Dqfpqd0s6bC6h2fUl3AP3OyzVs5GjzGedN7oQOa9+gCuEyFo4vMExFj0I6UhJ4ZRSO3I9T7MjjMPPdthnqKJVn1jNx78D5T+5NQxTmXX0yTWRlCAven/bCN4tsgtgh11enGYOw/RhVr7L+tM84piWhbMhZUuu6d/FbbBNlvsschCIX51ZL+PztJN9JZy/qJYHZlhPOnPtapOqX4zp6RKaX+0ouvC+iF0GsxFc5kb9ewuQ4tZgBS6lHN54Nu3S0GsHRHcKXpv3REsTLjAB10Kuh9iWaUv7eRNEgxEA6coCOSH68oiRcciMaof8bNsxcNcUBycdTxGsURtktwxJSvXzEDzGDivbOkC/Yvm3KhK90hbtk2dqnaaw07dm0h00BROropHteSiOhIoUbAeQKLEUepDGSlKagwZfpy1HRoBdwpi9z2yhcjGDShJZw5KLtSb0V2BmlaOcLDuUkJjc+203YydcpPoLp+yY1/8z5/jmZH1Pl1rEL0tpzTE3N8StRk+ZQuAzmL5MredgAAklEBgcr6dd/4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dSdFo4g984TaXzrt0YWEHdS0T/oG3man7iDoswDUCDV6ChlPsy4rPWIy1mxb?=
 =?us-ascii?Q?4J/u7Bm/BBiNq4Ma8HFDEB6xoQRhVr8fNHFn7xEJgNHRSMwBgCtRJy3G0kAp?=
 =?us-ascii?Q?eqxfgWbUYFAsEzry2QsyqgsIsBpgGAs5lzbeffmhUYfQHdDhH8VO6CqU+5nM?=
 =?us-ascii?Q?LiKNw1sITxYAn1sc1HQuD3jZU37FKxzcphsQEg+iHUgo8lAg2hvoXxekMQvb?=
 =?us-ascii?Q?BcIFv6cEwf/PfsByem7dnwFGkB0W7nNIu2+1T/gbtiBOXrIWflyVtgmr5mQB?=
 =?us-ascii?Q?cCgVpbmEinXsyD09iV0gQ5IGY3DcE6qH25RIvMVG8aiYTeCx/rxMJ3xi8go7?=
 =?us-ascii?Q?g4tk0iJm0PThNCQPw70bPK7BSDWxDaWN8EXiJzCvP2otnej8Ckc7CN4o99iS?=
 =?us-ascii?Q?A0RnRkQsx6wZaOLpgt/7+W+/0NEjkTjtFlMa4gSD148B5o8mABnwrEZ52PIH?=
 =?us-ascii?Q?iuwn7w1awPmCwJLIcnQ4YiJot65jwQI5PP+iyH0sfcDIk6urBzKT1+7M2nSJ?=
 =?us-ascii?Q?cQFBrKyp0UU67/F0IVx4RLWaZxYHIo6SuXLB6hh+seZIhsbncLnGuaCoFgj0?=
 =?us-ascii?Q?z9HrV4m+9DxVlt1k+uKZKJ3/29I1yUT2ObkfyKIiNJL3tj1y4e0iIccCGUdg?=
 =?us-ascii?Q?XQWn2AulEoMJOSOVwNY6RzdEFsmF4FOFAGoNe2yf+E5cGiVELoXAlq72pkNe?=
 =?us-ascii?Q?ahw19kDVdYqGsvUFwHqPVbk1EgtbAWMQC+tm3NsW30cOPpX58ATr7uq37BtL?=
 =?us-ascii?Q?KJttmk+L8HymqUvzQEg20xPyED8j9Q5mQr+6FclKiBLHHOup9tv/cLz8Gmc/?=
 =?us-ascii?Q?MoAYs3MRDMm4hx57ayNsG4Uuz3e82qab5i2qnAWjWKmJiBGQ9nGM/lhPVcsA?=
 =?us-ascii?Q?0pm5iZ+5rhEgF04fjnhRTHWU9LfRU8jRQO2xQV/n8tPAzeOKMd+8BQk5u+l6?=
 =?us-ascii?Q?EXAQfmS2ib5HrKwSVv2YVix63yNWjJLxMuVYv40s3/VyxsCMzCWIK0GgUigk?=
 =?us-ascii?Q?eZ2C2ITq/l5QBF3ThvJWXTGXF9ikPEXNeiyUdszfVoSUTrHQoz7o29aJ/Rzn?=
 =?us-ascii?Q?4J/pGZACROTU5LGjtULCzfjLsBwskVmFG2ogZ6vmG/KGHIPPWkJiONgqU95V?=
 =?us-ascii?Q?tXPUWVSx0vcQMrOrfHHW7A94zPrbeg0C+yt9e1Zh2a6NFEJ7zdPzHT3+kAL+?=
 =?us-ascii?Q?kmyaviMl4V/8QGfqrLc3YjIm01j3GJF0MxaIwXY+jtOnRmwNB5QUsLPjvIa3?=
 =?us-ascii?Q?MnkAtP3IqnpuY2XOwISvBHwe0HjDTqM+h8VRn6oyHLGsroT/17QO2trGTEx9?=
 =?us-ascii?Q?AlSHtlFNzsX/vQQ22yR0VUMLiCyjCZNFmMxJ68Ryd+FgnOaNiPCiz/qHil5/?=
 =?us-ascii?Q?QOjfVHu5+i/9id5q2cd6HUQAIeyRUlTl4EPYBRNlVO/1W2ggJtz6aovp+9LS?=
 =?us-ascii?Q?WAz7iGWOtK5eNTrJtZouXGapCMA+rtrkZDIq64ILV2JaFls5Y/gY2Es1+lEY?=
 =?us-ascii?Q?Nw4d7YjnuZwpfEMQ8gK4dxZ+F3L1dRUKz1eyFMM9fY0G4aXkbLYtSyRt5Upk?=
 =?us-ascii?Q?569CHSB7I5mirWszT4BhLEyPAfjDLy9Z6tpnwToINw9ZiILPY7eBoMmerwcS?=
 =?us-ascii?Q?FVhfmyadLuhjkqjXivvZYL3XZhgOVHx2wWImtHANA9T5R3yyXbuyF7sv26MM?=
 =?us-ascii?Q?RWeu66qNs2uY5oLe6n376Nrb9LhpeD0NADCugePBx166wmokH2aWtkg5Nmn/?=
 =?us-ascii?Q?DZy6UTU6W1rsoPv0vxEYAth06rFnXWdCZO8itST2CZxWF4mkCQC1?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 050e471d-a0bf-4d4f-a40b-08df54447ac9
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:28:40.7019
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yk5ad6l+4XGjLHwq1zDcB4mgN+ymy/CUO8W5aM5bXiBb3bHDJJ5kX0baDJZKZsFdDH+c1HI9xUNzzYCsHnC2Y/wkVWyEatjJ+q1DYKHfQCEA9s12oWWesh0W1botMj3m
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB874820

From: Clark Wang <xiaoning.wang@nxp.com>

If the 'clocks' property is not present in the DT node, the NETC system
clock is selected as the reference clock of the NETC Timer, and the
driver assumes that its rate is 333MHz. However, the NETC system clock
of i.MX952 (NETC v4.6) is 133MHz. Therefore, use 133MHz as the default
reference clock rate for i.MX952.

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
---
 drivers/ptp/ptp_netc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_netc.c b/drivers/ptp/ptp_netc.c
index 1a327a7561e3..1c542cab4a7d 100644
--- a/drivers/ptp/ptp_netc.c
+++ b/drivers/ptp/ptp_netc.c
@@ -72,6 +72,7 @@
 #define NETC_GLOBAL_IPBRR0		0xbf8
 #define  IPBRR0_IP_REV			GENMASK(15, 0)
 #define NETC_REV_4_1			0x0401
+#define NETC_REV_4_6			0x0406
 
 #define NETC_TMR_FIPER_NUM		3
 #define NETC_TMR_INVALID_CHANNEL	NETC_TMR_FIPER_NUM
@@ -87,6 +88,7 @@
 #define NETC_TMR_SYSTEM_CLK		1 /* enet_clk_root/2, from CCM */
 #define NETC_TMR_EXT_OSC		2 /* tmr_1588_clk, from IO pins */
 
+#define NETC_TMR_SYSCLK_133M		133333333U
 #define NETC_TMR_SYSCLK_333M		333333333U
 
 enum netc_pp_type {
@@ -858,7 +860,10 @@ static int netc_timer_get_reference_clk_source(struct netc_timer *priv)
 
 	/* Select NETC system clock as the reference clock by default */
 	priv->clk_select = NETC_TMR_SYSTEM_CLK;
-	priv->clk_freq = NETC_TMR_SYSCLK_333M;
+	if (priv->revision == NETC_REV_4_6)
+		priv->clk_freq = NETC_TMR_SYSCLK_133M;
+	else
+		priv->clk_freq = NETC_TMR_SYSCLK_333M;
 
 	/* Update the clock source of the reference clock if the clock
 	 * is specified in DT node.
-- 
2.43.0

