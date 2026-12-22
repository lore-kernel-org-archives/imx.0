Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930788;
	b=YV6duM9FldHFyMYa+Eo1e137QM8MUZ81zEDo5p9i5qn+ZnV62mVSZ9V1y/t8f8HGGj7E
	 /PYMx2/veeY6IgyyOF5f3tplQyCRg57WpXUHeftRjqZX/EnJEc1d5AUMNJuNB8O9svr6S
	 KifQmfmrG4ZLiQQ+dGnBqCraGvXMQy+nV5034QWfSsxWWYMiiwIrviRkbLxe99dhiYa4G
	 UL0n/Nx8QksYuxeqReNmw4IrXleOuTr5TdPPOpwlMeTE5Qo4kgfKwqKD8NVKWSRyMU9fl
	 kYT20Xk3oXLmajbl8P1/YkjOL9ShkCnHLKR6UGjv0jkrXPQJ0kD9grw/+RGYhlcBbiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930788;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=JpHH/VXIfL8VuVjnq1jiHNfKF8aWGlbEWxVHfjMesW8=;
	b=SN6GjlbXS2B7otTABrIYxzMDyStqsqWkx+VF08NJo6bH9CrJ5TZJpJG0YX36GzUjBykv
	 6P+3xQAqLoHPyUOkFLJymY8VyWj/9el2hKSjNldyGbxyjA7GDdffZtEf/2kOs9eqZ3WGQ
	 jLCQ8+DiNefsNWoQC8NHEIusbbQqRUqSGHRKS0BtY7ivuhzKuXjCRYOKLqHcioYTuzNby
	 PRY6EEJiLVbBX8DX2VzPEVd7R82FI8OJfnPP70TOAEAQNiZDdL/8t1whqEqKqzbt6TLoD
	 kmtFN9Z5/1ivuqtaTcKN0NFlFF2aGM18yqXpmlnis+22oyKqq/zDB/3ma5/cGyHkfdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="k5oeVj/3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.34
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011034.outbound.protection.outlook.com [40.107.130.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BB8606A31A
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 09:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=k5oeVj/3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iG0yPqlGhW/4aEYilmNTZfF4iQp0h8ppZYSs2exB9j6ItSHGM2+jVNker6TbIWUkJf6Cj8WitiFEaBP6FB/koIReYgQk6vyt9r5K1SM4UqOiDLZiF0emwjEoPYQEeKQZSDu6xDPTjBqI6ZjAdLga4q3AZuzrA6p0qKTN72bgFpk3nBmKMimDXirSafXrjqMGtcCcqjfsglSfVJjChnQ46DjEv8SThnoRpCycwzwxc6WYZekTZrTKPWjfFM+nD21Ch+KHCpOMxwjkc6CYWVmi0B7221W/H+HbhraNJQE141yhS61ecxxkTqazW8JRz8T2pRSuIAYVHfufr6VbxKrumg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JpHH/VXIfL8VuVjnq1jiHNfKF8aWGlbEWxVHfjMesW8=;
 b=CTeOPApWau2DILVOpgrP+VX4vzW9xFJbKxeFF69Sd6MDMOC+ws1KkcyeEUbDA1xybUNhEnRjvsybfm3MCS8FZjJQsoSmsfIKjpLkseNoJAgzWgMWwqNzJtwq66X2VujYaz4ePX095h3yJElY1X3HACtbuV0Z8K6gXU7laiNQSbgJmnp7elmP3A2pXQvhvpjoFBqS9C8X+1/s3VwSavr9+Ttml8A7+pqf8UM9iZs3kn5r7qv4cB5Edv7cgBBbjde03KATCGKt0BERtDMIkv31RkN13rCTb5rTTSM7tzcHfFBDepEFvV1IDfQv0N2PnIgQ7HPBqJMpQ7ERaWFcVjwh9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JpHH/VXIfL8VuVjnq1jiHNfKF8aWGlbEWxVHfjMesW8=;
 b=k5oeVj/3thR1uSM/oArQbsjBi51UbI9tYUTfjSo5hpLZabIFbT6ZcRnPRL9nX4+gyyllIrgaTv8uiFclfoDgUUzSMliyJuUc54JvSbLMCqnfyunL//ApLUa1uXJqhf8GmFCW+oxTVYe9HTOK7CDB7n84F6WSE8FCaVL+sFF+1gou+pygrHdGxCHcLFX9cPIfw7pmpOSDjXVz+XNnG6CKGU8u2IBVJInB797yb1wDrAGmW4mKR2GjMN6PwSBT+feJmpsX46TlzYpyGMukMS+hkP1/dy4e2MYMIITCGksyjSRzPYbiTgQP2uoe3DXqdb5pBI3ioSSCc765JvgnQvk6gw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by BR0PR04MB542545.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 09:13:04 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:13:04 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Subject: [PATCH v2 0/3] arm64: dts: imx8: Describe PCIe M.2 Key E
 connectors
Date: Tue, 22 Dec 2026 17:14:56 +0800
Message-Id: <20261222-imx8-m2-v2-0-32493e4070a1@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJA/KmsC/2XMQQ7CIBCF4as0s3YMoEJ15T1MF3UKdhbQBgzBN
 Nxd7Nbl//LybZBsZJvg1m0QbebES2ihDh3QPIaXRZ5agxJKSyV7ZF969ArHp3PC0ZmEvkJ7r9E
 6Lrv0GFrPnN5L/Oxwlr/138gSBTqjhZnoZNyF7qGsR1o8DLXWL6vIPwecAAAA
X-Change-ID: 20261218-imx8-m2-abff0fc4c069
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930928; l=1507;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=e9er2rFkw+aPPzvAjTNls1TlGMszK1Xf5hg6YUKrwE4=;
 b=Ao1rBqN3rOLJfECzZpD8W5sIvvh73NrwfZIUTqxmzWJvS/oIcb5JPJWFu50DVAs2foT7dDN6N
 AP3HJvLBw5rA9gd2tanbdc3yUWBemo+xOZLZNg6g6MTdVqMhllDt68i
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SI6PR03CA0004.apcprd03.prod.outlook.com
 (2603:1096:4:285::16) To VI2PR04MB11276.eurprd04.prod.outlook.com
 (2603:10a6:800:296::7)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|BR0PR04MB542545:EE_
X-MS-PublicTrafficType: Email
client-request-id: 717f0d8a-8aa0-4625-b5e5-5cd59779f128
request-id: 04a15e9c-626c-413f-91f2-08df600bb298
X-MS-Office365-Filtering-Correlation-Id: 04a15e9c-626c-413f-91f2-08df600bb298
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|56012099006|11063799006|6133799003|261009223027099003|18002099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+0uDEhqzEkxurc72J/C5iJIAxZAZeYuQszyKR07ac4VPgmSFEeQvlRTxOnU6cnzG1iEo49BBYf2nipYq6/VPbzWo+rHaxgmjsK1iyUsZHfIQtQtC+Aqt7ylwo51OxAD1rPg4wOpkHq9ejwqIQviE13gPqQt4A8eBrj68tNJK/oiQA9eExTfRHQQLyjlHFfKTesIoBGfoF3cUNrsSZWqa3AUYFOX4YR9yRLGHPKs9SbLNtOgMNQArJ8b4ioGUIIF2Gxoz+KvQpCPefm0ZzAc7LscWWMC4KJcNxaxKRZYapkD47Y+vq1r2DE4gsmUzGoS6fEGt7HiJiKJjIKOC0qguNKDtTA695MYI8905X5hCW3P3usahp52lJJgVHqiXC2AF+rk7ls85pbHbKXDF9hHmAtBwQeXRU/8hs7ZR7aUBcsiKWSJFi3h2B9RW9kTSw5HMhmvdmhuDbxyouB5FC+Lj72svqYdqAGSh88RiUuxYH711oXWNNSpT24jS5xXeiiqpjBYLYUuH7Ya/e/HRhBm2NTFEhyoNv+NQfJlnOSoLbuXrTFGnRWj21BEq4LaNxVoNdHsxQQGwrht6JfDbIB63G6MoxiNZgfkCm3IZKsc8MEU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(261009223027099003)(18002099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NFgrZWM1TlpjTzFIVHo5SlUzT2ZIVGJiZlQySFRKckdDNjhTZEJEM2FNWHRL?=
 =?utf-8?B?bFc4KytZWkV4cmx4N1RYcUtoaHN6MEIveE1RcENXNlRDb3BweGwwR2ZMNE9H?=
 =?utf-8?B?NWloN3JQV1E1OHNFVkVXczRpWEsrRXZzV1o3djN1d1Fsc0dYU29pNlR6Snpq?=
 =?utf-8?B?TkR4cTZaOVVMTGlFU0V2S1ByTm5MZVlaS0R4YjZ3ZlhHVit6eExRR2d2MW4x?=
 =?utf-8?B?bjQwS3BzTUVySTRPQ0kwOHlYaGkrMXFmYVZLdzQrL1NaK2FtUlNxUEoyZjI0?=
 =?utf-8?B?cXhLb290Vy95SzhvWHNiMDlpMjFkZWRyd2N5TE5QaDJLWldVMTNuSEZaVmFk?=
 =?utf-8?B?emNsdFVEbmlOQThtMHpSS2lhSFJpQnZoSy9mWTBoS1RYM3BRdUZ1czI0eVlQ?=
 =?utf-8?B?eFAyb2FQU3pmMU5XUGhiYnR2R09OZU9MSXpEeWFMQWM0eCsyWWRZenRmZHVk?=
 =?utf-8?B?dSs5L0RSNzYzdmh6QnJHbU5lN0wrNU5VaGNWSlRkNGREVmNYMFlPd2VOOWV4?=
 =?utf-8?B?SUw1dWVVUDVyVmt2TDRGTjZCQXlOQVpsZEcwVEt3ODBwT2Vxbno2aFhEVlRZ?=
 =?utf-8?B?UnFyT29GVGJhSGdzN25zT0VKQ2I2V1ZTdmN5U3hMclpwNmRXSkNnM3A5NnRM?=
 =?utf-8?B?ajJCK3Z0RjA3TFUyendtMjJOYjlSL2JFbHlqRlRoMU9QaGFzTHhPWmt4SXpX?=
 =?utf-8?B?Y3kzQnNLRXRPUUcyakdaUGhWNURTQWZ1aFVpWFBscS9ycE1BcDRiWkd5dW9J?=
 =?utf-8?B?c1ZPYmVIK2hjNkRPM0EycjcwbC9sVDJzbDM5SjUrdGY4MCt3djg1RzduS2pa?=
 =?utf-8?B?clY1UTBpMDFMNU9lU2NTKzBYalFNNG5va29ITEFiQnpKaXg5ekZlcEpTcmtY?=
 =?utf-8?B?STdHZXV0VGFxRTRMVEFCNWE5bGF0NkF0ZUNaNUEyMDl6R0tQdktmY28wcy96?=
 =?utf-8?B?OW8zZnJXMWxlTUUxTUNFdGlnN2k3N2ZKbFRsZXBsOERtQXUyRUQ5ZXRRS0NE?=
 =?utf-8?B?OCs5WFdjeXk0dlRkUk5Fa3ovWFZTRUlWemZGN0lHY3VKZUhvVDNRVndnWXFR?=
 =?utf-8?B?L3RocW9jaWtKcnpIbU9XRjRVMHQ0VkZIcnRIWlZVZEhlWCtiek9XdlV2ZzVk?=
 =?utf-8?B?UEhsS2Qrdjd4a0Q5V0grQ3hEYnRWMTJHWlhtdGlGSjJCQ3U0Q0Z6SnRiTGFH?=
 =?utf-8?B?L1ZZSWgrS2krSkZtbjM0MUVlVUxWTEhiYUkxTlJGYnJjbFRTa3VsaFJhTzd1?=
 =?utf-8?B?NThHVWlDR1BYTUdCeS9qeXpNM3hDbyszVy81dXJjeHgxSXIwNHl3VWFCRkdN?=
 =?utf-8?B?ajlhanN1SmtITENCUjNoUDB0UytQcWdyRVl2WGd4VWFFd2UyK1JkTFc3SVVS?=
 =?utf-8?B?RThwWVU1UkZXM2dWWjFjcEc1UHVTbHdUTkhySWF5NnBadUNadkpmZnlML2px?=
 =?utf-8?B?RTF5cVRBbXdYSk1mNDRCUEhwQXNNK1E3U2J2bG9OT1RaL3NEUjgxUVNVR081?=
 =?utf-8?B?cnQyVmhzSXQ5NHlLNTIxQ01pVTBmYkx0Q2dGVlBhd2pnUXV4QTEvdERFWmw0?=
 =?utf-8?B?Q3RwU2dZeVI3OW93SEkxTHVaMFpRQ3pHbWplQjRZVk9nc1RiSEs0NmpTWEJP?=
 =?utf-8?B?Tzhnc1RkMHFQUTRLVitneExZd1pFT1ovODEwUk5UdzNWSWdCci9MVS9JUlZp?=
 =?utf-8?B?V1ZTb3poeFlwZmNYMzZJekJKZzgyMVYycHhoS3FONjFLRm1heGZiYjJhUTIy?=
 =?utf-8?B?RElQU09QMmxxaEtxQUxKODhSanZwbWpyQXcrVWZWVnJJOTIxa240S3J4UE9I?=
 =?utf-8?B?Z1BnSEQvZVhhMVpKaUphVEFjTW4yZTU2UVhiVEJWQlYwM1JlU3RVQTNkNU0y?=
 =?utf-8?B?UGcvL1dwVmppK1k3ZVZkZVdScXZ4b0RLUnFOQUZnZ3BabmpJVVlkcnpHVFNM?=
 =?utf-8?B?S1lJSFFZb09qNEVZUUxBZXRjWFUvOE8wNXUzM05MRFpZa00zaTAydDZicUVO?=
 =?utf-8?B?MHBpbENISVgxSDdUQlljMzBNYWJmNjM4S2tFYVlBanoraFVJT01oQUVVQU8r?=
 =?utf-8?B?cTBhUHdzQ3d4L3lsam5qVCtzeXBPMytQM0IvR3FyWSt2MTh4RHJUR3czUUN2?=
 =?utf-8?B?VVR5cGtXT3ZOUUNmckpvSWF2ZWRsb25GQVBNSGx3d3p1MUxaVk95aG94Ky9y?=
 =?utf-8?B?UWtzQWM4TGtTNUdMOURHUCtySFBnaFFRUisreHd6ZjlmSTI3SENlNmx5UWxo?=
 =?utf-8?B?SVdVQlJEU3F6L0x0QzROeVZUNWFWOVBaL3lYeUdUK1JKYmZjdEJJbVpKNklo?=
 =?utf-8?B?KzRBbXdGcjhzUERSanMrRGw1dmMzYmRzdmNUSjBoam9EQi9ta01UMkJueXVI?=
 =?utf-8?Q?cYObYf0BIbyuqSxcB1GpRHN1DTyufWx/79jN3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04a15e9c-626c-413f-91f2-08df600bb298
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:12:27.0740
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oj7BqjA3bZnQyv/j0AJod0F3vesrdnIvS5JsKzMpM3hJuyoRIHdfSMF/a7knjKmoifksrwGicpSCOaaBW1SGOQroBASuq/ZZIe8Ozjt2JX4FMfNZAt7TesQ0BaPLCiEY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB542545

The i.MX8DXL-EVK, i.MX8QM-MEK and i.MX8QXP-MEK have M.2 Key E slots
for wireless cards that use PCIe and UART. The current device trees
describe a specific Bluetooth device on LPUART1 and model the slot's
W_DISABLE1# GPIO as a PCIe regulator enable.

Describe the connector on each board and link it to the corresponding
PCIe Root Port and LPUART1 through graph endpoints. Reference the
board's fixed 3.3 V supply from the connector and describe W_DISABLE1#
as an active-low GPIO, which reflects the actual slot wiring.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
Changes in v2:
- Add empty line before the m2 endpoint child node for all patches. 
- Improve the commit messages for all patches as Frank suggested.
- Link to v1: https://lore.kernel.org/r/20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com

---
Sherry Sun (3):
      arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E connector
      arm64: dts: imx8qm-mek: Describe the PCIe M.2 Key E connector
      arm64: dts: imx8qxp-mek: Describe the PCIe M.2 Key E connector

 arch/arm64/boot/dts/freescale/imx8dxl-evk.dts | 61 ++++++++++++++++++--------
 arch/arm64/boot/dts/freescale/imx8qm-mek.dts  | 63 +++++++++++++++++++--------
 arch/arm64/boot/dts/freescale/imx8qxp-mek.dts | 59 ++++++++++++++++++-------
 3 files changed, 132 insertions(+), 51 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261218-imx8-m2-abff0fc4c069

Best regards,
-- 
Sherry Sun <sherry.sun@nxp.com>

