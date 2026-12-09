Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796824017;
	b=fdjiyFMR2jrkjgUv3gdeX/KhdeFuneL6Yd2qfJLrjAoOW1c6ML3oeC+M6b3PKW8lc9kZ
	 i9mfbjMbffmZN1MdFVtf5NzmveHJ9l+TZ+fABDCXIjSoN7Tdfa3s1IGjA5SflEsgYxIP6
	 6Z1o+NDTPRRRGHdugihEfRR+hhennFeLMhHDOdHpdNVyw0bfW0ShYlqrw+8hdmghXwMvd
	 /ONBUfEFDA6uTWQoCUXEFkg7U/xaWx8G93jnCtrglhM5jCA8WINtVg2kYtOOxvQygELU0
	 LUoilknutggTnHM+zGd1s8Ie9FLP16mOMO4AfNZBOlmLc7SF+p4rbOWcKvj1t3AeTlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824017;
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
	bh=bORt4AMYTHEQfA7ieUjSlE1pUzmPjGp+4psmLioTA8o=;
	b=oeDuOqAUcC/z64N8W01xAWU6ouh9103P1rTPmCLU29sOqbYRiEHZLaNZLVPCwsyxqZnD
	 phk/PwQxbhK5NXICpF5zEcNVscy4iIaqwmL+jmKROlaZyxo+mzToAD4hj9LV2r8WyWSW9
	 TcJ+iemUT4466ab9eBkP18mGiEwvIArP7TvB7kCinM7xmJNhY+s4Pg5aEzcWlg8aA2mF3
	 +OOZSk53BxmOsC0l05PouXS3Ia/87OnoUcjsvtwx8drQLIe4JCxVaAFe76psyaDD91+5j
	 CGXSn5IyonudxngenY/xjj+mDVbZNiZPOs8pC56qzruEzyqzbPWJcmtwJK/ivBh39ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=dYVr0afw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.33
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013033.outbound.protection.outlook.com [52.101.72.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE10606A32D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 13:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE10606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=dYVr0afw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k1eNbXAyR46f/fBylfG92eEjse+nOTznWezpH9sUgGS8lEYXHmU9RUoULazsHVjRcHmdnbnEgzKYLGFbb0WjB4VIG6PusXHDP/O6XRmn4OiRHMzg/29okJdswFBKpN8XtjFd+c+f88i/ud68DqI2RjNhPX8IP11hr2DKODSpqh1lx223NRmBdxDbzGKGsZtYkumzqfKKj0SgR+03zzH8CdZeEsQI+yp6+NLOy8Qzl5fyBPcnb5RogK+H6JMg3FKsQLadJ9m7cnL2yqJDe7XM/O0g1E3nXLkqvESrhn0/9ZEgqk889MqDMxjiKTztnqpki6D5LmC+QEOEJbcj5tCAPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bORt4AMYTHEQfA7ieUjSlE1pUzmPjGp+4psmLioTA8o=;
 b=wywVz4IuDokLMnQ3kXgozkiR6Q/H0CjkqHOPaxCc5KRHntpLB27PC2BpIWaOME/6rofD5N/foAUDvAh3JeetlUCLo5VEd9mUE6CYwzQ6rF8tlSVSkhYD9vVDoVypdPYBXKaAyvVfhmszz8lX6UwUxqdbKoQLQ9nBHZzQoo/1isXgXpUoVvvsmW5JiLpj6lkAkHWFaMM2Tc8W4VyRqNCEIryorW/+CFjj+fQw07BljxTyYPFcrVtVyicSsn2LTnUJAHb4oL7MAEaS/y9bJCELTu4yfnYDPoXzQf+vGBDGgO+EwRRiaeH4/opJAEkWFP+kIGW4Q7/FR5igxi4EDXFRmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bORt4AMYTHEQfA7ieUjSlE1pUzmPjGp+4psmLioTA8o=;
 b=dYVr0afwPapN3Czo2S0iYaaT8L0OcKqQxGf7llwC+NpppxDexuqhFKn8NIcCGNy+hgXc+RlwQRiZGpJ1Fzjo10BRVzVEBvgJ8JMZbBUngcf5hTbtuAkXZU87uPPUd44HzQ+KWyTgYiUMAO1ezXXlJ9KIcUV+n2qZpCiBsZAvdYH0KX153j5CDJ7eqDMutixSqOhszxAmHYfd/VhIdUDCnuU4ONdZuu5Wulsn010QsDmrV/B2x1e7bIACA6UX0hGLXO/nRchBukTI2K99tOUiOfWzWmnwn8xdO4s8ZowUS8dYNNyyQIdbvkemVhoZdvOQcH5PWqf7m3EJtT2115EVgQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8369.eurprd04.prod.outlook.com (2603:10a6:20b:3b0::8)
 by VI0PR04MB10095.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 13:46:52 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::8720:889b:f4d9:e5c2]) by AS8PR04MB8369.eurprd04.prod.outlook.com
 ([fe80::8720:889b:f4d9:e5c2%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 13:46:49 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	linux-edac@vger.kernel.org
Cc: Sherry Sun <sherry.sun@nxp.com>,
	Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Ye Li <ye.li@nxp.com>,
	LnxRevLi@nxp.com,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH] EDAC/layerscape: Allow building the driver for i.MX9
Date: Wed,  9 Dec 2026 15:45:35 +0200
Message-ID: <20261209134536.296821-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P190CA0018.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d0::11) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8369:EE_|VI0PR04MB10095:EE_
X-MS-PublicTrafficType: Email
client-request-id: 57f190a6-1dd2-4811-8af4-c25ca552b331
request-id: ecdf27f7-e547-42a8-b4c5-08df55fabb97
X-MS-Office365-Filtering-Correlation-Id: ecdf27f7-e547-42a8-b4c5-08df55fabb97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|18002099003|10067099003|261102123227099003|56012099006|261021121427099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	TaRZGiHfJs4rJOUeCgi3TXjzCq5OBpy2XEs78//k4O3HkywpmOCOYX/OQ94J8Y6t9fhedZzKIfpv0mN4QEkv2WTR5qwLq9XySF+XUsNhLeUQ6U9CLNhtUdVb76xIoRFkOGhglG5ZEPhOhnzwxuiYlGhF/ySlzl0zZuKLDY8TbLLF3uKzqjdw9W2crv4n3locl5XowgmWMv+Xs3Whm1lKZ9kBTxta864Zn5B6rLj2ar3pZMictClF9tgK9FXQ4QhUAKRE2NSFvTjXfxtj6JxMMB04gwfR4gHWqmQdKQkSe+Y5e7WXkGDGwO3cYvrbeQj28R1H1ElgB+dpuhvw2VOf2MJbXwjanWKIl1JzJ3MjMgL4O1fYAfj2KHQ0PnEMSDncfwgyz+ee5p2HRHjxAnMOFh/uzWGnTSsX4jl20gkna97t1Gpk6GobnD96edMa/DwrlVV40V9IHHPxQ2w6RN64VbIWpZU+xDySHqW0nET+QzFbRBUohk3ajdUq/OXKVzmpYMyDvy/JIhR+hnPQ+NfK/rpzRq0AQMs+Y/ra7cjcgJQUvSqWBZ0L3CNbpoHRvNI41v18H2Yt8GWFMNYCHlgVaRW0Oy6KwlT9zFNwRt52Lx6dfTBx6eR386P9WgvSRyAsxAQM5MWPzELdH15xj4+sE/oC11CkriHJSUk0qbzHzFY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261021123027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cypGdyCt3DUir5H9MjjNkkliZUnNtVeGooFXQAdgj/hYbzRnhcXq/afr+DKG?=
 =?us-ascii?Q?KvfmQtUwG1HKQRuFr/8F4lpTj2OTvlmpiKt2JRp4wkgEzvtEFbqyy7NWgx5/?=
 =?us-ascii?Q?idF2/j+W7JbZOw4jVmgD9jVxEsjDjsrHm8NKX+u/oWZtOCRuSOpzTS7rfOKM?=
 =?us-ascii?Q?h/nI6+jsi0OlZTEpNlhO9GKy2MNz7WhK3u1TF5hVi0hRjxIjF/OZjOb0GiFj?=
 =?us-ascii?Q?DD4RPCrfmk0tupmdFZQmvd8j6FCSXV7oubAWXb3FPB8zkfpz3ma44fyQ80gm?=
 =?us-ascii?Q?+W9YLtUEL13sUKckX+elQaMci+wfv6sZ5eohmqhz8qGf23cmp2v+tNJr56IS?=
 =?us-ascii?Q?5Aq+ACf6IdVpbXU2BnOV1om1cZs1dJs+meEXZ/hmjxPKkOeAB2FM+OglkYeq?=
 =?us-ascii?Q?ViBRllLVSkS5G3MaAkiEFuSOaU1t3P7awc0cIBydmW0SnlJcjBqeHYCJkVIn?=
 =?us-ascii?Q?x4B8o8xsTKF9MlhZo6rL9krYrJUZn0tutscBjuD157vMp4oZXw3sJDc0rcrn?=
 =?us-ascii?Q?2TJ2zS9GL7yYgqdj6x9FqrzSEkOJP6Zlf9cuCOj9kQzTA/SJQsfroClTZXsM?=
 =?us-ascii?Q?mOwwAGQ6oSru55iacACTfk6QMw2K8WkNmayBt2oWsP/9KLsl8uuiDAQtoAYA?=
 =?us-ascii?Q?Jr1xWo75F2S06D6iuTGg8KBJJ/py09whF8AdTUDCgoZhP4Ks+USTsPSeTmj0?=
 =?us-ascii?Q?If/ssR9lJNdKtTfIgTHQkBZ+DH/ImwD3lP5dk6ChGUKnaUjU1QSGpLdIHg5u?=
 =?us-ascii?Q?NhgqrNGA1REMgHVvrfKz8qZJg6nvDDwILy+m1WJf0kvlvpJ7br946OYocnSb?=
 =?us-ascii?Q?9j63l0O0TUiYveAI4J2TykrTrr6ZknWkOsLScP3wemAsvI79E/uG5lOR035i?=
 =?us-ascii?Q?OUfxC7MYPirC9iV+x5P9RpAD5jKVNvTQZi/8YuiBdySbeaowLsvPiHJixMsY?=
 =?us-ascii?Q?JGrnPquelvnos3x0QKO4O90B5yc4DCKgjnNEHg+QPR5QRfQWphAxndAqdlSV?=
 =?us-ascii?Q?UKlfc0Cnpue1mMkbs0epz+l7IzFwDTqX1Mectg0t5hIJX+cXtFc0bwXDIur4?=
 =?us-ascii?Q?KDt5n1Dxrth6djR2Fr5zO0NVBhA9TXZAcqzSZ7bfsmrgXq2zpl86q29dAAWk?=
 =?us-ascii?Q?2NK2+s2efF510k1o2Q2G9BbVuTH7tVRDXNOZPrNfS10597OxHKHcg6DzUtdh?=
 =?us-ascii?Q?jjm8z3+poljPCPeFQ6lQh2CGnQjcJwpeH6ADLIOxo7Iac9z/eUHmtp9Hh3XV?=
 =?us-ascii?Q?wJGmM5P6Vnq2DZXalQ5QjbpQy67m8A63iV5M37puubbAvCPAvZL5J1qhptKt?=
 =?us-ascii?Q?pxuMTOIUoQixhyPL4SaP9pUcpyTW3jSxhuCDdfqPFbjF1uc1w6PEzSsUFqxQ?=
 =?us-ascii?Q?Eq8s6D+wXW2uOhf6SH0z0GYQbBN/PULfHABcwgL8uiMZ38TEw64dbtWty+rN?=
 =?us-ascii?Q?MRCdQD0oITH/tnekSukcv9cSu3A11NxK1cbtF6dwxkwjSraqRxKRMgh3psbt?=
 =?us-ascii?Q?Nt7ETJB1eXa70c7BvJXNHKuRZoV2DQIHhE9SzUtKuoKfLkdKBxd+e6TtDHNk?=
 =?us-ascii?Q?dYOvkKlRgs5C0RcjTwqNR1O1OlfIAbjGbll24OijPJMduaI4QX3mef4HDPMH?=
 =?us-ascii?Q?ZbQZJUC/WH3dQ1wZRwthW3zxhFJJvR10YKKJHbQ9zQ8Gl/XEiqCi0VnrXuvW?=
 =?us-ascii?Q?z9hObd47VaJTt2GJkrjHHwHb2CODnKg/jHbXiWdITLbXjvxFWbLc3SI6Y5is?=
 =?us-ascii?Q?IZmt25XTYA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ecdf27f7-e547-42a8-b4c5-08df55fabb97
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:45:48.9091
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oduxD+E6W+duIWaG6Dz9r8KPKaPYhMZliWBxb+axfskM2KVpI34T+p3ROceZ7aLvwLM7jCzF+KzIqf1vTvwVZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10095

From: Sherry Sun <sherry.sun@nxp.com>

Commit ddb8a8a022b9 ("EDAC/fsl_ddr: Add support for i.MX9 DDR
controller") added the "nxp,imx9-memory-controller" compatible to the
layerscape EDAC driver, but EDAC_LAYERSCAPE still depends only on
ARCH_LAYERSCAPE || SOC_LS1021A. On i.MX9 kernels the driver therefore
cannot be selected and the i.MX9 support is unreachable.

Add SOC_IMX9 to the dependency list.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/edac/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
index 4c70729..619e983 100644
--- a/drivers/edac/Kconfig
+++ b/drivers/edac/Kconfig
@@ -322,7 +322,7 @@ config EDAC_MPC85XX
 
 config EDAC_LAYERSCAPE
 	tristate "Freescale Layerscape DDR"
-	depends on ARCH_LAYERSCAPE || SOC_LS1021A
+	depends on ARCH_LAYERSCAPE || SOC_LS1021A || SOC_IMX9
 	help
 	  Support for error detection and correction on Freescale memory
 	  controllers on Layerscape SoCs.
-- 
2.53.0

