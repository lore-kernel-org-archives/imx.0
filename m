Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797326083;
	b=VEYJl9X8rXK23snUTGRYviWDBOMWgz97dQ/YNLWH+yN1qgY3B6QKGywgBeYuxrf5PeT/
	 mjjGRQ5+akxpcOmwMAEihwI02WN8fVEeSE05O4k2vRqy6XWMNceqpDYKznM0a2VPJH6ug
	 4ReSYL02AMOKxX2Otq5N+h40OQVmsOh+37U8gagPGaEdu6lhhITcqKI6F1jPbC8KmslYJ
	 2dJKHJgHW/kHJCRKBfvGwiophrbJYKcmAvEknqEFs1XTk9T4omXOrIS1fSRmh6DL5X50m
	 1Zl1dZBrDMIMiL6h6dChxlxiqxuRw1aNcvWewRuUBdq08cFNOJC3QaeICgYQ+XNsK1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326083;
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
	bh=GJqbPrzSHXkk/A5R2oWLI4YVTJ7fKpK2Kkc8SFJ5aVE=;
	b=l3MM9hEZXtZu4cnW7WtHw5PJF5umcm/4Dg5bzaz/dQ1l40LO6dTigRKEgaZ08figbn+k
	 ZuPcsdkWj0H92EkzRmXcUQ8Ab9cpjUnYHFhRKZMxbqFuntMLOLfYoYXvAFLNcVUO6wSpk
	 hDNUerF2dv7WGhOATsEzTWjMSoYMj3jr8Qjv5Zq5sqx7NZ0oQzC9XnIsS0okEkPoCPRtZ
	 Y6ARwy8FUgIxcDSScBaMetkb1avnAYGRTLL557rahVq7RsFHDbboLEBlS0mifjlrmI63B
	 ICrf/dKemdibj4xZU7QB56qqQd8NskNPgW/DNyG51uJdkRkEedg69Tsfw2vQjm1Kx5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=D0ZpTeTd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.50
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010050.outbound.protection.outlook.com [52.101.84.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7AB606A331
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 09:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA7AB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=D0ZpTeTd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pSt3EJEa4HwDtk7s2zCAt8INN3f+ADmOg3/o+3YFM5O05xBQi9kcMCE34hDOizx9LPlFJb8NzfXR0UZronKdBjC3vNH5yB1OA98jwgcwNQYOsZlLxiLHibXDxsuy3dq8EseJfGJq+hNtmpKspoDZQ1hJ4stnFxiojCkptqlYCi0Vw5k9wGTievSHrEZtDA3ItV/iJ4N9Cfn/s/+0vsfSUm5ZQ9/uotUt6aOlvEWvLO6ldH279YLLCCD01z0872UW1mqkcjbnYSW9jQ4nAUxl+SOztrjtTzLPaprmep5odZfjhaDsW1Kn1SvnSyx7TOyeVoloibjRf9Y2Lb4sNhGXmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GJqbPrzSHXkk/A5R2oWLI4YVTJ7fKpK2Kkc8SFJ5aVE=;
 b=FJGCgnZHvGH7sN5c2NZtDwBF/uvyDhBIYjYaQS74DkfzsDz3BHi6iVKgLuNBo1OZKmcmtikxHKUQSrufiudDOVxYuwaqBj7EwyVangotTOQ+i1H1VRbooOnT6ZQUuPsPFf4K/9nb/ZvB2fa+2BVrqNiZNNDsq8WPvh5PcGt0omIgGWFWGtKrN42SxGj8yydd8MKafBN4t3+cfQfNeyL+itrMNMC7KA+ChDRdLzGF2LI3FfVXpEbToCcX6VTZzAps8DBqF+p377m0s7+138P0XKTxu48wGRtjW649tUx37I4OfcVCo27GVbOcw33GxvLKBTfeAiUszcfRSjKwf1K8nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GJqbPrzSHXkk/A5R2oWLI4YVTJ7fKpK2Kkc8SFJ5aVE=;
 b=D0ZpTeTdYjbOVvDHTs7m7ITB64T1Z1K5Jox+Qtqe1SfEnDfV4TdrVjPHkZzI0tSELgy6hgsEvHq7FYQM2bq5ASIDjP2xBxsWBzg5SGGqkKmNPL+pOeGUOR/eYK3FEyVFdldOqT+XGwNVOlUGLFB+RyaR9bmGReTYITXOdyzoxhCxqYAWNjVWGlE4vZuLJ/FoIzuCRTG62BG4D9GhK7YpfozvYWmADDWjFa9Vgt6hsdD2oC9kQfX8LKt1ig2bXuAM+AR//mp0QrJc7kTLJ3MDpUh7MDr5sZ0qPIBnM1YTzy4AeXCOImBh8oZxypq4PSiFnkQOXmfoimcNkJGa6TnT0A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AM9PR04MB8921.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:14:39 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:14:39 +0000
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
Subject: [PATCH v4 net-next 13/14] net: enetc: add a generic helper to add an NTMP entry by key
Date: Tue, 15 Dec 2026 17:18:30 +0800
Message-Id: <20261215091831.3522881-14-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
References: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0008.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::14) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AM9PR04MB8921:EE_
X-MS-PublicTrafficType: Email
client-request-id: 24f66183-ee6e-400f-9ef9-17d3de1abbc2
request-id: 15efa750-33fc-4303-f5b2-08df5a8bd85f
X-MS-Office365-Filtering-Correlation-Id: 15efa750-33fc-4303-f5b2-08df5a8bd85f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|19092799006|22082099003|18002099003|921020|10067099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261102130727099003|261021123027099003|261026140227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	MVaTBvcH/PgA+qYapslSDzwKYzsfU2s/p+HMsdiFtao96djhSPgFHf3GbdIptO13dNoAXQLarEXKgCJKm5r5PoNTW93tdFERI4iUHVdtqnnctSJ51r8nv5313fmrQukfYxkaB6tGppw559UKqKO0Iwb0nUF8pg1QgVsvvY7CtmswR7U0tABOlEZkKAnJXicrgylL4/jVgJ0+4htKHJUCNT0IyvcHYXc1Uc8sCdPbc0qjl600U0RHjYWYwBh7IXEIFy4zI8OadqdvTss513dSnN2DY1/HN8roKsbrGMTp6TvX5Cntf3K8XciRarGmrZtzxHzVyX1PpIVmatdeYCxujtm69yxi+DczbbfT5kWw72EA88oHdw8wo9UBtyRq/mKl09J0fVcyd54Dne79Pd4l5ApwysBro37D0+0eimbB8MB14uzJ+xOPhilRED5YKiCkP1sfT2DuXYC+CwNpzdIwZDrpGfTZEIPZNpWbYdO1Erih7U7v5bAOAiMnxaA4exOBw13N51WHXukBE2ovDnFxClXu7XafKaRpINftQLJY9r2yCxufKdkE8XRSu3T46U0i9CcdqqQKkIcqlHIF+9GK3L4L4bb+/U58YU0AAa5m8qo0JahEerzy3BAdC7FbtTjimmaXQ8DkGlHJjvt5C/7mwrf0I3JDwIHArIjqSjopk9wLnfjmwDJ6BTX1dH9bJvVhUAco78ivsFnv9KEFPq6M0g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102130727099003)(261021123027099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xSNoZx0Ygyqhs1yro9Dy8EobRt78Q6sUn93nPp8D/YItK76tEZiMl8W4QWK2?=
 =?us-ascii?Q?eVCP2jlIGMK4gNqeFNZayodSnOaj0sY+nvqCHbC+Ife1GPA4j8sdhVlMx3Yg?=
 =?us-ascii?Q?LotRYjOMcR26D5F238R98tL87nevWLLw/yFDvYRAYEbQn002V9OOxKJPGW4W?=
 =?us-ascii?Q?kAmnld5QW1XCqLhOPiscLLJDcbEEDhC9/ReC4fdcUocjtEdO/S1P/nkRxIX9?=
 =?us-ascii?Q?6zEhMdVUwpLvAN8xIAsgujJQ4A38NIpq8Vwgcd1+XPjHYekh8VSOZdhjug+k?=
 =?us-ascii?Q?lScf6gawaQiIEWC6ATdlsBH+ChzBhob7mEM7cbe0fcc773b/Pm2M9aG/hMEC?=
 =?us-ascii?Q?ifq2KGXxfI8sH3C3U8psVZQvfg5oC9fGXoGOpaFjb6rRC/N+FR/yaAKwvjky?=
 =?us-ascii?Q?t3NrX6KAakJMyWgJuAznVGd9/ll19FtVAZef80GuMYVLml00oXzSu5/0wroz?=
 =?us-ascii?Q?HIQ+evdL8Dn73SmRl6kx9XUeR0wEpx8ffmnlyn+tszVRJP/qMr1XMEYr+g5C?=
 =?us-ascii?Q?3JxEDSk08gFxOjtYH8PpwPEJ5lg1SC2dQ7YIAhWwdDFZhSqbT0klabrAPXvU?=
 =?us-ascii?Q?Dut5F9H8F9qoO6ZQ6GrcyG708eilpMzQYiMWNZCbyYtbZrXFPopTtwjAnyUF?=
 =?us-ascii?Q?SBEnpU1FjQCZkhQDTGDtnTjtbdohPiTPJubCGkHfxtWL7IpNbnQFMYYdGpxM?=
 =?us-ascii?Q?0lGFndUlZWrMnZJkA40j4lC8hbfgQiZ5D613Mh8/rbvS6Lv/bsrp05dZ1145?=
 =?us-ascii?Q?HOhP45tX21S0VUdEY3e7Vp9/Iy6FzONW/Qca6jXaN4eS6VsiAYpJJ5370Y64?=
 =?us-ascii?Q?h0dlVjZHCH/0LsE4jv3gECd3Fi4KPgUM78XzAlUOMl3G9NWZKvTZZ+W6pLRO?=
 =?us-ascii?Q?GIZjkFzbpAYgA4LJNXVSwo/7FKqTM6oTjoidaQTzs2yLVIPZOc1/lNJacqYe?=
 =?us-ascii?Q?D2/hwDFA7bjJTtHzeBQ2/hD4HAhlcymWUWeHLagOMWp//yYWD4BrQa9aSodH?=
 =?us-ascii?Q?Vn7ni9T26aRH4GULbK++9C87Tz+YFJ5IWl3U+9Y9NHXARowChF9Dh9Llbrxo?=
 =?us-ascii?Q?rgczqjZIR/yjZK1dR2gNyDj3PzUfDgXepcHYFNhQBsGxQB7HOlR0//q+B6w1?=
 =?us-ascii?Q?WX+svHc4akBAkIWHx5eIQjX8dBgqr3h0Qpj0nI6St+DZv6mM5GuJdh5fsDxy?=
 =?us-ascii?Q?vmUITS1EuQnzl1rHWOmU0+AvYs4uMFwAOxQe1sZ1x7t/Z2s9ZdJA6Tx4LDxK?=
 =?us-ascii?Q?coGVyGjz4DOveprP1+OUGcVHkTtMtUyFR4mQvimRRfM+z/OauO1la7VCTshn?=
 =?us-ascii?Q?nPqgCnLR11l7yqxJIFIiMq3tXM8Ad5X39Oy1PMGUeLTyQWnrpxRXS6LqdfRW?=
 =?us-ascii?Q?nxeMuWxRbMp8PQ7vA2rB62kBHEuzN0i+KhaPN9C3eRK/TIX+Jew2Zb+45Tu6?=
 =?us-ascii?Q?FZUaYB9+5jsLp1V8jhgbPwWkDAxH+JkUSQMOtozv7iWsOLDZrtzT0noPx8zS?=
 =?us-ascii?Q?lDkndFMwDGNlGmuGlmrWTPPLkC5DOacCbWQ/UTazq1zk1XstM+M/MeiSXBLf?=
 =?us-ascii?Q?n5LahvtBDTySaq6ALpVo1CgdUhu0pUFv4RjFwrJuQ+fb0lmml6ViWZdpxaKH?=
 =?us-ascii?Q?PFECB4AlMvJXk86rJGZc37eVuEpd94ztdmNrOKorbcIiDzoLTwOjXxkeoz+Y?=
 =?us-ascii?Q?ACU+SypVGO/A0eT84ePDTbAuNuy9YZEURmSOLt7YWbP9+kIevLC8Rt30ZhIE?=
 =?us-ascii?Q?8GPyLFbph0orfljGcjJ6bMI1U9QgsXXhfdH7FrkmK6sNmFdnz1hU?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15efa750-33fc-4303-f5b2-08df5a8bd85f
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:14:39.0580
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1bKmm/d1NyQ39FPedvHGsJE8PopkJ0+IsD+P7BoBekl18aZbZuI/5AVcA60yhPB1OTkeDcbcKEYL38oXstkLhKBeGuH3lDsclX0RN4HmJFZ7EPDh2jKMZgR5awFdRmXj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8921

From: Wei Fang <wei.fang@nxp.com>

Previously, ntmp_vft_add_entry() set the query action to 0, which meant
querying all information about the entry. However, this is unnecessary
because we only need to get the hardware-assigned entry ID. So the query
action is changed to NTMP_QA_ENTRY_ID.

Therefore, the Add operations for the IPFT, FDBT and VLAN filter tables
share the same logic: pack the request, issue the "Add then Query"
command so the hardware-allotted entry ID can be read back, and unpack
the response. Three separate functions open-coded this identical flow.

Add a generic ntmp_add_entry_by_key() helper that takes the table ID,
the update-actions mask and the access method, and convert
ntmp_ipft_add_entry(), ntmp_fdbt_add_entry() and ntmp_vft_add_entry()
into thin wrappers around it.

With the Add path moved out, ntmp_vft_set_entry() no longer needs to
handle both commands. Turn it into a dedicated ntmp_vft_update_entry()
that always issues NTMP_CMD_UPDATE, and drop the now-redundant command
argument. Also the entry parameter in ntmp_vft_update_entry() is changed
to const.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 252 ++++++++------------
 include/linux/fsl/ntmp.h                    |   2 +-
 2 files changed, 105 insertions(+), 149 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index fcdbcdc2c5481..5d45de0f32550 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -904,6 +904,73 @@ static int ntmp_query_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
+/**
+ * ntmp_add_entry_by_key - add a new entry to a table by its key element
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry: the logical entry data to be packed into the request buffer, the
+ * hardware-allocated entry ID is read back into it on success
+ * @ua: update actions applied to the entry, 0 if none
+ * @access_method: how the key element is matched, either NTMP_AM_EXACT_KEY
+ * for tables matched by an exact key or NTMP_AM_TERNARY_KEY for tables
+ * matched by a masked (ternary) key
+ *
+ * A generic helper for tables that add a new entry by its key element. The
+ * entry ID of such tables is allocated by hardware, so it packs the entry
+ * data and issues an "Add and Query" command over a CBDR, so that the
+ * hardware-allocated entry ID can be read back and unpacked into @entry.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+static int ntmp_add_entry_by_key(struct ntmp_user *user, int tbl_id,
+				 void *entry, u16 ua, int access_method)
+{
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
+	union netc_cbd cbd;
+	void *buf;
+	u32 len;
+	int err;
+
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
+
+	/* Request data */
+	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID, ua);
+	ops->pack(entry, buf, access_method);
+
+	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
+	/* The entry ID is allocated by hardware, so an "Add, followed by a
+	 * Query" operation is required to retrieve the entry ID from the
+	 * hardware.
+	 */
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, tbl_id,
+			      NTMP_CMD_AQ, access_method);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err) {
+		dev_err(user->dev, "Failed to add %s entry, err: %pe\n",
+			ntmp_table_name(tbl_id), ERR_PTR(err));
+		goto unlock_cbdr;
+	}
+
+	ops->unpack(buf, entry, true);
+
+unlock_cbdr:
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
+}
+
 int ntmp_maft_add_entry(struct ntmp_user *user,
 			const struct maft_entry_data *entry)
 {
@@ -1023,51 +1090,9 @@ EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 int ntmp_ipft_add_entry(struct ntmp_user *user,
 			struct ipft_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_IPFT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	u32 len;
-	int err;
-
-	ops = ntmp_get_ipft_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Note that NTMP_GEN_UA_STSEU is used to reset the statistics of
-	 * the entry. The STSE_DATA is not present in the request data for
-	 * 'Add' operation.
-	 */
-	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID,
-		      NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU);
-	ops->pack(entry, buf, NTMP_AM_TERNARY_KEY);
-
-	len = NTMP_LEN(ops->req_ua_len, swcbd.size);
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_IPFT_ID,
-			      NTMP_CMD_AQ, NTMP_AM_TERNARY_KEY);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err) {
-		dev_err(user->dev, "Failed to add %s entry, err: %pe\n",
-			ntmp_table_name(NTMP_IPFT_ID), ERR_PTR(err));
-
-		goto unlock_cbdr;
-	}
-
-	ops->unpack(buf, entry, true);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_add_entry_by_key(user, NTMP_IPFT_ID, (void *)entry,
+				     NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU,
+				     NTMP_AM_TERNARY_KEY);
 }
 EXPORT_SYMBOL_GPL(ntmp_ipft_add_entry);
 
