Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797318044;
	b=hbSxUQevOqIjdc0SJkq54auDkDKcUPFEYJqwQAaFKn0icbryEZFDfnLVmku/Qg+E5onI
	 Jwp/NKiyR4jJXRtMCw9k0Rhh5JpXtAcdDCsyg/eRvq0p5fp5evTmJGhIEKVqqjZNZOLXu
	 8AMEs/tiTK1WoE968oGN8oDNAd70UaZzrbrWYsIwp/CKlDyhH95l6FxE/InZGRtw/Zm84
	 LBPciJXEuYRBLldBaVui6N0ZV9VyhiRZoe5dN6gQxtiw7jCgf9wJD91DG49d6f/0FkSNT
	 mp4N//sXqR8l69JVyxZzOGHF7R3CJILf8VmpuMs5le+L5GYFSEBsK8b2n3rPTnMHgZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318044;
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
	bh=mYE4d387iZ03YffuYCBIedVDQrhhgLfCIbCVEFODmJE=;
	b=rllQPBLlXEW2ukuF+I6hCyoE7b59WsE/jd1L/Ys8MAJas9dWX19t3vZWyGjOwKUE2VX2
	 ixQc1wtkTc3+XrrT80oT9aFbA6pF3fobGtcsIT8Tw5FmeXXFy2kKBC+QYo2dgsRnhOzl6
	 TQqqVAK4MC0DHXpEX9jiQCd+pOLHV/1dM4fL1ILxw71nIyAHh/m6GmDksTWaZW24LgkDn
	 pWNJR/gBONESu35C7oDmNHQJW7yTKZLCFrUKh5iGUGvEJMsyoG5jJgqgFHgGDG5vrqI5L
	 bETdFtLt7bMhcOZTXqR6AAYu2xgsurRkuQmHhlUxpp2JoJDoLF3037lmBQxcBa89zwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jDZyjjmX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.31
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011031.outbound.protection.outlook.com [52.101.65.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0547606A68B
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 07:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0547606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jDZyjjmX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eef51xsmUMdDzXe963SN++pgyDhF7FYt9olAygDc4cGuqW9u44zijoIzUsdlPotcMqlqAH4U0eySPBQ77mnq8IRiHkjICkNHZHexjBHIveqKEcoDQghm8jc9jenkh3WpHYOtwOfVcCZZcr7unSiQNMluyGO5StvoIqnQHWvZB36XXTs6toxsBosXZhyzQblOADedz2AEngLJdC5X7rhCOgLNPwo8/xbLEUgMXerwY54l+HiEEr3BNXKBW+IHc63rR34yW251F5OuPwnurD5lOJPiodgxv2P6654MxDacl9Eet/C3IZiOTKhIcmD3SscEbLvL8GwT1MHN3weeZtkQuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mYE4d387iZ03YffuYCBIedVDQrhhgLfCIbCVEFODmJE=;
 b=KQYyFI04EGnjD2HvXzmE25Dg2MvohEJ2ZAA6w9PFIK2w7TWHuDQ4QbZe7P+zHCuTz/xHTf1VKsXJ6yKEBolgydHrffV72Ew+pe4PYm1+URWZo+PVECDocSnfP6FoNCF9WKt981rO5hkY/JDZ0f6tEzxePAXl/f616V9QVi9up7u9bwsV4gGoeGTbqwqbrGh3cWyNxeaKd9+YtW9n4ECet9ntdA7/WzmO3zSa0WDPnKs49E2PVrqnuqt21P8yMJ/gMoGnPfsWRRjPkBjlcyHi9F0mjXshF6lZaiVpTdIc2Ver2kBeMKHjj60sFVbz9LveCLsf2sImEBhqdhXVRJpltw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mYE4d387iZ03YffuYCBIedVDQrhhgLfCIbCVEFODmJE=;
 b=jDZyjjmXR4sL1DWe/H8/JiINSlesMcZS4kllv2/HLoS2OiEkn0QkHGS7tcA4q5baEPLhnnPyJkPHrgrEMWgT0uJ8wGgdmvFhBRgeR1OJyeaVuJ1CFqLIQ4s/gZsAQSU7VO832c7AgRUPsOJBSBh2cFlk/RlxJ5Vgw++L37Ujrjm1vp8q+kEGGXAdPOaN6yDLKJwe0XA54gKug4zokZ2vkxqorDKKrCe4so+yKdCRNuz7R3yspJi2RlHGDwtr8iajlQCT0rTHxzJB88UNVrHYGozwx/RKprANp1AeOWXW/CQ4+xO2oHzRiTRNjD0Y+MY7Z+UFJ0X/BGZICwaRxzkijw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by AS8PR04MB7896.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 07:00:36 +0000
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
Subject: [PATCH net-next V4 7/7] ptp: netc: use 133MHz as the default reference clock rate for i.MX952
Date: Tue, 15 Dec 2026 14:58:46 +0800
Message-ID: <20261215065846.3525103-8-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
References: <20261215065846.3525103-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0009.apcprd03.prod.outlook.com
 (2603:1096:4:297::17) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|AS8PR04MB7896:EE_
X-MS-PublicTrafficType: Email
client-request-id: faf43625-d7d0-4e46-8ab2-027d0d42bae4
request-id: 3067eaf9-0cf7-4929-a3ad-08df5a790e29
X-MS-Office365-Filtering-Correlation-Id: 3067eaf9-0cf7-4929-a3ad-08df5a790e29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|19092799006|376014|1800799024|23010399003|366016|11063799006|56012099006|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	tC3OsJMwuTDvCqfk2L2ezTovfQRYZ71rpycEcDuoYjfdlPiaQpKEFiYEPq6LwK0bL8B9/fT4TZH+aMyY9K6FpGNSd5Hsw3F5iDRm7C7a85POkfwAWc29WT6+Aydj33WLwfp0FaDe5uf7ci9AP0GXXDPDTHx6bzJu4VgnE9YTgCvhUTaB20O5LX4aFkYvALIj5N5YTX7biJabikzPeRN1Z/ZleHUDd7JifgSC+PbmBhtNlWRVAVPKCoZhERb5D/+nNI3qM8fPhKp5M0D1OyzZK52XEiyGpNXvLAa/1QB21PCh3gq+zuFWWPjsjLUeOZWSKH4yI0ZyQ/wmjXnPIMloPfVOHrWss8LZeaz1BPKfKCCB+BR0kpNpu2yAPj5AXbXOZMBdedyStUNRKKnnKNeIC5gmCYRJekhp1FrJujdNoXS1KRQrv+fKmG5KLfQHLsT3QmUJ3PJjnvDTsdQbIGQ0e6oyp3tpXx4IYd/xs52qUtPqyVh6+ekfoZyMQlJOSvdIl0HhUJDuOcKwvht1oD3n3v2/9aJ2IvOM+CccCNHoSIK/GnISqdhI7uR0G53OrDI637f9+oXsU9mCPgtCVtkCEfdLnqgwduNVpMrlj1/KmMuelFCJ/6DkCNFR9O7G8AMJlOj/ZlzZp0nPHF6BrAVfj8QYf9YE24/plVGfHnD8We0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(19092799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UCuImfhMSa87sDqi8p8dSJHuAid+J9Wds+f5fhy7knDiuIsykJ5aZN+mIqEQ?=
 =?us-ascii?Q?ddOLLLs9PVx+cAKzUdFn5qmlzfxHAUBSvZo8p/YVqG4zihjtiTEksjjCCSxm?=
 =?us-ascii?Q?X2+m6HRkW9nQw9rsfC6Qzzd7c020NK8pQcg7fUAjHl1aRElm1vU4ysh7cLUB?=
 =?us-ascii?Q?KEnnjLwjwKdI8LsNkdpG1ZLdI4EhaKvmi+yyjaIoOP3kC9Jk3Nlhku1bVFZA?=
 =?us-ascii?Q?bIdpoMkmZoNXcpixyMUaVgOXYnrcK15PZlJ8ch5/B5Vsu6ldXrq8BYofQLII?=
 =?us-ascii?Q?8bUPPQkGolt1hv1lBQz95nHVnvV4MHf2TFNgwzj+877l5Dx+5W1ReQOlTKm8?=
 =?us-ascii?Q?ajSvmPfttfBB6gwG37hFwrkG1lqbLOgZdIkEGqaRldUkMt6JgWERM0T9L6zG?=
 =?us-ascii?Q?EPsFiUhRcG/ipKj85WNEPSNfUxb0bWBnjIw0plezGgCBwx/uAqO+E35MiYSQ?=
 =?us-ascii?Q?R1F27dudHB3wNQ9/Vfw6P+DYDj7pLMKa1mJs05p++uLGYRC4qNaCF+9yvzb7?=
 =?us-ascii?Q?8lh8d4VMSq+H5nNnMdDudI2Vgtgah7w+OrqTZCLmOX1XdhzIeyusDpMtYIx0?=
 =?us-ascii?Q?thDdiJ8cRCZGn249GsfrZdMv6trPqW0RFjnQZ9c1BUBdtisr6VablbBbVk1i?=
 =?us-ascii?Q?UqjSZ8vRMdK2rGmg2VSvKS1Md1ulp96sYwueOa/hsmYKG5TeF6YNfLN8U5QT?=
 =?us-ascii?Q?17tiQez9OmYKQSBBrmgF0LsWn4Hdn8foTouYG8LsM36y+iGE3QEYq3Qo7gpk?=
 =?us-ascii?Q?lEFG74lQMnLCOIMgEsLCCM38tcv5vauBmucKQ275/JMc23UpKslt5rpwwoF1?=
 =?us-ascii?Q?WWyhWqcUiBU8fir4m9bITNzwo63OTCGpqKBGuhXGyjKVp7L21HFvfWgluxtN?=
 =?us-ascii?Q?zTOiC1zBYWbLHVTP/fyD+e+W1FR8El7S8Bd6QQT2V6w14vCFH+MrSlLvX5Mv?=
 =?us-ascii?Q?Sxvcek1D/2UujH2c3evfA2Cs8OaQ7ODz7yAmhezT4KUrX5SgPVaYTF0M4kSf?=
 =?us-ascii?Q?YkyfW/5YS/473bpt91795A3Fbgev6jJscIWrpUvHujms47WaINUQi12cZUm3?=
 =?us-ascii?Q?6UBWT/MPaMntCXTX8KHlknN1PGRTMjESWtd/Ai1Tmh/GZKcsGLeKiVYs3MNA?=
 =?us-ascii?Q?M/9IcNAExtDcDZ2rjEtB/CNebpCH4ou1po0roNHA3fJllOJkS02nVhxyTzaD?=
 =?us-ascii?Q?4woajyJ6+1bsvor5oZ9DaURL2fACXE8WWYFY37d8FuuxZ/U0q29O2HoIM7aD?=
 =?us-ascii?Q?nz3YFjdAbe/oJ1H9kqYdhKaC38p/oyDRz110DOqS0yDsYyrUvG25JLASXz1x?=
 =?us-ascii?Q?ygcBcsVeq4uAmL/25vQKa6Xn9YPGxHs9cyP+PU3RKncUtwMvcRSKUOxhhlpr?=
 =?us-ascii?Q?xO5CzlfLP2VJkmRl2VtwnHSmzcXjznwfT5jt9RJUMplu2hLkAb6TjhNgJi62?=
 =?us-ascii?Q?+aWqakiv9NBAGOuy9X1OSt4ov/bKrUN0DWmuEwbfGs/ScT6Bz4qUgn2oSNA+?=
 =?us-ascii?Q?N3Udl0Z19nN4fL+ShGgXY1wVux3n49l6xEJ+sZz9JkAmipXal1zdH7LSnoyV?=
 =?us-ascii?Q?Xq2jYKIdr7kqivm3UoGuPwoI3GYFGPYpgR1Cmw9m5TxEREAMXPTmfM39uhKo?=
 =?us-ascii?Q?/uyKq1k0jwMI3ak8h/O56XFqSo7G3ThGS05OGHHasV2n/Zhk3jiSIrpo0ePb?=
 =?us-ascii?Q?FXQAP5lnequGm9iB+o8rF1W7jEzpi4wqiyiHFz8uF+g9ImLSTj/qJ/iCehkL?=
 =?us-ascii?Q?dr/i5Xq4fRkEdqCf/jljpWXiSTGehpZYQFWqg/fp7kZx/VDVHbgi?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3067eaf9-0cf7-4929-a3ad-08df5a790e29
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:00:08.5970
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rg0IZYvXfTgBCypNN+DJqoyMXlFCV60JwapMZwFXXeR8F+UI4Il4fFyJLP5QV+L/zDv6b9XxS3heZUqwLeOJ3j4Z47nibWpUVSwAX+aRKNMyUTtNgwtVwZvp4EOoTQv8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7896

From: Clark Wang <xiaoning.wang@nxp.com>

If the 'clocks' property is not present in the DT node, the NETC system
clock is selected as the reference clock of the NETC Timer, and the
driver assumes that its rate is 333MHz. However, the NETC system clock
of i.MX952 (NETC v4.6) is 133MHz. Therefore, use 133MHz as the default
reference clock rate for i.MX952.

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
Reviewed-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/ptp/ptp_netc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_netc.c b/drivers/ptp/ptp_netc.c
index 370f7ad43a0a..8f6b49d96e29 100644
--- a/drivers/ptp/ptp_netc.c
+++ b/drivers/ptp/ptp_netc.c
@@ -72,6 +72,7 @@
 #define NETC_GLOBAL_IPBRR0		0xbf8
 #define  IPBRR0_IP_REV			GENMASK(15, 0)
 #define NETC_REV_4_1			0x0401
+#define NETC_REV_4_6			0x0406
 
 #define NETC_TMR_FIPER_NUM		3
 #define NETC_TMR_INVALID_CHANNEL	NETC_TMR_FIPER_NUM
@@ -87,6 +88,7 @@
 #define NETC_TMR_SYSTEM_CLK		1 /* enet_clk_root/2, from CCM */
 #define NETC_TMR_EXT_OSC		2 /* tmr_1588_clk, from IO pins */
 
+#define NETC_TMR_SYSCLK_133M		133333333U
 #define NETC_TMR_SYSCLK_333M		333333333U
 
 enum netc_pp_type {
@@ -831,7 +833,10 @@ static int netc_timer_get_reference_clk_source(struct netc_timer *priv)
 
 	/* Select NETC system clock as the reference clock by default */
 	priv->clk_select = NETC_TMR_SYSTEM_CLK;
-	priv->clk_freq = NETC_TMR_SYSCLK_333M;
+	if (priv->revision == NETC_REV_4_6)
+		priv->clk_freq = NETC_TMR_SYSCLK_133M;
+	else
+		priv->clk_freq = NETC_TMR_SYSCLK_333M;
 
 	/* Update the clock source of the reference clock if the clock
 	 * is specified in DT node.
-- 
2.43.0

