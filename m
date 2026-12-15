Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797317968;
	b=X7rqWIf1yA9o6xc8oxqOHiqkSXjZVJHxdPbWR+cVeIKfS5Bwmn3yU8mje9GHHGvXCZPq
	 XdTI0HsXCbjZOubGW89uGWXEZT2AMJF/4ULY/ns1JhIJKqOjKxipyyXumyYoSDIF+Ky0E
	 J/eizqmR0u/ntF+OuLEl+sXyUQLK+0QnKD+Q0BLYOioMdfv1oNoj70LXo2KKQ9aGd213P
	 FZ2Dig5RZRwDoSZzCOyPqk9H0dX/C5iCzKFuBfzct4SCy7bO/ldxkqRLWUIoRNMW7l/b8
	 p9s9HcvN2PO8X+Fifp42qFQuTwBJTwP1sDSP1M/oiiIAId4vQm/nkY3Hf4NtqTIeEeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317968;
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
	bh=dZZQP+lgATkYJqHAvgVRECKdf+V7Mk8rXt92H7nXni4=;
	b=sJGg4T1kY7zQ3d1omn79ZSwz9VvQv5EtTF724y2E2b82Ru26m+hv0hvoE7Gn4AxjNzol
	 bmXj2eDOESIcSAb1PnctGjz+0jY15mW1jmac82W46zcb9hg9yqy9C1p3XTHC7o9RUaP6b
	 YAZCp5LjLIm/UKRtO/A5kQOY9oqXsFp+/gx+ywt/dV/QIy0ppCzJBEwEYEViZZA4CS1Xn
	 oXBH1VEs69H3aPnGcK9Jqevoj6VgAFvC+cC5Aw158us/+Wp4S+WbndZp6naEChAxBzln+
	 74VH4oJMZyXAEQyR5ArFxaf9x/vCDFDv2wE3ImuUikBimLDE/hRkAAQXqgLWOygGIVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CElfzNRL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.54
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013054.outbound.protection.outlook.com [40.107.162.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56EE606A31F
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 06:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CElfzNRL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O19/ndh92iknpV5c5fA+f3rHqHvnbfpKiHdTPuxy5SZ+mSGZ7yo1YDE2dDHzlvQHd5UNgQCfJoB8e+1gJVq/arDj7HRo7SX8OW3T/9F3IVht162cYzI3bUPJ9r/UW/rpEv5U00i9LTAVsMsI5oS/cnlH2lC9Nitu3Oiz2CwXwX9GqxQQ+DzJChwf+k1H9FlfnQvCqG58Z9QM9DAhz5jOjQYnFNUdF7Y57WzEEnikGMM0OsEJeNE9mXLCOIv0uWsYcaaR7WFcS1+NCMzuLLwnek5r3M0LL4YILfAvT6Xc/tZ0Y72iqYwkWbRKe3IUKgFqaeTo7nE/mhT2ZoI4IcSKYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dZZQP+lgATkYJqHAvgVRECKdf+V7Mk8rXt92H7nXni4=;
 b=WhereIEK/4ghqxYlXucETj9VvBCIMfw/xFf7bcx+e/57Z1QTwfT/BQi1EwstiYcInNbJNQJJfDWqmjKsTDOSkxrL1ERTQpG4yo5UzeBkO7DjHp45NPvHeqfgq9jw1zACMn7N00NgiXyMgjueOjMu5PUGj8VYtYAtAQ8Hk5jxSQt12JWuCG8q8McBkWzGjulsQax0Ihfv8TUkbMOi081pBtPq832RmiZI4uIs11fmj6YUHgsqjId9L1WMryhdEaCClwmgrfPKFCWOt+4+bFzhLANP+kdYcX8yele8qtTg9atjaSbm2aeoXSC4rFs/J1MJeb7XR0GH6yS4HmPJvdK7lA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dZZQP+lgATkYJqHAvgVRECKdf+V7Mk8rXt92H7nXni4=;
 b=CElfzNRLCGokqmRgUbCamX6QLgeeC2n1S3LkfmyBSJYMwNKDjH9VUGonkOEu99CUmP4qOBdrT8DYBJifQIbVoyXVPGM9yj5kRsIh+xMSuiqLaMkbfeSHjlZogXQ3j9RCo3xq5hswiJ1nKiCjG6ulRCbPTo+qHr0ai8ZwDdtWnmasfgJhwussRFmNWBMrWs/3aPZpDEU6ThMhUM1RPnzJP67uvj9MPQv7ACGIM28Q14j9ZDmEYro/lZkOwR6oHCSzpHv+CKOtgVkH7OfeJ9nbV/W0v9kg2aopnNt6XW5KOy7Dl0502x19lc5MI64rfxak3VLtUpRCxxXLPQAhW9pD/w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by MA6PR04MB943406.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 06:59:25 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::44f9:8126:d264:fdb2%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 06:59:25 +0000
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
	Clark Wang <xiaoning.wang@nxp.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH net-next V4 1/7] dt-bindings: net: netc-blk-ctrl: add compatible string for i.MX952 platforms
