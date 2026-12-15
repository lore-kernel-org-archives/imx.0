Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797317964;
	b=JSZmBmfn43rIde4r3JbtQoq+zXjBpVwO9VN6U+4/ZGTp2tPnjL5WmDQ7R+wKNK+KF+bB
	 moy3by0/+PUMN8dpVM9RrMo7AAFL8CZZJN/UAdEAp3A3l4tuFZ3UbejoJUxGZQIClU49i
	 vKa4TcZxKKuvektNEgMg16XTi1xZDTYEWo0L42AifooNNRIHR9yiX8OUnJM7WWsqgghhJ
	 nBnvyKWWh4rkU+d9nI3H3wIiCi/hGrh5SNVMgEYEC2dy1fWeeTiF1xsgpfVzsDR89RgLp
	 YoDF3g0W7O9IcRbDVmJ1RMFiqJgxPPoPKAjNT2K7ZhxBtZQJukYhEVjFjzIK4qaNPNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317964;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7PUTEIqtP0Moa7gQg9ClkWku/fEDlrHaIHVR67mleTE=;
	b=o+lZu3i/O43GoO7CzoMNqof+7uE5X58x23Y1YkmW+VjenJV3zXRqtmDb+57N2p7PX5PX
	 vfYbbIpzvUYJi9K62C1wBR0/42Xmdid4Y+3qxeY8gmOVZr4eLd+xt8dNK0DdUyVXpo+G6
	 f+bF+pMqxUR+PnXbsGMp1JTg60UtuVTEuAWPMC53yeU6qCb9Egvw4iBU0aqK01zMHlZpq
	 PUgn2WiADAEQMJpqkFR/cU3wIZ4HwnhWydYhkkcNRowUkNUUPNkLQVffmyaq9X/UgsmhT
	 M/EsCTwibebBSYNfFf78kQdM8JC01IdJzI/XiRXgizlSXdLgOflcUgX0/o6Z1YZsS8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pScovH+R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.51
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011051.outbound.protection.outlook.com [52.101.65.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CAF606A337
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 06:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7CAF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pScovH+R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dgLdSUq/RxEda6R+Xwk7WAgVj6mb3C12qDSUFlU0EJp4ny8tRbbZtIENPRrlxPj7/HoXwnWPFAgfwm+cbxyUiHtIjrWu5vCxOIdIyVvQwXbCoP0MmUUPbVQsaU2fZpUAJg1Wh1ZiZJzmeZSa7K3gnToiHb1m+tX8U4NMgMGr42dTWkljvSwwdUc9pZZLe9TmT16FjGZr92UphFameFi9YzQeJocR7W2KWJLnU7frRmsWx3qnuk+iUEBwlV7BFggBPYmGauJhpsirh7XWwVpxSLLxbJsJrdbSbdccpy+qesnTot2WgPMlhogEmiXMD49L1gh7g0Js2jjuFo49FpYCNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7PUTEIqtP0Moa7gQg9ClkWku/fEDlrHaIHVR67mleTE=;
 b=Mg8azk04ncJ1+cX9/CGpREImFGJUe+cH/vIiz4iIGTsk352XD9xiU6iRqK2Q6FjrJXqGiPgh1X/zS2iWlkfG3gAnYKd8OtanO4prcY7ZgvJCDFOEt8Favyfp0Zp7r2PPX+ibR/uBrc0oj9N1tNlsHNNRpnMOK78luzhbFxEL41skiLMf1oDqv0DQa5jUkN7rJjc+Pv8Um/iucDLdSH11l1p97eBCo6geTjUF+zHLjCkNMzv3FKoslvRQsJEJ4bB88fkxkpPUby864H3JgADOznDGgTaXd85zfYfmupmg4NRl/liyfyt8rbR4lDz/9dr2DkNlo9hp0wEOLaiSebV0yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7PUTEIqtP0Moa7gQg9ClkWku/fEDlrHaIHVR67mleTE=;
 b=pScovH+RLRuf42OYd6YsRkLuir0GtUy4pU1OhYR8vmYTKc248vxKztg+grqAtJ5OZcu7ylAKqvVNdLwwqp3IcCkoQDTqLABirRG/dMvfkoexOg6krPHDVC03puiYonx1WjLTDPdrD9cVqz8sGH9Yx3SVV2dNzA0A40IxITxA9gQbyCfAOHpIizABZ43S+JfU+Lyhm2aM7w45kBwtMS3rUg6Ak+Cbr75f7QKibRJ9sXZw/W3H8BkgkIAp0DIMohj7vsbAwDEzqtzqj3qYr8qy4G5qalQoOrtgzGOH1onHTfm4mSXImsWQoy3812/+uQQYHkjark8K0bUAfT3V7s9R6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by VI0PR04MB10437.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 06:59:18 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 06:59:18 +0000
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
Subject: [PATCH net-next V4 0/7] net: enetc: add i.MX952 NETC v4.6 support
Date: Tue, 15 Dec 2026 14:58:39 +0800
Message-ID: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0027.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::18) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|VI0PR04MB10437:EE_
X-MS-PublicTrafficType: Email
client-request-id: c5f672e3-7dab-4d70-9f55-53affb8bdb4d
request-id: 0fb652b7-ab63-496c-c877-08df5a78f066
X-MS-Office365-Filtering-Correlation-Id: 0fb652b7-ab63-496c-c877-08df5a78f066
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|7416014|376014|1800799024|56012099006|11063799006|6133799003|3023799007|18002099003|261102123227099003|261028144727099003|261021123027099003|261022075727099003|261009223027099003|261021121427099003|261022105027099003|261022113327099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EQ2UISHtk3dkAaDYXetH1g61nwIGDFmlxk/Tn8DIeXeNoFlBlRpBQsrY9MljZptNSwzzEKUg+8T9cnNwVEaS99yTv12wohi2x8YtDbWYhXtGrevz1uK5sghL0KUwsxxzYR0c2H2Txz3ppNHZCMISnboubohhyrKwVQZjj8ycq0CyTTKqv/9J6EpQoHt0KdzUcmNSk7cOvCr4kRFZxsNyHzi8SgqTf3+cRLYdcCmgv1It2Wv9efsudA5SzcB6LSJLLLPdP0LomLe9B+L2zbR2dpIAlpsYjkSLWMxLq7b/AQF40G4biR20UgsrnxWMty7SqtBsdMTAtVhppKbbCHgifYAolfA8DuxQPmbrcar/i23qYA69axqi4wDSDMeuMNdAdF6PTCgDSYoJvQjQMc4Agm6jmtPU0KLZtC2Jwi5mbIzg9tfe5tXhQLhPwJbtxZSgouHEjZJIyqc3aEJSSi6b/nYdSUv8N2rqYaDyP6MdEBqYL5UDgLb9kTPy3NJSKuy7ciwXneYm/74jmyZiTGpK/QlQDZQcCn1J+1U8S9hYpu8Pm7tvURS/l5MGvLUnvGRMN/TNlMIPdAHo4G4BDtiFDi43I8Ph2TnbgYi5mL9GVTsawhEsp/+Z9qoB0lT3kbdi
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(7416014)(376014)(1800799024)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022113327099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hsWYSMIPXKB1Q8cfKEjYXqIoU7/wfdCXjuBEwNg+WWeAORphoDb75E+ZXiiX?=
 =?us-ascii?Q?f7E/YzzU5F+9rJ/LcZuiv5T8qG4QBRc32MKNp7IIeD7e77P6I7XHcq4+Rhjj?=
 =?us-ascii?Q?PaulinFcfspK2wc6Oh8rIYHTbri8KDJ+e9ij2Pxeu53KufwPfsZDa3GbuHn6?=
 =?us-ascii?Q?bRkYu/3Owgi8TcfXHtgciNBCsYZDNIQvOfcoSchLiL1IckkpmlLTOqvrZ8Kc?=
 =?us-ascii?Q?UMkg4HwT55EUyhOm92M7Up+DYmT34poiPKeQ/PidvW5iniac7RoLxFR6kUtL?=
 =?us-ascii?Q?n53mqSowdtfK/cWJnT9O6QHhkHoD5AUcR6L0D9uhRZ1KEPgcNdzuAChFXdIF?=
 =?us-ascii?Q?wcrpCEQXY3FzFFJDb74P1w4MAtVDi7+N/o3SI8tu0Ker44qz8mLPQBa2Kq9F?=
 =?us-ascii?Q?UMlXOBZEoXqXXRuzAfgyAeU46pctfvHJ/g9nrkwVsuxqeX+q/fwb5nwB0j5F?=
 =?us-ascii?Q?Kv2cPCQZdQGVZRhOSwpFs5HNyG5QpCUrflFwsBqHCiS9m8unLTtC1qKtCoGZ?=
 =?us-ascii?Q?4A+BQgF+wswpSn07+Z1BSpIK3ImV49l9q1xm70q9zeQfAYfOmpVkGYe/Y5Tl?=
 =?us-ascii?Q?3bQOloGSnggNdejJ/e5PoZH71vn6oo36MGpFbKZod3x1RqivWTIAolbJASJk?=
 =?us-ascii?Q?9z+xGXUVbI4cr6hzj8x3MCozVbYyqeIis+m6dbCfrfZAl1fXrcrhNEl4/SQb?=
 =?us-ascii?Q?mrqsWwX8FBoOhzEQMxDirpznc597G1R5CSUAXrYFtoXC2+r98rpNRqL32RP8?=
 =?us-ascii?Q?Z72WrLEm4eV0YGFCTtNBNAPwYEXLcrRPJxwED436fWWdxsuemCZh+YKmchd7?=
 =?us-ascii?Q?yCUowl/dJQNg/QMbIwcDbPFHjEOsZVJnRRRWO3x7VLhFPPrmuylxKhGEyTto?=
 =?us-ascii?Q?WH5IyR7AzcMgQEe+Txrm4Chc0S/x0dZGHtOP2vcjTjK6LjFjZ6WKKXJub7fs?=
 =?us-ascii?Q?pY/E3g20yJhI8nrLxM/3mfxFYX8fApjGFEPkVzL99W8xinIZ4mgTT80La6BG?=
 =?us-ascii?Q?tzoRlvWx53rsQPhYzmjSnpGJgZIBv9eUz07oQWcH4MysjuHEacoyQc8Nd53m?=
 =?us-ascii?Q?c2lCzamaOIPcqqRmhz+to6QW7A18Prw35zBZ0xSGEb3kvYfsqnYiWoW4QqBB?=
 =?us-ascii?Q?4ycoaCujPHtUc92JxMlifnxiXhufxZ/JPvS5rhm84dGG7H94bPVhVDD3r+As?=
 =?us-ascii?Q?KOCWxvjXun3gvW6QqERPIqrlXfZr6+fwnuOZb9fgPqsS3ciAqeMbfK8bu5Al?=
 =?us-ascii?Q?ra7X8EgGx7skoAQJQZ1u4B8oVjKLyOExZQzWDqY7NG3joSkLNVPDhR8nocr7?=
 =?us-ascii?Q?ioLnjFxoO4thcQWYS/l52J5pr3WqjIPTOlAi7IKNekUdT8rCB2AV1xreonQs?=
 =?us-ascii?Q?GI2NpwrqQmXl9KpRczwb17iJkanJEWkbJa0znKekMLcO09KIZmiPsIzWqdjH?=
 =?us-ascii?Q?uS0FPqOXJEQvQlOMbSkM1pfw8bOoZDfoe9uYoXFrDAKs+/Pa3+PcxSXuzLDY?=
 =?us-ascii?Q?ZXwKqGBOD7oO1LiL/c7ZHXswErSSA5EU88e4M9wRj1/q9yjDRw+h4VtAZY23?=
 =?us-ascii?Q?Md4qUQZjk2U52LbSZBcTffNdNWLw2xG7ISKDeKHvN2ENmAKH9fWedB93FX+k?=
 =?us-ascii?Q?WfmRr6VX05yfHFn+pwbXWsndF17EZ9v/jO+uVivmiZRLcUw4cYDLqmMW+tFB?=
 =?us-ascii?Q?VN3dQv99XxX0PPitrtgGzbWGh1d/rZgeqBVKm8iuQ+438sDs2iWvR385iEdK?=
 =?us-ascii?Q?UU28A5WolHF2XM/0LC0bdKFfnoIPI7RXKXybCAvddjuiPb2MIJhm?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fb652b7-ab63-496c-c877-08df5a78f066
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:59:18.6918
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wjL1OQMm0PtDqrWVUVlLQoE17arZV+AFR00b/FwMFI93/UCRjUFRgNJxIiVdJi4Zhdp4vuCOP8Ak3yhtzuZnnLrfUeujB2tX1UbCqaJUp/UXSeOuKeUfLDNr5VncsCj3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10437

