Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635704;
	b=DVdIn8PZEcUuZW/FHDJBVvoDPJ+/imqQ3HA+40lGW0C74+NZjKRvDcgs/0aH/hNkWlDo
	 qXCJG4WgZp8xulPnbh5Xc6uaMGhZMMqE4t+x2+bfGa68FBXx/EJ5Q6J/jLHJyy4LP5Rf7
	 /QkRMyh0AC8WEwSCl7oN5vTzdgM+7fJgRwIYoPh2EM7EQ+vw9NsjLUgVumh28/ed5d2wU
	 FxvZTUgw+fRAoxhTQapR7C2cX1Jybk7JOudhRaSDxEKe7YX/GUQhNhVcBBp5/D0TEVJ+W
	 AjW1Rzii/8+plaftdZPl8Ih5ol107wRgCAIIVGwFpLRVqwzsUKsLAOz21IylgJQKgrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635704;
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
	bh=6bRnEBC5IYsYlL+6bRrsZEBawIex/88zpyjaq094dtU=;
	b=p4/BTsbHBHumF7zTpwxzYGjp3z3zP6inKZ9iQK+tlgZ0YCl/E3Of6PenD3HDxr5T6p+t
	 1JGElsmdckpJuiIeZ9Bfe/FWj0Aeq56agYHuood7vmIdJzJmEXqzcKALaHym1BC54NOnl
	 LTKB5Ox6iYuMeQ7oFlg8DWiIDwQ4/rgpaZxSVdwb2QhafMOoqkDdQCgbuEo4m1DAFQuHk
	 /v07+ELEBq14wlzJ9PqxpkcfFE6C0a0DZ+oTrw9UJ5U4A+aZaVF7pZLuqpRhM+M7RF8Ar
	 sMlASTXu4uyw4WoSFRWp/96Hh84StTkuVy5vDZsxc/bW1/bF+UmP6j1bKFLp7DIhx4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=C0JilxPX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.36
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013036.outbound.protection.outlook.com [52.101.83.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F781606A321
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 09:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F781606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=C0JilxPX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q4ERDsesvLrnlEN04W6lUoYUd6KSFueWa8icjZD1f7QIF5/VfNpzmyVVD1WM+x3ynopl4vvefYbrt9Gg/SST+R1+fL2QIaa2Pu0RYfDw7A+VYn1HyZR38I0m0DB9o4YfyIIpDGAQjFbMhzCjmDABmN1cQmekeB0rLcviLO9OQld1KzXT4Xd0ZIi+5GdSMYdObsaIJE0frxwzwUBdLdZqz7E4u1zcOEI8gEifDTdnYBfCCLOI5DX/azv+lmwm6sRUE4UbuOPUcmMB1P2nNICkxbJo8Dy4NU07pQseq57IlOQtqhf2juZxuDMEHy4QEtRjCV+4MrM2gZtHgYW7rUozow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6bRnEBC5IYsYlL+6bRrsZEBawIex/88zpyjaq094dtU=;
 b=Z4dbwbE1bbVNA/tjlfeyzsxXaRO+/oyn5xxIDjl5x5masLi/o840H2zdutFpLJ0q/Ky2uuumYOsh1h5uZKSCnq6DJETbrdZCWec3CS8qpa+rIoyH+d2mZP8/+hw3GteaGSmPfn3NZZ2n3S7Q8DMrWyMFDMzJBVahzZpNVWEjASt/Vxmi7CZ4ObvSKVYbja6fDeIBQ5cW8fou8JWqhXHoPu8l3vogLiI5rmQErHwSn1HImprKhscf2Ad/Lgym+yKQi4IoHPe9QV5ef2u/X3v9+onPBeCucH6DH8HlJF28JbX+3fELAOUtNCkQpKhpooHdT9yCTutaIo7OX/suZl+JLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6bRnEBC5IYsYlL+6bRrsZEBawIex/88zpyjaq094dtU=;
 b=C0JilxPX1kFEjN5UE5FuddcP6r2mgRkWJi4FpkhF3UcnXOj8GYVi+MBZK/RyAbY8r/4kdpMhe6ooJn6sPAOmIq7dnaXBFi25etOKD8ZpK0L6gUADlQMUBRAGdCHbVG+jiDGLrwdHRo7ecEtxipv87BtY6KPxM7aJRX5elZ2yG2a+3KUJdZeRYRsM23GpADalkGUhahe65Ku/gh0Dp2pPlgyFOwUMjAlUtGoGQ2a0SshpPOqTsJAwJKS1/liYooOwti81Q2J6BOJVESIaePrhIDpgrskpRLhptXDywmPOOWn4oZfLh+S9TzPMTuleAVrtxi7PF0Ip8WXfkuItXWRz9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by GV1PR04MB10967.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 09:28:19 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd%7]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 09:28:19 +0000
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
Subject: [PATCH net-next V3 3/7] net: enetc: netc-blk-ctrl: share ENETC port MDIO PHY address config
Date: Mon,  7 Dec 2026 17:27:31 +0800
Message-ID: <20261207092735.3028324-4-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0049.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::13) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|GV1PR04MB10967:EE_
X-MS-PublicTrafficType: Email
client-request-id: fd1cb391-57d5-40ad-8633-d6ffc501c95c
request-id: d8e8dd5e-fa05-4f0c-5522-08df54446e20
X-MS-Office365-Filtering-Correlation-Id: d8e8dd5e-fa05-4f0c-5522-08df54446e20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|19092799006|23010399003|366016|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jOcbhRVwE4vZ7az3vDDHqQ1YJgDNPy0p4L/eCX2KQzSir3ISmshMNwS+NkINuEIne5fbGW0lA5UwcJJK7WsL6NEMQCGBq+CChSH2e2BZzW1gPhmcC9j8IY126LpLoCDn8Lhz+x4R0oNPL/Hqh0qO53RVq7BDVyGCW9F4/n6HMpkvkROgq5P7WZmEFg5Y4Pw1dw59y4Q72wh073rkofEXE7qJ1Aam9vtyt3eKP+gBgUKodg6qWwxhOdmCgMsHxE2Nk98EoDgm+1Oz6qAOAxQZH9dUWDJPrsdogJ8UqKyEksB/f9P1gX+/Zkl68v2whMjwYgzj1BtcgPcDLHEg+8Ppm8tBpU893U1dsB/dvDCjJgciJn3qF/D1MynOlBiInqwBQsPqWGWMkqfyQpB/958V14MUzxXfSrpt4gwk3FsH7YU7UvHfc1CtPkR0VVicWmAllGzNkiuSMV0Lyf0xNZ50jZl/sSWdqJR0As/BCajHo9L8+5zV5qJ5fXAqXJXICJYQACXQlw9j05FUyy/9dnUw++KNHxf5bTlBV9elxs2J1pmDU3x3yZQYcJpkEv66YqdLL7u9cvf8lgG4hkUOPfpFvAzdrqYaK+/ZBBr4dUAZ9pxHVNacjovQHUOnuvfp52R5tFdAu93DA9x5AqES86quxwBM7TUIjYhlDiii+pVALrY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(19092799006)(23010399003)(366016)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1cdv0GqQ1T1ojW7mvgiAYBg+I+cBEA+wy0xNToGi576agXaPkicDYKDxFCi6?=
 =?us-ascii?Q?oIR2y5TDukvr2O3JpOA8wKJCFnitpBslrSah3c5t9otvr00BcHDqvblIMYJ4?=
 =?us-ascii?Q?R/x5OfQUv5qBGJPHlM4PJj02+mL9ulyphI6wH+rRL42vITmIJNqbw3Mu4E2/?=
 =?us-ascii?Q?dzb+/mypDok4svtYwpysLQ20ADlS3VhnOqn5rWeHAuGutCuToPZx0B9AZDoy?=
 =?us-ascii?Q?pZ0C0sCnxrldY1QoXPkbfoh10UeOavHv2oW25A02VutNvsRq1z6HcWXL6BNY?=
 =?us-ascii?Q?7q2UhhorjvFm7/EcZ9R1M8K8p9JuYLk8qFNH86uy930MevNPaJuer7HoWFDW?=
 =?us-ascii?Q?cUBLFmmBUY/HBXRKFZvWCaGJ4YFcseVcV9tfd+jtcUtTR0+bYrj1r1fv+A23?=
 =?us-ascii?Q?1374SfZfVXuB2SM5cAyECM8eIJ4B1opGKLKlEX+VNdAMETOg6xS/sNBmZy5m?=
 =?us-ascii?Q?u2KqJ2UfdfBe2FtCzI1Y8rnN0+S/aAQg9ECs7mqGSmrHY0FC5cK533Rx9yUI?=
 =?us-ascii?Q?ASlaRJ/T4JbEKEbyUGqYQxzm5/yHjjgF7THctBZPKKps4lWcX8xLa5f/827z?=
 =?us-ascii?Q?ZcC7Vot3EkT8vXrNBzUKdS9qiTVI0wM3qEO/hJOrdPNrf4En2jLwHDIF4NLV?=
 =?us-ascii?Q?yujEGFAtqfR8Ft8xNUicWfnEFt+Slb3LObPTtvufRXJnN5TsQ6+o64xVmTnw?=
 =?us-ascii?Q?M3YbBZdsRZgOiQX7KArJsnQsri2obCVqN44qI40xCDv3yumx80YZEtzdeRuE?=
 =?us-ascii?Q?j2nh+efgxBHyuUuqtSV3puwvnbrVAyXFmu9y6fmEeWuVsfT9hcFOs1nKbVjN?=
 =?us-ascii?Q?v4SaxmrL5qBajRYJMHfVofae/FjJTxqTm2tTxxY3HFbabLXVvhnMz3o/Y/Ht?=
 =?us-ascii?Q?bdakArkk7t6RwpQQTRtzCMwYn6tuwq+EQ+gbNbQRn4Sa9UOHn+5YU9k5sTxi?=
 =?us-ascii?Q?n8albrT+BXKQ9T0BjYOISHpTFPP1EJRDoXQvOsFRu6bZ/NMX0MVB1B8UngwA?=
 =?us-ascii?Q?s6Ka+MTVvmmBbZ9VHxXbZynN9hH3RYCVy2t7WQeq3U6xIGX3BGeJOVJULFs/?=
 =?us-ascii?Q?gqR954ikBSjX+2+EIbvwodS4MD3dJuqNLOfv1v2jGOIRJMajb6kz8jIXUKxy?=
 =?us-ascii?Q?4KSrjYhtw1OyQFilvITWKifLD2+3wPXlh8kCHUA+wMijOCrVIWUiYkpvLHSq?=
 =?us-ascii?Q?oViEmCEzPqddMpjMHs5APsUDVMqjMOWlRViqgdmybjGW45ZOFqppvVI3pW1v?=
 =?us-ascii?Q?X0lg/cT8EUncxGj4o78fiH9wzdH8lJH5M/ofBpGAMpm5ggKgXGQTAZSgX+5j?=
 =?us-ascii?Q?ClP207h4elj53SFpJrmpOMtrcz6RdMHoN0SyXV4pSLzgdxMVb6VVDj6l+oOx?=
 =?us-ascii?Q?FRWNXi3qjNIxT/D0ZTktv5bXlWFaB1zOdMEsXlRH0rvMwncozkJrd5/1GMuY?=
 =?us-ascii?Q?Irx900FUyTza7njCIUBHLNexjNH86h5s2hhajKs78DbdgIVAU0ucd7x9kxon?=
 =?us-ascii?Q?SP7b2gpBJIOXzL+buWBPudNMG0gS9qmLNfKrA4JK4849MNXbL664UGMnfDPJ?=
 =?us-ascii?Q?qIaxPR0+CJqnIu1ffNZMSklLyOkAQ2AwEQYSTZ27EDG3AGhT3MJ8nA87pPHW?=
 =?us-ascii?Q?UZotIPm86cRaaOx9LY+zChzTI9/4y016ueB4XJDhYhRy5+oIFS50xl15UBTV?=
 =?us-ascii?Q?5m4GRAx0r16vGUWht/0RnaT0k2MY63JEdnf3uYMpOZ15Hv19sisj4fQXgAqj?=
 =?us-ascii?Q?t5GpIeajM7kFEfaO7/JrM4XQ98QD4w95LSwPwB7Iiul7T1Xu8nhi?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8e8dd5e-fa05-4f0c-5522-08df54446e20
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:28:19.2912
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 84edn8EhkRfsI3ACTznieS/cZCRwwOIr5FQ4QmR4MUq/FOC04sGxuOn5/A3864TmwGsIt8njxlITmiZGE6zCdC68aZPYKWfgMX+iRDdNbP/mrd2JqmniDbwdJ93WmxmP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10967

