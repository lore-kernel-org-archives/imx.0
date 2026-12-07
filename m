Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635697;
	b=HO5N3dghTEsV6X9IcYeJ/8nctVZJq0JLISV1LoqkczRU4sks0LBQwWLmQH3PjGoJg9mP
	 sqkvHii+MofHEhkY8bOQsPhRFYXVjd/5tMvopH6+RF1fIdmIY+rOZ0eTGFzoXlC4G6J+Z
	 5CF15yalsQ/L7Wc6qGt4Esz+HHeSiJCH2PxYvwgE/U5S22yX+pujXJy/HTS/TbTZaeCcF
	 ygABIb8RmdPxSGaIaZMARzgqZ9HkeEUSr+AKP1u7lY3K8rty86yKx9dbuNcrS/yyzQ2ao
	 oXgN7qC0UPlsbAKq90Lea+2q/Z94EuixHXJwIM/ZM6gIseCPqJnPX/WeePn1d9t6SKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635697;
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
	bh=zhdHWwD2xiUl1d+TWC91Lo7CA2V9Ltc9cwIx8QrhgH8=;
	b=t/PjVpQeop5nD+95HDJ3OhghRUfIiI+/HZh9QrjKO9xitys3aN4FNncTMaJCLjLvL/Zh
	 FvsARn6mZrx/A33v1tQlq1bvwrWZaZVyLXAm50v8ZsenI/OI0bwDC7SOtDcUwtB8GJvii
	 hIWMUaxGlmjy5ynwz1OVmVN1eq5xehnAHW+HeqbdNiK7+xhmCNGFNk9lWLyfODtNKnZvu
	 aCjCF9Dbz4LmJI6oC7i8Vv5ixEnh/7tpKaAJK034Pmdboi0W6kF4QWa2vPGNDqcoVThZD
	 wwT3MbgUd6BDVbsN6iRb31bm6o0GaYKkoSow5ENhgMKpAHFlOqvk0RwU79Ep8I7mRdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ufa0j1rg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.16
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011016.outbound.protection.outlook.com [52.101.70.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BE7606A336
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 09:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BE7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ufa0j1rg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NccnpSa9PWwy0U/ddNkgCRgb+OR8O2cIsdOcxCwYBbfpVzg0pZr5y7WpXI+ZODebaoV6BH2ESXhoJysJuQOC4BoOPIOT83VHubwZ+3Tpuvjr2roQgUowCB3LNtz+9dzW6VLB3vt+unW2Tpxk9psYL8Gzcv4idM2rU9LSiSP3LNz3kPAYTjRLEy2b5gmGwFVMHezfYC5XSDAcBDfU8QN0wWKA/zUzPMmNqDztQs9d/KLqpHkMIjcTkxeOGQLI+sh1y8iETQkhkWfaXTMPBhMxrHCaef7o8ccJwV2wNkAxcmWvf0/uVQEfJo47G47BUalgmjIILzbu85gQ6i7NwAjWpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zhdHWwD2xiUl1d+TWC91Lo7CA2V9Ltc9cwIx8QrhgH8=;
 b=qO4+ybXLxSn/dTcaoCq6O6bN6CDmAfbw9HOiRcS6buHIVwx8P3X/iK06ic7mHH50SEfBWnCsQCbmSIbwco2qOv4aaIlyiOHY6+qKZVqfEEoc7ePzpf9H2FboIWcombqhzOGpd9WC4lUsU4azo5MfsX5FcPoAFQAlAtMuNoYUyiD4UdzS3HtvxDOkyyspYaN1vCG3m3mKz+hrQCuEnPhnKbBnBigxaq5Ri+lZ3v8U3P4k+ztlTye7RYHhKJgxF3Xsi2r51FmC0zzsHut/TzjgydbPt30JNaswM41G2eyAJR7OgZNmi2rPyvT+aKksOoQQGVHQyBWiG1fcS5vEIH6IMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zhdHWwD2xiUl1d+TWC91Lo7CA2V9Ltc9cwIx8QrhgH8=;
 b=Ufa0j1rgm1TEoI800dOGlpzmgZNcFgdMtt8uitHLTF+/aTvwygyMEcKm2mOjOaZlhmBLeCAy+kpat/a7Eql2fgMmzexP1TG9Dy2BGm4Ca0R+leuJV6d7JHLpLb22FzDp10ziC02lxr4I6wBG4a6wFdsfAJqxL98oY16iu24qI++vPJhqN6rsNQ7wZau7VZN76Q20JhrzJineJ0x3NMLp8NwG7aEpnsosdHlWZA4sYLOg2+XnsvvvW8/NbNLrboV9618jQJ007edMn6uS7AJZF2FjcMfT/XOsKeYBhlIqSO6adlv27SJ45w2i/7gory2zhcZyAcMTQXPXIlSFI+XJIQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by AM9PR04MB7666.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 09:28:13 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd%7]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 09:28:13 +0000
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
Subject: [PATCH net-next V3 2/7] net: enetc: netc-blk-ctrl: factor out common link MII protocol helpers
Date: Mon,  7 Dec 2026 17:27:30 +0800
Message-ID: <20261207092735.3028324-3-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0162.apcprd02.prod.outlook.com
 (2603:1096:4:181::17) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|AM9PR04MB7666:EE_
