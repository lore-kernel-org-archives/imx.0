Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797563094;
	b=wwXumukF5MOPYTxJXJDjwhpEHgwy55vaRcR1rJ6BE8fwwntuI1N/6leomChvJqS9JGoS
	 Ha6wilCHa4tD8y1kJiDzJq9fY7nn/pI/HwFmcZ6e8d+5aspe04eVJ6S9OU9JGabbq7+hV
	 hYRIT6E/9j9bI9nNLHvp/n6VSV44yF1XADt37OsNQHTFVplRlHpJR77AqzQWfLbZOLAx3
	 UIigzA0s9P5EUKQOCUD1S7T8Fu6TCUjqakAf5QpYDTCAMHLkxdvdRdFqN1xJadG7qFEGn
	 1RnRST+bwBthL+HQs40HbsKXr5ngkAOhp9yVGC5QFVhn1mR0wY4uZeYcyJpUI2jUwFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563094;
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
	bh=l+fS9M8c++zEsvBc36JLFzPb3uDv6t9Glnc16maDOaE=;
	b=kXrj931xwSNjrJZQBjl9uWx9okX85z9ufNrFR+D4FKwiFmrMIyUCYFF74SEwUhz1M8CO
	 GK51Kg2VDC8pEJeGcPVRywV+EiDQOElTzgfyWY0ViGpk1utUJa9mV7uF9VPin8NmTDw5y
	 hbFqJYExUf2vJvrHPffz2G/Bc/Lr6HsDWYfmr3TTVeEH7kmbyX0lmj01YN7inRRtzfi8N
	 hQqIF9s2kfKUEVZn/xZ7V9QRkHdbwt7Oj8YUiOI+yJnIzlYGtmdN2u8LgefcrxW6uTtiq
	 VD35k/06WWKAqGnSslw8dmZkZwXlpN422FCZ9vkH6RXg9sXCA2+bvE3aIkslFXUEkGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HSQK6ZVT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.47
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010047.outbound.protection.outlook.com [52.101.69.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25755606A6A4
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 03:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25755606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HSQK6ZVT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vpd2DA8tcZSW+ftcBEQvfTB1qYmlYRUYLMFonWUBz7M8Yxng8qhCam/vPYCq5YoEJvPE6eGHcYF/94aAsyyjafi5YmI58r7TBFfQ/HbTxW7Q41GAzDX+aWd3jm8cVIj8ut0PwzQe59iUx50ugN1jB4tHlRJVIKKO2q2uGkhm8cLc2JYtAK9lLsP3+1JOrYYHJXmnZ5tTnOGB8YPAL9s52KsnhovBgCgFq9uOwtuBBL23tlmOahYKLD8I5b6KxfKdAjMfNt0ZW/SESBEgb3/aky+3fPwubJdsFTQK8Ds98tYvnQ6ZjKT/uEp1Ooh4Kq5W7I0pkhXDjlUhbvANvrd9SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l+fS9M8c++zEsvBc36JLFzPb3uDv6t9Glnc16maDOaE=;
 b=Tr6U+NtLBc8upxsW5y4avfjYp0s3q5iuMhXoA7HUlb23GgVm6ExpftP7suR0LSiSRj1D2yF/DuvRWj7Gfsye5wN6XLIJ0sR/1ggBMdjdhhIfrrOgXHEKJQ5sXjv3Fp+pJmVgxhlnG4UdDbOnQNNVh6abXamnD9i+Tt/VFapWqYxIitJl75P/KiVyR4XzjsLGaSFbmPa8E0ah59ghp0Jo9/fyQKF+rH2VJ4CwDNYOrBNb1vQ/sNprDhruWN2yMCtpxVloAWOdlQZObuyQto2xAKSqj06tGnXV8paL5nXNJwKxnn65VsSfsicgbZcKxQV+JDfCEiXvj2KDX8UwfVf35Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l+fS9M8c++zEsvBc36JLFzPb3uDv6t9Glnc16maDOaE=;
 b=HSQK6ZVTYpoaECBAJCWO/gq2OAk65D4XlFxBuFYURJrmHM+baflLFli+d2QTkoubbzzdI7mvXZDwHj2Vq4usuP/NGXf62lHMI0oIOx01DbG7GOofxzjBPPGcZ6usl0I/3tnDKJCRC8wbGNlVSiggKqb6F2IyoL4kYYLhazlkGID2m/AZDxX29SvqWsFtTenMHJGCg2sqe8omdlU+2S7vajEMRcDElYKDp9zcHFTrNTkR3AiJMCeWc1IONOkvWTOg4pXxrflg381EchPFhGOIGkcHkz8k+xYj3gHk/gCYRjR/Fe0SGkIQclsl4WeAmcKEIzUihd1QBSQQDw7L8fPU1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by GV1PR04MB420767.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:04:43 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:04:43 +0000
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
Subject: [PATCH v5 net-next 10/14] net: enetc: add kernel-doc for ntmp_delete_entry_by_id()
Date: Fri, 18 Dec 2026 11:08:37 +0800
Message-Id: <20261218030841.2664848-11-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0034.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::21)
 To VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|GV1PR04MB420767:EE_
