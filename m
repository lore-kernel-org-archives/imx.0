Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635722;
	b=NUx66Cs/P718UQoXBwG4BpbyKk+xN//+/iqr4CAhFnaHQKyiguUIrML/IAI0hSXKOSE5
	 3Y04WRaHSziM8x7mpnCYP1JhHIdjgq5fDFvLzJ29uyy9UFzG+UazZLKadW9tqHyOllOR9
	 eZ8F1DEIK7GstNbhXtvXOZlAUruZmZfeXlwS8vQRiBLZURKQWeH6o4feRRjOf3enIC7GT
	 Gn6Lde0O16bmji1CFsZO4ttTuYf26CtvMrwnerVuiBUyhZ8uTbcBzGPSB3K9NttqlXlMz
	 KTbU2CXDtfDATmyXFcXS4FhAdc2iYfU+ArIZd56MrO3Q4siRclPRxhCNtrh1HQo30iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635722;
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
	bh=Opm0bkBWoh9Zao3+KYGuxAdufNaJHXPr0vVPKnCIaxk=;
	b=wDKxf9cXaFu1NDhxB/idgrg4RIeHbUlDt4gWy2DeUT03KKr37dXdh6OrCcoY4cm9T+/r
	 uymJEZz7ucySe6ag6WocTYYSBTqBuqTLqnrfTQF0lZ3Ewkdl+O0GHYMpKH2XYHhun+J95
	 GrkY6EoEyWl/oRRbMxRfLkc5foGQ+zmG42UWKdg+3IPmwJj7piHWenl/AomI+dvLmwFdU
	 X1rUcnaOMc9o57Bc3wv1oPQwVWTV7Ojb5dDOD8Uq/C22xmzSSrqSnL88Cow28o6ihb6UN
	 7W3mqmfMBnz+nioo2uMvyb8QSXvlPyk/FOvGCfXLngE6grDg8x/3FpPnqp0GoH7iWlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QMhLoREe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.26
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011026.outbound.protection.outlook.com [40.107.130.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19677606A691
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 09:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19677606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QMhLoREe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eiHzMsz9O0juCSSK4YxzWcyThdXn4N2jRrV3Id1cTmPJW3D4b4GPNRbBwjMu38fFWH/fFUYl1wurQH+PK8pzzXrPwaPf7qdzQkjh07yW+5Vfb3LaX/qeqAW4rdlYjkARq8eQm8EjK3h24PhkEkrXkqgWKrrnqLNpU04+81VOsItWt2XQdEk8/hOEg7O/Z7KrPwUTNVvIU9XQtRBsRgUsm+9zSmZ67KViMD31/sak+lzoh+Jx1YsB9F288tEOa+6JSqfrCGUhgn9mC92GWgBGBnDNpMF8BC/Pe8coxWRqwBnNlBqb6mebVyKh9hdZafsJ6iFJAJONJTGPzPV/ceR7OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Opm0bkBWoh9Zao3+KYGuxAdufNaJHXPr0vVPKnCIaxk=;
 b=xPKQMUHJVK0lpzxZcpY+fxg+xv+CiFqQ8PzpQ8HQt6C7IHdelaATwlrwsUzqDehXnR+Jd6XZzo69+i1lhCsLmikVNgjbYSSlBpMkQaBh10ddmWr2KCMUguHoKxJpRRRGtzQ6NPICwyHqyw5ih8J7F7Fbn1IMJE+/ToFd5mhGk1dt61YfZNbWGzLmOiMkHGFw06KaeVgSI93RTuvaSjHhPmvTN26FxVwYKFL20zMJgOjiSi/t2HuXZTmBBaEJCG49+r+rAgZBAfuqhY1pP+WQcZpuzReG5YMNk6e6MbT0bYjHSsXH7jqf0H1wqrJzzSMZ+XCzBZHwZ0C8KfuGsbZAVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Opm0bkBWoh9Zao3+KYGuxAdufNaJHXPr0vVPKnCIaxk=;
 b=QMhLoREe02oP7wskCOllGBDM5TPubw/vQ4I+5Pot5k/Le39tqaPWY9VnaSvoUGBCSX4HkqnCfLgTHxm3s+LDfZMnFOH+3t5XzfasavVwI2ws3/TgiSOEODhSmYUIPjFnSQE4EKxajkP2ppaZf2eA1V5muxEeo+oCOlDo373cpSQTcQOrnJJ8t6kCnT6BC98og+0S6cKZuo+o8n6vKSxsIQ8r7XSAFbLiBG5tGRz+MEBY9vQvU6Glov9/ONth9S5pH5ixHuiT8g+F/GkJJEV/smC6E1cFWkJDDYI7/UXWpIMdZzjkUj0QkfRf3xLi41i9IPnri0kvWqF8Tr1/YsP7GQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by AMBPR04MB12181.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 09:28:35 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd%7]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 09:28:35 +0000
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
Subject: [PATCH net-next V3 6/7] net: enetc: add i.MX952 ENETC support
Date: Mon,  7 Dec 2026 17:27:34 +0800
Message-ID: <20261207092735.3028324-7-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR02CA0003.apcprd02.prod.outlook.com
 (2603:1096:4:295::15) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|AMBPR04MB12181:EE_
