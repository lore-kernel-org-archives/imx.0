Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635710;
	b=3Druly40f+8Rz9s2kB4w+gLy+lSET5563SBd5xSoDJVVblNpsod+SMny+kblCuXLghNI
	 ULu569w4xg7x/U1MXNeql6dKDE0QMKVbVNOSD1yooGtu6582oMLWknNIZ4Ock/yxMTrLk
	 +gcMd74SBhuXknBvCG2JSv99msqZx+Z+v9OoQ7hA0HDU62KSLxi9bbJLZhoK2cDuUHGWt
	 gSuW54JLcuMVqtzrQ6G5F+CcuadqpRsZIjTnlJ771tehXxg/0QT2JH/R2umZJLfMa1kS4
	 zytJmr/6k/SbWgm0Ps43k7M+dYoOxIYQ8+55axXjG1v2euoy8LMJYQ7qCKNnI0sAgRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635710;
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
	bh=ewDPgJVJJZRu7SJ8wRqq5hqzbGXC5F0k4dTJe5+aT6M=;
	b=WAHGh5b/L6WIVVtfK0ZXUg1MR/3PQzjl8tcIKQRti1jh2o9r78apXQGu41wsQD3J2az5
	 5j+8QANgPp7+f5s2D9JoQO+kHS0qWSyPB33lBupAE0dTwK9gb2rI7S5GoPPXiIuCYg6A2
	 sIKpavY0bemappJQM7MxJZk8bg8e7AAYAiPj0QZRjMC2UeCSUtnQElzXjLO6dPJMzET4w
	 Chvr+W1oi73pESzS4/txU/hx0f9xUX7ubVDgaibvvAtD5KMAJrlGOpNn0gA5svLfFF39d
	 O679xU0CqvCCyue9ujYNyLBufJXBs3nCav3aCEB7/W9Nwsw42XMCWqIOwzzIAGR+0oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="c8//RFCF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.32
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013032.outbound.protection.outlook.com [52.101.72.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A92606A33F
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 09:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A92606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c8//RFCF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cRLyv8YJqutTQslnQwWb5Iz+KNKNmpKuEV+5vy+vBXBnfEvkxwg6kBJ7XQk+PFKFmZ2zEXE+ov9XWfCORMl2w5u8Mf28dqmazYfuNkPJw3JTP2BW7QEWAxy1AciEz/oAqblCdMa2IMPWokyUXfv+nzV3LH7KvGVbUdMy4vBqiuLY9CwI40bJ/2TRksGSXXVeYqZLa2PxK/2qJmaD84vSxopNWiITq7NTgf8qP3Gr8nH5s0YsuxFuXrdORQa6Fn2FQaXs9nzhRsCtUdO/TIs3XN0nhrkFProlcVKP9QJZdnKxYyVTIMFrXpheuNBxHOFG+gTe8vDd3u4BEZJa+gVztg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ewDPgJVJJZRu7SJ8wRqq5hqzbGXC5F0k4dTJe5+aT6M=;
 b=AgH+krY8cwxKnjg3D4WD0rtpkm412BwRKKUTTekGazSOvp1O0F5rCPKSoZxQQ6j2PwY6sYBU8KJdX267PnkAB8zhhJTk/6VWCSsglkv0wu7zlhShuORxm/VH/EhAKsFOHahwqHjp6lz0OBw5MtwTnbW4NSkc11x1WpCTV6DkSrUb7fWm6vh7mDO6b2WZwuWIDXesR1JGR69LLqZ7n4mvgODcpvWmap+qPKjBYw4siAmDc1hqo70dLd6ePFt43hAyivBbZXLjZlfXqQFKIhI8Ms7GsB8TJacZ0VL1dBU7oa7x55Hy3vz0kaJqcLUxGK9Hz4xK8KEch7FJePP/aN7Flg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ewDPgJVJJZRu7SJ8wRqq5hqzbGXC5F0k4dTJe5+aT6M=;
 b=c8//RFCFgklNGhemQi0xqt4AV/zYxSKs6kb4yBhW6sMtwAaYWIsha73opbEuqfK8jAF60y+13vhpxwtHDsaew9sxP4WDpffvTlvaXbAcBOoB5NS6IYkPunLAcCqbx81pdKYuWtlJ3hbuqY4Unc2FTg7zJ9TtbfO/kp0tj6BaVTujaxCQfXedQnR7MTByMDgrxb7Rd3S+1zXSPjpF5NKGF0gFq0EiWzSHZVYsACVGBG5ud0v9bqsnKiMe5gy8zRErDeCybqZxtVsWn1HiAzG8mF6YFxLyLBaeC4yW3jnW0ZjQ2Bc6n/C+rda9XobMO4XHs7wqQh3moUESgRBzoA3ijw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com (2603:10a6:2d0::cd)
 by VI2PR04MB10222.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 09:28:24 +0000
Received: from BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd]) by BR2PPF9D47B45B4.eurprd04.prod.outlook.com
 ([fe80::6e42:6ee4:6b13:69cd%7]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 09:28:24 +0000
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
Subject: [PATCH net-next V3 4/7] net: enetc: add i.MX952 NETC blocks control support
Date: Mon,  7 Dec 2026 17:27:32 +0800
Message-ID: <20261207092735.3028324-5-xiaoning.wang@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0018.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::7) To BR2PPF9D47B45B4.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BR2PPF9D47B45B4:EE_|VI2PR04MB10222:EE_
X-MS-PublicTrafficType: Email
client-request-id: af634dd6-aebf-4f8e-b3c0-564ba2bcbb0c
request-id: fee87bbc-5072-468d-395f-08df54447168
X-MS-Office365-Filtering-Correlation-Id: fee87bbc-5072-468d-395f-08df54447168
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|7416014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261022113327099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	HPy5Vmkr6FJOsnr7ff1gMqrgdl+oK0bnVHPMb6pwQK+QlvJy+5dG3AQf57hKwaVxXs8vJkfvVwnl8tlcQoWvKle7AyG0pyJOj1YkWLMgylxA9UMKwxl82aeiXs/zS+LuqF6sTiE2DnattFL+8rF64hTK1iBcfsnHAmGnt1WvORTeVQZK49dIByxgcwTWUGe71/exiYKl5BAVeh1NJSUNWN8bFnB8GZbGhKNwvjW84rn7qNWEHPr9ZlzA+nY3sukzCTJEA6ck+Z/CEgWVr4ZRSfteUFEC7utmZ4NLrXp/YMxhdnNhehqt+LcP/1eD+nyFiWWk9KZO45iQtENTh1YsO4ZaOGm4urml3khFTRGKBsd6LUZoRMvk3yhXYxeB0fnS4xiRP9/hCPvqCUz5xXqYc0fSzqTk6TLF69dLTDOq0En+i+4PkVrTKHVY4Z34aCREj5ALe6wfinXtshWQC6OCX/gvCq3fCC1p1wTkRQg4HxIads5O+P5elYE8FPUSUeg3WZ/8kucwRvthNopovz6VeiTvCYnBUzYH5ELnajvau901AuLkXHyzbU5uQ0PlUftf5+OuoNACepTV85M7Evv++pZ+zLf391Z2a2w8L9nsY459CefchjnSFd6XT+Lo8Qjrlfr0sGfP4zry2tLcrGMm2E+B0P0sO0w0wAJ8XRL33IE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022113327099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NUig2OcjnVnp7a5sL3nqcpjEK9hl0ik5Lh8Tsihxmnbg1yniQr+8AfqZ9Lbg?=
 =?us-ascii?Q?nFyzejTCP48LDfR6Yq8t4oDGvO/mVe5eNToW0kzWvuzjVJwjaM+esdwg58TW?=
 =?us-ascii?Q?lwy0gIRGoIE9Peq8ErYF5oeHHGurBtI/NfwnhkWXASjDoF8m0leu+RH+to+P?=
 =?us-ascii?Q?kfUvvvOMYVZJxdUfd1ThiXq/wOjjObP1k1p18C9c5nSe8COF9y34zZPB2lc3?=
 =?us-ascii?Q?mbANCxdG0aO7KRh4SD1mmXHKyGBux1DeCdq1U5Ms0LgaD8aPPSRTOyOWKBk7?=
 =?us-ascii?Q?+MQunpSqvDLVEr1P8YRjlSlvtNqA/CzknTbu3TYgcG9wP6GAEbB44y5jSB1Q?=
 =?us-ascii?Q?eJsy1LNc1oDsp/Dbz67YqRIsg2/e9My67glVdhSpW73yv9dVhozE3JBKqVly?=
 =?us-ascii?Q?x7uDiwaNk327BIpM+XlpBaw+YZ4ISTjlsjod8A1CLzJK5T022B41oo2EDS72?=
 =?us-ascii?Q?9FkFordCkbXCKfn9QghTggeS7oX1NTAlM3D6s8AkWxuVg4JJZMlPFUS1UXJ1?=
 =?us-ascii?Q?56Qwh7bBogQO2MAryOZ40Eyg/5y2w3Lv4M4MJAox39A2h74PetekG2oupTlb?=
 =?us-ascii?Q?nW1zAmDX8MN+l4Gf53PXTiSEWQZ10+QZavw+QNO3sUnKjM7QmO0IdEdxohrc?=
 =?us-ascii?Q?2zoBJ0BvYpoglHCH6RvjXacpFZRveo52uAAylYUBqYajr/rcSdZWuSaPMpo3?=
 =?us-ascii?Q?YW4pAoAwARmGdYwigMZeHiXNze9Ld/LgEprRLU/juk4U56wkf2n7tWYxcOLx?=
 =?us-ascii?Q?bpmUHLiWwe5Ex+nIOi9Sl9h5wld3222nFRJqvdmBnmYo3WNyNJ95oRi2jWQc?=
 =?us-ascii?Q?i2y9ge36T7tMuAhWu3+1nq2MjEmFnHcHVRW1Dbo3naEJm8wQt450hZ/iCh+D?=
 =?us-ascii?Q?Q+NKQuGeSeP3jry3TjkyeZg9KGmWYS4q47Ufm37KFFdKlFyLtLqzFH07F7QG?=
 =?us-ascii?Q?GgR1nFFelUpNWwwh2R3xmWpA/q12L39YDSfi1Xcm9THtOFENK08o+tjy1cjq?=
 =?us-ascii?Q?iXVe4O8cy9NdnIJF1eSKZccHEHeYZuS8v8ELV9S0dLsm+jiz7lBwNTiyXz9n?=
 =?us-ascii?Q?lP5WyWt2RwbDCnodRTsjcq071Wdg8YCY5kryg5p2jAaVex9zwXLyp03/5OEX?=
 =?us-ascii?Q?qdRYD260KZLI2wUUmoy+LMTQWdOSgFkr2INVWVuXskokMRDWF6Z3/ZCNolkr?=
 =?us-ascii?Q?/tINRMcwYZTFWncL+HUIFz5ufeQKWMFouc6fd9s6cYjtW+lk8KP+lCOMdDKr?=
 =?us-ascii?Q?zc2w9NZQcDvXZpXRCSdj8gqTTixfNnwr+0eY7cEZZ6eGEUqEBNsSfHkWuZzf?=
 =?us-ascii?Q?p0zFtbrMkpxp+UszwSozBdTJWr/Zr3S2Oez0F256m65Y1RMiR8xlTpapaNev?=
 =?us-ascii?Q?Lue+Fjm2A1NVwa8sE5nJEp9ecDkbuDfCkLA9DgM73W9lJGeQHGK8pIx54FLf?=
 =?us-ascii?Q?CrCamXNtoCwifnJaEogz/goBZDU8Djet0/usndH05fiTwU4CBLYjNkt59Ujp?=
 =?us-ascii?Q?5X00GfLoCfCR+TVc3FJtir0+UXKx9X1AK6qnXtl7g4+Q0Q12A0578YRfN/EP?=
 =?us-ascii?Q?ybbLM5fpMXWtJr8G09ZqAwWWGxcKZPwcr+nWfProfClrflcFq+9/H0v8y6FR?=
 =?us-ascii?Q?j+ciQ7+hlR8nOprGbl3tWNnvPnnE8g/StGYS91eOyvbH3Rd7D4YdcREjn528?=
 =?us-ascii?Q?E2hdfY1Yl6YpxIEJEkwlEqDmFQVanh7fKZUSKeT02Qa/Rw25YQNZ3yS7fcRW?=
 =?us-ascii?Q?HY7bjPUq9ZoEZfowZZrttVBxo1c4N9EPQr3u8cZN16NEAQqEfBsO?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fee87bbc-5072-468d-395f-08df54447168
X-MS-Exchange-CrossTenant-AuthSource: BR2PPF9D47B45B4.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:28:24.7916
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tewNXFGMLeRv34aaleZSymeMv9eqoekBROCTjH572/enjFg0n5qsAMZzrbb5o36Gjd6OBdci9lqRdYToSljAAiiqrMmpNdxPQbuNqvmwueNwJc4e+8eABfHNfPLV0ZBQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10222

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
index 12476f7ddf41..9e5a27994723 100644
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
@@ -386,6 +392,24 @@ static int imx94_netcmix_init(struct platform_device *pdev)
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
+	err = imx95_netcmix_get_mii_prot(priv, &val, 0);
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
@@ -754,6 +778,19 @@ static int imx94_ierb_init(struct platform_device *pdev)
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
@@ -853,6 +890,11 @@ static const struct netc_enetc_link imx94_links[] = {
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
@@ -869,9 +911,18 @@ static const struct netc_devinfo imx94_devinfo = {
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