X-MS-PublicTrafficType: Email
client-request-id: 90869922-db42-4f5d-a541-9610b6beb518
request-id: 983e6bed-7a65-40ec-f2e0-08df5cb3aa32
X-MS-Office365-Filtering-Correlation-Id: 983e6bed-7a65-40ec-f2e0-08df5cb3aa32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|19092799006|18002099003|22082099003|921020|10067099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	l/tYnjBxnY3u9iSZznOBz8hYwNmPfawcPdlvrIz7MQ9xPPFtgTuzpdNr4bF/NjeY45lNscQwvj9Vb1YqInMjZtoqKvbF65TFy46obZcpd7FrgVNKw67qF2qliLXFt+XyIa7ISN/AepTt+7ZfPykLyyIAN/Oa2pnwutOaXgAAfPfmSoIV54Ln9Nb7ePCsF0F1D7iK5oRJYNU6QrSzzUuchZcagTMHf/X2yZ+RixATUy7cKmcvAe6Ne4s7v4cikFwGvKjGuxg7lryclIDrvX6lbrK80vWOzHC3wHz5GN8Ho9J2a8HZj5o8icnC/HaIVxuf5tDXEdt2Cs9qddxV6v9Z9mGIw7jBbsprpuODlAujqBJ/0D4ZAr8yCKcM8XYEyboDJ4lcFcpJxvbHe1hiHXdi35syOqee4ErXInESHFd0UByTYBtNVuwtWvQfhbJA3iZqfBM5OStAJv6f0iY+bpPt9luLagqGtLwLS+hV9jg1mnSCDk5I3SLh3bXY4dmoVXiGi5hr2gBIcfAU9quTthDVTZLmES0A3QYIOyKlHtWWHrmBpESC7M4ijozLrS/VpUvZoFWs8Xb/oPIP/drRDjNjpjej/w3NhLxyfNlR2FLBdGrtY6AmiJ97CJX64+Ho2Qs8D0IVOL06bv3ivOC3xzKwU1rvNAQFQHHx4RgvVP6e1pzuZSZRk1XNgPI4S07eJUP3lWv2Il2tZw+Tyxb3ba8gCw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(19092799006)(18002099003)(22082099003)(921020)(10067099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?u9JhJY4wOOShO/ufbzbFNecSXjw/zYzi5MmjvLMUzpI+nUVAWO5YM6FPqpJr?=
 =?us-ascii?Q?f/SsPxFleHHa3BUBGDlAdrEdqNhsXvhOCQnYumYQUYG+4jgv3nKMXyGx2q92?=
 =?us-ascii?Q?m6JphHxAacuWIAER13wrDTvcLDi5RM/LAip40BGfjZ6BJDFrY2x8WkkgtPsw?=
 =?us-ascii?Q?cmzfs+nqIETBeANIo1F9lIyAEW7cakGtDwrSXPQS6eAcrP5WN+L5BR5835R7?=
 =?us-ascii?Q?+rHKEWhhFa+NtWoctmoxJoGAQ/Xf/E0RkTTpeVg0SLyeh36SHV5CQfivcrGG?=
 =?us-ascii?Q?/vcSQp5dWruNnlcFXyajcOcZmPimbKJUb0gbzEjebMl8QEU2EvdrZRGJcQpu?=
 =?us-ascii?Q?ScASi5nIbfqVo4a6H9X9QQImwPrCxiB4XCRgHr0HvJgqGiOAwwBxeF3XgkeH?=
 =?us-ascii?Q?+i3Xo32fYSOWacUy/Pepy/TkLCcnGDyp/dIaql1BeGZDlNfhXpgHp3Kf2wMN?=
 =?us-ascii?Q?WWBM/5Abpxa/25MbVb5AvCZD+fL491D4AQBpfqWMbaXPH05S6Psuh73tTCQo?=
 =?us-ascii?Q?y+Cn+gLRcwQF8h6ZS5uSTqvRFo2todjUm8O8eKiX6JCYwL/QyRP3SxGS1zb1?=
 =?us-ascii?Q?KhUtblp6do6MIk0bueGzeHjBDRDEwZZwlDJM43ArkDFd/ZBQA/CYbzvceHfo?=
 =?us-ascii?Q?wq/VjyvZtOvpFoDQINVV00uBZUW2qKb/cV6KdQ5STCU3dbZn++qp0q9cHOQ+?=
 =?us-ascii?Q?xTGjQXTvEPewCEsxdI6JJncsazRsZprGhiwTm7B2HKYuS0cQQfd+BaQs82LI?=
 =?us-ascii?Q?DZVfh55cUoasWiL0I2MeG4BuMmf983p7NP+FY5yv8XrnQw0cGOFdzas0Uuly?=
 =?us-ascii?Q?ObBgCmc3xv/IZiCzsJpTMVg0twJpLlqMVbkUei/FjDLX1pcOQr+eJsZgmy0C?=
 =?us-ascii?Q?f8t+tB8A6iwyvNY9+CYCfW5ysVUz9oDYwjPlpa03kOnUSPvIufPJ8Sm31yRP?=
 =?us-ascii?Q?mH5Jr8gvcDjS84Ycb1bEQjwzqVu7E12wjDQmqZTzXfZBD3O0IHzd6vgm0Es2?=
 =?us-ascii?Q?zrLRE7WJ+Mrd68FsCl762yji+nLzqI6kyEXig8TALyrWO87u08+QSmniJP5L?=
 =?us-ascii?Q?n0XE57MDo/EOXwlBqTSKHr/l7Cq6Na+hTuLg7mD7bNIU6fTY1T9x8MrJps/X?=
 =?us-ascii?Q?d9SMEnJuDnvMw5py8gMg8dzUZFf6mNH38HNoa9F2WwYLfbCSvQttfwrIDg75?=
 =?us-ascii?Q?2Ek+BnAYhNkNCGY7pwh/RviJ/ogdkKJdx+etEKQ/utSEXbzilXp2XQI818VP?=
 =?us-ascii?Q?q7xoFMfYgoz7f5RGmfV0Lw31SYFQgGrIWxYSk639N0/PKZrq17qeAIBzgHLq?=
 =?us-ascii?Q?JG+tD7Aa3X4VamgcBhBrHQvSaXVvTuT8lYESEolzhEFglVdLD5PdNwgcCLkT?=
 =?us-ascii?Q?edpqbCLyN8KJvNuADtu/9dEpHoB9cMdlH80v806EYJBMnwNMZ1uFrVCi7Mjr?=
 =?us-ascii?Q?bhXYEC8TDBS8GScEwvMdHkAPuLEqwi5HAn6NvPsGK0xKbTVYBX+CeQAEOO5k?=
 =?us-ascii?Q?61n5vG7svDdxz3Qseq4hCZQpin1QC6vdTewlpqjZ3+auVp7gY0gSNjYllVFE?=
 =?us-ascii?Q?1BZDDx+Kq0JzRD5EF1gH0ydR9oqcpA0tjRMWyVFGGLNyykh6rAca1vI6apR9?=
 =?us-ascii?Q?KsTB6E7IoeY8ydot+5tmhr9P8SAUe49o0RDw/8UN1rG5XcKttX5zMGwhI1mX?=
 =?us-ascii?Q?NQ+SutNTCTKcHowpfd25YJgn6718vXUjELgFV2U7fRbCBKSebzsSD0iI6emY?=
 =?us-ascii?Q?sfR6QrJQPgxlVP0/0XoEP9k500T0xCwggba5QKuW/E13tEI+ExLz?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 983e6bed-7a65-40ec-f2e0-08df5cb3aa32
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:04:43.5413
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 95dHcYEvaQiRanzpuPWX09B+ZAEW6ocrgUOehJ3j1lFad7ln85Np6VQiLJZe9x9R+k6Nz3EYcdtDx5j6um6gqNZD7HviFk8TujZ0PqrnfpqyeLcHQwwqD33gzwdrn54l
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB420767

From: Wei Fang <wei.fang@nxp.com>

The other generic by-ID helpers already have kernel-doc, while
ntmp_delete_entry_by_id() does not. Add its kernel-doc to keep the
documentation of these helpers consistent.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 0f539ce5136b5..2a78ae59fb490 100644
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

