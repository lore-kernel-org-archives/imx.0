Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797317977;
	b=BFj/fWZsrzmefl32fRMVgd1deUGZRTijoXpFaN1wW1PzOSSrHkgpyzO4xu17ydv9m32L
	 W2eL9g+Z02N7ah5iz1J4zqi1o+6sbVbzBAHjl9NrGmQB5KlPnu0b1ghdLPfYHiDviYDU0
	 mzS0trqGihpy6nybCNCIL1qhVCtw1+POk5/CL4g/8+1xDdl4XbGE4zkU42XqaCe/A2NTs
	 Zbwn12uoRODWRDyKDpf3tVhhebK1b9Xl+slGhZX84P/mxgXVljRbNhp5vXy3f8EiTqhmd
	 3U5fhB4uhm+Hq1F97HFV7juCCFhKlm+MsiSv2AEbgACyOspzwC+5gH1IbdR93f2HZtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317977;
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
	bh=Ly3zWiUKuD90kHwLdDiFeYoIzJY/y/UlGbjiwp3sGCg=;
	b=GMzfd2j7ktKh3EBTQMYbnIz7WOujrXSLGfX3jLHfxnjaS/MFJ6Ihi84yhBDaQRiMeGSA
	 Tn7Ngf9AUUVhpkhL7ecsOCvrwZ/WxM/YD4DB9r5g0beLa1k0S0LT8MOa13lheQLUG+HQp
	 82J3ecI1EZgNIMkBFjbWz5kDEXLH82ebRIKGpx6xgin1ozKwAX43wHIeWEfRfLDgQBb0e
	 dykJ60VXu7J8MA/BFhEFXE1swiAiqfTlRY2MDWIpaLN44vs+QhH5yHDfn2jp6ra2atJPD
	 nkc4GYVvdqzueYnp9ipRLnanjhCP8/Q1bdTiYguKY8lQMuwFh5Mv1IpCgFf3AXYlBaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NbhJ9GCn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.70
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010070.outbound.protection.outlook.com [52.101.84.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4A2606A31D
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 06:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F4A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NbhJ9GCn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gOLEOIATepMZhl70Aq6jTjhh20I3dkSSkr5dkediocOgvK/Rm2Q3HqXwL491ESglzekPvy9pO0JvFk95dmtuMGDXc28b7N91bde9mQdEY6yDiyW8VZxSazNRdxgIf3lYgIvMWigT6lak3LfS4Klw/0zBpN7FwlE78elROkiFj2fGiwvJNnd+q40+pyUgsbpQk9ozEWSfbBo2tBeMoPhwbvLtUfhB9hSuWd3JflY77U4nz/qHkbLsDiZfLLTXd6VTBUdvgTtH1gvHNsR3sohTJF3J4zjIUjSrttMmx3SuvHfCtD4BdjU6dWKCIE09Elcky6ugYqEwHHEOpDsObSkOxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ly3zWiUKuD90kHwLdDiFeYoIzJY/y/UlGbjiwp3sGCg=;
 b=BsiCGUx9utmYmCrDPFxtv6l2dlnyx1fttpal3uvXUv2f97Qqp2Ds3/PEihMpIBuN2w88ko1d6QjqeBonHN603+wHXPKWUFeLVZKlRmAkqMKQ4zSGQjuH48MzfXPt8MNieRujcLwGqsc9a4iH/jQDTVCRq6mphJvSyMynoH7eiVxcqw4/g6uO3I1c+eioE35tIY9hKvsTqZLO9j1+iVogQTjZSa8YKFhSh4X+38kxWvf/c3uZMpGORz+KEVeQKqm1xnePyPwnpFcgAssCW8oJN92wdCUmk6XVg1SxP8in0I7IYBQwU+fu3OvFf1GnkyqjymqvloWTNWq66Q7jp0wJNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ly3zWiUKuD90kHwLdDiFeYoIzJY/y/UlGbjiwp3sGCg=;
 b=NbhJ9GCnLGyvKssZdogWxE4iYtm8hzDvZxuyRl8qBRnWmCJyFChiMyCGC7Qf8U90NkJn0Y3jmND/Ku7gzNgLN4CWVwc+sj1610RaLKyICvOa+VtCZVgfADyjBRz2fO8RZAz57NDmSwY8/yV/HLWRiUaxYXwSUsVIBEWN62zlLaA+WhknQ0DEnvv+Otgpr6VBorg+lmarZpYfS4mWY1X5UILz9s0+T57D/ScgKdsk90L3qMd3bKuZ8nIcnfZv2mhwSzXJ5+oUIadVU+YaIhahuk/WqkzoITDywxjgClRZCk8B5E/arFrMCjFSmIABpmK6ywkh2uLHkfU3Nf1xhOUdLw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by GVXPR04MB10136.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 06:59:30 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 06:59:30 +0000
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
Subject: [PATCH net-next V4 2/7] net: enetc: netc-blk-ctrl: factor out common link MII protocol helpers
Date: Tue, 15 Dec 2026 14:58:41 +0800
Message-ID: <20261215065846.3525103-3-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
References: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JH0PR01CA0176.apcprd01.prod.exchangelabs.com
 (2603:1096:990:75::25) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|GVXPR04MB10136:EE_
X-MS-PublicTrafficType: Email
client-request-id: 54850672-e446-42a5-b4af-12780d08eb80
request-id: 79e1923d-c707-490a-0076-08df5a78f7a3
X-MS-Office365-Filtering-Correlation-Id: 79e1923d-c707-490a-0076-08df5a78f7a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|7416014|19092799006|10067099003|3023799007|6133799003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|11063799006|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	7jmfeHNOroIJccdMurXpc0hBQkivoUEF8fAv+qr7hNvHatJRBpVQg3eCIk6tW7j8s3GLCzNfXk5xLJVeAX9qbnDhMOaV3a490TU8f29Sc0zzXSR2dD0yKhwDz1o4n/Q27i5Nwb33UG8A8Npt4yiXMVMT43mCAvTY6ETE4DYtsGbRaO+rI5G/cYy+v5RYkvgRlpqTAZJdB/OaDNBljJ5Y/jSY/WcjMLMZgNhcgmc228xH9So2d/CKVqUXsqf537jIuElta4vR49Nc8zjWKpt9Y3rDv9P/zgGznkEZZLxZGZwSOl3oTx3RXcDGg04uEUP8JLgNYrhmnPKbDgfgl/Y1UcGs2uhj3ZF76uX4VJHb/MhHSAleGnUW7TbyoBaoAEcneWaw2nikZ4I9JBAwt6Glqxkd5jpyro6WnnGsduSF3aYs89L4FqCrZyYY4l9NjwQ/9AdlF9pGDf0EIkxHgB5HbMBqNHjXj/2MKSWjsx3HD11dYt1wj4SPLBg415vttZlhi2jfg/lpU5+rAAp7nMTpKsGRrrjkCWDg8Sg7izqNKTJPzdH5pyUXzQKKxuOQ8lNl29D4QsgkloEuxUh1CtYuRn9Mbc4U65vITCf6FcWHQYufbiCGxwVWPwnN5zwjFGeSUsOye0Uc5CcFyLUOkpUy3PYn+KARag87T19s9kEUswE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(7416014)(19092799006)(10067099003)(3023799007)(6133799003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Skuhbtp/OSASdlOEYRSBdM06MywIr8ZTLQUqNmONih401/lzTJQQVm8xLOUs?=
 =?us-ascii?Q?Tle+BcK1zj8AEfGOK86hOjFHZ9FPIuL05yZRikvNcUOaJ52fu8rG8H/sCoOs?=
 =?us-ascii?Q?4RizDvJzSW4f1hqIkSekxl5Y43EUJqGUPtL+qgV/k6OzeY6bLFzWmhBmcvPV?=
 =?us-ascii?Q?KyTKSwKnnzIXND7Ee06WtoTZdYBlTgK+tpnU1oc9urVIbMalOfPvibmzCXmq?=
 =?us-ascii?Q?C5q3qciEUl/nOHLP/XsoLp0S9l8AJRur4YS/L4JFXt9lNZFlbchEYNzgEgiN?=
 =?us-ascii?Q?DehGjS0xW+2VYt0UMiRw4qKxgSeam7iLufxEFupAYn4/d0I8bMinDUd5t0Fj?=
 =?us-ascii?Q?ti3OE/aqKokyYC6//ovPov8N0oX9ESeGvb5BW0jMTKwxyKUxthmd3bREJNgJ?=
 =?us-ascii?Q?zANtI3aaNLX91XVjuWZVAwGQKZAhpqYDhywwjM738FcS99iKjA3ltpsqmQUZ?=
 =?us-ascii?Q?V3JmrfdUaIQdGZN94vVcoDA0vF+4IT8r1DH2jc8dlMTgA+7vW99OWfnVkIjG?=
 =?us-ascii?Q?jnrOL1ezZ2jRDu2eKXdVK+Kf0HEDXBvRTzz+/qKU3FkoLQya6j33S0Y2wdpD?=
 =?us-ascii?Q?AJYk1wS7f6qluDdgks5pi8Bx6OwCbwJC2CGEmh/MaT3y2lSROw64xdA5JxZP?=
 =?us-ascii?Q?24MLO4fiupLYMICIWbBOUAYRxw8IyvY01cT8vbMsjsWH3foHJs26zX7F59yE?=
 =?us-ascii?Q?/8tKi5wr2eOVAGuJM1nMD6WWKvghtAjzsWz7gO00JwrgXfUFOQ30S3emgVNa?=
 =?us-ascii?Q?DWetzres/4OWq0Sg80UgIN9omODfatKkhefWXL3gUPHbcKnFIHzQPjJ73KRw?=
 =?us-ascii?Q?1VApJRVMOtSbGgwME18rx/nkeg7YVesln2AfwCQQOmvsRHK49G0TZ4N2B5zy?=
 =?us-ascii?Q?2mohymHjpJ8JqATo5JTYadtbOTLQ97U3VOC58T+QLD2NwAlPvl8LYxJBEuE1?=
 =?us-ascii?Q?qIbP37WX81JIxtbLmbhkmz/9A6wymXlfUNXHJ4wVvlkPEyl6RnOVVzRXBNUR?=
 =?us-ascii?Q?n4ddUpoVYPbfdf1wnhltQTlSctOurTWWRvDcDgE7g/OQJVjvdR1NRi3y9hjO?=
 =?us-ascii?Q?C5smSpwYCJXpFEvdpeg44sMk04LYxkC0BitUTVEFw96JwCLwIOcxVqgknG49?=
 =?us-ascii?Q?MsDTLZXk4M2xqgH0FLW1oIPsITUYEH6BxS23umiUjm7qdK7mahD39mtvvbCV?=
 =?us-ascii?Q?W/qCAwKhxYXWg56wL4R0P4OQJ4WafYF0WSLSNVNCza0WKM2BKLWVE04/1js8?=
 =?us-ascii?Q?2aLlJM8olw6xHwrOGE45ZeHPbi4JDOCoSM1Y5l2KVnZ2zvEuJDPZGzPen8+/?=
 =?us-ascii?Q?NFCP645MejT99kKeArJsWTvcTV0620A/bBdRhWlGLRsD4NyOpTmtXrED8nt8?=
 =?us-ascii?Q?z4MpZBwwq6yxWl1pvZKcmhCUgZSMKmF9Nr9kPMHU/hzSkL3LiAIyeh90cJ2R?=
 =?us-ascii?Q?OIBUzAnjFiGlF1yHc26l0EPLrEWhf6rdbDmtX7aEwY9L3tXMp23XudObOcSX?=
 =?us-ascii?Q?Cdlz1iPsrX+Xx8DeMmBmSvPw9Jkd915wT7mD7L3/aixzRVTiruHbieeZmRoi?=
 =?us-ascii?Q?mOishHFuCoO+p5U05CyF2p/J4UDR8tnSaQ63X4xsYmaC82eYXlWtJsWJsGC4?=
 =?us-ascii?Q?srrZ+F97mA4+dfkcYKJUjTy3iHY86FzsnmmdXkCT57OcjKiIQBpx5A181vv5?=
 =?us-ascii?Q?VO/acz2jU8EInFuiwcRGSc9p84/CR5343j2HCPku9/VaAGy1ovRK2CujGMfO?=
 =?us-ascii?Q?f2bB1HSPumro1eax0194a0jw5l/XQN/niSV5xXfW/W0DiLuemBDj?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 79e1923d-c707-490a-0076-08df5a78f7a3
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:59:30.7941
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eiL94exLtbcoEisiSk2Q7pvHzdAhstFp3vXCiBk2smpt5dt3CvMxb8AbPho+dMCDVu92HVlqW4kHoIYly2IR++uww2Vr0UD9qLrZR50pQWz2xN3AsuJJXqyYpZrmSErR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10136

From: Clark Wang <xiaoning.wang@nxp.com>

This prepares for adding i.MX952 NETC blocks control support without
duplicating the NETCMIX link configuration loop.

Refactor the NETCMIX link MII protocol configuration so that common logic
can be reused across platforms:
- Introduce struct netc_enetc_link and add a per-platform table to
  struct netc_devinfo mapping PCIe bus/devfn to NETC link IDs. On
  platforms without a switch, the link ID matches the ENETC ID. On
  i.MX94, the switch uses links 0 to 2, so ENETC link IDs start at 3.
- Add netc_of_get_enetc_link_id() to map an ENETC node's PCIe bus/devfn
  to its link ID on both i.MX95 and i.MX94.
- Add netc_of_get_link_mii_protocol() to share the 'phy-mode' to MII
  protocol parsing between imx94_link_config() and the IMX95-style
  NETCMIX configuration path.
- Factor out imx95_netcmix_get_mii_prot() from imx95_netcmix_init().

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
---
 .../ethernet/freescale/enetc/netc_blk_ctrl.c  | 162 +++++++++++-------
 1 file changed, 96 insertions(+), 66 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
index 658fab31e9ed..8b04bfd9dbc0 100644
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
@@ -156,18 +163,43 @@ static int netc_get_link_mii_protocol(phy_interface_t interface)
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
+static int netc_of_get_enetc_link_id(struct netc_blk_ctrl *priv,
+				     struct device_node *np)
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
+static int imx95_netcmix_get_mii_prot(struct netc_blk_ctrl *priv, u32 *val)
+{
+	struct device_node *np = priv->pdev->dev.of_node;
+	int link_id, mii_proto;
+	u32 reg = *val;
 
 	/* Update the link MII protocol through parsing phy-mode */
 	for_each_available_child_of_node_scoped(np, child) {
@@ -175,36 +207,40 @@ static int imx95_netcmix_init(struct platform_device *pdev)
 			if (!of_device_is_compatible(gchild, "pci1131,e101"))
 				continue;
 
-			bus_devfn = netc_of_pci_get_bus_devfn(gchild);
-			if (bus_devfn < 0)
-				return -EINVAL;
+			link_id = netc_of_get_enetc_link_id(priv, gchild);
+			if (link_id < 0)
+				return link_id;
 
-			if (bus_devfn == IMX95_ENETC2_BUS_DEVFN)
+			mii_proto = netc_of_get_link_mii_protocol(gchild);
+			if (mii_proto == -ENODEV)
 				continue;
-
-			err = of_get_phy_mode(gchild, &interface);
-			if (err)
-				continue;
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
+	err = imx95_netcmix_get_mii_prot(priv, &val);
+	if (err)
+		return err;
+
 	/* Configure Link I/O variant */
 	netc_reg_write(priv->netcmix, IMX95_CFG_LINK_IO_VAR,
 		       IO_VAR(2, IO_VAR_16FF_16G_SERDES));
@@ -216,37 +252,15 @@ static int imx95_netcmix_init(struct platform_device *pdev)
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
 
@@ -264,12 +278,12 @@ static int imx94_enetc_link_config(struct netc_blk_ctrl *priv,
 				   struct device_node *np,
 				   bool *enetc0_en)
 {
-	int link_id = imx94_enetc_get_link_id(np);
+	int link_id = netc_of_get_enetc_link_id(priv, np);
 
 	if (link_id < 0)
 		return link_id;
 
-	if (link_id == IMX94_ENETC0_LINK && of_device_is_available(np))
+	if (link_id == IMX94_ENETC_LINK(0) && of_device_is_available(np))
 		*enetc0_en = true;
 
 	return imx94_link_config(priv, np, link_id);
@@ -660,15 +674,15 @@ static int imx94_enetc_mdio_phyaddr_config(struct netc_blk_ctrl *priv,
 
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
@@ -870,14 +884,30 @@ static int netc_prb_check_error(struct netc_blk_ctrl *priv)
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