Date: Tue, 15 Dec 2026 14:58:40 +0800
Message-ID: <20261215065846.3525103-2-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
References: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JH0PR01CA0114.apcprd01.prod.exchangelabs.com
 (2603:1096:990:59::19) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|MA6PR04MB943406:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2ab932f9-371d-4b7f-a446-2623fd23f560
request-id: d4f2894e-3cae-49fe-bf10-08df5a78f40a
X-MS-Office365-Filtering-Correlation-Id: d4f2894e-3cae-49fe-bf10-08df5a78f40a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|7416014|376014|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CWhJ6Dh+zodjaQhGjFc5FAwFq+KNODuEaUTX/alVQuFkicJbFCkkzBv2tE9cewH6aQ1VreWYKnfC3ttVIhUjh6kfpAfXq2RWOJqC2B0wayU1D6v27i88VmWPPbIPr0pCGWoDuKZmrRY9srd3u+49RZm2grn1UtOIIRNowqPoT3HDayQ4hhKNX/yLoPaytxPyR+nqpypBals9+ptEy4Ql8iVdHX0T6ECy1kEwClphd7FcXpKvnHk7Xob5bkHozXjbO832ZlhjMuJiEZkng/g+hxf/oEiJ4etTPybxMikDNpW/m8bffm5UMN7+YpI/2LzVSOsRkJ0hRdARowoLYM4EG3v9q4izn1t40E63ukkEqk8mBT1n7wFgcFN/rhhGf2j46AR0xuSt9A2oTuDd3+vK89rLrhK83JCoZhL97iglWr+CC8hUeL9ZXAUrRc+XgMsxgOHO3zTjr2F30MtY+TXrZ2DwaJxPT44ZsACbR0p/KSSCX4TuCcYHQxwhJq3gQbToPvvJgT3NM711mGaLbfbbYMHYuM8w7bslWgMGudhi2Fo+CNppp8T1zLahttQJm4k2PDQhYoIQvkyaanUBkjrY8PWxu8BH8Uzjz/f6Uy57xjFM8+KfN9v9i5188ic6RuDefJ4wquWFqWbFJI9WDMGbT1lWsSsVlpw03pr40GBupic=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Rru7WL1x/bAlcDD2GZ1ANdIv7fOYwqaeQedgwnIySBWOgagK3XJzy/q+OHzV?=
 =?us-ascii?Q?t9ErboO8m2skmtZ6LM/5FUnWfL34NioAE+w+qxq9B6Pa2S0u04Crbmk4iM5g?=
 =?us-ascii?Q?3V5Xw0HXW4lZVAadQvZJc72CwAaaCPNFA0uhavLfqG56C/bJAbJ0/NE6LkR7?=
 =?us-ascii?Q?myVVsVLTmIolnV+HcxEWV/uUokbdCQVf8ToTz7X8pkPtdGZz14E+pdxdGMhF?=
 =?us-ascii?Q?rRWGbTxaetlMnU7SAm9R3wapvo0v0ph9/97LXIRf6RmSVPLSlBwTVwRslynA?=
 =?us-ascii?Q?XeXp5RgjAuDLWQz77PLA+EMD2m9uwAX3v0r9Zb+1WvVUfdqgnK34gXfG5uf1?=
 =?us-ascii?Q?ItkkWJCxS4JknmMIviWp2Cf20i3TX4/Hhq//lPy1Nw8S5965CAZqZo5M0cwj?=
 =?us-ascii?Q?4yNPhbEEkPPbSWZa4nbNkglDu6SB5McIE/2ACzUXgLJL6QcorLkqAq+ns40n?=
 =?us-ascii?Q?LQRsxH2eDgNQFAcM7zjfCBNRQ933HYeu6crZrMPHztVjk/uq5pJ/LOo10HVi?=
 =?us-ascii?Q?bRQnPR50fCJNoTZA/lmq1GeIZHZtK+Dtsnp6/En0ujbw+cVEOYbtUuVf0Yq6?=
 =?us-ascii?Q?pUWqQ8LzFTsUwMoPIotlx1bhOZS+sirZdyAAKrpnRga9b0UiuqnAZlgSjB5s?=
 =?us-ascii?Q?gTkfr5wXW5Qv/R/iPZMhkaih8D77ohglzsroR/500etk5Jzg431dtYv/FaQ2?=
 =?us-ascii?Q?wH9lCT7oZ9I3/WUzUxkJ58m7yPEcJKynO0eQSP9xcnoP5eaiJpK3oUFzsxli?=
 =?us-ascii?Q?b29N2b2ksK7VtKYQjTZ6s/Ky5Io3QtDp1VgshrllCXgAzwFWiRwoZ4/udvvr?=
 =?us-ascii?Q?0yt8yFFIcWNIMWTgOaqDllLKS+rQ4XTSofxBth3RMYw12vVZPcSV+00ZGHMY?=
 =?us-ascii?Q?XCK3unqixuSuBtNwmRwNcTKBodm/OYCDC96OwuZSJ7Fuy/poQ0zAcDtzRMcy?=
 =?us-ascii?Q?L9YoOQeGRfJ1srqSIp2iCt7hMLIVGBCBipnPtE8BRXLO8Grq2Xs0bdyZOrBF?=
 =?us-ascii?Q?wFcaHzqdkvJ7EbacaERD39PwdgsrspJhRVzUjmdFPgCY1gquJkaPOk+PeSvF?=
 =?us-ascii?Q?7wFt7j7Ab0HWRz+8C2+UqTxGSHHoM/7LXqPAukg/lTQ6KNP7yPcmR5MN/7Yb?=
 =?us-ascii?Q?LnPON3ta7BXPeU07Rj2AM0PaEuOce3dh7n/DfC0NAY3ra8PXjogki3TqKOXd?=
 =?us-ascii?Q?pJ64wXEL7juSHUWAgLW7Udi6fWD9jByHFM3NRYgYhRH2WVP8LAC756GQKOn1?=
 =?us-ascii?Q?6oYD79m5u+1DEeKEzObLwrC1Oepl7ilGiRr2ik7s3xCP2GXtEo7xX4vbejPk?=
 =?us-ascii?Q?YGOWxjzc2Ez3dqDkGeQLDSp3tB69E733kgUVqJfhHD22So0Svpu+9rtf+VPo?=
 =?us-ascii?Q?T1sUC5UgPIXIrAjGsxP5pB3OHTUp9l2BZtizRC8iR91nlRLFv+IdieRGSwYx?=
 =?us-ascii?Q?GkZDbt8KUgKI4cMvkHdtHO9iYQBJv+FsdZlVkryIMPZGw8PTAX55QOonBexn?=
 =?us-ascii?Q?io1Qk+9SK+C7DM05jUAT2dAeU4ad+rVTd0jEs8J60JFDP2XRrS0BCA+eRpfE?=
 =?us-ascii?Q?M+caXKtp0hJbKs10vLSWfVx7OA/A/vxtuaElmajF45mXotgIAS/j867wbS8l?=
 =?us-ascii?Q?VE1ZuxIs6I8/xpEEYJ3dAGZaK1C9xDG9g7+ixB4u1Zebvk3oW1SUvRLnT/dg?=
 =?us-ascii?Q?dxQm5mKIuf78giOQAmawUiZPsjdLHkDwKkh2G7VkiUT5eFIR6CCcq+h5zPYl?=
 =?us-ascii?Q?J8B9pO2qugU+q2wkfXptGNotYAwkk7ozsv3mQExV0vf76Cegx5MO?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4f2894e-3cae-49fe-bf10-08df5a78f40a
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:59:24.9606
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lqL0RpelAk9D9mE24kxWX4K98CD0ogjEeYjR+iSn6G8/sbS+6B3XaWoAlwmK1JGRSSNsI1kGiGYgQcs9mje/1B1utKXPt8W+D4B1/CLTJvsuQxV1bfog85IcdzecE/De
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA6PR04MB943406

From: Clark Wang <xiaoning.wang@nxp.com>

Add the compatible string "nxp,imx952-netc-blk-ctrl" for i.MX952
platforms.

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/net/nxp,netc-blk-ctrl.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/net/nxp,netc-blk-ctrl.yaml b/Documentation/devicetree/bindings/net/nxp,netc-blk-ctrl.yaml
index deea4fd73d76..c443fe0b4693 100644
--- a/Documentation/devicetree/bindings/net/nxp,netc-blk-ctrl.yaml
+++ b/Documentation/devicetree/bindings/net/nxp,netc-blk-ctrl.yaml
@@ -23,6 +23,7 @@ properties:
     enum:
       - nxp,imx94-netc-blk-ctrl
       - nxp,imx95-netc-blk-ctrl
+      - nxp,imx952-netc-blk-ctrl
 
   reg:
     maxItems: 3
-- 
2.43.0

