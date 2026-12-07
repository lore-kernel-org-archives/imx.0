Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629623;
	b=suQ300eTq7AfqoDOeQhYRk13qEuoVMOtjNWRnnRquumrXs3mkQUaO01S6LuLSyjWO1jF
	 b0V95plC821H5USeNsPbmDpum+WEUKlst981Ymg9NWxkDKGghb5bNeys8I/0VIRCaOqz2
	 muFwsG9+XJlSt7bDep/KQdQ7C1vsJYDtUQ/bjDfbGp5ji+YTLNZsHCNpp0hbkCWMGAu30
	 wJfPlK6knI5b/qS8y8RuS0QhIf6nzZKnsdzCG7zAa9Fh/rgyoCigPHR/Exw5IgAgwCrok
	 9B6jCJ/61j0bZVy+dkvVuo7TBUmRwF0+Y6h6q2VhcGqxtMzIG24kj2dR00A2eAR7UDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629623;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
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
	bh=ddBAOnaeTkTrLBnTN+A7YOcdDVlbFWzQercdVz6kuj0=;
	b=BrZOpX/ApmWEfrFc6pN8R3lmBw3/B4X3wONM6L7cHt2PZE4Socr1n5UnrkLY2DEU7gfs
	 Ee/y7kRXKtP5BpnbXCzoADx9tH0H21LxpWuASpC0Jfm5pEKIzm1xVPdzKeqDCLZivyJLL
	 JZBQaU9lYmHWdJpxSNlDsIOTwYaT54py9PUSU/YHod/pGyTyII6VAtKLiPt2L02Oz3geV
	 H2u/J6dQ2QmNfIkBGYxxqRDF1QnRaBQ9MZvtpsVzL1JE+Lf3k48AoXA4Z1PbVu5ea/b6P
	 p8Hb3Zj0Rlg1JaEaLOqXIZODoKszFU2TvM7YQpSUTR8DjfL+fVbns9V2HRShieHWxhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ojtyk3za;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.66
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010066.outbound.protection.outlook.com [52.101.69.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8587606A31F
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 07:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8587606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ojtyk3za
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w2Ol5LB+zxyRf6MpWp/PCW4ZUXq6a+IsG6dv8sPtQolCQbQPF2zP0FWwgDjucRELD0gHW1+u6LPt31pY9U8fgaGZPv7aJ2hUEiYZ7JBG+wEIJFL1ptS/td1vbVL04WbrmzSlwPztO/NbHkccaY+7vApbtISK/mQtbmd4Udl3B4Ml1AvEDJwUd8sg0m0rTWfgr9wdk2QEpRjeU5F4zcTexN6YAmFq+PhE3ji28Lk8ctsJU+rsno25WREF0WdXauHRtY8BXMBjw36iWueva0RQXuExxcJlnUVkvBi0GDwO1KUJdb0/v9QA93JCsbVq+6E0PGvZYgbDUzk7va4sIfKlKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ddBAOnaeTkTrLBnTN+A7YOcdDVlbFWzQercdVz6kuj0=;
 b=HFPloYPyXso7wnQm7vk9YTD+AGLtZ9iMlWFypd4BTKpM3uqOcsor7lCN86Uu5DcVdwH09cguSKZQnBCrHVLpUgsmNGXFO68QiTbk5Dda/GkKSTsJAjCjs6Onp/ha/3bj349PV1zXeoGrGoB/ljld98ARYhf9LI3OwBE9kbtlyhWxmj9c+3BP1ad0nPnFM5tJmNFpmW286fu1qIwVJ/4GIA4nl6IwIO4TJ7mr5O8EFdcWV9mZYeuaZ4CyUuPLavDUZBGJTcIzGH0A8CHJqYCoRRm721Ix0O/OOHBFtvqvbwIsdaOKyTa5vvzo3xVaedbFOcr2/FcUj/v8iqDsgtyd+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ddBAOnaeTkTrLBnTN+A7YOcdDVlbFWzQercdVz6kuj0=;
 b=ojtyk3zayc1AeuckFqNGso9F4b/kVqnMkpLai6KIy5okbdLzHuMBcKzH7htVCP2QbAsU/LdI26SgDIDlv/cMLDgmkz4RYHVhwKEFHtvpZ4E0DkPYBBe2JQ71RiVN6iIUliVNwfCKNwO0nlQSWaZhyC9JwhwAT6yJfTGT9+7zJlPk4/K3unjD850s51RgxGRUfmdrsJHfHaIe3OD4RX2MbJZEzvYlRBdKHkMxMcM9LB3aqfOBhUcw4nahG+zSr4MKb6eY2+y7cDcFhTUoVyliKOyDadHl9LCD4H3bzX9SbnglfOY/Ij2gxIM4uduYJPH03dYt2kmzn2UwY6aygrjeuQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by BR0PR04MB084738.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 07:47:00 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:47:00 +0000
From: wei.fang@oss.nxp.com
To: xiaoning.wang@nxp.com,
	claudiu.manoil@nxp.com,
	vladimir.oltean@nxp.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	chleroy@kernel.org,
	richardcochran@gmail.com,
	andrew+netdev@lunn.ch
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 net-next 10/14] net: enetc: add kernel-doc for ntmp_delete_entry_by_id()
Date: Mon,  7 Dec 2026 15:51:03 +0800
Message-Id: <20261207075107.1711731-11-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0009.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::14) To VE1PR04MB7216.eurprd04.prod.outlook.com
 (2603:10a6:800:1b0::22)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|BR0PR04MB084738:EE_
