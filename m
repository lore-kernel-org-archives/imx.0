Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969667;
	b=QbtlW7enlWhLstSc5zIyAVffB1oz1DpHWh5n993Khjb2uFWhLzTklCfyEzgvUmNobzwQ
	 H2Xg4afA+cwKPj90iY6lU7QGl0aKhAhU105cw5Gj+EGawkcMscejOU/rmqaBD5o1zRlgU
	 59zHeFApUw/EcRfbAedgIjkWoubnNthvaD37IEaTiE9QgtZRLyJXmHadjIpiiQCkBItfT
	 MhoUvim6DMRgbrvEwtVZ9p7f2SmXpTWr8eTPbPeRsQVGikkwnqtqsSqQzApegXDBAuHiN
	 f4lKsAkC1aEomXThUwucL8aCWFUHZt0zGHN7SjazWZswQbyIOvi9h9m2GcF6W05ujvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969667;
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
	bh=chZcfqt2gHs0A13r50IikYQRgBGcv8kFAkmP5vmVGHQ=;
	b=D0unZrcDOJ2KuOCcq5cLr/x+d0T7n0pUaLnNlD7q9PZn1i4o+HiRhbODcAfAAuCtyx0i
	 FfrkGbdN/Fv2UuL5FiZZzvbsM3vEAvyOO2HKm92833Oal5bSEkri0qwup+mHe+7+fATjB
	 5VXBT878xsiYPS1qRsJzgGDJdFaBHP+ShKlta8EOTPxCKlEaHzq6VOVx0pdgLP7aHjgKp
	 +Jj19kXGRMoHl6GSLMR+xU94L9jtHs2mdBd8BBjTrJIrSEh9qrVkOQUCgWDUXD6YyO0lx
	 R1BGmZPzs67KZhq8Hdmw3W53+iKUYnNHiaY38V+wpzFv+h4QtlzTmBrBYEbjDMJUiLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hH405H33;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.56
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010056.outbound.protection.outlook.com [52.101.69.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2FC606A691
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 06:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2FC606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hH405H33
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gitH3YI9GFhsleCeFBDTZzEnc8eW/K4ObqxCiAoEpJtbdMP5jXuDievQIxeo6ugoPjj1DujNtTK8LAbD55/o3pEOKFf3Ibek/8VARdcA1QiHvbKsTwkTRCxYaA8a0Iw2cP1EjNRBJ5xrL5fmz9/PfI0ftcDi+61MYM3YjVsSSZwZqPixZgBFieJ4fwMiXupDFidQEYLyogQCGNj2NTn4+Oyk9krG2EPCLR9YrIzgCQIYadKeBgDMtYX2oYLSSpxMxSxexASFokmsZUuN+nAdQlUSuK8+nau/ZBK6ZnVZatx7o7qmV3JkOAwDKym0l1b6i+p6Nmq3uy6jDya7S4ltLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=chZcfqt2gHs0A13r50IikYQRgBGcv8kFAkmP5vmVGHQ=;
 b=OX9lAFvTRWUL3FIEFGpiYvhFsIQzri9b38S4Ja8s3KmbLjczLB3ZhJKICt3/V2SFjE9ZwSoRaBftPkPudpjMsAJAJkUkJQ/xFJBtQhQmH7qrUuut16z+5la6tFpttbURXQb1K+uoMVO/lbDVnGW/EoHZdT1QvJJJBlsXDAwVqjmse4yj7fO2nvwtwyTbG0Qm5smd4cKxF9BIYek5Cv0IixjC015d/oZEXj8ytjV67BRmug8CXh1VojvActj+JbMbaNITEYoYmgUt0IZ0XREVmc+y95gX/ohdf9hGnMs3qx091mlT4j82mQ4pBzGzZTW3aN2RPatkSBgHg6WLdUogfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=chZcfqt2gHs0A13r50IikYQRgBGcv8kFAkmP5vmVGHQ=;
 b=hH405H33nj1l3vStmXpuddkM7PBoKdZtKBmXhD7cWCFnKLkKYBYWysBsP/4YC3tQ78I9UujY4erAIjvHlDiLk9QAgeNTmUI/43vXp3Fq98+nd/Ah5liUrau/X13Hc/aDgUlpJv9QGgKsHnPuFqV6jl3lxebtHm0dlsIwQbq30zgkry6H29qEso6F5it3RJL6Y4RlBqu+t4Rl5j0YUmDwWFoEYl+0QSZaB2zxWSdlCXAUhz/vIyOWt16rM0wUU/qeMMKEW4gFmtLg4vlhNGqqeZUHPYtlOSxRkgCdhyzcvA2a6OvFChC1uEbb94sEAbZ8F/4/ka4wwBpt2CyeGR0xXw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by PA4PR04MB8064.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:14:20 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:14:20 +0000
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
Subject: [PATCH v3 net-next 12/14] net: enetc: convert ntmp_ect_update_entry() to the generic update helper
Date: Fri, 11 Dec 2026 14:18:14 +0800
Message-Id: <20261211061817.597311-13-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0009.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::10) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|PA4PR04MB8064:EE_
X-MS-PublicTrafficType: Email
client-request-id: eb76b2a1-3671-4e59-8053-911ca1f7e02a
request-id: 233b314f-c2f5-417f-bda0-08df574dfe55
X-MS-Office365-Filtering-Correlation-Id: 233b314f-c2f5-417f-bda0-08df574dfe55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|7416014|366016|376014|1800799024|56012099006|11063799006|921020|18002099003|22082099003|261022075727099003|10067099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021123027099003|261102130727099003|261009223027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	6K96CvXTSAEIt7IQhVPBcpEhFn0Zz/VfItDqJXYQ9YqkPOJIf4L7lN4SIO0mP4muICEgNpWSQIrq+h6sG3yzQa8237j0CcXc6dbP9MDgsI1BFj2N5f8J+r5rUWNCnxTaOCO6ra5OevwcSGCgdh+52rnE/4GwCK5WcoMl5BGX/Qo5goqFiI+Rhi+NAyz57MZLMLmbBzTq6GfyUJXBDyzFWGdUVnNxbZ5n8gn/AaUp/a/u1K5+ND0Z2LGmMZyCIGk+qGe1ukVv5C5oevuyQT/6VJQpx72CoXS3+a/q+e+TruvHxom9vUnHO/5erIYkJ02IC8C65gBqfYMgdML+4ARIVzBaS4vkXpBOGMlgnzHggJmfed3AlKGQV+yDeGmAhrfnhm+A2IxtaAA/mGakUvvm2PLI0BLS0hJgfpW886t1MF7q9YA8suYU42e3edTTbyMHYoV8wQvsh8bEy2e0V6GwkQq/jQDx8fLBRTwqNWUAMscG4vgiute3YIEWlSlrfMbhqOaCD/t381xEW1T7dHDhr+LovnMJDXN1LsExuHW5kAyajIYlLBAkTN1zDxDl96ciEPSMmzJAdc7O/mqUExv0ADyDfdfs7uzMF5m8tc7CBFsAipAUOxYkeHUYJMwPOOhe8Vd7NpLfS/7smh8KWMr0UJqZFiP+jwK3SkLBhTMX0RVmMCYkdYZdit3QRYDZVfxZywBQsiB6M1KrL5rYBVsuZw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(7416014)(366016)(376014)(1800799024)(56012099006)(11063799006)(921020)(18002099003)(22082099003)(261022075727099003)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021123027099003)(261102130727099003)(261009223027099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?w3y6fD5L9j9dRnDjGtWL3oHm7CUa1VmHmweONQeL/jiXQ75kGWumltgLoY8f?=
 =?us-ascii?Q?C5PtHj7E+Zy6ZXzhRTM+xNiMAJk3eAxQ3P9mPooZfJQQCpzOBMQUVIvvqFkT?=
 =?us-ascii?Q?avOpZkTd33anlqpaCtCM4LEnTsLnK/i61uwsiIoj3pcDD5L9tWH1Q7M/ltDl?=
 =?us-ascii?Q?N/7aQF250UL+g6RmPg2BT+JPkxT1cs3/5kE9kW8Pw2ku2SXKnlE0TMn4nQbp?=
 =?us-ascii?Q?UaG/FcHbq0tn2n1Z7gxIE8NtikPbI5NWpnT232VcFiaB1OM7+Ib3qdi1HOGD?=
 =?us-ascii?Q?pWAlZ+F5V9l4mtbHb55c4dljtYipZlPBqX2A4p8h9Ll824ibhi5iwOdTpnNp?=
 =?us-ascii?Q?aLmct5OXZ/8CqhKjSrXiV9X+4b/L7ZjOasTj7ciWmRF5myKT4yPD1u3xG7Z6?=
 =?us-ascii?Q?Az2VkYwjHGfzK0JJSCABzP/kSxPjP7LQGR9RqOnnw9iFveGbM9D8jGQB3gcG?=
 =?us-ascii?Q?6KMqB2S4HwUUaQHRLRl28nDOU3Q4qixLKnPaPwv0XaXuV2yFmEnhgdj8pRB7?=
 =?us-ascii?Q?EJsyJnxkfKic5SxyRJWysDJOcpIBMUEV1wnxbBgWOw8FqRk01wqvtE6SlgXy?=
 =?us-ascii?Q?DAnoD7HskqvBqEgGqkmr1/Fpsvo5YT2q7AibprafU7xo/F5JWdIYRgXSWdeN?=
 =?us-ascii?Q?6xkXZ9hZuCvUZWo96NdjuMV3LDwoCZFUrVz85faTT8NPv6RCXIhOewPtocte?=
 =?us-ascii?Q?S7b7AlsmqG3G+PL03nlIgutpMBYJvkfh2socz1wNRovAB+G0ywBRRUHfcwBI?=
 =?us-ascii?Q?v/seQfLrr3jcs0AV/FXEw++xyoQjQZjTvshSKAB3MiJJV+INHdZlbQZWhA1l?=
 =?us-ascii?Q?S1DfYNZcvJ8xku17a5n7VaOVMqYzCYe/WuL170FXzzR0yLoSPITvsSngX45Y?=
 =?us-ascii?Q?wY4+0tzNuiiK7LVpyqx5UMd4TOs4ZER6CMq0iius70+dhAxATQ9LaVq+L1+n?=
 =?us-ascii?Q?aJZKcJRXr02ju1tUHOn4+5KHVGXriVrL77GYfT8yj+xykPkhwuHfYoKQXgm/?=
 =?us-ascii?Q?tRyz0S5Ud346kzRKUPr9mLtiHfPmZxfx+dtNq1Nl0hbP+5MiDH2MkShFnkaQ?=
 =?us-ascii?Q?HfHVzwyVDzE+e83fKHiwnl2TTdpPy6bPEbgiZbi7t3jD1N1xnkYEr8ty4R2M?=
 =?us-ascii?Q?yaAcVlw5ZSP7Bu7ry5HO/p68gljD8lvg9A0bBw9oVJTAoZMxtQDuGZDrALMb?=
 =?us-ascii?Q?KnHcwt+1a18Zs30aO537gDoMN875snIbPosReglb3oU1pu1mAIkl6eGaLitz?=
 =?us-ascii?Q?WE/O85oGvfIjfR1ncD1+ccEjsS6sxIIQcr0JWTTkYxbNaftssHuu5BwSTJwx?=
 =?us-ascii?Q?zH1oPKsFn1TD74XV3uBdeMWZBXL7oZAggIY4E20uXz9WXkzMqbFCkw/hgbhW?=
 =?us-ascii?Q?OkO5halcZuypWEbgVEhxTX4dWbNcmaEydl9Wt4uzLkwG9h79dtkIprFPwt+D?=
 =?us-ascii?Q?D8NGf/2ReNCG1d61n3aCUyFCM+/c5ErqtLLcThuSDUWlX/SnpsoBZqurMxGv?=
 =?us-ascii?Q?i9SFxTCnweaD7LF5EAGMXPngZdCHuVhr5X9LlF/RJYUexRe7enE/WtOkJzVY?=
 =?us-ascii?Q?W2+jMpmA63aN4xumLjwQYnyFYW126YAEr53JswfsDboD1A6CVHQBcDqkR7Iu?=
 =?us-ascii?Q?oSqg71hnny36mYgXpQxYqgsV7uVo85x/Po+pO/N2viwugJdVBFTTkR1qFQX9?=
 =?us-ascii?Q?i6yH4yY1QbaMHvt3B9JbWamVACpm1OYLTyOgtpyyahbpUgJup5KLG2K8GYcs?=
 =?us-ascii?Q?ClWJBJF7id74IZGg/sS0fUySjYv+Es2UkUl1asg9N+F2Br3Yicf5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 233b314f-c2f5-417f-bda0-08df574dfe55
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:14:20.3992
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a3qncE5zhdazonoE9d8n2whm+LBqpARrRd+3sitX4jTTURfcUGuQ46ic1rItdKGMOTA3qCWGqXozQZqhzH0e4yipaQ77J9+a5axAJ0NIIzrIH/ZjK+LClMH9J7X0I/L/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB8064

From: Wei Fang <wei.fang@nxp.com>

ntmp_ect_update_entry() still open-codes the update sequence while the
other tables now route through ntmp_update_entry_by_id(). To let the
Egress Count Table (ECT) reuse the generic helper, it needs a table ops
instance.

Add ect_ops_v0 and register it in ntmp_table_ops(). The ECT is a static
bounded-index table whose entries are always present, so it has no "Add"
operation, and its "Update" only resets the counter with no CFGE_DATA to
carry, hence its pack() callback is empty. Convert ntmp_ect_update_entry()
to call ntmp_update_entry_by_id(), which removes the duplicated
boilerplate.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 58 ++++++++++-----------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index a892b0903f11c..fcdbcdc2c5481 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -608,6 +608,31 @@ static const struct ntmp_tbl_ops *ntmp_get_ett_ops(u8 version)
 	}
 }
 