X-MS-PublicTrafficType: Email
client-request-id: 663ba629-8d69-4bba-8ece-290acbffecd8
request-id: 8ace58a5-03de-4040-a819-08df54446a68
X-MS-Office365-Filtering-Correlation-Id: 8ace58a5-03de-4040-a819-08df54446a68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|23010399003|366016|1800799024|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|3023799007|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YX/ih9qRax6TjusMody0wa5FU7eTsvf+TLGVDIdhd0R0BfcIcHuog7rEcblOX5o9io0gp9TYqCGmz1l0nI/h4ffpqdPsIYd6ppsbY+kkAEhPS0QXr+N52UaK2WIW5/CeY/gA3Cl9XrXy8OXMlh5+Bh1rEY9UF6JdwHfvu+vKB4IdiqA5PFTd9U9bcuMr7z5/Gp+JHY+ciINbv+B9MznIa74q97u9kseRRUXREp3UFyhvpVZhqp6kXW+VsKO3ObS+U3I8MbyicToQ0g5SkFNYmw8wGddregJKSlCcdSXSuDkSBSMsZvQM9oRWlO8nETezbEmUh84zosDlzAv5bIFhXqdY1F71d96V1P31VZKXV3laMEA4YEIZlQKN1SKXDjkz7uRuQa8EqbxIbRryY1EytF9QEmANBUMCGft8cqadhXRXP4eIE4LgYjVENJvxcLWqjA8gqWjfn98sxnZsdfQOndVV30y3a/z4Hz/imqZADQho/x90Z+8gUoXtEvZq8jzH+ljx4tEOxU4ZfRZVopPd+MOeJKa4seTWZj61pLcpKaBZu6QQeJSJH5b1k7elPwa0PqJtrreYREXsLSwc3pvLFhljTEWeEG8TGRkAeOCeKaUetoj5SxxQlFGUQ0I+My4TapMlu/DSrVNJu80OtIEvHzvrZnX/+0wDP03R7/m5C58=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7AtXRidw6zRx8MIR3cD/XiUYugYSJvlEFjkivcuBI8+AYjRTCRInSY29QPhM?=
 =?us-ascii?Q?n0h+ziEOWm2VV/SL8XHBQOP7W8pgC34kh0MAZ0FTKTOnHcMnLftPFjS+6ASJ?=
 =?us-ascii?Q?AjdREoacIxx83YVMKw0Exea5uOJ856yt5k7EtEDSTLLlrMPbfxCJTpX7W2Nf?=
 =?us-ascii?Q?Mx5NYf5P6g57Z0r4hJG+LddQJpukpsy4xoqcuQJp+qQOTLsoOlbTe0eZvMsy?=
 =?us-ascii?Q?0vKF6ymsNa6z9dt6FT+ntdRr0zflBBzKNagvd22HuKVYTMi+pZPOWA0G7cf+?=
 =?us-ascii?Q?t7o1Pp5NOazgCfqFNiVXRtggHZ/Ouo0BUecBlB5IvAy4KIZKuymPmGY9/xPh?=
 =?us-ascii?Q?NakIAs5kexPVJz0H16V2nBFRtG+ROUSX4Ul4amzMmo9PIsQ2EBgD6FCIsfta?=
 =?us-ascii?Q?xb0/Y4yBAAi3xDg/yjS2fmWnyCpeYkVFdccplxRsfU5Qx75zd7I4vg7w2+8E?=
 =?us-ascii?Q?hoZbGtVgB3yTU6JzZ7EjACWsWTZmCHpT/ztE+wM4rQbnO6uQgw4tZ+osxI5m?=
 =?us-ascii?Q?p0hk0o3DwZqMLLhXOo6udIavmSVleBzg7pguwkhIMoeOCX2IElvUrIoSbuGb?=
 =?us-ascii?Q?4shmo6y87nspgcCGvljIzNyRRgadW5JVI4uw37HSS7QgMFcXs2IaYmR3bqsI?=
 =?us-ascii?Q?Wxt5QGKg6a3EuVQcehmNZfyeKcEySfHjzoUKcOxZ+YRf3wQUyPIZJwF9JWQD?=
 =?us-ascii?Q?6xWCeoIABdEi8GpsSkF+jpc2flY6OMD6V58Z6ucT5hVA8BPR77n7jos1V9kf?=
 =?us-ascii?Q?28g17CJk4rlZJqNbF5NgMk8n070CHwwJywgNgcYXMCdpXfWxjjjK2EhNV2Rh?=
 =?us-ascii?Q?+sCoTmoYrlaRuDTlcewV+u70pnZIiAsLH5Cp8l6ha6Cqgh5naBYRqISGcevW?=
 =?us-ascii?Q?UqOjWjrFQQ1TjvcwN8SEQrjXQx56zbeubaJQoEpax+BQWoJDVnQLJQodYxZv?=
 =?us-ascii?Q?wOOepQXPyQoTAxWOnP/HKu7w4QI/pkIH6zqG1ExyGhTtOyDGwefV4t/HA2br?=
 =?us-ascii?Q?kV6FmByZKL26dUnwQ6sEnUwkh1nJOagfpP0EGFjdvrkmmMc+CUFEeM2Mgz6B?=
 =?us-ascii?Q?tGcRtTlZvXojMKCMJ6CB3Mdiv0ejApqhwZiWBSfjQQI6NQt8F5yiTWmLuLTe?=
 =?us-ascii?Q?jHmL0eAoZLQcsdUnZaC3k/SopC6h4swhR6wtuupcc+qkpu/1RaZIMX9whZcD?=
 =?us-ascii?Q?x0E7IWyqUG6dAqE+nS7a12gp6UZGYOA/oJ/yMNs/c5zKtrlAMY4IOEX7K0wo?=
 =?us-ascii?Q?NNlu4WUcnCNp5W8ofrvMS4GfifE+y2UaW7H+4uP9QdW4yuhKhXW3zO48T+k4?=
 =?us-ascii?Q?ul4RtT12CyAAtaQwr0C4yUk7PZwtpIVzqTFzsoStnDYwdxUfqutpZgBa7CAU?=
 =?us-ascii?Q?gn+ZzmR1TUmpfjCEsMIg2tLFXkOefOiP6AjCfssbQFR1hDu8SLKshyeT9auF?=
 =?us-ascii?Q?AfxyWzvuYnhuVzAB5O1FHOHbvxdq3OJimLfvWImyX1eOmgyIWuavuNVhNqPy?=
 =?us-ascii?Q?DNa9IVWfAm8EkJOwZdI2S3IOfay58K7A5C4k59erRaoH4k6/KEnqVKr1frwt?=
 =?us-ascii?Q?VlCv8UoKgR2oixjdvcAzN9C7cDvZ0rUZADPJkFc1XgglkxRS6J/Wcg2bcq5k?=
 =?us-ascii?Q?wHGBksz4CRzOkrcP+a8Q4N70DJRajKu6+hQrGMzMsRbgvDcuJMH3VqXkmNZ4?=
 =?us-ascii?Q?Btxw2ry9P7UMR5txiLCzC630hTEOOuEtQRE84UFuio9NBlcYg4un65ZCfmwB?=
 =?us-ascii?Q?bV0t3lsyRm+ZXwk6pMGuinWB1jqY61059x6nPJUksSUbFqZCpSwW?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ace58a5-03de-4040-a819-08df54446a68
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:28:13.0630
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZKxEX48GOAjUlkGq2cWhB9rePBlfsu8r/jsRP+Cq9x3mD+60l8aZZx0QMcKjmRBgm2/L/n6E/9cxROOZXVAfmSbSDXHzdgOcllqq+jp8Qc4pQEHVh0IKMp6MuQbuMMlU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7666