X-MS-PublicTrafficType: Email
client-request-id: 826e28df-6470-4b6f-bf32-33921b299429
request-id: fc075bbc-f377-48ba-7e99-08df543646b9
X-MS-Office365-Filtering-Correlation-Id: fc075bbc-f377-48ba-7e99-08df543646b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|7416014|376014|22082099003|921020|18002099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261102123227099003|10067099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	CXVE2BTCSIzaldDe0dVsBIZ9wfmyjU40kiAstdM0g2NXR7CTO/KTsRzWDGMl3WDsAvjZaXnKPnTZmzGdNWpUsBHDZIF+/YMxzF6NXXqnNuperhjYTE/wfWVkQqcmBqKsuJFph5+QR306cvrrgXsoVjMajyVhmpIVYwRKLzRACanDfKjrRJkZ8av9MV3e4sxrtq7t6Zvg3gpnvs2iuhL29uSj+LrPYddu4canvmH773EtkshF4KZEx5ZmRsqk2CE8vYUp3dRKEoz/cDavo2chAXKbo3NAXggMwqocfZHQmYlM2eqyAwFkkn0H6mi625FZtf4dW0bBroIYB9KgZRtHzJqj+uQBBhkBPFvecpCafTrckOi2p5/Cuuvbd/I1y8/b7SojRu/ir7/ztUfkSc65Rnn2cEnyKcMFuc+uuTPOHuHUNk/QDRBWiT+elHOhdU5EXwjYCOkykJk82AIDav7mgDtFddJ7cJLUEhERCZCP9jgaQ1xmyJv4VFhj4te0GWryrgbvkgAJxZyZiz4qO1UBAFWbcbxpLPhe38XcCbDBS0um+cZsV6kUIoNLMREsLt3lnTftBv0vfLuAAiyqHGezAabI2XHbDvIohzWsVeXxrgHJyVIz6Ld4LhJHauJIHN2K+94yrynyeVCPbrIytlFA2YU+SBZBiZLyAoboguQauYrPoZTaMxZikg2wVf2vIAEjU075cgt//kDBlHbLCV/Z2g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(7416014)(376014)(22082099003)(921020)(18002099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?l1GyDUvJsn0Y82rqNQExfdHGwuZB2Aw+pGlK+YKHU4MxxzEIizLp/pRVgQm/?=
 =?us-ascii?Q?gEqjonJ59nZkMGckwNy8s9sWseSJeZmiKSue+Vk3iLME7y/bpdGtGIz+yduR?=
 =?us-ascii?Q?nSpiIqwodOGYWSehSDTEDgVeQXQabP1uS2JY2PglM8qg+ZwY7n3XVHmT8Y8Y?=
 =?us-ascii?Q?/DmMpDsltHvFTsC15jFrztO7pFxu7fix+0anY+A4Of9bJaOnT+Eg1QtPSNkW?=
 =?us-ascii?Q?7w1o9RKCC3DKAfKdV3oZ84j271CP1wZK1H32tS4+/2qNRYzYWmEZ71SmzKXP?=
 =?us-ascii?Q?nDkNF1mmjygpgvKkQaQEgTjQYfdmqt+W8liLUN77AUVdYlEVEtedEiW8JQ73?=
 =?us-ascii?Q?1JhZMZfyS+xtAgqOU9q9dYFmdo3UoyDM8SXx9J0zZkQLSqY8qUEIRLTqMCc4?=
 =?us-ascii?Q?CfJ+JX59mcBzQpVolmfCrbDl8dd185A52ElM4KUGgB+lYeRuax1RfW/0AWgy?=
 =?us-ascii?Q?iQP+r+d8a/qVFN0RaALC9iyRWSLMb95BAQYwLeXYATXsavjV3XEEiZvvXqTP?=
 =?us-ascii?Q?x/B/SLiywBRS19ZBAHwrLstzR9GsSRSMVoWZSR9JS2bQOLLUPO9nJM13OciG?=
 =?us-ascii?Q?MkIHfSqhseE+4O10LvRw0UcEQob2ZPrJx+jL9wmpdqujeWTuN5oeoZ2RHoZO?=
 =?us-ascii?Q?8Z9YcsTyT1naQKrtlyDhdd5/nYSqhAO6wu65d613J9qyfGrV+0EaFqqWgSV9?=
 =?us-ascii?Q?f3QE4IW0NcW/rUMNEuplNcMcGCLM0d8gSMJxCoQkpIE2cxdfW1cYyHkMC7m1?=
 =?us-ascii?Q?dnyKzs+u0zi/9NZnw/RkmOmtsenbD9ddgf8962Ef6kVaIYI82KyQo8bRn+/a?=
 =?us-ascii?Q?HiQu7rP7oSsRT7IJwr523CD+ChhPVd+Os4Yi54JFjmWsLND3iJ/WLBawBdyF?=
 =?us-ascii?Q?ZaMMKyKHMhcETPXFFFEJUVxyVL9Vc4Qb+BPl1ZhLjd7l5bQH/TD15SEQbJpf?=
 =?us-ascii?Q?tqpeWSgQCPxwE2VkzQbrDOiznPV+UhTMO6cf/VHMCQkSPeWl4z2Jvn9BbQUR?=
 =?us-ascii?Q?VlDSNNRJbe9PMBllNt1QXltZhiBCTix9I+hqcdtHShGxfALBr9hdodgI8QMg?=
 =?us-ascii?Q?/QgSHSDb8jpmWlC93/fquTnCaZkl4lJigdic+KYQRyC/HFyUGS/HIGlbZbIW?=
 =?us-ascii?Q?ruckRc/PhPIe744/Pq6iMCeBktohW91y7Y6YVsnF2XLN2dWrkrk/pl6PiSF4?=
 =?us-ascii?Q?gJd6XOzb8wlKF9XRu73mlvY7iggAbh+bRbMTDG69DkC4P+ecs9EX8llpzRgp?=
 =?us-ascii?Q?PYHflAoMnNddmbxbdXeTxPgEXfkbZ0USzh2LVJTOf1wiBGigfz5Eoht/uF8w?=
 =?us-ascii?Q?GayoACYNPoLTPFSjicKj+ng778vyXlc2r9QYAtMMpf5D3TiW5xP1R7vVSuu8?=
 =?us-ascii?Q?4KM7Bh6xTnbabTH27TGrx2eRyzDX4840Vf8QmxyT3+35twTVIVkTYIHspbFx?=
 =?us-ascii?Q?r7UUVG3pI8Ht1Vf1VRRKspW6E0luXrorDmIBwi6hPvxIAv7QQwBbVuodeGTT?=
 =?us-ascii?Q?3Wbx6BOL4bkW2C4vjeC1Zv7Pthy9lIqyOQvILRa87TcP7dbllMCvjoXhSZue?=
 =?us-ascii?Q?CrPM6EJO6/V2NQsSu/nOOBulVmXL7wyH9pfwavELFl6juUGO5Au40l/5JKcV?=
 =?us-ascii?Q?HgW6Ebx+L0qdESe4sVg38INji+NsOv2uhIszJgIHvUnQByXj2WoXaof+gqor?=
 =?us-ascii?Q?ibX0wtIvD6daZdp+Cc7QNrZbWWlnahGeE/ERELdGK6TLqfF632yRhatSEDzx?=
 =?us-ascii?Q?9Fo78Wa7j+bLnz/PKJKi3rIz2WSpCxo01R0r5VKMy3T8qVY68I7O?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc075bbc-f377-48ba-7e99-08df543646b9
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:47:00.2866
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wwDHoUUi1OVyvn4IdJlzE7d/sseMptIm4tHCA78dryLNMqjSSiZLiC3MVIOhZNxQMbHjUFmPkwLsPMSf0R/5zZYKOVC7g7HrzLEWWsZjJH30HYgiZ0InuO0xPEYnu89a
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB084738

From: Wei Fang <wei.fang@nxp.com>

The other generic by-ID helpers already have kernel-doc, while
ntmp_delete_entry_by_id() does not. Add its kernel-doc to keep the
documentation of these helpers consistent.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 493380c51e40f..90735fda8f048 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -710,6 +710,16 @@ static int ntmp_add_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
+/**
+ * ntmp_delete_entry_by_id - delete an entry of a table by its entry ID
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry_id: the entry ID to delete
+ * @req_len: length of the request data buffer
+ * @resp_len: length of the response data buffer
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
-- 
2.34.1

