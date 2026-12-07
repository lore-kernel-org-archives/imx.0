Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629630;
	b=Jx5tiuw3oaPAho/FdI5hNHhP+sf9HcH66q0EYD+uHew88CkKSceM1H1SlrKjqUqHFwKY
	 FPd9Q5sCU+f6yGqJOBbQ3RuCC3PAMwS6i6622ZNcoWfgxGyxQ5wVoBDHl907QVMusi4+S
	 Ofxu0NrXBzQjPBs21A+kGJ0GFAmeegkv6Hsi/IQsa3brTVWISk4Ogkcf/gbvczjluoX7K
	 pZrMchSDbePKCEWyoQW09EU/ilSgIXR6F2hlyLwwIAN+Gb+nOU155c2QAStYuMD6Wq8/O
	 uAbR4qGVAZrlivwyTJn9C4QPZLoTRVF3DqwWkCbl0R2INpS8MXgXQZEDqPzSXEz2RVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629630;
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
	bh=6Aki31qptcSfmKnr8mjSyYb8Vg/pNKSFfsWwGGuiT0E=;
	b=qNKj9DxTDspwRXt7lBLlNouWaVvwnQ5sKEYFg/OxPUuR/T+sSVhJJeLnQaf0FkP+OtlL
	 8s7oogRjX/Bzyya5IMAMXAgx6zPcccBfMk2lwkIwVixAmxiEb3KCoDls70aUP2Ku+o0Fl
	 79CqQHqggaIRzyq7YKwWSHh5xUFJ+doopPjT6Yp0WpUd2CO2bfijnhOYmOCM4I/b3ODJJ
	 VrcEtCKMzhuF313JQQgDsB9xPCbCjHrnPL6M+zOAXc3G9zt678ER7f9HpiqkIrKnDz2U6
	 Tva53qLGfTV5odC+PkSl/MgsBUkTZfeh68VCmePT8BQBS5fEBon8r7uCuGTUor+/rig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aqEMzLtp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.20
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011020.outbound.protection.outlook.com [52.101.70.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BC0606A33B
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 07:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BC0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aqEMzLtp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=agxoUwFh2M4P7kNQyU3issTAdIcmZfKtYDeswe+0+qpnsaKYT/lrWzqcThxwtRYIVnmvHWfHSOjRdNPFqWkTS39Y3VeZXDnIJZk/FJZ/xp9d9v1ErLuiHyoam9BlXA067wE4IaOszNBOAJUCIU0EeggplCbUF7WoAPXTJwfU4lCeFmsMDCF/ax7XIAWJ0DKN/MnPHbeAum1IPGws962F9w256DTGM3B4BQEFRdPLMbzy+q2jHyVaB0bM0Xybr6SVKso9hhpptDHAsjc0FLFCR4t8mZdHKsO7oA5ed+k8XQaih1DJoYvmU31t9B04d5JRF2bxew2W3NvA+SOiCAxtzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Aki31qptcSfmKnr8mjSyYb8Vg/pNKSFfsWwGGuiT0E=;
 b=ndmP4BevkT7cejLeQku6fp8rim9wOlgIIttLWpl0/1I8LhE2Z3bmu3jsbZRuDZtVvw168V+ihM9telm4GL9vM3R2Z5MAMM8WlMnylXc2czdkVO3LWBZwDNLzVpvuHTavVJqEfVTipwtavHP53LR8KouNWaobn3ShOsME6t4FKeajj1xahFh4HZzRVzw+N72iu5fW9FgRfesXnwdGK26n+qfKLYvpSSKHqmEv7ELTGqlhojT8MT3/x0j3aynH3fpKBs90ki6WuJ+6fIv8+vDq77Ycitib9M3kBKdp0V1wfAxHyzXeo93OK//DnPCVlbECU41f5k/cNAxXwcXxCX85LA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Aki31qptcSfmKnr8mjSyYb8Vg/pNKSFfsWwGGuiT0E=;
 b=aqEMzLtpKbWYin4y4wHAVPZeAsscekUO+ikY7I5zNSoVWX+jI8Hh7zCxhhXtoBlT8n10lyxwJdSbc6gYAXTAIZZsdNaprWNl5bhgYIE8J1btdR72fn6RNAlb3bAN4I4HzihA5vy0mN1WTjkHoHy0EW0ztllJjId7U5lF9Yy8BB9HOAaoHwoFIMqC0gsjZMT7NprjGlFeBFRaEBp2zrt70Roo0+iNWYdWienj7/CLLRTFCK1arAYvdufQr6cYfhYJ0/NSN2xq6Njeh+gkeoxEl47nTxmossGi/U896CjizSwHHStSizjb0KwOy0d9VX5kewxRJQAMkFDkZGsEtZhj4w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by VI0PR04MB10372.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 07:47:06 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:47:06 +0000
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
Subject: [PATCH v2 net-next 11/14] net: enetc: add a generic helper to update an NTMP entry by entry ID
Date: Mon,  7 Dec 2026 15:51:04 +0800
Message-Id: <20261207075107.1711731-12-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0029.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::16) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|VI0PR04MB10372:EE_
X-MS-PublicTrafficType: Email
client-request-id: d5f3b2fc-c92b-4ba8-8395-b08760597b4b
request-id: d89a2be0-15a4-4407-13b9-08df54364a4a
X-MS-Office365-Filtering-Correlation-Id: d89a2be0-15a4-4407-13b9-08df54364a4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|7416014|23010399003|376014|1800799024|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|921020|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261102130727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	I+U1hudtkJrWhDplYKjfcq82UorR6oT0KdNUSAHyWw0Dj70tHFSFDMBQ3gfd8olUV6rL5HTQxa+Wh+CPCiq4apzZ+TEVGMkPZ0i2chvQ72owaP1bBTs6D+xyepXV3kHZvWl0n5BiLfuMg2D3tVGKj7HEAJ+1yha70YnE+RmLj4rSsZtyvnjwd/nkmLGa62FAvsoHXLGUmKQTplqZfP0QXtIqeJ73X8q2ErQ0XQFp21TWS+NyknJe3XYbRKOtAH/bzht50TA+ziKIyEpDyn09FcjdA/B1dZ9nQJxsvDxjr9WT6U53STjxtKw/yovtA9lydpnyW9UX4bQhRAWXKV3o+XXcvbTSAYiVI8yu8GnQ5Q1eT441zgOV2R85c/E+CsGkk/CPdPWmMlFklnkWR+DrxrtaKx/xhHguR1kkol2FD5qVNqoyoNZOuO6GGKfujsWtg1r8bW3vnp9yFwTv5Veuehn+3Wsk9Rubc/26VQ88x/dKSHIlEZyCOzS5jKmYeRmBo7H3eIZ50GVDROnMTy+CryYIPKCtX+X4XtKiHKA7dJe6EOBFs3fzzb6bS4Gh/wmhUtc2ifjM9wkjqAbL2ZjGnaP/1yd1l246z2K4t5zzPe7vDO1VTuJ5RpHJGkUaIrdwtJ8n9umPvN++nznsFT2zbw0TdgE9atufv5DcBl7DQIbaXBsDvX4WxY/7gSnBzYWXgbtPOe2oZTeRl3H1xfimdw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(7416014)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(921020)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261102130727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ybqqmci2CdPLxgPfuiH3tV+08Y2WNYoC6fb6e+aOUzjw2y5pjrxLn3me7v6C?=
 =?us-ascii?Q?sHGiKmV0Cbg1nplZmL47f9i8FEyFBjNobXwpeB1eiKRThAoLGhZ0G2QHtpAF?=
 =?us-ascii?Q?MNKX207l020EMO9ya40nxNigzSWNVUiyg1hjOvpOjnBkpcJWHn2soc8z1al1?=
 =?us-ascii?Q?c58PZa/hCD+XVSHZi85pZRjSJ3orgdEocKD161AyoCtNN6JRJFnfxuB6sZ+9?=
 =?us-ascii?Q?Jc8frJlxaSTYuXrKps8EAofs6vwyJ64CPCXskr+2GVFiAMiw4WHaxXWWkvmj?=
 =?us-ascii?Q?1Fg25llV/2vxMtgaDd5BkemQOaUGwsWSJ7xjIqQVHPA4/pa+SRauziEmu5i7?=
 =?us-ascii?Q?9YyrovXB5hBJ2y0VaqBD66tqVKmV6Y69gEZhjnXraQwwXrIr3yxnZQWiYhFD?=
 =?us-ascii?Q?JQZWa8DpNzbdGz/zK4sRkHXebzzBgRyAZe1vKFdg0IwY0TEAjxAcvhPl2ufS?=
 =?us-ascii?Q?o1PBHoPdNfZxVuE+Ej5X+WXXEV0WDGkKGO2y8WdyfUZ0pYroATatfCZaPxu8?=
 =?us-ascii?Q?ZOiMQ2XqI2zRDpPXI9xK+rhyTG8JxeUCQVz+6OEsWotWSnhZ/XzThkcrUzg/?=
 =?us-ascii?Q?LhPWFWRr7GO/thdWa9eZtEEgAIxJDBZs7vb5QD6H5oGOfFBkfmNr3w9u3nLY?=
 =?us-ascii?Q?lM25Ak+TSoW5n6/vitm2YVXSOUK4QK+MvNcsYUdGZD+1eEGiVQnXOHTKT2Ie?=
 =?us-ascii?Q?MJFdVWwD8rLL/jLIifLtnaRvyXQhEj0+9maZ8fInAj1pKy1Y3HwX73/AizGv?=
 =?us-ascii?Q?k5f7ZJQ9SCLV4Fq5MNRzIicLnR6a7XeKOVYIc9YWI4+qFDeCrPR8GLsznHT5?=
 =?us-ascii?Q?Up8d3OFjDeYR06Ngbr/TmQrP5IQ6CH6tWpGjUc38kklVHTb9xkagJAu+scrx?=
 =?us-ascii?Q?d5nBVfpbuaO/wuFtrOfdOlOu0iwwo3pUdp8fAAy65afnu3xDsTdmCU7Y1s1A?=
 =?us-ascii?Q?pyPiI9+LrLey6V5M53RyukcF04OKy7KPmw6ImnQ6/YpcAd/r2gi8wEz5zl/o?=
 =?us-ascii?Q?Ic+A1loi4c6EFKMv2vFaGMsjuYvbMTsawjwkoTcv9OJPQAQFoj+AffPhZYqY?=
 =?us-ascii?Q?X2WAUBS/t8hyy+j4jEd7kE4dr7JPLEnkVJLMZHy1BvoghFA/LjAhqsf+lO9X?=
 =?us-ascii?Q?bZIv4zllC9P88kjq2PB6dupU8rByIP6kMNuVEilANuDT2u+LTQPFUdnlRGer?=
 =?us-ascii?Q?lu66j+4/nS+QiVVx2ZtoK3bfWD6sUOp37ZR/fIOKd8Ch+K5hrfmQ1NrCk60N?=
 =?us-ascii?Q?DdRGdRXRCkA8s8klu1KId3P0mevJ4LaLHXnlaFEhbsoxqADfE/q0YYwRAo87?=
 =?us-ascii?Q?wKELlEA9rp+/xo0iTDPmIUJseLbXGlrLomWi2idZB1rriF07QZpZSW8htIKN?=
 =?us-ascii?Q?Aeelh/4ccmNYjQpOgnF8lBOUfiUcpRBlEHZeSQQPnSsmYrepf2ZEdI0z77hT?=
 =?us-ascii?Q?OuVTQi33LN3AX9bd2R9hFhfpFqASoWhoU0n1HKigmwx6sKVyByjJ59LvVDnY?=
 =?us-ascii?Q?dkIq42AsJ0HOh1iK2XM+9t17pgo/c59zW2FPKb6uu6C0RF4ANso4iDwtht50?=
 =?us-ascii?Q?2j+3gTy1IF8gQYRjwRcW54oT3OVyi8LhKizp4BhsXnimMrKm6FPVxawtdrrF?=
 =?us-ascii?Q?oIqb6JUzk/Wtfvtvp/RRVqK/s72+zqq+vzN0ccRhH2Btuw59xXOpuuxw0dwq?=
 =?us-ascii?Q?9doSJ+51v6FOVSS5rFSbW25IctdtYdL5F+vHG8uBAIRBfuA0TUInyxRYT8mX?=
 =?us-ascii?Q?cpDuHBzWk/NIoB0s5BQuIc7n3HS0AFRj4h9L3LWM4/V4k70Vmxw9?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d89a2be0-15a4-4407-13b9-08df54364a4a
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:47:06.3210
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cj9dBgQ4JuRMYgEOO5UzEA+3TnqgzyFJ0Np19rOR2dLyPAVnWzCgaWgrkws62u7+cXR9HN5icR0P4chAQEfWJdA+oGJ1M/q39dfU0vMSTJ2mXAJQgdQPkx8K5LFpFSCJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10372

