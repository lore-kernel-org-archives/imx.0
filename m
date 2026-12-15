Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797317989;
	b=bxkgDkaXzYtl4Lr7hxHAuzhXmL90Ml3Awy9D6ie1qTq1mgGKDVWL0GWTXRMFn6LOo7Tp
	 VQAELoRlccwGtobjEa7NboyUwSkgFjSGEaNYK5SBL6XJZRXHODlPpSNVCtIAHrlR5h2Tc
	 lTeS+jkUZn6jFKkp+2Y0AUjkpNb0wvotDh9UbOt/dGGo6PkddTXcrviar6qRhn6JMwtm7
	 z7shyJa9EUQjCk1bqlJppojIijYr6mHch4fbKCqdvOyXsPRrNEX4gPpNFGTLBCQ6N2QHm
	 z49Q0/Hc4JnBwtpVusiPj4cJ0xsAlu8k7V5sQxv744Mdmb3V7vC4LUtoOk+Jf6mKsOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317989;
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
	bh=WnnTaC5sXmW9S0hf8Q8P5SJV8uHtJEr1S6/BrcB9IdQ=;
	b=vxinrKx9hc/i5L3naTSuQaUeyb1QNWHFu9iNt/yl2nonhnJvDRYHg0Kdquxarxztyo/E
	 YYGotugDW5QUeP2+YcSsQ9rIUzaW5NqdKgKaehyVHg6aPv6oPeQn/GI8YcEwNiuZn3dyy
	 WNDQGsP8GM6Dw+QZ6/lkZ910Fg2Yw9L5vVWCl//WOjs1IyBF08Pynv1wTVj6nhK+VDQgt
	 7klKbX5/lYCZaNhJlYKnEOGhuTYSz4Zr1/fBVfKDTNgMkAPT6Sjx4rG6hYiDYTkXohmc+
	 zZvOeN4O7DU82IKQ8lgYQsCbkV5jc2XHNvEVoH3BZC4bLoNX6wEB0dHLM7uOOpSFxYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EXkmu6Ww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.21
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011021.outbound.protection.outlook.com [52.101.70.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4932F606A31D
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 06:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4932F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EXkmu6Ww
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KA0/s+9ErRQ+g1NmYDiuXEQETAbGS28uyQFAgB8jreHIeQU4H3l0K16MpacA/bhqnRUquhaML55D3GEDFZfPLhMqyx/OBJj3aAa+CS//hvr/0LQNwpH/ylLjgmIDCcwLgmrnDbKNKywkoMihZBiiHIYWIbqK3z0lcCn5nOuAoRwYLv9BKgiGGwEVft9mTd3FpueGWtVBNPfz3CUkQvFbN//c6MPIRrdUp725VF8HQjFBruftwhVzqkak5Hpn6fSAj7tF9oOwENU0xU632QGvL3Rtxpv5R+nWx69u3MXfYHpYeBUOH5yXNLSZQenFkbMQB3yncSyD8B5iSXF244RECQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WnnTaC5sXmW9S0hf8Q8P5SJV8uHtJEr1S6/BrcB9IdQ=;
 b=NnySg5LzpgAJTffgp1JhyCUayALDVWdb6TGVDppTbSfBVauh0PNQ5VFYyTwnXbh+D46i5UIBrBqFG3uVsJ5M/+tUrMrzrqF5Jzi86ASgvv8FcH8XMSEbgf8mIMoEeOp3GTQuDMhFaIN5jSZ2FAam1je4XU/eliZc0M2IQVcsoEAkgxwnQuk8JnWx9e7xUMcf47KRUqkxhiBeVIt4WEbeOZEExAdQQVfY8wkAuEAZh0vL/fIrfkJ73tlfA+zbcx3GStEcstzlvhq3kwSfvKBS0wxazU6NUP3pqWGL8hvzjv777CfNmiXSWGVPlIZDhi6riFVQ88Rtovn5DpQGYickew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WnnTaC5sXmW9S0hf8Q8P5SJV8uHtJEr1S6/BrcB9IdQ=;
 b=EXkmu6Ww4E6eGVWSXKAwi4zl+KxCrsKqUWIAV5Y+rzPtnIJEOg8LapUjlt3up5I/Db9kRsGZ9Syi4KjfEH1YWhcG1Gclj1RUitT9QTbYivbZv6txOscS7KDQTabfU97s824BIpBM8jRJ926KykfcM579ZpFpa/Cu9uXXRk7Dmij6r7dAC0vohvrObsyEayxjMKKSS1n0xca8gVJ4pDgNAfcdBtb5UnUnq55j8ozFR1FI0Rtg2yoiW+kOAi8nclcuiSTtHjczM0J9wXCwWEWm2aUzhm4ezTdeZhJSqNKvWjjgCjVm8RB9LZrYe5NwXuQVMfBVgoHQ2LKLIIwJpEE0jQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by DBBPR04MB7531.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 06:59:45 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 06:59:45 +0000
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
Subject: [PATCH net-next V4 4/7] net: enetc: add i.MX952 NETC blocks control support
Date: Tue, 15 Dec 2026 14:58:43 +0800
Message-ID: <20261215065846.3525103-5-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
References: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0201.apcprd04.prod.outlook.com
 (2603:1096:4:187::23) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|DBBPR04MB7531:EE_
X-MS-PublicTrafficType: Email
client-request-id: 541f7887-a83f-4ac4-a3ed-8c952cef1c7d
request-id: 61882ca6-a736-4f72-1d80-08df5a790038
X-MS-Office365-Filtering-Correlation-Id: 61882ca6-a736-4f72-1d80-08df5a790038
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|7416014|1800799024|56012099006|11063799006|6133799003|3023799007|261009223027099003|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|261022075727099003|261028144727099003|261102123227099003|261022113327099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	iZQphcHNn9QtrCtQrj7nl/U3XzXD29iVZ7jdo5wZay8RrCSIKO5EEfTIJyXcqPybBAO+M9AaiCSx2p+4q4sgxh7GsVsOP32MgC3mjBFmjQoKELVvslx+2GwI5epXGfgUBZO65fXO8NE9/7v6iddeQYpY6JB/0plTjngeitJ5evy5khkAb9BTCu1YjwkqsRlUodPaaUf5ymk3kDlPMrw0PbFr1GPbJ6aEJIPzKcSjhAc/AiJlTUHi0vNHz0XTmkrpXFx+wQWO9E9tI4iXd9ZazqlTF43ucQjefJtS6SGNyBtdN8RNQLnxIEmzH8zjuM6FLA7vOQR8gtx3TDOsL7vvzij0psNIFbOaJPCn9IcIK6jA2N4mPmfIiavVqNaWFOcbmyqxdH6/xucmIfWCdxxYTbdHjWRh4SoObDwycF+6uXhDZyT+BRNZEMf14qLaU5qTg+XJbj5YAJdf1R3FmQkkR/d7f4upCK+kcL2kljaJskqr+WS/DDWR2+xSLmEME4R/6exGNop90KJydJ+A0DFVAkPSTwbUbiJC6UtSybvXorkKQd+NrdcdKjRmATm+xj5/suU+i8XRcrk9Uocc9uepjveA3zp5mhZiwIoEK2ru3bvI8YPoDdANAgH1MccyrY3D+NKvXCRrIJkS90C+aXuw7Y2TrKy0bApYso8XZe8FCpw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(7416014)(1800799024)(56012099006)(11063799006)(6133799003)(3023799007)(261009223027099003)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022075727099003)(261028144727099003)(261102123227099003)(261022113327099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?z35DfUl6LLCGKNKMoVM58348d9iz1OgNwKWRfPOkJlfsv3AVcC+lVd7IWpGZ?=
 =?us-ascii?Q?3d03PI89GkZFqlKhKOBkq3jQIafPUt1KvSffDw4ylqTWi6JKgdBMfQzikevH?=
 =?us-ascii?Q?bhubxUUpaMvnG7KGZggXib7SrUMP6jbzrb3MkD3pn872iAtqYtb6L/oRY/Ae?=
 =?us-ascii?Q?SlBbQO50hkjKlAvK3C7jPOnUEPc2oNk5jPFuNOBaktxoWbAw2x+7DDZF7pMg?=
 =?us-ascii?Q?MHZzEgvBonrV+ZK2P0f0x9AdTmtim8qQcx4fBZmaKQB/AhyauDbBRCyZBAmn?=
 =?us-ascii?Q?Q8cIW6zU75Z/0QsIjaaxwE1dP+2nLwccnoF+yiHGBcusobL7iPG1qjb3Kom4?=
 =?us-ascii?Q?Au4d8v7JGe9qRKNZzMWZ6t4lG+YzCB9caxnNurd6LS1jEp6tyNHUSrBcwo9s?=
 =?us-ascii?Q?xwXAYnfHRQSCfmHGHOeymMHFANNBb7cDUtZnSkZyFDel9nmmU7Rb34Sdfr5d?=
 =?us-ascii?Q?e+sfqlPKjgSf19FuTQuU8hMDDLP3p2/IaRF2SUigZTOLJ6BymJ3rl/rImdlJ?=
 =?us-ascii?Q?ega+FQLIPCFEaWGjlq5dJJT0S2PRjjKqLhTDmTQKV3nqnBIwIhqxCMGWvSIk?=
 =?us-ascii?Q?GVvNMXWsBZbXpeX+P2UInD2Ub6ImklNCtVNzFllNZcucEzmbYb9ZJFa5BqEX?=
 =?us-ascii?Q?ZOTK2hy809UWhTnX6kxtZtVkNPnDMgAv4nA3TNI0lAGCjSMIdV/mlZC14Bow?=
 =?us-ascii?Q?JUv8hBzT5wNT4jP5FBJ1KO9OC4rzqOiYrmMNSWLakyRzrYtJ0jJ0z4ff3t4e?=
 =?us-ascii?Q?phFtDPn2ASSliAkHe4V1Arnw9iIV55AJzuVgk6EWc2ym0RbtsvlQnwL3laUd?=
 =?us-ascii?Q?yt6ztf7je3DMy5xoVLy1y7RFmWJYH/YEveeQfJ0QjN+wtmIs9VZ2BU1oOOMv?=
 =?us-ascii?Q?U0VbBEr0hUDGGZL6zt1HsVZs4cwVWR38B0BEB8q1jl2mp3WFKOiTMDcm1Zvc?=
 =?us-ascii?Q?ljf20kzsE+C0uoGBFBkCEDw4fryn/pKFffdclglGO7Rn/lYvAEMsuWtMsTAg?=
 =?us-ascii?Q?gSEbigKJCQkoF2Lgvg59kXY9SnnzZBECwCBqmipTuDhuHWsDljw3KMJBtQkC?=
 =?us-ascii?Q?V5zppAxp0UI44mSdnIuHJqJUKif07cioQ7cOz4R8S0zVYgYqDdKSxd3QnKQA?=
 =?us-ascii?Q?SE0lyWUFTNknajDnK0myiOBL7YSX1OrUx/r+3sVl8I6fS39RtuD56ZTAQ5tA?=
 =?us-ascii?Q?GsaZ0P6nz4h/SRgREMjId3w//QESjH5ANo+zRQ/o/xWr9sNe4bhJ22UoSpR/?=
 =?us-ascii?Q?3gnc8PtzbxWcgYyP/e9Y2oM5yD74fv/6jy1IMU6ljZeSP0fgySnBFhlrVe38?=
 =?us-ascii?Q?eU7ql5r/Osh8jSiY3XMTEAAh5j8Z2kNKxA6N95YGS2M9W/GfVix69eKqnr5K?=
 =?us-ascii?Q?sg3THVRDCQheYKJ+zvNc04HNHODAT1Resygrtv8G8/kRWWg54r8jTcBLO5NN?=
 =?us-ascii?Q?R07B2dc7l+894ikk4rj7lnMe2xmzzQ1VmfLuZw2d6IDbPdDt9ZIo5rrqIk5K?=
 =?us-ascii?Q?RL/knUa5AWsSAKwKFnTfaUEe8cpBn5niPrPTiF0lARzZ/NkFqYLdoMzA/ESV?=
 =?us-ascii?Q?Bu1dm6cZkV9DnKQMo4BUQ+6vsW5CJZKLGt+RVkgfYAd+JF2RZB4ivtn23R9g?=
 =?us-ascii?Q?lMmRn+ci80wa6dIJA9NJ+a3tZ+8K9UVu7mBrvqXtU+gxiC+ok3TopIOCowOd?=
 =?us-ascii?Q?RBdJM6H5Dt8uUNljXzKx3rb+nk0Yc/YgMa5s7NbX0/KOAW5EBuc/snfHsZXv?=
 =?us-ascii?Q?fE6L31lC5674KPe9GPhHENAz1WR+1nMSCzpHpFYe1iyrz9Df3krM?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61882ca6-a736-4f72-1d80-08df5a790038
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:59:45.4326
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WKGvHHqBevIpmbGolrAUwbzBl0cMZcidwdPwmilAeXXXuIDSSfz3XtgT3Jo1/J7AQRHdE2CIPln7qWnRn4K8oM8o8kgxv/7esTk/xDVxmuIqMIGoE7OXcj0uYXhxmDaF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7531

From: Clark Wang <xiaoning.wang@nxp.com>

The NETC of i.MX952(v4.6) has two standalone ENETCs.
 - ENETC 0 is on PCIe bus 0 and supports RMII and RGMII.
 - ENETC 1 is on PCIe bus 1 and supports RMII, RGMII and SGMII.

With no switch, i.MX952 uses the same ENETC-to-link ID mapping as
i.MX95. Add the netc_devinfo for i.MX952 to do the following pre-boot
initialization.

1. Set the MII protocol of the links in NETCMIX according to the
   'phy-mode' property of the ENETC nodes. RGMII is used by default.
   The PCS configuration required by SGMII will be added separately.

2. The reset value of the ENETC 0 transmit byte credit registers
   (E0TXHPTBCR and E0TXLPTBCR) is 0x5dc, which is only suitable for a
   maximum frame size of 1536 bytes. When jumbo frames are used, the
   byte credits are exhausted too early, so HTA has to wait for the
   credits to be returned, which reduces the transmit throughput. So
   set them to 0xc35, the same as the reset value of the ENETC 1
   registers.

3. Configure the external PHY address in IERB LaBCR[MDIO_PHYAD_PRTAD]
   for port MDIO usage.

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
---
 .../ethernet/freescale/enetc/netc_blk_ctrl.c  | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
index e3ccc03f4d2c..4b3742865969 100644
--- a/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
+++ b/drivers/net/ethernet/freescale/enetc/netc_blk_ctrl.c
@@ -66,6 +66,8 @@
 #define IERB_EMDIOFAUXR			0x344
 #define IERB_T0FAUXR			0x444
 #define IERB_ETBCR(a)			(0x300c + 0x100 * (a))
+#define IERB_ETXHPTBCR(a)		(0x3070 + 0x100 * (a))
+#define IERB_ETXLPTBCR(a)		(0x3074 + 0x100 * (a))
 #define IERB_LBCR(a)			(0x1010 + 0x40 * (a))
 #define  LBCR_MDIO_PHYAD_PRTAD(addr)	(((addr) & 0x1f) << 8)
 
@@ -85,6 +87,10 @@
 #define IMX94_TIMER1_BUS_DEVFN		0x101
 #define IMX94_TIMER2_BUS_DEVFN		0x181
 
+#define IMX952_ENETC0_BUS_DEVFN		0x0
+#define IMX952_ENETC1_BUS_DEVFN		0x100
+#define IMX952_TX_BYTE_CREDIT		0xc35
+
 #define NETC_ENETC_LINK(a)		(a)
 /* On i.MX94, links 0 to 2 are switch ports. */
 #define IMX94_ENETC_LINK(a)		(3 + (a))
@@ -382,6 +388,24 @@ static int imx94_netcmix_init(struct platform_device *pdev)
 	return 0;
 }
 
