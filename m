Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635685;
	b=TEYI4wZKwjmZBMpLneOdHy3YVBlEKdiwQ4vk7Oq9m2I94xsMcVSWtdBklLds5tCViyST
	 yXQV2GymHS5Wib7m3MxGQvEx76JlkGN1NNOe541Q2gW1WsPSi3FAkozppyy0M4E8BMAIF
	 8PfC+2QM2PIxr1EjpLpto+KMgj68xlKzx2dEBCl8/xuwrehWc1zFwOtryTJdQTtD2fxXa
	 arUk/x9IBuVGfteGxyEwwahc2/mtyE/AOgvX16p2OWbut2dWKEth7IoSM5+j5G6edQjIe
	 Td/Vrpe8KYlEob00ZjYcCL8KRnCfUZb3KCAuZ6dZ9/UUtgI1FHh8I257G42SJ+kuN5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635685;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1frgDtJ0582MFW2z55hvYtMyIyuBxibzcowtbVAx6rM=;
	b=2ecVT69D56nNyRMuODpu6/Ta+8hvAZA5FZBw8OEj2v0dZVaE37BoU38UU/1SiRjRrSmH
	 +ByeMGrRZyhdf/EKvSQq7MbAJcB9tcZZlPHlTmM7oizo+lHQzFd+08vSWokxZKz1rksVM
	 jd9idKkmVrowJdyEkbiAF7A3gAGOy42T1CKbDduVf5pBrASIakzz1oPwIZlCWp9mLwWdQ
	 g7Z0W49h4g2OLMAieXWN+05qD9WXZQ+LSsSvtNWRYL1HRm9fqvCTzk7qonYNM13HW5tJO
	 CUSIeAsq2hVDyVZQ8fcnyaq4rNyzx8q7ouh4p9kPcPBqMivGQNll8uE95UkmSiR9U3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oQJIGfmh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.35
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013035.outbound.protection.outlook.com [40.107.162.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8F3606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 09:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oQJIGfmh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jlYQ1odE0rOzkegA/Nmn6xr8+BSqrGUt+iV2n+pOapN7gSOM5vfUp5kKRLO+g/149IivKEkaBHbSU9ShDXQWR8gKcgNFDVnD9dVDa+s6hHIAiqKCT+eDSAwXa18mlorM8JKhKs1vvxrFVl4tsSOr51yW3NvlLCc54xfnqACYu8/sgxTjL4KwoonTKUohHr2dulH9oYVCAQffZSyDzW7WYgZZz+Prsf/FggV/fZiojeuGscIzUsDTkVgPPgLxt8eVPtbf42kXPc2Rc+14l1BVqwg5bk5PjRlqW/7XaW8fdjXX5MDdV4q3O1KO8pneV34Oe2eV4b4UaRwU+27xE8KIZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1frgDtJ0582MFW2z55hvYtMyIyuBxibzcowtbVAx6rM=;
 b=mlbB3c7tP7819FsaS6VImoTCRj/K5uaYdRBWscAHdrCm4QIe+gu38zpTidNyxX5bxEgpS0F1u1hmCIExBNpVJpVDrhrcuIaLQOlrDCnqmJycNDw7JMmTJeFYteYZgAx1oZAe0ADJ6LBlRPOlxfIVOmbF/rlVN4LZTl5C2eAHYGopcrFV5UfGg8aB5xNgfLUPn1gF7roNGIqeflg7AO8QcXhB8mdSxRzJF7MAfeFnxY1DVMJZBQm89kxEgk137sHcj0wlY+1/F7fvSG6WwCVL/Nmaohm91Tp/rL1ttEPUZLE4aM0rxZg4JhNzsly8+nbVAjukzTJDeKvpjTq8x3yOvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1frgDtJ0582MFW2z55hvYtMyIyuBxibzcowtbVAx6rM=;
 b=oQJIGfmhU2T5N1owO7ooZ7rxiSsvySblX5Ff5msJoE75F7q6ppQbh45qaHnIVgWlHEL7ssSx6PV8f7SUYDtRrLba+YYs44Y52FGSLHGxC1imCXkpGmz8HRI3Mffm+DRK+WC1ODOBrR9g0D5WfHcKAGnuxy994EJbzC8+VreZT503kJiFQagU6UyYU8qKjjOr2q3X554pPjoAJxjG5+HEwT49SGJQilrBlppBH998kwGsNo4fIAwUvQYrEkwivzhUwrgh4QO67Jt6lPE5V2vu379RYnWUvXoM9LeHZzDmau/IirZ8QxEwI2/9iCi3dlh+MMOsh70OxtDfje3T+N0BDw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by PAWPR04MB9837.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 09:28:00 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd%7]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 09:28:00 +0000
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
Subject: [PATCH net-next V3 0/7] net: enetc: add i.MX952 NETC v4.6 support
Date: Mon,  7 Dec 2026 17:27:28 +0800
Message-ID: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0012.apcprd03.prod.outlook.com
 (2603:1096:4:297::12) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|PAWPR04MB9837:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5bf4661f-6159-426b-97ec-8e1fc06c7827