@@ -1099,50 +1124,8 @@ EXPORT_SYMBOL_GPL(ntmp_ipft_delete_entry);
 int ntmp_fdbt_add_entry(struct ntmp_user *user,
 			struct fdbt_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_FDBT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	u32 len;
-	int err;
-
-	ops = ntmp_get_fdbt_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Request data */
-	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID, NTMP_GEN_UA_CFGEU);
-	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
-
-	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
-	/* The entry ID is allotted by hardware, so we need to perform
-	 * a query action after the add action to get the entry ID from
-	 * hardware.
-	 */
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_FDBT_ID,
-			      NTMP_CMD_AQ, NTMP_AM_EXACT_KEY);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err) {
-		dev_err(user->dev, "Failed to add %s entry, err: %pe\n",
-			ntmp_table_name(NTMP_FDBT_ID), ERR_PTR(err));
-		goto unlock_cbdr;
-	}
-
-	ops->unpack(buf, entry, true);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_add_entry_by_key(user, NTMP_FDBT_ID, (void *)entry,
+				     NTMP_GEN_UA_CFGEU, NTMP_AM_EXACT_KEY);
 }
 EXPORT_SYMBOL_GPL(ntmp_fdbt_add_entry);
 
@@ -1413,17 +1396,34 @@ int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port)
 EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_port_dynamic_entries);
 
 /**
- * ntmp_vft_set_entry - add an entry into the VLAN filter table or update
- * the configuration element data of the specified VLAN filter entry
+ * ntmp_vft_add_entry - add an entry into the VLAN filter table
+ * @user: target ntmp_user struct
+ * @entry: the entry data, entry->vid is the VLAN ID and the configuration
+ * element data provides the values. Since the entry ID is assigned by the
+ * hardware, so entry->entry_id is a returned value for the driver to use,
+ * the driver can update/delete/query the entry based on the entry_id.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+int ntmp_vft_add_entry(struct ntmp_user *user,
+		       struct vft_entry_data *entry)
+{
+	return ntmp_add_entry_by_key(user, NTMP_VFT_ID, (void *)entry,
+				     NTMP_GEN_UA_CFGEU, NTMP_AM_EXACT_KEY);
+}
+EXPORT_SYMBOL_GPL(ntmp_vft_add_entry);
+
+/**
+ * ntmp_vft_update_entry - update the configuration element data of the
+ * specified VLAN filter entry
  * @user: target ntmp_user struct
- * @cmd: command type, NTMP_CMD_AQ or NTMP_CMD_UPDATE
  * @entry: the entry data, entry->vid selects the VLAN filter entry and
- * the configuration element data provides the values
+ * the configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_vft_set_entry(struct ntmp_user *user, int cmd,
-			      struct vft_entry_data *entry)
+int ntmp_vft_update_entry(struct ntmp_user *user,
+			  const struct vft_entry_data *entry)
 {
 	u8 version = user->tbl_ver[NTMP_VFT_ID];
 	const struct ntmp_tbl_ops *ops;
@@ -1447,70 +1447,26 @@ static int ntmp_vft_set_entry(struct ntmp_user *user, int cmd,
 	ntmp_fill_crd(buf, version, 0, NTMP_GEN_UA_CFGEU);
 	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
 
-	/* Request header */
+	/* According to RM, the response data for the update command will
+	 * contain a STATUS field, even though it is a reserved field for
+	 * the update command. To accommodate future versions, the response
+	 * data length is directly set to resp_query_len, which is large
+	 * enough to store the STATUS field.
+	 */
 	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_VFT_ID,
