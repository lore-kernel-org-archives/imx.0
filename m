Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797318041;
	b=ejCgXYv5VnR2PzOJLO+r28cqVqJSj6VYbHFC5YzCtCeSna3B/TziDwQUDnAThkkgx8yS
	 M78uaFnd3H3GCBQrU5zUfhSlwDj2za3rAr2RZIfqqSr/5V9HoV88ckEGVOHQdxeYDb5Qb
	 L5ezikPg/DjPKEtpyaFCBXZw+scjnb24Hz7TCF1tDot2F8nN8+2wzSWyxDC1DaHWVzPGg
	 8gZPfbgIV6aLC50/83KRRHRHai2jc9jw87f3KuMkmIxDsziYFaKh66t9OY1l9GfXC9gUN
	 Ss9L7skk0HasN8kJ7nlC9IfopccL3NRdKkL0z6DKp+HrfcBpQRHlolHjYtseBaVCfNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318041;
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
	bh=HOc+rpVSqCD6PuinUPgacbqU/oqYN9FjZgenSJHAtvc=;
	b=ft2Qn5JdBC1VFRoJ2k3fTuLHBM1fHu3EOY7hRy5TxQjTaVqzJQFr0tvFjqrTaIC/a2hv
	 lDemDeeXcRGYY5NvsJzXSHD4JfvIghr5qmgDjsqn2TUMffkaTdEWtbgzTxbDiZE9aFTxR
	 iPHtfrjGF8+u74tsBpSXmEL47uSwi7QgqmRf6E7iS+lQsh+L8JD4TL3UT9uspTcILOkc3
	 l3VHUHhXclKGc5bfyJiIQ0mtJFO9Xa3CdFLKMe4aY+EOzjNQHJ8HAjLwxhFbPyUClSKu6
	 EOXR3zyQRvCnIeRiOpsKPcRt0JzuMJkQjjGGfipG9X3oFcYnuGvvipMCj20kmshAN5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qjq+C4k9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.38
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013038.outbound.protection.outlook.com [52.101.72.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D47606A693
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 07:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D47606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qjq+C4k9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ILgfX+nNjcoZVxytBTskigSgxNEEkW6QoqxJ7QXDa/2hRnyvtPmQ3tzhVJfb8FxS2RA8d7IjKBnwtrt9tIk3RLYyPP0FKRbFEglWrS8pvPMQUYui51bGHyXG1fj5ebadmflrEmHmHdcNZK+0JHgd8CbMrUv9XqKIjDZSeB3wly+i6F2shkJsN0qUQnS3jRzbp+zEyEqxmCGKYQD/5s534cqNBtVjgjiN1uCgdRm7G/R6o1zN2tNT0P1FWMir5XusKEFGFwotpgbvMUQLdF2gowIRJ6rmlHeLOhj33ZZgQ8Pr1lgrpJPu9Ba02TcGePZmOBGM15UiiI+9CjDK3IK+Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HOc+rpVSqCD6PuinUPgacbqU/oqYN9FjZgenSJHAtvc=;
 b=C7kuhsTvniCUAUHBTHlf7C7Q4dt54bS7DjOP6bixpZYB1mPx+60a5PQxBOZgqqMqG90xLStcnQoL9gLQFTWXh4zdVZdj2WL+mYSXWArXMKYGVZK6KfVbOZAwGEur8YfqSyiQHP0pQz1q/G7XNjqzyvUi04fcjBhJhBNI1r8OH8qdAsKKIRzMrbqukMOlCSePLUwco0xskYLzynAmSNNAHgbeOKbiZuE4O22BFxexFVdd6vfFYzsAcvfb5QMm6QM6fXhN/naibbpg256WhK/CWWpHtRMw+Znjqhizg6rG8dDooebK37c7GorYaz0ewvH0I9KXho+9Vub0r04oYvDukQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HOc+rpVSqCD6PuinUPgacbqU/oqYN9FjZgenSJHAtvc=;
 b=qjq+C4k9Nuau1O5vGWzoogjIhfXj0X0Baiw8njnkypI23K2BdkKMMJXiix9gOAf7UD3jPrsQx4u8rRA2Xw853MTNwKx1GayHuNo/ALKObGK7NTw77X+i/cw9tsot7EqWtJVq7jYzJz3fpGggtkZYXGBDLK3Tr0k1GYXxYiVH5wDduLNvfxUZrGHFaEAtFcS3T3GsrdcT8OqGa0sjiug76DomVlxUWL0GUgsfa/1du034svWhssfU5GmltOaAIcWFMSSzhV2VtwwEhQncXplES5CfTgMFqIJ4xkPrJTd5VeBNU9myjiIic9phyAPX6MKF6cKm8yluAz7gdCxlx6B+Dg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by DBBPR04MB7787.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 07:00:35 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 07:00:35 +0000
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
Subject: [PATCH net-next V4 6/7] net: enetc: add i.MX952 ENETC support
Date: Tue, 15 Dec 2026 14:58:45 +0800
Message-ID: <20261215065846.3525103-7-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
References: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR02CA0004.apcprd02.prod.outlook.com
 (2603:1096:4:295::17) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|DBBPR04MB7787:EE_
X-MS-PublicTrafficType: Email
client-request-id: 83ef98a9-ab63-458b-b7c1-1269ddeee60d
request-id: b6b0c629-b1f3-4ea3-e9b2-08df5a790a58
X-MS-Office365-Filtering-Correlation-Id: b6b0c629-b1f3-4ea3-e9b2-08df5a790a58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|19092799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	zGRGEBkNTctXXIzMSvmydp5sEGUNzcRkn2jPQqz3rrJ2gO1PSN3Nd5ZDfKMikQRumkLnaUViU0q6uObWJynupb3kZ/D/kpygsGXuyWQXfDSkVvJPb9ZxhQdCOXk7VuRipWDexqim0mBdxIcBn4UiAl9e5U0OFsYqtmnnAPqVM0Wi6HmQeO/C4cWx3lwxTfDxZAgCgyB8bEV28c0xCL+rU1GKrtZJxLzgo9BtmA735OMiAww1fXVNaYA7mHLOqscGWiSB7O5CWqjhHqVw0AN9+GcCWIcPLL4WSS3RHKSAtQrpSRadvHQ2qHwiZKe+yBQRXLhM8OCoLV2WuUyaAUUksUvusae0X8j19Z7oXf4GfbwwHgm/ltNWAPy076IL9ySKgTNfPyEa5P3ddhfznioFlLNYp9p6dPasycktyfrRabfezHVpuurZBzal43EHf93XvHyonopOMLfqjuVhyfCQiqyXnkD/Bk4NeoLCQRbLOCc+PANDixfG37c3vQi6ZrNDUZlC9rK8e6zrmDiWsKGtFIGz6iJBO0JX+o762RLAHYGRi6NsLtl5ijY5r39J6zJ5HwcbRH8hJ/uBYqaEcv2ZjKZuaJrj1iUFznU8z2qVd5pTgouHYS/Z2/xPOPD4CxwQ+cyS6nWBBj4/af2ImLpni+mo4+fSaOXF7cZd0FbFde4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(19092799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1OBIaOB/RHs1yyox21SIJe614PvvX8IFPjA+eVC5PwO9kBj30SX3RB1dTC+R?=
 =?us-ascii?Q?vCN1Zu4HmnBqd/0r3JeTRFnnneVpvMw4eLi/kYfr34GKn77aST521so3SClO?=
 =?us-ascii?Q?8+UHNmsuHzL/t4+2rzQymzH2VVVjdKUXNVB4Ryk3oi4luaEBeTmUNHx+Cr1l?=
 =?us-ascii?Q?na5hlxkRvf0bmuTPNeO4HpDBwWy0FCb6rKD9P7wo7/sTPJP1iZ0Uwa7wOnvx?=
 =?us-ascii?Q?ClnKFiZB1J6CLMeDYZ8YQuVwMQ2LkrRehi2LUiFwvPutpO/Ku6DluFMQJACw?=
 =?us-ascii?Q?HIEwRSiFlOb3WOqX0TmP2EvCeNjI4WsIk6trMkf0aKDw6fE0udC9m6CLhbDE?=
 =?us-ascii?Q?96k6u8Up9wLe8BlwpW2GriuOh7mRxZHr5+EvpnV6gaI34NE8vrbptREyH2/4?=
 =?us-ascii?Q?Uzy1O2sS77+7RXEBTUVYKO9E6HYyxa0zG1wQbO2U/vWonnBznXuBhcwjKgea?=
 =?us-ascii?Q?1kENt/yvLAGytN2LO9brHwAXmv6UwpHLdDUAGNgLBiQ5TF3iwjROc4SeU35z?=
 =?us-ascii?Q?onJ7ZHSaXNb1+fobeihgo5nl5DvIutBHdukEtiWu7YYtA/+jnZ3xEBW7p/Eo?=
 =?us-ascii?Q?AsM6QaDHMGj5+VqoHibJZ4JCf5de1Ynn+b/el8xnRfi5cwiGljUmZcK6oEoE?=
 =?us-ascii?Q?P4epUEsjP+lu/T6+KMpH5Z0iHys3rgEr/ENhT0Z33HYLdJsBp+uKjfPBVvYc?=
 =?us-ascii?Q?KaVxIRJNmePExDUi8KIW3mjFXwa3WQ45RFWYdC8lvy2J7mHIHGZZxfXonWvs?=
 =?us-ascii?Q?ZXdeAE2WDp5gbdpW1kj5sgmMY1lJgf/5PBPIbLifo5vQmQcRkb/Zr/Gc19gK?=
 =?us-ascii?Q?ja2zOMDL9zz4klhPomU+MWDxexTslKNJU+VoxJBCeLUdXfy1zqxkHybIZkfc?=
 =?us-ascii?Q?4+hx3dMSFwlCRNcjjtpzAti6LQZOpMhL5crvmPzaESiGI9/tjsBh1ECzrpqb?=
 =?us-ascii?Q?5Jh2B0RhaB4B38gJsJzv/9SaqiEEUgJzaVwPa0sjXxeEbqK/VwwckzHXWvAt?=
 =?us-ascii?Q?0vSgrWx8Ua/DUjqFNnS7JCxxwyW9fJgwE/yF6dyheoFgVnKpYLWIm3NC+6PK?=
 =?us-ascii?Q?SAIwwo0k5KiwvwXkiFd+ERvKcVNF3SZv0pjHnfQ1x8jm+Pu6t7GGVZKZc4by?=
 =?us-ascii?Q?cB4vhNuKn80xmrAmfQf/CeRtup5TmgXUHyEqs7rj57qWw1ib1kVOIKb9AxRW?=
 =?us-ascii?Q?TtCdNoJTXn5WMhSqEwJ2eORDDVW3p5ZUmOgkKTCI2bbqGgPuQxP6QxO/wo27?=
 =?us-ascii?Q?gJ2BB9YzEtarU1fbTePRiTDgeo7NkCa3+qsug4mv3rAFdUuvRT+/1PsStH5i?=
 =?us-ascii?Q?UOOFYekBXfmy6d4xk7bH8CN9z6fYtp7UisL3ejn3YpsSbMrjusS4r5DxtcJ2?=
 =?us-ascii?Q?4yR8uooARBpQtZopIhRqykZxxUoXDOStEDOR/tqfB0VSIA58JYH4QUxqmJm9?=
 =?us-ascii?Q?MuReByf5YPt8b6q5XB86VAhZBjm6x/wYTlFOwhkJjpAlQu3EhJeXK5vhTRJm?=
 =?us-ascii?Q?ax+KCnIJe2BFKgcMKI0LnzkaBGuvfV7r3oj3HQKd2IHeI8xx9ISVElJTi4Ut?=
 =?us-ascii?Q?XPtOJT4gQ+EUI21MXSIAYZy0gfL0P5DjEI8dPogT7sRS+/iREHEM+irYlSnm?=
 =?us-ascii?Q?VZT5utsDL0fennIwpLVCSzX0edeq4stA1NtfMPEZc6TFfifNmCZBuwIfizAm?=
 =?us-ascii?Q?qGpgJQbYOpbCo3k8J9njsuD4WTvmMWTPIeG6uQjffBdKVbpH+JVdSLjBFDYz?=
 =?us-ascii?Q?I3qoceb5Q93eonY3JnGTkmIOb+/k5G/DEnibNowyMNSDeYIly6MI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6b0c629-b1f3-4ea3-e9b2-08df5a790a58
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:00:02.1904
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7DUbQCsm3EhWe9XHPfFPW50aL6mdsezNeRRL9/Z0xKgVeiuxbOv7riaOOLhWOzsNCC8/cbQGQHF2jsxLEFT1ukBjumlxngn6Z/68yFsEiNJGK7eP5JTOqnAcnRQ1GTGz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7787

From: Clark Wang <xiaoning.wang@nxp.com>

The driver gets the driver data of ENETC based on the IP revision, so
the ENETC PF and VF fail to probe on i.MX952 because its revision(v4.6)
is not present in enetc_info.
Add the v4.6 entries to enetc_info.

Unlike i.MX95 and i.MX94, the NETC system clock of i.MX952 is 133MHz
rather than 333MHz. So add the new PF and VF driver data with
ENETC_CLK_133M for ENETC v4.6.

In addition, similar to i.MX94, the PTP timer is function 1 of device
0 on the PCIe bus of ENETC 0, so update enetc_get_phc_index_by_pdev()
to support getting the PHC index for ENETC v4.6. ENETC 1 resides on a
separate PCIe bus and uses the 'ptp-timer' DT property to reference
the shared timer (which its VF also inherits via pci_physfn()).

At 133333333Hz, truncating both coalescing conversions makes the
600 us default TX delay read back as 599 us. A netlink update that
only changes RX then writes back the lower TX threshold and restarts
a running interface.
So, round to the nearest microsecond on readback without changing the
conversion to cycles.

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c  | 23 +++++++++++++++++++
 .../ethernet/freescale/enetc/enetc_ethtool.c  |  1 +
 .../net/ethernet/freescale/enetc/enetc_hw.h   |  5 +++-
 3 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index e3aa117d323d..d0cfe30005e2 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -3820,6 +3820,14 @@ static const struct enetc_drvdata enetc4_pf_data = {
 	.eth_ops = &enetc4_pf_ethtool_ops,
 };
 
+static const struct enetc_drvdata enetc4_6_pf_data = {
+	.sysclk_freq = ENETC_CLK_133M,
+	.tx_csum = true,
+	.max_frags = ENETC4_MAX_SKB_FRAGS,
+	.pmac_offset = ENETC4_PMAC_OFFSET,
+	.eth_ops = &enetc4_pf_ethtool_ops,
+};
+
 static const struct enetc_drvdata enetc4_ppm_data = {
 	.sysclk_freq = ENETC_CLK_333M,
 	.tx_csum = true,
@@ -3854,6 +3862,13 @@ static const struct enetc_drvdata enetc4_s32n79_vf_data = {
 	.eth_ops = &enetc_vf_ethtool_ops,
 };
 
+static const struct enetc_drvdata enetc4_6_vf_data = {
+	.sysclk_freq = ENETC_CLK_133M,
+	.tx_csum = true,
+	.max_frags = ENETC4_MAX_SKB_FRAGS,
+	.eth_ops = &enetc_vf_ethtool_ops,
+};
+
 static const struct enetc_platform_info enetc_info[] = {
 	{ .revision = ENETC_REV_1_0,
 	  .dev_id = ENETC_DEV_ID_PF,
@@ -3896,6 +3911,14 @@ static const struct enetc_platform_info enetc_info[] = {
 	  .dev_id = NXP_ENETC_VF_DEV_ID,
 	  .data = &enetc4_s32n79_vf_data,
 	},
+	{ .revision = ENETC_REV_4_6,
+	  .dev_id = NXP_ENETC_PF_DEV_ID,
+	  .data = &enetc4_6_pf_data,
+	},
+	{ .revision = ENETC_REV_4_6,
+	  .dev_id = NXP_ENETC_VF_DEV_ID,
+	  .data = &enetc4_6_vf_data,
+	},
 };
 
 int enetc_get_driver_data(struct enetc_si *si)
diff --git a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
index dd0654683b09..e9d385fd0929 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
@@ -1149,6 +1149,7 @@ static int enetc_get_phc_index_by_pdev(struct enetc_si *si)
 		devfn = PCI_DEVFN(24, 0);
 		break;
 	case ENETC_REV_4_3:
+	case ENETC_REV_4_6:
 		devfn = PCI_DEVFN(0, 1);
 		break;
 	default:
diff --git a/drivers/net/ethernet/freescale/enetc/enetc_hw.h b/drivers/net/ethernet/freescale/enetc/enetc_hw.h
index 8e6a9d366d40..bd4c073c4e36 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc_hw.h
+++ b/drivers/net/ethernet/freescale/enetc/enetc_hw.h
@@ -2,6 +2,7 @@
 /* Copyright 2017-2019 NXP */
 
 #include <linux/bitops.h>
+#include <linux/math64.h>
 
 #define ENETC_MM_VERIFY_SLEEP_US	USEC_PER_MSEC
 #define ENETC_MM_VERIFY_RETRIES		3
@@ -415,6 +416,7 @@ enum enetc_bdr_type {TX, RX};
 #define ENETC_REV_4_1		0X0401
 #define ENETC_REV_4_3		0x0403
 #define ENETC_REV_4_4		0x0404
+#define ENETC_REV_4_6		0x0406
 
 #define ENETC_G_EIPBRR1		0x0bfc
 #define ENETC_G_EPFBLPR(n)	(0xd00 + 4 * (n))
@@ -1049,13 +1051,14 @@ struct enetc_cbd {
 	u8 status_flags;
 };
 
+#define ENETC_CLK_133M		133333333ULL
 #define ENETC_CLK_333M		333000000ULL
 #define ENETC_CLK_400M		400000000ULL
 #define ENETC_CLK_500M		500000000ULL
 
 static inline u32 enetc_cycles_to_usecs(u32 cycles, u64 clk_freq)
 {
-	return (u32)div_u64(cycles * 1000000ULL, clk_freq);
+	return (u32)DIV_ROUND_CLOSEST_ULL(cycles * 1000000ULL, clk_freq);
 }
 
 static inline u32 enetc_usecs_to_cycles(u32 usecs, u64 clk_freq)
-- 
2.43.0