+static void ntmp_ect_pack_v0(const void *entry, void *buf, int access_method)
+{
+	/* Egress Count table is a static bounded index table, its entries
+	 * are always present, so it does not support "Add" operation. The
+	 * "Update" operation only resets the counter, so there is no
+	 * CFGE_DATA to be updated. Therefore, there's no need to pack any
+	 * data here.
+	 */
+}
+
+static const struct ntmp_tbl_ops ect_ops_v0 = {
+	.req_ua_len = sizeof(struct ntmp_req_by_eid),
+	.pack = ntmp_ect_pack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_ect_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &ect_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static void ntmp_bpt_pack_v0(const void *entry, void *buf, int access_method)
 {
 	const struct bpt_entry_data *_entry = entry;
@@ -653,6 +678,8 @@ static const struct ntmp_tbl_ops *ntmp_table_ops(int tbl_id, u8 version)
 		return ntmp_get_vft_ops(version);
 	case NTMP_ETT_ID:
 		return ntmp_get_ett_ops(version);
+	case NTMP_ECT_ID:
+		return ntmp_get_ect_ops(version);
 	case NTMP_BPT_ID:
 		return ntmp_get_bpt_ops(version);
 	default:
@@ -1590,35 +1617,8 @@ EXPORT_SYMBOL_GPL(ntmp_ett_delete_entry);
  */
 int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id)
 {
-	struct ntmp_req_by_eid *req;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	int err;
-
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
-	if (err)
-		return err;
-
-	/* Request data */
-	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_ECT_ID], 0,
-			  ECT_UA_STSEU, entry_id);
-
-	/* Request header */
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_ECT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev,
-			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ECT_ID), entry_id, ERR_PTR(err));
-
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_update_entry_by_id(user, NTMP_ECT_ID, entry_id, NULL,
+				       ECT_UA_STSEU, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_ect_update_entry);
 
-- 
2.34.1

