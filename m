Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796022266;
	b=T4bpr0t7t81nvRmRswdOB61FxxVtZkdEujRYigh1KTftrAm0Uj8PxdrXSQuSZ+XLOBy6
	 2VlnpCnGBtE0f1ab0b8SvjNJDVsaOglguAgWe34cwSfU19H1JXllD4D4nVSiUxwlsiIBv
	 wfJuQLL1eXhsb8kV8nlWtWGB/ddniOp6umywdp9rq8r9AJ/Ug3oLR/ATaQ8YaCIpVhzO/
	 i8iAZzU8FQP0V0vunIJ5uOROZSPOsywqQLxjeLXxFogXavF1E/BOrRQo9ZS8qoFEFl2MF
	 8SxkZQKe9Dkh3nI9E8XgZubjBzPLqEPt0YFzFAto0PdlwEKGB6QxtYALLnl+tgWdq6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022266;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=MO6n9xGcHev5jZwlV/pdIHefZTFQMXyslQqbLRe0rf8=;
	b=zsPq5mLH7nZpXz6H29VrqFY9kwXtnO+fdbY5+tNmCTa58KpHsyg2g2enH5PqsQQT4W8R
	 NeSyvVCD6GyGOKa83mMvhskuFk3/rsehaGCVhfFUJh3y0TJjLVWirqjj41JUmOihLvf8v
	 700+jRFo8FYS6wRqVoBvGK2Oh6ureGt6BSmPueb63IHRubhkrM+aF+ejIQvngGmIY06z/
	 JNASKGij1JVCdaNs/0ha78KKoWl2Fq6cvE8EjuH9LZEOQ2zIRayrUWXUYyb02uLAvRimM
	 wnbkNkadKZWopPh9lvfiprE6lN8OHoh2OvWPX9J3nB+6F50gqHZ40YJgoNEp08N4QGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JqIvNGCT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.8
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013008.outbound.protection.outlook.com [40.107.159.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBAE606A320
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 07:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DBAE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JqIvNGCT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pYewqh1gAoIe5cmZ73yLbec8rMuNhViv1FNgJG1tOly/6zBETR4157/QtzeIofEdkx+VtjoVhmsjjZIFmJZCCXZa3gn+jeLa7/EGOk5Jwa2LQ4gNYG0hkObZeQFofAXelAzVTN+HdwxHvxi0sX+2YxQBHgIOmuAuTJuCVZLwsHgWIWyeg7YIfvu94A3sEh7AEGn1+2jUTwiR2GDdLSFRmU2gkNaCZO9QPygdl1xvu8MWjMUEz59fl5rGM7gYrAWtbcQRbMKbjdii9EwGRxz3hWbyp/xaeTNXaPlBPTOojpiS9XrkU1lV/v9JthW6BsKyGn+rp/aBsSuT8C0TT+nPIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MO6n9xGcHev5jZwlV/pdIHefZTFQMXyslQqbLRe0rf8=;
 b=dpD0su3g12XG6PQrsWYhi85u5oELNQl0QrMBiwNscoYzcIyTRx7oa3hrtoo7k2Ytb8naGEstPtrCnXAoOlIGz0U6uCRZDWgYPFPl9Wkg5RY3JARLBk3o7/75bbhaNB065bMwCFGV3mfzKl1hXKZGHBuZcc+OApzVDkdGhCt40RFr4uCBi8I/IX3KKFeSroLu7UigV+sBdP7EFiznLSpRxkc21RaENDZE6PutYXYWzE2SDuHYPFuS/Q6x0nAjA17ZZJjVMw2sUE/s4LUI2pfa4ScDcCQCFnn6l/05RCOOHcUasHMhYf6djVgp2XLZ3NDjgLm44MGCkZA2sN50lUdEng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MO6n9xGcHev5jZwlV/pdIHefZTFQMXyslQqbLRe0rf8=;
 b=JqIvNGCT9z/qayLcMh+1+UKosty8+8/ucfnQDzskQJKWO8Ia55xQIH40mPGxmLsqd0K1kL74hyqAGhkCA4MTLHp605BZ+mzkjRTF6FJxMrUETyAhc0FELHi0LhrHwNR9jcqrELHC0sfcpQRGTApndcpI1hXcdXJxgKZq1fHFKo93+Q/PyBm1HbPAvmg6B0SpZVQIAw9qU6mAOxhF6HKbOFO5HDbmaKYBm7aObFN89QIPf1ilW9QRJyX4Qmgnp7SdEHQJOnDvu91v5hKqNRsD4XW/TP0dZrFHMLRv6jcT/F6uCOoQlLLSl6PlKAa+55DFG/Pq3cJYwphUyFM/o9KyqQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMZPR04MB664940.eurprd04.prod.outlook.com (2603:10a6:20b:7ca::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:04:22 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:04:22 +0000
From: wei.fang@oss.nxp.com
To: xiaoning.wang@nxp.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net-next] net: dsa: tag_netc: improve log printing in netc_rcv()
Date: Mon, 30 Nov 2026 15:09:19 +0800
Message-Id: <20261130070919.2250959-1-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0013.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::12) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AMZPR04MB664940:EE_
X-MS-Office365-Filtering-Correlation-Id: 26dcbdbf-fac4-4219-6259-08df4eb028d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|23010399003|366016|11063799006|18002099003|3023799007|56012099006|10067099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261022113327099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	lgJ8dPakVPYCRVpMRoiQOZx8i1ecVxdcH8xeotMJYAySGe9LS2Ps1fDadL4kb2HieySL0iJqfx9Lo/iTIMmfCctniEaBBDqq8AuWC1WooN932YmWKe/ayLiEIZQhLCwGzmDwZCm5W6+dSwNMkJQs7IRpmGSnBtS85TPAJhHLMEtAMFLHvf3og1L30xVTusUGRz5kdxA7685r7VAX/wRa2gzv2wXm8pEP4D7PfZbtJil0491xvrRLvUwis9ph+UYfrlCmrfdRPeDHXp7r3oiPtfN2ttF8h437gNwkOiVW//fk1H4waHWQ0hknjS0ac8Xa0oL16JY29AxEkaHFRaKNYpMbeeo/2ngCRq6iWbrinomIb2LV9Nqu1oNSz51j6rxc4Rm42V39BK23mUdaRMtT0eNII5H+MGHI8JXFEOguO2mxdkQZQbYjMwkayrZZOFsFq2+/dogDhStSFri/IkJAaXnzlTDTDAmapBoF40d/ZpmTKfiQpZ21+iXqGiIPhSvdYtezt6tW0WIf6RklgHq4hfpSAwIXltZYBcCjVD/0Et6XFN0OP+oQfzHAngoBC9kEuhsGKNoPLanL04RHSw5NdySvzSf2W0F6eqX07yF/JtwPDdMi35bJYCqyeLaGqV6Mz/nsTuVKf6WIjzWtsdfn93SPIuJDq1GEk1CegJJ3SPs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR04MB7216.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(18002099003)(3023799007)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022113327099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4Yhh+MR5CTLK12NDo81Vk1x2cBHhoKkvlbB4hL8Kdxh6TRORc7jrF2EE3WJN?=
 =?us-ascii?Q?P1EpRKDjr/4m76Jz2ihcLODsQoM6CmglPaciQju9myKczZoYDBfDVeu9UXuo?=
 =?us-ascii?Q?wBTgjZPugjJbyuikcG69nK6lSvKa6lLuoes+FooGl+jP1qjGeMMf/oEeaDb1?=
 =?us-ascii?Q?9WyCN5U02UCi60wgsyafPgc6b0eACz6VlnhuJEpe3tJiwvHFLui6aCB8jwaK?=
 =?us-ascii?Q?j/TvXg6S6MiWx0WkEdCK7LJWAD+VKJHEmajXvqAsXFP3djZJgnRY/vR49xBJ?=
 =?us-ascii?Q?ukAqobbBlxvGrLLcm8nykPBnYdPWnBT43QqZUzxmcwNFjEq/Z+TSxCyfZVnD?=
 =?us-ascii?Q?G2zWKvVLPmTO6M3oX9AyP8/I5mFxoMJKJiL4to2smLKm6rC5ICU35KvxTfHU?=
 =?us-ascii?Q?79GWSx/RBsGna2+3Yg1zUPDG/QPQnbxt2fSI6h9l/LWy0DHac64rXyv//cEA?=
 =?us-ascii?Q?dzrH//fVm6m9QL8EYu+XE4yDRqmP9eAsjNDeBeR6m7mTAMomFZobgrZMi+IL?=
 =?us-ascii?Q?cNEGykU1Cdeluih5F47QpP3cTpJNX1wO8QxGVE+HRu7+mreF9Xzv/AAtZuaP?=
 =?us-ascii?Q?PpnOPvV+cxFx+uDn1Yly08Mz1UbY9DKrO7X4c83N3ogmgkC4TJdKiW82Wsph?=
 =?us-ascii?Q?mkAAIytPz59pTzvgEg7ZBld33qee3m8/hgfUvu3OacVl99wnsIxHnpO0Lsyf?=
 =?us-ascii?Q?HuyvR4DINcp9ZH/56SilvLqEf0S60YJwngLcnf116eVWw9+qjp1yXHA3tqqL?=
 =?us-ascii?Q?q5zsTb9AnNHP4O6Sw7kR72lhgjWigUjHYZxh3VHQo/AgFlaqE37/tjjYJC5M?=
 =?us-ascii?Q?AAVSPBpD2EpyVt5WtfDFEMneAN6MzDSJasBDomsprv1yFAu3Q4grfw3OovFX?=
 =?us-ascii?Q?Ei3fZsBv/IfPwKd+JyGioN8AUCTVDlI+SKfLFveNrzTZPCnYawbwvAdaBFab?=
 =?us-ascii?Q?nVyUCDI4/QBeKFfM5vOG9+mVUmJheLpadQEgxcxDse3U3KvWmdYE8kAlf9Bh?=
 =?us-ascii?Q?pG9baH5C6V461NBT4w+UeB7YiuoGxnZPSxmgzawBWFIu8CgcaorvqdYBVuXi?=
 =?us-ascii?Q?4Daud1LERO/P/CVenp3onVy1LqfwDPbKdbsytjbCvmYKrvSGJpHIbTba1F/c?=
 =?us-ascii?Q?EQAI3pFGq7d56bJlOyC6ek8qoXBChtIurtHezIBUQQ+4pPYviiEwHQvIekDU?=
 =?us-ascii?Q?lvNG8dgVFLIHDttDzsErekmB7IwZpmHked9OZZkoaqCK+VeE/xe6m9AK/XWn?=
 =?us-ascii?Q?Y2CQfcfduzjff+ScwAKze1a9D/0w9NvKq7rHisJnAfBME9m34rObGngmOEwP?=
 =?us-ascii?Q?REWyHTwUjZAL9U0stEHkjyLvrHI4V3LFBXL2czQZIe2E53gwDJo7LoMgdURs?=
 =?us-ascii?Q?96g7dsKpoH8XE4lXc05VhRSf4sxeghsdVqYvGCXYflu5omOxgac9TDwWOiUi?=
 =?us-ascii?Q?W3mO57oDuSZq6dlNdJEzCAjiDDWQpdWKwKMSXm9/kuPJc4PMh1dujJ7XQKMV?=
 =?us-ascii?Q?HWMMISaMNGPhOLMPAOb4mwzqJHOdSvYm5/OIi1IWGakfBE/DtIAKBY9rRox3?=
 =?us-ascii?Q?A5iB/sJyL1ibtjgLCZb61XpGMStIGtsbCpuO0L58dM6HjXj7nrm4j/fkY/M4?=
 =?us-ascii?Q?oJ6y1zD++Y7IhI7VPlTmhxJiGUro4cnb1bdiawit+yxWJn5LsCTc2tUbkKlW?=
 =?us-ascii?Q?OknvL6YS+os+lorrVWSqm3/XMh4kOMLd3nEJbrQTU+oEjtJ4XjA9g7upeiF3?=
 =?us-ascii?Q?8KZuzWNxB31vSMeJBRUBHVh6Ep4yKHzJUxFgGOpouW9px7iSFaIf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26dcbdbf-fac4-4219-6259-08df4eb028d1
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:04:22.2920
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YdqC+6AcFqytdhapKlw6ELBuH2ORkrskGsWt+Df43v4CvRTHW32AYeGeE8qtnCamHXkd7R34T/jU7kGJbeJOofuJjf8ay9kxzXlOvIdK1oXF/Cq+mAMb2XkfgqwrhO9U
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMZPR04MB664940

From: Wei Fang <wei.fang@nxp.com>

When ENETC VFs are enabled, VFs send some broadcast frames, which are
forwarded back to the CPU via the NETC switch. However, the VEPA switch
are not currently supported, so these broadcast frames are dropped and
a related log is printed. Continuously printing the log is pointless and
can be annoying to users, so the log is changed to output only once.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 net/dsa/tag_netc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/dsa/tag_netc.c b/net/dsa/tag_netc.c
index c1c0ffee75c1..9e637d0710b3 100644
--- a/net/dsa/tag_netc.c
+++ b/net/dsa/tag_netc.c
@@ -282,8 +282,8 @@ static struct sk_buff *netc_rcv(struct sk_buff *skb,
 	sw_id = FIELD_GET(NETC_TAG_SWITCH, tag_cmn->switch_port);
 	/* ENETC VEPA switch ID (0) is not supported yet */
 	if (!sw_id) {
-		dev_warn_ratelimited(&ndev->dev,
-				     "VEPA switch ID is not supported yet\n");
+		dev_info_once(&ndev->dev,
+			      "VEPA switch ID is not supported yet\n");
 		goto err_free_skb;
 	}
 
-- 
2.34.1