From: Clark Wang <xiaoning.wang@nxp.com>

This series adds Ethernet support for the NXP i.MX952, whose NETC is
revision 4.6. Its NETC integration differs from i.MX95 and i.MX94 in
the following ways:
 - there are two standalone ENETCs and no switch: ENETC 0 on PCIe bus 0
   (RMII/RGMII) and ENETC 1 on PCIe bus 1 (RMII/RGMII/SGMII), plus a
   single IEEE 1588 timer;
 - the NETC system clock is 133 MHz instead of 333 MHz;
 - the reset value of the ENETC 0 Tx byte credit registers is too small
   for jumbo frames.

The DTS patch set will be sent separately after this series is applied.

---
V4 changes:
 - Drop fixed_links_mask so i.MX95 ENETC2 uses the common 'phy-mode'
   handling while retaining its serial default. Rename the link ID
   helper to netc_of_get_enetc_link_id() (patches 2-4).
 - Share MDIO PHY address validation and IERB programming between
   ENETC and i.MX94 switch ports (patch 3).
 - Round coalescing delays to the nearest microsecond on readback
   to prevent RX-only ethtool updates from changing the TX delay
   on i.MX952 (patch 6, sashiko reported).
 - Collect Wei's Reviewed-by tags for patches 5 and 7. Patch 6 has
   changes, so Wei's tag was not added.
 - Rebase onto a newer net-next.