From: Wei Fang <wei.fang@nxp.com>

Several NTMP tables implement their own update-by-entry-ID routine, and
ntmp_fdbt_update_entry(), ntmp_ett_update_entry() and
ntmp_bpt_update_entry() all repeat the same sequence: look up the table
ops, allocate the request buffer, fill the CRD and entry ID, pack the
config, build the request header and issue the command.

Add a generic ntmp_update_entry_by_id() helper that carries this common
flow and takes the per-table specifics, entry ID, update actions and
response length, as arguments. Convert the FDBT, ETT and BPT update
functions to call it. This removes the duplicated boilerplate and keeps
future table update paths consistent.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 171 ++++++++------------
 1 file changed, 64 insertions(+), 107 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 90735fda8f048..adae3bec98cb0 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -710,6 +710,61 @@ static int ntmp_add_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
+/**
+ * ntmp_update_entry_by_id - update an entry of a table by its entry ID
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry_id: the entry ID to update
+ * @entry: the logical entry data to be packed into the request buffer
+ * @ua: update actions applied to the entry, 0 if none
+ * @resp_len: length of the response data buffer, 0 if none
+ *
+ * A generic helper for tables that update an entry by its entry ID. It looks
+ * up the table ops for the current version, allocates the request buffer,
+ * packs the entry data and issues the update command over a CBDR.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+static int ntmp_update_entry_by_id(struct ntmp_user *user, int tbl_id,
+				   u32 entry_id, const void *entry,
+				   u16 ua, u32 resp_len)
+{
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
+	union netc_cbd cbd;
+	void *buf;
+	u32 len;
+	int err;
+
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(ops->req_ua_len, resp_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
+
+	ntmp_fill_crd_eid(buf, version, 0, ua, entry_id);
+	ops->pack(entry, buf, NTMP_AM_ENTRY_ID);
+
+	len = NTMP_LEN(ops->req_ua_len, resp_len);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, tbl_id,
+			      NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err)
+		dev_err(user->dev,
+			"Failed to update %s entry 0x%x, err: %pe\n",
+			ntmp_table_name(tbl_id), entry_id, ERR_PTR(err));
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
+}
+
 /**
  * ntmp_delete_entry_by_id - delete an entry of a table by its entry ID
  * @user: target ntmp_user struct
@@ -1082,42 +1137,9 @@ EXPORT_SYMBOL_GPL(ntmp_fdbt_add_entry);
 int ntmp_fdbt_update_entry(struct ntmp_user *user,
 			   const struct fdbt_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_FDBT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	u32 len;
-	int err;
-
-	ops = ntmp_get_fdbt_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->req_ua_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Request data */
-	ntmp_fill_crd(buf, version, 0, NTMP_GEN_UA_CFGEU);
-	ops->pack(entry, buf, NTMP_AM_ENTRY_ID);
-
-	/* Request header */
-	len = NTMP_LEN(ops->req_ua_len, NTMP_STATUS_RESP_LEN);
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_FDBT_ID,
-			      NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev, "Failed to update %s entry, err: %pe\n",
-			ntmp_table_name(NTMP_FDBT_ID), ERR_PTR(err));
-
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_update_entry_by_id(user, NTMP_FDBT_ID, entry->entry_id,
+				       (const void *)entry, NTMP_GEN_UA_CFGEU,
+				       NTMP_STATUS_RESP_LEN);
 }
 EXPORT_SYMBOL_GPL(ntmp_fdbt_update_entry);
 
