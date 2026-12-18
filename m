Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797563103;
	b=iyHJP0DftHsht5NdiUXQZ7ca1h0bktbRXvXeo5Cx//PAM4bSuFCM20nCnGoM7P1RlXtc
	 ofIJdR/aF5VT+HMaq9AGlrYgHm31g+vOvXnSnM6MQq68dB5lRxbeeJQz3svQA577PK09b
	 R8YeN+9Y66zbSrVisBzCAnG8f8CMxAoMe3NJwih/FIW3ihBcNBe5bd7NuicOyTe+kkm41
	 n/GUz0md8fE8tns/unBrOm/T4aQwtEaPfQLIjTEN29x1rXGnOCQBpj5t0UjhMB0sxMSZC
	 LbdnvZc7A5IyhONmpXuRi8brbr1yBUpVMe5se+YHTflVO1GLXfawYDyHnt3FYzpf9KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563103;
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
	b=RJs0u240lXfDzSJk8arBIajZQ6/xVv0ZOQehPG8YoGysqgKid4sbujzalrzcFNUWzKLw
	 iD+dN8sWGlCh2Eb/qHfyDgL1q8c/o5Fqs5yT/XMvbvM4CYCBHoDHossn0J2n9HLZEOOCQ
	 Zdehp/EyN8/z+jTK4jE3JHS9uZtKTDieT8JlI63eUSpdWsYaD2+zUu7BeCIUcZmilCW1D
	 y9+XQvN5oDVgErtJSR6SFx+PYvmFHIAqiKWiRDySKELenDBhIpMJ8OHvrSYRCijKN7y44
	 rG7kkTiDbYMkF3SRCOwuWr3ufIZgXpMVsvHdAckkcWpen3KWxNusD3UpT1iK3oU+WeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ex51gIrR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.49
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013049.outbound.protection.outlook.com [40.107.162.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FF6606A338
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 03:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FF6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ex51gIrR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ap/geyTfSgoY/vYZXCxA1yZyQ9CD9v00b1QdY6icjsTKIqi2FylglbdgeERzHwJiunppUVkKrwBaUG2tDd22Zp6tV5j8T2YX4ir5h0IRP5Yeevuag6SEjBl8s4dnc1vCbAaVPbBB/Foe/L6KIDWBInTc4NuMtHivEMZ+rNFbNDCr+MGHrj7QB5ENnwCBbIvsAkyHBN4Zbz+V9pfOCUbkcubCxiMaVt8zRoK893CyyfO/+etv4euvLscCHrprgbzK0IPYUrdMHoz8c5uSyYfm4eble+oG7U0jnN/AhHThAI53vU0n7qgYTO7R+xZXKzHy2uJpwq3CWeu4iUnp0v1y9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=chZcfqt2gHs0A13r50IikYQRgBGcv8kFAkmP5vmVGHQ=;
 b=Hi6JetDRAB8m/UJgUq89OOptMHbJaCkKkv++xMF5JqAjCPPJMOdD035R8rdzChwuLt6BBiaeCyj8oTKsdMu85Izd2bZ1hZTNiFOv9/x5vW76+oTv5pAvPIj1E1cKV/GViFb/CpG0g5b6yXr6fNMIvTfjBEf0+78yqUVULkU+mgf/3YcMlWO+LiwPAyB7ySOApL5bE7l38Q8XG5yCFD5JZiLHGRuHGHedB4MUtsPIZS6/5JNxuffdQr66yoropvXILM/f4MIOYDUBBWmBZ6L4qDnqand3ZMBBQbeHkkr02lu3qQa9/LcU8l7PRdbMFkm3WocFb1uDWs6pejB8tlTQTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=chZcfqt2gHs0A13r50IikYQRgBGcv8kFAkmP5vmVGHQ=;
 b=ex51gIrR7FfHoSfsIiCItbDTcV6jWK0ErUXyq5aAY7sAGdlPbMyMz1+FtXcm0LMMGnQMB8TGmkgqj9PR2w7jug5BfVkGpKlpyzVOtFqwxpEeP9mS5O4JU7ZH+3zUMH50P+/jiuT69we6N72gFYeDaALH5yPKEkUruf/Phx33Ns4D51xLwnCd9ANe/zfmC5YEg6zO8ji8rc7VSxCxJwOMYWkxbFqGNWJ5NuFrKDXanhgV4SUw0Tvry2nrAAabZz+rzVtAhwM6+IFaa/xM7k8DMa4dgsI92q7Gr7O62g66NYLoM/ahyppdGGpWOcyDinirT/VYQX2906uvoXbOBxWZSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by PA1PR04MB10891.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:04:55 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:04:54 +0000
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
Subject: [PATCH v5 net-next 12/14] net: enetc: convert ntmp_ect_update_entry() to the generic update helper
Date: Fri, 18 Dec 2026 11:08:39 +0800
Message-Id: <20261218030841.2664848-13-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0026.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::13)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|PA1PR04MB10891:EE_
X-MS-PublicTrafficType: Email
client-request-id: 89666048-b88c-4a0d-b566-60b17b04d73f
request-id: f036609f-b000-45ff-47fa-08df5cb3b0d3
X-MS-Office365-Filtering-Correlation-Id: f036609f-b000-45ff-47fa-08df5cb3b0d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|19092799006|366016|23010399003|11063799006|921020|22082099003|18002099003|10067099003|261102130727099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	3NyclN4KCkpZGKAKCvsQkiayRfvDE6YJVvhOoCjk5WRf7QUbM3++fMY8btAEB14QooKiko4IbFEflLv01A0wotzT6jOJRM8J9yHddYqAId0q3uabTAQkj2fD7TaRhwSFD9igICPTb0aT7MkEguoSG4Ck+HRNuHgQye0ncw1dySQ8HIbtRP3XLwzD0vcR36nuqZfR2QcXltZ9AFRreA7hXcSrHsyu7JpDrkaFXq/jgpH1Rh4kcW4k/6UkcoKjPnnBa4K1VGS57bZVSRsL5IgDPjx+Z5b2npP0Xkl58u9rAFD8bMauZy/+RgF87BhJOrVNksBtcYvZfjL9Hli3PihAf2kpDu7x02neAuJDk/1IC6rlfEKBCT2bBC3N8ZkLJ8NChYwGw7odR5sFhrubwDGwbL6BZ9LBF1LAvJRngviEwOBdSyWo0u3nVvwbaYkS1YfUUEuqQsVQWCyD1l7GGPKCfEsh3e5ipKZU+MidzoB82vp9sP0tK7AbgnelWMJczuUcBZbSfaOZ8JTmWAbR/Bq+lwYMsSmWec7Q5Iod4DaXRj6B9FQd+22PO+JYU5BQhsFQYvWfSIzfYnfrtlndzji+5DQzjK5vZ418PwO8DH8Bmt3u7rKnhZpHLCExja8tLAP/yiV/q4Y9yC4EzdFv05A7pR6Du2EdgA8WPnFTICRRVULEIAx63PR/EIxwuMZDBPZ/7OJuuaQFK4F/wnOaDyzHDQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(19092799006)(366016)(23010399003)(11063799006)(921020)(22082099003)(18002099003)(10067099003)(261102130727099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?e14CzRTSXQZgYoQie0hm8nlbS0WQanlX5J8N7e1fUUnqod3fXNySLsztk0d7?=
 =?us-ascii?Q?81Xsi05PbO3Vj8WuDZItsk1skzOAIefHsPflFt6lPgv41FK+tlRRuHYw1W+i?=
 =?us-ascii?Q?VTpsSurfl4V0wn5HCSnll5mhzmjxCkghTBGaTrWhnLs/7NEk9MmPalNIoqtZ?=
 =?us-ascii?Q?l+92pyU4KPKdeynEG7ZNOsPwu0OtVDCvB0WTrpqA4xiWiOI+roFStTxnod9G?=
 =?us-ascii?Q?kvtV9eUCK/glJvGBxF4MvJ7dndg8oJbdy7X3dm6a1BshbIhjuldJLDcr+84T?=
 =?us-ascii?Q?OsmO+XbN34ZzhgRy+055Kr1OPRXQnvy+kb/tJqhPiyIEbjzpXTNCDUyC6TC4?=
 =?us-ascii?Q?14Pd/0oAfNhfK3+iE600BPJVojK8O+O6Q45gUpvCUERdVRnPcCOCiB6RnoOl?=
 =?us-ascii?Q?brJCeSmDjmn7Eso9etWKOZqWsywPi9r/uIxvMGsxOVqXFGQiwii3QavlFkbf?=
 =?us-ascii?Q?po4LgJJHmqHthpVe2GHQNouAWMbZCYBeYh839Oz49g1Sb/n/j9w13EeK38bF?=
 =?us-ascii?Q?IsV3k896CWTVyOOdnp2Xo+fc11f/JYEbnRXNAr4Q1cQnB9yA77wazetfXx7B?=
 =?us-ascii?Q?qsDf9hiGTEyRAGkQJJVYLwdleJar5Ve45vLpRP1/mhE0RftLKK/vhA1Nom2z?=
 =?us-ascii?Q?DQ7y2Z0qdPt3p7uUTKgfKubSajyXnVfJPf3KL8Rk9k5A5UQ4cz5KhxL/wPfh?=
 =?us-ascii?Q?DLQn+pvO2GQ4LCCcpQsV3fUAPfVwViU61MzjRSeb+n/TmiWYDMSzw/RX9L6m?=
 =?us-ascii?Q?UhgOJvtKl6srj4y0AkAn+Rgmb2jfWFvha7Ua1WM2gtUAEcK+Ee2C8nRbv7kW?=
 =?us-ascii?Q?HQfQvOhz1L8TplcvxfEZiA6hjLH+JKNVSQyGaVYVCy4Q5bZFQ53mnLKqm6a7?=
 =?us-ascii?Q?yuDOXeysXVDnRZJ0lcm4z7+R5qU3b8RliPwc8T2J0EoQcobAywxFQSljhVn2?=
 =?us-ascii?Q?bpWP1gtehofeX6/q3sviicfcYRDtrGbi0O3J6eI27j+YiwqPUWhZh4GM/eSN?=
 =?us-ascii?Q?EByEROrL2PPeMQysbEtSsq+PYIAzsXKOeK6ZHtIXinldjJY8bnFG5PiFWlJV?=
 =?us-ascii?Q?hCkR0+pVcWRTDzv6oW1kY+5g9IgIY5EC0+5DLkaTXAC0OYckCY8LX04CrNHH?=
 =?us-ascii?Q?b/chOy7Jl07N/k2kavHNpvZpC7WBvIROnY6mJzTF0e+8upj7ky2droY0e9sY?=
 =?us-ascii?Q?kbtw+o6TaldJNdEFf2TKokI6Uq/hL1FHLVTIydeM1wHw4aDclG1CqxZ+6h9x?=
 =?us-ascii?Q?LbyPKbP0sXFk1WgMqav4KWGkDdKQz1CKufbhUFuWf9Ia7E2X38uoa4BP0g3X?=
 =?us-ascii?Q?Kg7LiSOs4iskS70vtkGdJXzpRlVDzBNlHFUyZv5wjr5J0H41lNRBbMJUHxWN?=
 =?us-ascii?Q?oUHUJkHoXbOx6jYxYQzLczstCIT443kQhEuT4dMuo3zMrWZUSd9KiOOXUvfG?=
 =?us-ascii?Q?p3nSpk4gtpzVFTVxf/ldnWXxB8N74ogg0Mm0w7fnVbI3XI2EObBVGHlcoulC?=
 =?us-ascii?Q?4OOSho1JKfe6kQg9xJdP297eICdMRlyteALRDCOudM3/ygiAGehvB/aZgwIY?=
 =?us-ascii?Q?eBrrWAXf/16JNZqn/2H5yLu5TZIxXDY8NMwn39zWDAX95eNEGpFVoXADH4+Y?=
 =?us-ascii?Q?kWwp8/ru8sc5AsjGdmoD63p+m6nfEfLWnU+AjxBunwzu4MsWeDCV46bSIwNt?=
 =?us-ascii?Q?ABOAiAZ/q0uj8t/zRSmf0Q9npP2jbbrobvVjG57lRh+xFhMVUOAfDky7LO8U?=
 =?us-ascii?Q?EcMhYTN2MNG06WZzTovNBkDlJvtRpW8uXl4sxuzK4b0J6QspZCms?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f036609f-b000-45ff-47fa-08df5cb3b0d3
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:04:54.6497
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YHxsFjT1qObVHfee75ttr6KMdvuIamrbZPMScPEp4Il5x7fotgktRjgW0RcrucQIB0HUjPjZ0zYT4HJTKju12m5n4X+4ULlKzwvXhf+TclHxlnnm252pt999TLdaC1yo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10891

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