request-id: 428c9346-1c20-45a9-acfc-08df544462d5
X-MS-Office365-Filtering-Correlation-Id: 428c9346-1c20-45a9-acfc-08df544462d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|7416014|23010399003|376014|1800799024|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|3023799007|18002099003|261102123227099003|56012099006|261022113327099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dLJbXoZgdihsQqSMBivtuLYzl5opXxBrTCZkEaFhsIe8xK9+SrVZ8T4xaC0N3kJkdcrsWaSYXT957fn+hFBE0SVM2YaQIFNiplZfvdHmgv6/rdi61rq6VTf+7ri7jhuUT0hHcEIm35nPKRRoMG1nK7TW3M6Ho9xdkykZrLDj6RSems9vJhr5n3PVdPpFMtFkrPFQgZdDVJdJHh8id4fUZ4Nk27EdU7lPqBbC4mcJrSapZsHTR6mUFDbUBABxMCcVsklkb5Q/4la+zG9+2E4MqsCtuYOvkasxRQh0Ghc6QlvdplpGMZCzoemIkCwKygf8w9P8pwQtT27yKW4P+hOSuMOV/C/4Dwpt+z+khw9yCNZwJ0+5ZBTzlPwxWJrQQ2bIZMlU03cmrmMaMZD6qxSKSuDZK7BNZILylvpHW24U7JhYDT/ItWpWttudC690zjKM41VBTBTAfMx7V2m8m89FUzoFFTsgBfvJ5J8MenrkDx7qUxrzqLdMtZDSfmL4kNbGLZULJ0AQLK+CgnjTSfimsHDrpEpUazuFWRrcXnIsh+tKE182bbr/QuxCfjvIXmr72FgKYpcv7c7NjHR8IU1lZX72atuNB9XipJG2bbXlzP+RFR7iXhz+iCffUryPupCz
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(7416014)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(3023799007)(18002099003)(261102123227099003)(56012099006)(261022113327099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5NO4cCJ7S1QtlV7tpFFbbltLQUMV+fnnHcnJRDUGMnzAkq6ZibufGpGPcbYm?=
 =?us-ascii?Q?999VqBte7/4tZ70vl2+3fUNANADNJbXXc9A1VijFQGTcmaBMEq4G0INnWqCs?=
 =?us-ascii?Q?X8iaqQse7dS0tT10TRjUdqD4TtQ44CfLGtbwJPmzIY6wo+RwgtHdegxFzQr/?=
 =?us-ascii?Q?fIXLHdKcMJ/pkRgrbZNqH+AKK2K/+JArAEU+o5PX7OOZwc1Ue8Bj8oMrHgKX?=
 =?us-ascii?Q?soIE8gEs+5okHDRjdvoptbrZQM+77WdstwmnsaqJFmhmTIHQWsP3fk067IVH?=
 =?us-ascii?Q?MrODVnKYymwu7Lkq4ox2HJEv4spWwBxyRkc4xqLp5NOFhKk7cUZtQjqDWExu?=
 =?us-ascii?Q?aFbVH3i/z5X2L8ah5Y8brW5bSmMm83eqEahwgZrwcGye9qDERcTBxF6/kMqX?=
 =?us-ascii?Q?5Uar5OWSkKxotAJkfiGTMEQFrljQDE7ib/1Z/OcMSJj0w9EKIeJQ2xb/Gn6q?=
 =?us-ascii?Q?5nRRVxYn4UBA/1su/tfu4ryaEoWOSGkK3DWYFmZ3yVxTSCtFHD7FFIq+PQ3B?=
 =?us-ascii?Q?axqi9PGXs+cVsiEg1hr5+q1nCV9zoiIgQJ3h3VjM/Ctw/ejy6DxGhvKK1X3L?=
 =?us-ascii?Q?cCw1Z2+0nz4ATchMf8z4wfGUDGVkvxVgK/ZxxZQ1XAxjsV5S6S8Cdu/qmT9e?=
 =?us-ascii?Q?g3RWsaoKWHEW1mPnWvOFc4Qpspo9A2EgoN4ynBkpekgMcEav2N7bRX0/gt3w?=
 =?us-ascii?Q?+vzMQEbk4tIasIZA0LlE66+sDVuRw/tsdEz+yk2X2q+yw8IW4FS5NdSy2jMo?=
 =?us-ascii?Q?XaByVbtKGryPjewQaF921RGhEW0CYBFy3PDetaAqIgYhe5RjT095gS/DTOfS?=
 =?us-ascii?Q?Scb/olfmNbOVasNLitxIOjrQI5FCZXfagorVR9yRSrDeFb02IkjdpR2/7OTp?=
 =?us-ascii?Q?icBoNGvuUWasDQuWK06YVm08mHUeepBZ1KbTOoAU//kqiv5IkDPRp9xFnUC4?=
 =?us-ascii?Q?vQahuwqwy1W41GNOVsFmbJI+Oe2NpQ5jJmPDp4Y61Nf04Q49okjKPQ4qjHSX?=
 =?us-ascii?Q?d/3B2UVA3SKlQuPsLD34pbHDRztlPp5z+oS4fDpsLovYf+W4nwNoOY5ds4Yw?=
 =?us-ascii?Q?ShIlvDVOcfNN19+NygCT8alDdpad6E1AXEVfDIvY2Fx7rAZl5WSsgSMEF6PN?=
 =?us-ascii?Q?dYwr6+u728hLoHQ0e7Jm+0WhGvRc3Ts5P2izUXnfyOvo2xm4uHnBAWGtVNqk?=
 =?us-ascii?Q?W8joj2+Mrsj9CY9RkqGN/PgE+47AmekeimHSVzbz2rE6smW6h3D44jP7K2AY?=
 =?us-ascii?Q?if4b11cj6UO77WCd/SLtQRExx02PEYa23lg4GJ129mWfX8cX8RKTkBuSmNKF?=
 =?us-ascii?Q?vf+o8W3kdle9dnIXpcHYQ1orUKT3fgBNJhRrbQGPVzJbDOZkMJzTiQv7IY6b?=
 =?us-ascii?Q?u8aixOXC+oZkNtnJAM6x+DqoEpNUE3fooQNtOLkQUwGxxmDy5ih712Eul/Hn?=
 =?us-ascii?Q?rU8TTBgOeLtut19vRLUHI5U/Oe83rx+8NzOSPWN7LMfF9JMxHurReiuEKzW3?=
 =?us-ascii?Q?VWy0nVL7++ROc+Q5UfD5WsJHfCSHS9TR6fm6d6JG2BAEvsTuE/arBKfSZidi?=
 =?us-ascii?Q?2QhZmzhtsKQdUva3SL9wl22Efxd5liDmW/zfb/Hzvv9/f3g5DwqoDsQxFFMF?=
 =?us-ascii?Q?+emiXsLTWIllp6iGfkbLTxRb5vaOdQV6xeJN+pr4mcchmFAAfDArcP+o25Ez?=
 =?us-ascii?Q?62Gmo1dYTL+73ePjBr0XcfrmYVh3Zmntv/JWlDBtRFPCDy15ZnYM6nj5W/Qk?=
 =?us-ascii?Q?4eR4iQFesnNPgzeD+3OcWIF8P8yIcinvexxkUvXFB7XE4UrLhCpS4rMvJhFj?=
X-MS-Exchange-AntiSpam-MessageData-1: kxoQP77Oa5F+pw==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 428c9346-1c20-45a9-acfc-08df544462d5
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:28:00.4688
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BMlKdo30OdXKXrbLliAfnqjiUL0ohzahqXA741hMJDlkNQxuKwKe+pQU7HvcXs3FFDRt+KmgFHgd2LVscaxIKftnz9wfx4N6GAaP384CYoydnw/MDHT1UMt91h0C4k+J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9837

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
 .../net/ethernet/freescale/enetc/enetc_hw.h   |   2 +
 .../ethernet/freescale/enetc/netc_blk_ctrl.c  | 340 ++++++++++--------
 drivers/ptp/ptp_netc.c                        |   7 +-
 6 files changed, 224 insertions(+), 153 deletions(-)

-- 
2.43.0