From: Clark Wang <xiaoning.wang@nxp.com>

Both i.MX95 and i.MX94 duplicate the same logic to parse an ENETC node's
port MDIO PHY address, validate it against the central EMDIO PHY mask, and
program IERB_LBCR[MDIO_PHYAD_PRTAD] using a platform-specific bus/devfn
switch.

Factor out netc_enetc_mdio_phyaddr_config() using netc_of_get_link_id() to
map an ENETC node to its link ID, and add
netc_ierb_enetc_mdio_phyaddr_config() to walk ENETC nodes for platforms
that only need ENETC port MDIO PHY address setup in IERB.

This prepares for i.MX952 support, which also needs port MDIO PHY address
configuration in IERB.

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
---
 .../ethernet/freescale/enetc/netc_blk_ctrl.c  | 131 ++++++------------
 1 file changed, 42 insertions(+), 89 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
index 4020bd0f6edd..12476f7ddf41 100644
--- a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
+++ b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
@@ -480,13 +480,47 @@ static int netc_get_emdio_phy_mask(struct device_node *np, u32 *phy_mask)
 	return 0;
 }
 
-static int imx95_enetc_mdio_phyaddr_config(struct platform_device *pdev)
+static int netc_enetc_mdio_phyaddr_config(struct netc_blk_ctrl *priv,
+					  struct device_node *np,
+					  u32 phy_mask)
+{
+	struct device *dev = &priv->pdev->dev;
+	int link_id, addr;
+
+	link_id = netc_of_get_link_id(priv, np);
+	if (link_id < 0) {
+		dev_err(dev, "Failed to get link ID\n");
+		return link_id;
+	}
+
+	addr = netc_get_phy_addr(np);
+	if (addr < 0) {
+		if (addr == -ENODEV)
+			return 0;
+
+		dev_err(dev, "Failed to get PHY address\n");
+		return addr;
+	}
+
+	if (phy_mask & BIT(addr)) {
+		dev_err(dev,
+			"Find same PHY address in EMDIO and ENETC node\n");
+		return -EINVAL;
+	}
+
+	netc_reg_write(priv->ierb, IERB_LBCR(link_id),
+		       LBCR_MDIO_PHYAD_PRTAD(addr));
+
+	return 0;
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
@@ -503,43 +537,10 @@ static int imx95_enetc_mdio_phyaddr_config(struct platform_device *pdev)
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
 
@@ -573,7 +574,7 @@ static int imx95_ierb_init(struct platform_device *pdev)
 	/* NETC TIMER */
 	netc_reg_write(priv->ierb, IERB_T0FAUXR, 7);
 
-	return imx95_enetc_mdio_phyaddr_config(pdev);
+	return netc_ierb_enetc_mdio_phyaddr_config(pdev);
 }
 
 static int imx94_get_enetc_id(struct device_node *np)
@@ -648,54 +649,6 @@ static int imx94_enetc_update_tid(struct netc_blk_ctrl *priv,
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
@@ -706,7 +659,7 @@ static int imx94_ierb_enetc_init(struct netc_blk_ctrl *priv,
 	if (err)
 		return err;
 
-	return imx94_enetc_mdio_phyaddr_config(priv, np, phy_mask);
+	return netc_enetc_mdio_phyaddr_config(priv, np, phy_mask);
 }
 
 static int imx94_switch_mdio_phyaddr_config(struct netc_blk_ctrl *priv,
-- 
2.43.0