V3 changes:
 - Collect Acked tag for patch 1.
 - Rename the struct from netc_link to netc_enetc_link and define the
   generic NETC_ENETC_LINK(a) and IMX94_ENETC_LINK(a) for patch 2.
 - Rebase patch 3/4 due to the code base has been changed.
 - The clock was adjusted from 133000000 to 133333333 in patch 6.
   The change to 333M will be sent as a separate patch.
V2 changes:
 - Add preparation patch 2 to factor out the common NETCMIX link ID
   lookup, 'phy-mode' to MII protocol conversion, and i.MX95-style MII
   protocol register setup into shared helpers, reducing duplication
   across i.MX95, i.MX94, and i.MX952.
 - Add preparation patch 3 to share ENETC port MDIO PHY address
   configuration in IERB across i.MX95, i.MX94, and i.MX952.
 - Rebase patch 4 due to the code base has been changed.
 - Add preparation patch 5 to look up a VF's 'ptp-timer' phandle from
   its PF device node via pci_physfn(), so ENETC 1's VF on i.MX952 can
   locate the shared PTP timer on PCIe bus 0.
 - Rebase patch 6 due to the code base has been changed.
 - Adjust the order of NETC_TMR_SYSCLK_133M definitions in patch 7.
V1 link: https://lore.kernel.org/all/20261104092217.1730351-1-xiaoning.wang@oss.nxp.com/
V2 link: https://lore.kernel.org/all/20261127094729.1061755-1-xiaoning.wang@oss.nxp.com/
V3 link: https://lore.kernel.org/all/20261207092735.3028324-1-xiaoning.wang@oss.nxp.com/
---


Clark Wang (7):
  dt-bindings: net: netc-blk-ctrl: add compatible string for i.MX952
    platforms
  net: enetc: netc-blk-ctrl: factor out common link MII protocol helpers
  net: enetc: netc-blk-ctrl: share ENETC port MDIO PHY address config
  net: enetc: add i.MX952 NETC blocks control support
  net: enetc: look up VF ptp-timer from its PF device node
  net: enetc: add i.MX952 ENETC support
  ptp: netc: use 133MHz as the default reference clock rate for i.MX952

 .../bindings/net/nxp,netc-blk-ctrl.yaml       |   1 +
 drivers/net/ethernet/freescale/enetc/enetc.c  |  23 ++
 .../ethernet/freescale/enetc/enetc_ethtool.c  |   4 +-
 .../net/ethernet/freescale/enetc/enetc_hw.h   |   5 +-
 .../ethernet/freescale/enetc/netc_blk_ctrl.c  | 371 ++++++++++--------
 drivers/ptp/ptp_netc.c                        |   7 +-
 6 files changed, 235 insertions(+), 176 deletions(-)

-- 
2.43.0