X-MS-PublicTrafficType: Email
client-request-id: a62e60d5-5f34-4abf-8a78-580c00903373
request-id: a6cefba8-eba3-4d2e-9c71-08df544477e1
X-MS-Office365-Filtering-Correlation-Id: a6cefba8-eba3-4d2e-9c71-08df544477e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|376014|7416014|23010399003|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	08R+3Ta0GBHHeUpuZEysKkmZnTFaoxhUpj7832Zv0tWfE2kJ5IYNYBYek0QaGJv5OgkBbgly1AjVCknQ74kg/2cGLpF7RVHhTxCY454SzVUKl7+7o2JrSZlF51nd4P6vPQKPI4eHhuAauz52O59OdawUtAINlDLoUvwNYlRRgyHYFtrm4yyU3+QUFSRtZtqtu/LjAztbrEwZp4gz5K+zNYZk7eYpb8WWrO+XcKBdXttzMUDCrvgVTBrV74HckSJhcOsI32Ca15wUOHy5Mbu6W6NEPC/ATU1P1wSOMGZYDJ9vCCdwrxoMkXshwVKfbCFqPIF0ZKJzqZM8ln+nG0YIMYT7eOoC7ebRoXfU2E5CZw7NkRIHHoXwCEwaTjjczwKnHZhV9bD+qto+dO6EBKdoVsVMRtrx17fNb96FCkaSqso3kzW+nw+9+ZVdzWyU8t1C5M3PNnNoMUwMGzYzBPtip9knX7yRUrv7Kwdc8dgzZhmB92EzHmnTHbxfb+LXgKrMDmvhYztGv5b0F8Mr4J4Y6pwFxH1kyhrudcedbRC4ClCuj+CjBgc75UFOhFKDp8XOT85lRX6zMyMr6LTTFblEleVdseFj0q+wrxRfW7dUiUzUekWz0CT1/mC8eVdYqKERTZDCBGe2HYmu2MJWyfsxo94qBll+5qih50vTRmejEYM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(376014)(7416014)(23010399003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mw0Zk6e01XbNpjKt+kqdlES4wWbjYxdPNaBys5TS0vdMF2Osz7naZ3bJ/YFM?=
 =?us-ascii?Q?xsDIiU5Dh6F9GHF6hF9TfcL7ToypaJWJ+k2CGm1Ul8Ln5YwDNdjSnQ5rw39c?=
 =?us-ascii?Q?HjkKAHNee/odDALeVbcCTg2WdFU20NtAK1nLXy/SsBtYS+blG6mE9tJ+7K21?=
 =?us-ascii?Q?nr9DnpF65rlXZZZJ0i31tk7mxKf7miO1aVatK/+fYqHkVVhxdNOt+GZ73Bbj?=
 =?us-ascii?Q?+aRy03Bj+ZwFT9t05h9F7RXtjpVFpLmZTvt9AoENrze3T+KqUx/TSrMCdgw/?=
 =?us-ascii?Q?YF7b4RKmrzDNhVC3Ik3sIAMg5cwXVRSHd6kgrCRlivObxMbfgbrcrSqcUzd5?=
 =?us-ascii?Q?IwevFC5i7zPsSLCETxeOg4imvbJKowLGKmjNHZ8dFgKjRlUdWXiuhzglPmYa?=
 =?us-ascii?Q?PsGwlXN/Yn2wFyFNl2kLupN43Cg4zDrP2uASg9ib9XSOI9IKBl71sAX62Zdt?=
 =?us-ascii?Q?9h1YY0STYzVoV/ryhpH5ql+TjUaatbJy2vH1B9Wp1yQoWi/ZsUDfsFIFjNA3?=
 =?us-ascii?Q?j9in7sctGIriqpDszCvqjXoYtFEF7+cr96rFGzFQ5MV3A436lwVPfAeI9225?=
 =?us-ascii?Q?wOcqP6eZBp7oBwqhR7cbVWhmql70Qk1OYegOBGOltAGL1kDVAcRirdj31YRQ?=
 =?us-ascii?Q?vk3zdmhc37aW/38BbOtZ/rqqxTAsPDuNvsV65/1v9olylM3IbWsW3Klf5bC4?=
 =?us-ascii?Q?2k4ZnBrX+PFt3g8XiaIRxhhU9YcIiNRhETLreaCeKMLM2DUftJ2SpUFh9WLU?=
 =?us-ascii?Q?YuK8CX4dmPUFYuB7lrJ4L2Z+hfAcVjQqYd5F/NFwjI+oVM/f36RuEcD2zRmQ?=
 =?us-ascii?Q?OrACE115qQTEHRvPdHQsIgHp2sVFOUQ5j14cu2P/2oEIktVzuRxwm+iAEY7D?=
 =?us-ascii?Q?SwtC4lef9WrWpToNsZtPMTZrE+9rMrOnsGHesoDw86+QM9ilD3bWfJwR3hnH?=
 =?us-ascii?Q?n82T/9jGg27Vs+KGgLMszHcUXapTntY+/YbUUMLjzMGdCOo2evUWa0aLlThJ?=
 =?us-ascii?Q?/JFcXPAkMsUwplLHHEHgwOMyKAMDicECEYf7C9Khs/AWoEjg7y4fb0X21UwC?=
 =?us-ascii?Q?3gYy0gIdPH7yDYT8Y7pvr77zwNpEf2nnxvJoqAWKPUzWEEygC7nbqQepWqfU?=
 =?us-ascii?Q?gzXkMJey1mkG9Si0ax4jh7Ppf60kJh+e+1ZqxJn/OiIoW/0t1SapsUlb2pHe?=
 =?us-ascii?Q?8zF7uMP51rT24w8cShl9lG1rutwvDFcftPhdrJDjCF5IomxDpLkohCfklWkR?=
 =?us-ascii?Q?PkqTgLLOUNDudWLtCTPhXWJtUGJmlhPLdHk0dTUc/5sjL5FO6Kpg7lxVquZT?=
 =?us-ascii?Q?0KnrVQtS9QU0q8fNFZ3zYphkXO5fUnycCcTIKKsxuwenCem6EXwuWXGmzWcK?=
 =?us-ascii?Q?FaKZMP+93Jhnt+uuVd6G/TfPfRu0rU8RBV1qYAAhiREmpvHGLWk1HGkMjRPm?=
 =?us-ascii?Q?sJL91Lz6uSCr2wROOZS8gOobUCk2QO+WnGTDZ1UkWWHuIhjXGcUO2jWV6TXz?=
 =?us-ascii?Q?JVyWyNwZsgu5W7zsoc56ggPKF7qzctK0JIaxc+z+hDL4MSLmmPKX3NkQ4Lbp?=
 =?us-ascii?Q?3S60TzPoB2b4tIBwfE+JE1CSB19q8EKnPKKeMzN/W6BBizdzUfrc8QZUnrDW?=
 =?us-ascii?Q?JwiDgKovIHKqQqaPJkPkp/y+sYDPmJBQMAyaSYS8JXLyn6sWw+8pzXfo5Rb7?=
 =?us-ascii?Q?HUBZa3y2aCxqCgZe/fQnxhzY0bFI5GW60t23mNf/J91Y2CBaWPVGwPbP3dqU?=
 =?us-ascii?Q?49GddFaogX49ATTr04m7L9sGD6E5tHclsFi/xY+HPnAO9gNPld0P?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6cefba8-eba3-4d2e-9c71-08df544477e1
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:28:35.6473
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TAOtLvtfsYY03m3aYO+uTIOozFKsM1N3fbAlo5Ksq6gPUdLdFpascYEl6uaiTa2TVFXCQxXIMYI2pXxu0UKp8dqix3Z6ypB6EvraQvzj4/jq2tIGkCwjy3bP2KTI2yeU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB12181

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

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c  | 23 +++++++++++++++++++
 .../ethernet/freescale/enetc/enetc_ethtool.c  |  1 +
 .../net/ethernet/freescale/enetc/enetc_hw.h   |  2 ++
 3 files changed, 26 insertions(+)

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
index 8e6a9d366d40..e0648f5a0ee3 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc_hw.h
+++ b/drivers/net/ethernet/freescale/enetc/enetc_hw.h
@@ -415,6 +415,7 @@ enum enetc_bdr_type {TX, RX};
 #define ENETC_REV_4_1		0X0401
 #define ENETC_REV_4_3		0x0403
 #define ENETC_REV_4_4		0x0404
+#define ENETC_REV_4_6		0x0406
 
 #define ENETC_G_EIPBRR1		0x0bfc
 #define ENETC_G_EPFBLPR(n)	(0xd00 + 4 * (n))
@@ -1049,6 +1050,7 @@ struct enetc_cbd {
 	u8 status_flags;
 };
 
+#define ENETC_CLK_133M		133333333ULL
 #define ENETC_CLK_333M		333000000ULL
 #define ENETC_CLK_400M		400000000ULL
 #define ENETC_CLK_500M		500000000ULL
-- 
2.43.0