From: Clark Wang <xiaoning.wang@nxp.com>

This prepares for adding i.MX952 NETC blocks control support without
duplicating the NETCMIX link configuration loop.

Refactor the NETCMIX link MII protocol configuration so that common logic
can be reused across platforms:
- Introduce struct netc_enetc_link and add a per-platform table to
  struct netc_devinfo mapping PCIe bus/devfn to NETC link IDs. On
  platforms without a switch, the link ID matches the ENETC ID. On
  i.MX94, the switch uses links 0 to 2, so ENETC link IDs start at 3.
- Add netc_of_get_link_id() to replace platform-specific bus/devfn to
  link ID switches in both i.MX95 and i.MX94.
- Add netc_of_get_link_mii_protocol() to share the 'phy-mode' to MII
  protocol parsing between imx94_link_config() and the IMX95-style
  NETCMIX configuration path.
- Factor out imx95_netcmix_get_mii_prot() from imx95_netcmix_init().

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
---
 .../ethernet/freescale/enetc/netc_blk_ctrl.c  | 162 +++++++++++-------
 1 file changed, 98 insertions(+), 64 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
index 658fab31e9ed..4020bd0f6edd 100644
--- a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
+++ b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
@@ -32,12 +32,11 @@
 #define  IO_VAR(port, var)		(((var) & 0xf) << ((port) << 2))
 
 #define IMX95_CFG_LINK_MII_PROT		0x4
