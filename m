Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797317997;
	b=B6zXA98/ceC1uRg9J2e3/sdQ3CJyM1QywnXl3lMbFKVjo0mX5ruPEC6c6PttvxyfkeAd
	 R10xHdQvaGAuCqtJCFAdOZyGYCRurnNo/aioLZ0v0IDnWoDK/ulBWDUCHS6JzGIxmd/sW
	 aekAdQhVY7rGrBT+cpnJ1qDMSI8xIcO/SQNwCEY8CxIqvsqFxbW80q2e2sWvxzHIr98dj
	 DoB3h9LAW9Vz39uGmIvKC+tkpe2g/IejvzVD44xxaTexzDP+7UBQbFE6REVWDdAOi3hyH
	 yWGrdpvN5BacQ65aAvVE51CdAoE5DWFs9exE4Lm46y8qOAS/GI6HDo3A0htax17tNBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317997;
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
	bh=nZRDNJmBp9NLNIXF3Vtn4965Z8/JY1YVZQG7p9rZLKk=;
	b=cdJM4FA91HB4Buiit2JIRXP2/ALRlLDOIQcbAr7J0us7o5mG22mAmEfi3e4vijJhWEtv
	 QTdevYVqHGbn75vTmSeSGL6Ytdmu0VYho6b8Lbufx6OGaDqTCtWIIoMFW5MFs25DtZEaI
	 EpZWLnYkwDEggiVXw171OHblVu2R/s/VH3Ruhq0kWc3cQvJNUNBxSWAIte9XPsMhEBrj1
	 MSvkQUv/ypul5nDGeEaTOxgUYhycJFnFg5Om22rShhSd6q88uU55y0FhkUWR+s5isGeCw
	 nuISTOa2Sm5Hu2nkNRpS5Pal10A9apv+N+rMYKlutB+DzGkVqMkF2nqpr6S4lZ1dtmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KUW1hZE1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.47
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012047.outbound.protection.outlook.com [52.101.66.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB0D606A332
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 06:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EB0D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KUW1hZE1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qMm9qEILkzwdN6efYxRnOqmZoRMWmJ5HZsKtIRo1eQKlQNgPWE6c5/vr9MwvgJtP2gik8MOuB2lMUxWZzR2N7f2GYjda6kotzx81X6iP9h/bxESKrGbx83aPkto4TieDVpn9ynhivEMWk7fEX44+GoghgrJZN1f0nWihhSk0aVJ4jWIZSwCWsEgvnmwUqxyCVT8eWiPwQqcakGB8MJzrk8Ykc8o1/JZ3wGL6g8QjPwQUJUXESM856P1hqDT4hCAhm7eZ3mFsnM1VyAjlirtMrkUhjP+ohe3vzO0iy4YZCmwAhEFcAr01CwBZ7eauErA7D8CNrn/89mZkslEgi8HyUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nZRDNJmBp9NLNIXF3Vtn4965Z8/JY1YVZQG7p9rZLKk=;
 b=vpWBT8G0HoO4GZvTlkUpsKZcGb+Q8++QDApkvbUPvYrKrj8KLMZKrO97zz9x3jygGX96dHcddr1YFmR2JHPRkr6DfpwbhD8mI4YLgzsEw8zvjXRshfkcRtdUJPNQzvUYxiKkGS/RJpT5QFuxQR9W6tDxG89TcbGQAl5tF0oc04Hk0pWQR9ZbHvF+XL841J5MjNimGGFgaKqADEZDGbj/yK6bPZD8iJG/G2Z1s5ae4cnT+EoJvlRW3HK/5eUJdF0gIy0ixblLg73lOSZe244xKOke/Wex62Rsa7uKZgWBa4r2UPoCpwUBAAlKciMyyBxGQLJMZUgKZRN93xRBPK2jaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nZRDNJmBp9NLNIXF3Vtn4965Z8/JY1YVZQG7p9rZLKk=;
 b=KUW1hZE14bFxUlpQLRzVRqQxLI0tpggdD9sMfHlkcYtBOQm+j2NLO0+kL48irmrO62chLXdGX+RYHpbg14tJOloxgdE3rDizGy0TNiDYz3BbOHA0E853e+F/KuWy00k1vi9CgaDb5A0cwJvCNrhXe8TZFZvnl8kF7u1VqVQ+YOxFQ1EVwI07PYjmkhmIIn9bbYJ2ZVKuOo15Q1REq1pHM1ZkDcHeJCkNN/TQ5LCRM+dH992qmgrNPCh0UYKvxXbpgHrV28Ht5m5RRZZuwAsag5UzVcvmOrlu5Oe6KmoWvFCjpC2UDrbN11pzxdnhhdom2Hemf92spZuYGoj3riIAcQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by AM9PR04MB8540.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 06:59:53 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 06:59:53 +0000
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
Subject: [PATCH net-next V4 5/7] net: enetc: look up VF ptp-timer from its PF device node
Date: Tue, 15 Dec 2026 14:58:44 +0800
Message-ID: <20261215065846.3525103-6-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
References: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0214.apcprd04.prod.outlook.com
 (2603:1096:4:187::17) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|AM9PR04MB8540:EE_
X-MS-PublicTrafficType: Email
client-request-id: d9a43f38-a0d0-4c76-ab07-98ea0302a024
request-id: f62887c2-628c-4b12-814f-08df5a79051a
X-MS-Office365-Filtering-Correlation-Id: f62887c2-628c-4b12-814f-08df5a79051a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|19092799006|22082099003|18002099003|10067099003|261102123227099003|261021121427099003|261009223027099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	fqoyeyk9dNFim+co0vEYJdw50YwrDUTN5jFnu6kQ56QUKhxhnZGk5ZcHAR4RJs6BR+TFOt9U4wA+NIoK9IbSyB6xvQhLWXeSVsIhl5DJh8UCG3qR5ioA3z1HjxweqMaUM6yb0cVCFnb/IoQrkWnjEiusBvYk/HBaQUxhd2HEcjClJdBKlhWbjLqzK4Pj8dxYfLNUn5YmFbWCo4aPolqvm8mfRO5xorjYmnB6B2lxMNFJ+EdPsKCgWUehmMc1VkdCGfH5FvXapY8QWQ3tmKoRMuv1K/sFh9wCV1UuQRJDMgWy6AwdJ6iZXnpThjtKarrcYf3gqXNFD67wcJQQtFAZD3uQYFgcmNWMFIVc1yu4ZGdns3H3zD+BUAlM44WfTt5W9bdi8NgwWHw0fCbawOPUfBC/mRrruEeJWB3jgwcIaG85/lxT67SXWbd5drsfD+hsUWonYbMxYeTfXv0oAwZCRTJcrJYnvzUFlX4whmD+ItgAmrjtmvA5P4c7vwNBXQ7N7ICLRVH8sQR5WHWWwKc/RcEfxUA22Hx6iegT9vbMT48KoHhrDnvQLVn2EXAbUyG4BTmSnrZZX3opNdvvKUVpvD2pplMOAPmdqIFwOWccbWZGEf6o9buzpPBbQCnxEvsY3Zt1+VbIJbUTWGu7mcKtQSmP0ZbFLXNO7A0hsoFymh8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(19092799006)(22082099003)(18002099003)(10067099003)(261102123227099003)(261021121427099003)(261009223027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nh4iIJNiFPGID+WTYxuyrWsBX5FZPJcZMyuDnbSGB6T9YbnHMQGq9dzz9fH1?=
 =?us-ascii?Q?ENjyNWKE0DIks3+ehsPWJfiZQxM32bmubjmegorYfL5BzsaeffHy8bm4P0EK?=
 =?us-ascii?Q?yZ7hv9MPLRr2X8q5ePpwMCNHZrhu+gDZ5mAbjDYq63lIQ/Fr3Oac+30FkL5u?=
 =?us-ascii?Q?yZTCOZnx0Dluo7Q/PGf4lHTGsYCpR84l/liISReZ/2gZg+8fHnDIG9k3k7Kc?=
 =?us-ascii?Q?/W6LNF9xox+b1NLSgDPCmvoID+gHvecFmqhHmgHBPNohtV0QSvf0jBGM9O5S?=
 =?us-ascii?Q?Nu1lOLiq014HBqO8fhcqJPspsRm2Yw5CnDi3O/0Ts1uzSn1nSx8+0jHVhJQ7?=
 =?us-ascii?Q?sb3QoQcgnbeN0964TqWeVvcIo5pMmATdTZeCy0esLATOZxjotDX3zyFjX2NS?=
 =?us-ascii?Q?0okDAKmcmS0K7GZ4Cws6FKEp4nqXLbJwY2Q0sO/9y5aWYUCYsKjG1UzfJb9N?=
 =?us-ascii?Q?t+eyE2DHYbtI1YqceIFZsBrmsjrmsj0Iefz1EWd/XV5zMWtumfJw1WSIjSj6?=
 =?us-ascii?Q?lMoZgagLJCQrJuzuGzc8DfUuSfip2+d0vhnYpuUKqNm2Un0XgdTmd6DaZ7/k?=
 =?us-ascii?Q?TFWXPzJh0Q8zTILmD96geb5ReW5ix+TRd+kIT5ZOwrZoAcG3Kl04jx3nZsA1?=
 =?us-ascii?Q?eTn7CJSHqp+LbA1keS52OTL1TFNwJ/HgfySkaz8F6NoM3OPXS9QF7E2zNpBl?=
 =?us-ascii?Q?SgRHwISVWY0e2zJQ4rARznp8GqlAfyw8Z6YTqmGE/FstiBISOEuC5xka89Oi?=
 =?us-ascii?Q?xH9ZrI293XLvnVr4HMM4QDY9zqtIf7CEOMADLfaIRdQ+9mAtuV82djyjOtuI?=
 =?us-ascii?Q?Ojemuh1aY5yyE43QHH+mxiUOOUPo0DoGSFKqgwpW7gKhmq/oxY0439hzM2mF?=
 =?us-ascii?Q?s3TJCO4PCcrP+Q0Bsm+MJGSXF5N9hdcZT3AcA0uwFCX3zo1Ur2YXoqnzDbNO?=
 =?us-ascii?Q?/bo/EsPNruRZMD9ED8SFtxuEsGcMcnGxDCUN8dJFaX8UL7qjQZU4t/Rcb5SH?=
 =?us-ascii?Q?o3sbIVYq0iPn2VqObcBsisiCc816lojzu/OqJuwetZgYuYuxOJ6/kRcGGJlb?=
 =?us-ascii?Q?mols7gfSk+Fji4Y3feSluMyJEntxj0X3FabtuH2hD8A1AS9SLoN6nLdzYg6s?=
 =?us-ascii?Q?ulpDniJQ2pbo5U1zC3C3SPNzZtU1Dn8YZCb5ffmZErDKS+I5DHT2E0kiZwNX?=
 =?us-ascii?Q?mRSGnOy2aFM4T4Ed3+y/jwqF22j0svQYzcN66HFtbAhmPC3yq5Et9Q/i4Cyr?=
 =?us-ascii?Q?TmxKkIG1l3+WWl+N3jUt503euGO1VG8jn1mjTldCkZOAg9928YslR9bnicR5?=
 =?us-ascii?Q?bR9zs6856RDMPglz7hQ3nXmb5B/r1MUcbyBshBJOf6HcsCFab6Dc/InbkdwV?=
 =?us-ascii?Q?TRCGAzOk70hYlMXhSbKPiumkrdaYYyEBc6rQXOBGXxsFPD9g6R+2E94DCnnB?=
 =?us-ascii?Q?Ur7ay3yKH3MWMZTv1+wRpDqcmGIMrlqPZTxorATC/S+ZiqnqYmaPC+NULR6L?=
 =?us-ascii?Q?V6Jt1oqtgaGyZoPrNODDTwp+aseDk7+SvwyEdqCDaIy3us4u4HIBdSCiuo8I?=
 =?us-ascii?Q?p2k6LgGonKHjEPq+k4ZLly7tnf3lx+aPNYW0ZvUAJhefhXx4CICb7rgoJwry?=
 =?us-ascii?Q?zQ8p6tlUfAtCplfuTGPifjfAAjDu6QFLgaD81q1HCKGzxA61Hyy0itUFyg2A?=
 =?us-ascii?Q?YxsG3Q6CY/s730nbpw6KrCPXJsPkVBEfxWyBF41xcfBtmMGOOVY0VRPlSpva?=
 =?us-ascii?Q?nFLkCn2BYC5I4rdsXR/hzkA6jXrBR7y4z3yd1ga/gEmtWIm2s5UK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f62887c2-628c-4b12-814f-08df5a79051a
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:59:53.6259
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cpPwVUXaIBbRy+snbCfwWrQiNvndjjnxMlsMQ0Q99wK9KDs0dvu5g5B1kQnGYqyRDMnKJIghixwTYz/q0pgi6iM/JbKr/gVHAAwY5Q2hQ2kGrikBWDjqCKWemP636qwF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8540

From: Clark Wang <xiaoning.wang@nxp.com>

ENETC VFs do not have their own DT nodes, so enetc_get_phc_index()
currently skips the 'ptp-timer' phandle lookup for VFs and always falls
back to enetc_get_phc_index_by_pdev(), which only searches the VF's own
PCI domain and bus.

On platforms where a PF with VFs uses a shared PTP timer on a different
PCI domain/bus via the 'ptp-timer' property (such as ENETC 1 on i.MX952),
this causes the VF to fail to find the PHC and fall back to software TX
timestamping.

Use pci_physfn() to obtain the PF's device_node so VFs inherit the
'ptp-timer' phandle configured on their PF before falling back to the
PCI bus lookup.

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
Reviewed-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc_ethtool.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
index 7965dfd06f5f..dd0654683b09 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
@@ -1168,7 +1168,8 @@ static int enetc_get_phc_index_by_pdev(struct enetc_si *si)
 
 static int enetc_get_phc_index(struct enetc_si *si)
 {
-	struct device_node *np = si->pdev->dev.of_node;
+	struct pci_dev *pdev = pci_physfn(si->pdev);
+	struct device_node *np = pdev->dev.of_node;
 	struct device_node *timer_np;
 	int phc_index;
 
-- 
2.43.0