@@ -1546,43 +1568,9 @@ EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
 int ntmp_ett_update_entry(struct ntmp_user *user,
 			  const struct ett_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_ETT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	int err;
-
-	ops = ntmp_get_ett_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->req_ua_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Request data */
-	ntmp_fill_crd_eid(buf, version, 0, NTMP_GEN_UA_CFGEU,
-			  entry->entry_id);
-	ops->pack(entry, buf, 0);
-
-	/* Request header */
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_ETT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev,
-			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
-			ERR_PTR(err));
-
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_update_entry_by_id(user, NTMP_ETT_ID, entry->entry_id,
+				       (const void *)entry, NTMP_GEN_UA_CFGEU,
+				       0);
 }
 EXPORT_SYMBOL_GPL(ntmp_ett_update_entry);
 
@@ -1645,44 +1633,13 @@ EXPORT_SYMBOL_GPL(ntmp_ect_update_entry);
 int ntmp_bpt_update_entry(struct ntmp_user *user,
 			  const struct bpt_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_BPT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	int err;
-
-	ops = ntmp_get_bpt_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->req_ua_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
 	/* Note that BPT_UA_BPSEU is used to update the BPSE_DATA of the entry,
 	 * which is maintained by the hardware. The BPSE_DATA is not present in
 	 * the request data for 'Update' operation.
 	 */
-	ntmp_fill_crd_eid(buf, version, 0, NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU,
-			  entry->entry_id);
-	ops->pack(entry, buf, 0);
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(ops->req_ua_len, 0),
-			      NTMP_BPT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev,
-			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_BPT_ID), entry->entry_id,
-			ERR_PTR(err));
-
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_update_entry_by_id(user, NTMP_BPT_ID, entry->entry_id,
+				       (const void *)entry, NTMP_GEN_UA_CFGEU |
+				       BPT_UA_BPSEU, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_bpt_update_entry);
 
-- 
2.34.1