-#define CFG_LINK_MII_PORT_0		GENMASK(3, 0)
-#define CFG_LINK_MII_PORT_1		GENMASK(7, 4)
 #define  MII_PROT_MII			0x0
 #define  MII_PROT_RMII			0x1
 #define  MII_PROT_RGMII			0x2
 #define  MII_PROT_SERIAL		0x3
+#define  MII_PROT_MASK(port)		(GENMASK(3, 0) << ((port) << 2))
 #define  MII_PROT(port, prot)		(((prot) & 0xf) << ((port) << 2))
 
 #define IMX95_CFG_LINK_PCS_PROT(a)	(0x8 + (a) * 4)
@@ -85,9 +84,10 @@
 #define IMX94_TIMER0_BUS_DEVFN		0x1
 #define IMX94_TIMER1_BUS_DEVFN		0x101
 #define IMX94_TIMER2_BUS_DEVFN		0x181
-#define IMX94_ENETC0_LINK		3
-#define IMX94_ENETC1_LINK		4
-#define IMX94_ENETC2_LINK		5
+
+#define NETC_ENETC_LINK(a)		(a)
+/* On i.MX94, links 0 to 2 are switch ports. */
+#define IMX94_ENETC_LINK(a)		(3 + (a))
 
 #define NETC_ENETC_ID(a)		(a)
 #define NETC_TIMER_ID(a)		(a)
@@ -95,8 +95,15 @@
 /* Flags for different platforms */
 #define NETC_HAS_NETCMIX		BIT(0)
 
+struct netc_enetc_link {
+	u32 bus_devfn;
+	u8 link_id;
+};
+
 struct netc_devinfo {
 	u32 flags;
+	const struct netc_enetc_link *links;
+	unsigned int num_links;
 	int (*netcmix_init)(struct platform_device *pdev);
 	int (*ierb_init)(struct platform_device *pdev);
 };
@@ -156,18 +163,44 @@ static int netc_get_link_mii_protocol(phy_interface_t interface)
 	}
 }
 