-			      cmd, NTMP_AM_EXACT_KEY);
+			      NTMP_CMD_UPDATE, NTMP_AM_EXACT_KEY);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		goto unlock_cbdr;
-
-	if (cmd == NTMP_CMD_AQ)
-		ops->unpack(buf, (void *)entry, true);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
-}
-
-/**
- * ntmp_vft_add_entry - add an entry into the VLAN filter table
- * @user: target ntmp_user struct
- * @entry: entry data, the vid and the configuration element data are inputs.
- * On success, entry_id is set to the hardware-assigned entry ID.
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_vft_add_entry(struct ntmp_user *user,
-		       struct vft_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_vft_set_entry(user, NTMP_CMD_AQ, entry);
-	if (err)
-		dev_err(user->dev,
-			"Failed to add %s entry, vid: %u, err: %pe\n",
-			ntmp_table_name(NTMP_VFT_ID), entry->vid,
-			ERR_PTR(err));
-
-	return err;
-}
-EXPORT_SYMBOL_GPL(ntmp_vft_add_entry);
-
-/**
- * ntmp_vft_update_entry - update the configuration element data of the
- * specified VLAN filter entry
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->vid selects the VLAN filter entry and
- * the configuration element data provides the new values
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_vft_update_entry(struct ntmp_user *user,
-			  struct vft_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_vft_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry, vid: %u, err: %pe\n",
 			ntmp_table_name(NTMP_VFT_ID), entry->vid,
 			ERR_PTR(err));
 
+	ntmp_unlock_cbdr(cbdr);
+
 	return err;
 }
 EXPORT_SYMBOL_GPL(ntmp_vft_update_entry);
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 6659a1f0b75ff..b2f3c5a1c55e3 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -306,7 +306,7 @@ int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port);
 int ntmp_vft_add_entry(struct ntmp_user *user,
 		       struct vft_entry_data *entry);
 int ntmp_vft_update_entry(struct ntmp_user *user,
-			  struct vft_entry_data *entry);
+			  const struct vft_entry_data *entry);
 int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid);
 int ntmp_ett_add_entry(struct ntmp_user *user,
 		       const struct ett_entry_data *entry);
-- 
2.34.1