+static int imx952_netcmix_init(struct platform_device *pdev)
+{
+	struct netc_blk_ctrl *priv = platform_get_drvdata(pdev);
+	u32 val;
+	int err;
+
+	/* Default setting of MII protocol */
+	val = MII_PROT(0, MII_PROT_RGMII) | MII_PROT(1, MII_PROT_RGMII);
+
+	err = imx95_netcmix_get_mii_prot(priv, &val);
+	if (err)
+		return err;
+
+	netc_reg_write(priv->netcmix, IMX95_CFG_LINK_MII_PROT, val);
+
+	return 0;
+}
+
 static bool netc_ierb_is_locked(struct netc_blk_ctrl *priv)
 {
 	return !!(netc_reg_read(priv->prb, PRB_NETCRR) & NETCRR_LOCK);
@@ -741,6 +765,19 @@ static int imx94_ierb_init(struct platform_device *pdev)
 	return 0;
 }
 
+static int imx952_ierb_init(struct platform_device *pdev)
+{
+	struct netc_blk_ctrl *priv = platform_get_drvdata(pdev);
+
+	/* The reset value of ENETC 0 Tx byte credits is too small for
+	 * jumbo frames, so use the same value as ENETC 1.
+	 */
+	netc_reg_write(priv->ierb, IERB_ETXHPTBCR(0), IMX952_TX_BYTE_CREDIT);
+	netc_reg_write(priv->ierb, IERB_ETXLPTBCR(0), IMX952_TX_BYTE_CREDIT);
+
+	return netc_ierb_enetc_mdio_phyaddr_config(pdev);
+}
+
 static int netc_ierb_init(struct platform_device *pdev)
 {
 	struct netc_blk_ctrl *priv = platform_get_drvdata(pdev);
@@ -840,6 +877,11 @@ static const struct netc_enetc_link imx94_links[] = {
 	{ IMX94_ENETC2_BUS_DEVFN, IMX94_ENETC_LINK(2) },
 };
 
+static const struct netc_enetc_link imx952_links[] = {
+	{ IMX952_ENETC0_BUS_DEVFN, NETC_ENETC_LINK(0) },
+	{ IMX952_ENETC1_BUS_DEVFN, NETC_ENETC_LINK(1) },
+};
+
 static const struct netc_devinfo imx95_devinfo = {
 	.flags = NETC_HAS_NETCMIX,
 	.links = imx95_links,
@@ -856,9 +898,18 @@ static const struct netc_devinfo imx94_devinfo = {
 	.ierb_init = imx94_ierb_init,
 };
 
+static const struct netc_devinfo imx952_devinfo = {
+	.flags = NETC_HAS_NETCMIX,
+	.links = imx952_links,
+	.num_links = ARRAY_SIZE(imx952_links),
+	.netcmix_init = imx952_netcmix_init,
+	.ierb_init = imx952_ierb_init,
+};
+
 static const struct of_device_id netc_blk_ctrl_match[] = {
 	{ .compatible = "nxp,imx95-netc-blk-ctrl", .data = &imx95_devinfo },
 	{ .compatible = "nxp,imx94-netc-blk-ctrl", .data = &imx94_devinfo },
+	{ .compatible = "nxp,imx952-netc-blk-ctrl", .data = &imx952_devinfo },
 	{},
 };
 MODULE_DEVICE_TABLE(of, netc_blk_ctrl_match);
-- 
2.43.0