-static int imx95_netcmix_init(struct platform_device *pdev)
+static int netc_of_get_link_mii_protocol(struct device_node *np)
 {
-	struct netc_blk_ctrl *priv = platform_get_drvdata(pdev);
-	struct device_node *np = pdev->dev.of_node;
 	phy_interface_t interface;
-	int bus_devfn, mii_proto;
-	u32 val;
-	int err;
 
-	/* Default setting of MII protocol */
-	val = MII_PROT(0, MII_PROT_RGMII) | MII_PROT(1, MII_PROT_RGMII) |
-	      MII_PROT(2, MII_PROT_SERIAL);
+	/* The node may be disabled and does not have a 'phy-mode'
+	 * or 'phy-connection-type' property.
+	 */
+	if (of_get_phy_mode(np, &interface))
+		return -ENODEV;
+
+	return netc_get_link_mii_protocol(interface);
+}
+
+static int netc_of_get_link_id(struct netc_blk_ctrl *priv,
+			       struct device_node *np)
+{
+	const struct netc_devinfo *devinfo = priv->devinfo;
+	unsigned int i;
+	int bus_devfn;
+
+	bus_devfn = netc_of_pci_get_bus_devfn(np);
+	if (bus_devfn < 0)
+		return bus_devfn;
+
+	for (i = 0; i < devinfo->num_links; i++) {
+		if (devinfo->links[i].bus_devfn == bus_devfn)
+			return devinfo->links[i].link_id;
+	}
+
+	return -EINVAL;
+}
+
+static int imx95_netcmix_get_mii_prot(struct netc_blk_ctrl *priv, u32 *val,
+				      u32 fixed_links_mask)
+{
+	struct device_node *np = priv->pdev->dev.of_node;
+	int link_id, mii_proto;
+	u32 reg = *val;
 
 	/* Update the link MII protocol through parsing phy-mode */
 	for_each_available_child_of_node_scoped(np, child) {
@@ -175,36 +208,43 @@ static int imx95_netcmix_init(struct platform_device *pdev)
 			if (!of_device_is_compatible(gchild, "pci1131,e101"))
 				continue;
 
-			bus_devfn = netc_of_pci_get_bus_devfn(gchild);
-			if (bus_devfn < 0)
-				return -EINVAL;
+			link_id = netc_of_get_link_id(priv, gchild);
+			if (link_id < 0)
+				return link_id;
 
-			if (bus_devfn == IMX95_ENETC2_BUS_DEVFN)
+			if (fixed_links_mask & BIT(link_id))
 				continue;
 
-			err = of_get_phy_mode(gchild, &interface);
-			if (err)
+			mii_proto = netc_of_get_link_mii_protocol(gchild);
+			if (mii_proto == -ENODEV)
 				continue;
-
-			mii_proto = netc_get_link_mii_protocol(interface);
 			if (mii_proto < 0)
-				return -EINVAL;
+				return mii_proto;
 
-			switch (bus_devfn) {
-			case IMX95_ENETC0_BUS_DEVFN:
-				val = u32_replace_bits(val, mii_proto,
-						       CFG_LINK_MII_PORT_0);
-				break;
-			case IMX95_ENETC1_BUS_DEVFN:
-				val = u32_replace_bits(val, mii_proto,
-						       CFG_LINK_MII_PORT_1);
-				break;
-			default:
-				return -EINVAL;
-			}
+			reg &= ~MII_PROT_MASK(link_id);
+			reg |= MII_PROT(link_id, mii_proto);
 		}
 	}
 
+	*val = reg;
+
+	return 0;
+}
+
+static int imx95_netcmix_init(struct platform_device *pdev)
+{
+	struct netc_blk_ctrl *priv = platform_get_drvdata(pdev);
+	u32 val;
+	int err;
+
+	/* Default setting of MII protocol */
+	val = MII_PROT(0, MII_PROT_RGMII) | MII_PROT(1, MII_PROT_RGMII) |
+	      MII_PROT(2, MII_PROT_SERIAL);
+
+	err = imx95_netcmix_get_mii_prot(priv, &val, BIT(NETC_ENETC_LINK(2)));
+	if (err)
+		return err;
+
 	/* Configure Link I/O variant */
 	netc_reg_write(priv->netcmix, IMX95_CFG_LINK_IO_VAR,
 		       IO_VAR(2, IO_VAR_16FF_16G_SERDES));
@@ -216,37 +256,15 @@ static int imx95_netcmix_init(struct platform_device *pdev)
 	return 0;
 }
 
-static int imx94_enetc_get_link_id(struct device_node *np)
-{
-	int bus_devfn = netc_of_pci_get_bus_devfn(np);
-
-	/* Parse ENETC link number */
-	switch (bus_devfn) {
-	case IMX94_ENETC0_BUS_DEVFN:
-		return IMX94_ENETC0_LINK;
-	case IMX94_ENETC1_BUS_DEVFN:
-		return IMX94_ENETC1_LINK;
-	case IMX94_ENETC2_BUS_DEVFN:
-		return IMX94_ENETC2_LINK;
-	default:
-		return -EINVAL;
-	}
-}
-
 static int imx94_link_config(struct netc_blk_ctrl *priv,
 			     struct device_node *np, int link_id)
 {
-	phy_interface_t interface;
 	int mii_proto;
 	u32 val;
 
-	/* The node may be disabled and does not have a 'phy-mode'
-	 * or 'phy-connection-type' property.
-	 */
-	if (of_get_phy_mode(np, &interface))
+	mii_proto = netc_of_get_link_mii_protocol(np);
+	if (mii_proto == -ENODEV)
 		return 0;
-
-	mii_proto = netc_get_link_mii_protocol(interface);
 	if (mii_proto < 0)
 		return mii_proto;
 
@@ -264,12 +282,12 @@ static int imx94_enetc_link_config(struct netc_blk_ctrl *priv,
 				   struct device_node *np,
 				   bool *enetc0_en)
 {
-	int link_id = imx94_enetc_get_link_id(np);
+	int link_id = netc_of_get_link_id(priv, np);
 
 	if (link_id < 0)
 		return link_id;
 
-	if (link_id == IMX94_ENETC0_LINK && of_device_is_available(np))
+	if (link_id == IMX94_ENETC_LINK(0) && of_device_is_available(np))
 		*enetc0_en = true;
 
 	return imx94_link_config(priv, np, link_id);
@@ -660,15 +678,15 @@ static int imx94_enetc_mdio_phyaddr_config(struct netc_blk_ctrl *priv,
 
 	switch (bus_devfn) {
 	case IMX94_ENETC0_BUS_DEVFN:
-		netc_reg_write(priv->ierb, IERB_LBCR(IMX94_ENETC0_LINK),
+		netc_reg_write(priv->ierb, IERB_LBCR(IMX94_ENETC_LINK(0)),
 			       LBCR_MDIO_PHYAD_PRTAD(addr));
 		break;
 	case IMX94_ENETC1_BUS_DEVFN:
-		netc_reg_write(priv->ierb, IERB_LBCR(IMX94_ENETC1_LINK),
+		netc_reg_write(priv->ierb, IERB_LBCR(IMX94_ENETC_LINK(1)),
 			       LBCR_MDIO_PHYAD_PRTAD(addr));
 		break;
 	case IMX94_ENETC2_BUS_DEVFN:
-		netc_reg_write(priv->ierb, IERB_LBCR(IMX94_ENETC2_LINK),
+		netc_reg_write(priv->ierb, IERB_LBCR(IMX94_ENETC_LINK(2)),
 			       LBCR_MDIO_PHYAD_PRTAD(addr));
 		break;
 	default:
@@ -870,14 +888,30 @@ static int netc_prb_check_error(struct netc_blk_ctrl *priv)
 	return 0;
 }
 
+static const struct netc_enetc_link imx95_links[] = {
+	{ IMX95_ENETC0_BUS_DEVFN, NETC_ENETC_LINK(0) },
+	{ IMX95_ENETC1_BUS_DEVFN, NETC_ENETC_LINK(1) },
+	{ IMX95_ENETC2_BUS_DEVFN, NETC_ENETC_LINK(2) },
+};
+
+static const struct netc_enetc_link imx94_links[] = {
+	{ IMX94_ENETC0_BUS_DEVFN, IMX94_ENETC_LINK(0) },
+	{ IMX94_ENETC1_BUS_DEVFN, IMX94_ENETC_LINK(1) },
+	{ IMX94_ENETC2_BUS_DEVFN, IMX94_ENETC_LINK(2) },
+};
+
 static const struct netc_devinfo imx95_devinfo = {
 	.flags = NETC_HAS_NETCMIX,
+	.links = imx95_links,
+	.num_links = ARRAY_SIZE(imx95_links),
 	.netcmix_init = imx95_netcmix_init,
 	.ierb_init = imx95_ierb_init,
 };
 
 static const struct netc_devinfo imx94_devinfo = {
 	.flags = NETC_HAS_NETCMIX,
+	.links = imx94_links,
+	.num_links = ARRAY_SIZE(imx94_links),
 	.netcmix_init = imx94_netcmix_init,
 	.ierb_init = imx94_ierb_init,
 };
-- 
2.43.0

