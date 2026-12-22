Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930791;
	b=He0Cgx7w7NHeDO+LYTBr2sCvIwRUJ/VovKi9x6ZeqFqhOU8fnbXsHX0jLHSMU28lsZjm
	 618wr8KCcvZEgfx2DC8oQRDvvjB4J+SmP0pi8m/6aDZ/LK7mXHAtjWX5TWTpA/dVPcH2O
	 pQe0evCFyL86nNlUD4xZe7rCijxasevOPsoo7AFzapZk7UiwezEL9NQPQ95qp4a4GfJEa
	 xmQgIFKFuXCuKHDiGmtim8J35XTzUrDuxxyQyCihJuHYGplmdwLPyVJqUZGUzhTYYfx8n
	 czw9WTL0555VbKYShxkPOg+zKMqEjiba3pOALuPZMOTu7oEI2Lv8hUyDSG5iQypXmCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930791;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=JpalpcsJ1F79my2pq5mwLkb7qoWBgTcwnHu/wXXl+wc=;
	b=bvt1xuCjXhQn+1qG5rrQnQFcjHqiiR0696GDyr6JWOGGRTsqQG5WYNL1qaczEbLdi9b0
	 9GuxrIDCXu3FzQMSFzciyfTNSoS5zOKG+pWDb46cbYt6WjU/hVs7UYRWBupfF+fDfVqgm
	 ZX8SG4nNe5MlcFJWat4p87ProAU1Xgj+1e+VX+Aa5Hn1q2hJKOpzHA1oM5UWy7C7aLjw6
	 0+lVwu31aRQ1G3TmsZH6t4lXM+tEqDXRqn1uDA/0Rm3wFdp5av1iG12uIboQdTDKyFXAh
	 cg2BSQPlNFKs3XevyhwYxkhPeAQBt/+Yu0fOc4a36KpihxnDKmPW3IV41fUXO+Ozqew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=b5RufBld;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.43
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013043.outbound.protection.outlook.com [52.101.83.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A52F606A338
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 09:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A52F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=b5RufBld
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UVUEuQe2Hf5lB7sQAic2ZVTf6wSVm9YywZf7XXjsSDEg+a++nIH6DFDM1zi7vyZHRMLIRpo0YLiP+ZX6uXM/iKc48c/r8NRA4fUWz+LZp9csXjdHgoAfgynGQ8PAW4E70FExQe6Pm0zJqn8E0T1KQxYx/ZQMuz9TwIcG4crU1DrFyPxQXyE7f7Q3XJpRPDXM0ImIoYku6CNC8q09Qf+Y7RnbKEvdQS2RYqZIAOGqtJ+hRaf/NrCTwohAxUxJDV93uUozjH1TNLJVclhgVGKa4dzCgkfmCVUaeDDynLJytiiTfiTcGSWdxeZRdzYQ36MdPju91vw5iSsbqq0qYMOHqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JpalpcsJ1F79my2pq5mwLkb7qoWBgTcwnHu/wXXl+wc=;
 b=kIxLOVRNf78uzmg/95xYvb5EX+IoqcCsbol7x/u3HvKNlwjod4DgXPA45J7lW/M8vNwsTkcVseYSiBNSB/AGRoJgRf24jEujwfaJHnx8dQO1Iz7duvVZs6sfuvYQFY0F+NLPp4nLwQll2mIZ0i7aIyXkOUVo4kjXd6JQ5yaPHm55YLJmsBBnD1hNYZcWYOIvZ1va5FNePjx4lTqTYNWnR9PhGIt3JsGNkuCyBmdvZ3J8hQxZKCKOxM1deNmDgyqtvSQX7Rw8reEfRzCdvjgEbFPl3DibrJAdwJnyu9iVmr9qErH9KUvXXAmrnafOHEuGP5arqh8TbJIZAWaTv27brg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JpalpcsJ1F79my2pq5mwLkb7qoWBgTcwnHu/wXXl+wc=;
 b=b5RufBldW6e7pBAuBE4b4sBC7whTC6PmxnjVxQUJ/r8q1wzlpGdJfgq5Tukhrml+/iaO015fb/eUF3zU9CVs0aFVWkIUdZohRAiyt/mhMSIUKwl4Eq5l0hEdSELWrfbPWjU6+AoQhrJ/7L/6dRcUPoQqv7C23PVOXf/j5LJjrBblY2rF5FwTgTZLnGLZ63Jn3rLsn7q326MBeKpRaUdiYHEej+gYCzqG8zZuq5taDVrqyqPYtuKGEjd7rK2ZsswcMPzR7gJpPRA9Pi3gGPEaPwxWE1qzDBriIz23SzgEvxtMp8A+8YhgfmLKQu/KkwVOycg6fcVgKJPKg9/LyeLYjg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by PAXPR04MB9374.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 09:13:06 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:13:05 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Tue, 22 Dec 2026 17:14:59 +0800
Subject: [PATCH v2 3/3] arm64: dts: imx8qxp-mek: Describe the PCIe M.2 Key
 E connector
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-imx8-m2-v2-3-32493e4070a1@nxp.com>
References: <20261222-imx8-m2-v2-0-32493e4070a1@nxp.com>
In-Reply-To: <20261222-imx8-m2-v2-0-32493e4070a1@nxp.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930928; l=3127;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=x4LitwWjE7cNLopcgN5ULSZ0usqeZJ5taA3n5+J4LGI=;
 b=fudA+k0k/MD+3N2Qmo3EXiMkWRTSJoPeDBVB3tJwZm2fJ38X/0uo+TMbu07wQxTrkFSd5BvpQ
 lokRQQl4cVDCKHwdmanqqnvJBRhQsMH4Hg4LiLYcJJrROD/nISZ6ZZM
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SG2P153CA0007.APCP153.PROD.OUTLOOK.COM (2603:1096::17) To
 VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|PAXPR04MB9374:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1cfa7ab3-8cab-4321-925b-3cdb28cecae6
request-id: 0de216b3-4206-45d6-6b7e-08df600bbe7a
X-MS-Office365-Filtering-Correlation-Id: 0de216b3-4206-45d6-6b7e-08df600bbe7a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261021135927099003|261009223027099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	max8WPvJvJbG3lARBNte7eEHMNt1jzzU63QtzXKdhav0ZgiqR9ghJ2yO+WKQb7fiFiGP5T9zuS3xbqJl+R3fvzBCXb4FwkLGJXWBLJA2UBK8QSX7Pn6W6U5UaRQVpfrqXW+9zuxhcPsx5jim5yv5JuOJG8dShfC8i3EWS6/NMXj29/Ap7wK1tqhacuC92AnZEiV9oATvdPnsPD/uUTOwtT+mWGQKg4C5COE+JV4VE0vlKvmXgoaU9biebckS3gFqkbNjOMnMxxwLeRUrvrCaKJi1yKJ5KE6h4xZOkJ4psN0j3mISkQeTiuvIGgfhLBEJvo+Ub/vQlORxC3NTlSHNMRa6Q9LYFeD8qC6RVTy0zw5wF+puKJMHjeH8Y1qbF6GB99mMiZJDLB3qzk7W9i6X/yOWX3PpCbMC4V7bus4qD8muwOPo7nHIoGa+nnXX306ptDgfR/shIkL9PkvMToQsjPRs0kefXI39QDIgYKp2HEyj7ZD0d97M5GrAmcppKilxk2QJwUa9gjEbxi+qm/8AnXF1XNcnk6NwaHQgSYPhnWSraSO1QtHejeKA0BjlDOUJd1/KvWy4VT+gziriKnH47rlXnyrH5y4f0YJFL3G4O0jMzedlzjB1JlZtxg++kwNd205FnIcfx1bG+/ZBF9LzSEbil9YSrFDGZmWWHmNVx40=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261021135927099003)(261009223027099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ODI3dWFxRXhRcXV3KzBGWW1zTHRhTVRTb2dyeGdFRkVRd0xCb3hST2Vqc2g5?=
 =?utf-8?B?N0U2MElwRENvZWszWDJxUHZTeDNBRUg2N3RvNmdwcEF1cGE5TzF1YUhQYVFI?=
 =?utf-8?B?aU8zSk1pa2lXMXlOd0ZBNjlzcldheW1EdmozVENmUjVYVU5YS1ZwaUZaT2V0?=
 =?utf-8?B?aUJ4VkRCdUNMOXdlVG44bVZLdnNiT2lqT3hOVjdkM3BOWEpVN3E3Q0pTWWcx?=
 =?utf-8?B?WU9DbDhSelRaS0lMZERYdEVtUkx2MDVxYmc5MnRyNnR1K1VZb1RjMStjeldJ?=
 =?utf-8?B?VUpqcFpTMEk4VEYwMkVWdUROVTdVbmZtYlZ4cEJLNEhiUjBPNTBWNGN0TVA0?=
 =?utf-8?B?TkpBRkxQeXl1VTBlV1M0d2FmbVFDakxLcDlJSWxzemlwbTN1Kzh4eTZ0dHNX?=
 =?utf-8?B?MFYxcWw5b3ljT0diblZ3cDkrZ2p2ZjZXRzZqWFhrbUp6dlY5dXpESlJ5YkxU?=
 =?utf-8?B?Y1lTZFhZQVBkSDhiOTR2S1dLRC9jZThmZENGWmZpVHRqYUJUQ2xUMjF0NGRM?=
 =?utf-8?B?aDlaNUh5V3JOSFVsZjVOaVNYK2NhYUtvd1hFaHlldnozREppZUw0a3Q3R2wz?=
 =?utf-8?B?cGpZYU9Wd0lhYkhLMVFLY25JYkEyZ0ROMVJVamtFZ1RTMTlOcitIQlBad0ti?=
 =?utf-8?B?Wm1yWW5mVkNCYUhFNGcwemRqV3pzNnRBUkJ2NmdrZk1tRGgveHlUSG5FTVI1?=
 =?utf-8?B?Sm83VGk5UVUyT1pRSVozbnpnNXdXNHk3L2U2YUNXWitTZWY5RzBaZnVBb0Nq?=
 =?utf-8?B?cG1wVHpEcTdaRjRtU3l3VUhaWlFsNFgzeTdPUzlqZ0VYK3pYUVg1Qm9lQlNT?=
 =?utf-8?B?U2tpdko5cURWWUo2dVd6bllBQkV2bElwYWhuLzF6Q3F2N2p3bXlHYmk3eDJz?=
 =?utf-8?B?bVZvd2RzK29LblFBMTh2Vk9CS003MWVqcVVUVnRYK1ZZVnJBRWdFZ2hhWWFy?=
 =?utf-8?B?NEJ2VE82bTRBeERFTklLMmxuNzlkZjBldDFhV09hbXJJNEVybGlUVnMvUEpB?=
 =?utf-8?B?cDd6cFd5R1pJWHlwTGladXdqWHBITCtnN0tya0Y2dUFpQ2JSbFNBV3daeWhD?=
 =?utf-8?B?enZMZ0dEWW9Xc0tvbkFPdHVuRWd5Q1I3UzhWOE5JWWZyY0h1ZHVzRmhSZitE?=
 =?utf-8?B?MUNDVTBrbkZGZXh6TUVxMzIzaTU2a1JrRFBWTGNVWUpqMUdLNnVJOUFONzhp?=
 =?utf-8?B?WS9GR2wvUmVjMmdBUUpteUMvVWJCYlBXa3RHMnpYQk9iV1ZLVVk0K3hYRnZG?=
 =?utf-8?B?Z1BFTVpEL3FidWdqb254THl2M0JuOGJBaXpaVUFSeC9aT2ZsS2QvY1Mwb0tS?=
 =?utf-8?B?My80L1l1QVJJZzVyZ2xoMnFLcEROaUg1M3NlUElObFlBT1ZEaTVDcVl1b0Nh?=
 =?utf-8?B?TFJTNTREa2lTWC92VWxRMUkzSzdTaDIzR0daZ2JoMjN5ZklTOFFhZ3dKcmtU?=
 =?utf-8?B?dUdJSU03T3JhR1R5V1ZJYUo4NWp1Q1FLdnc4SUgydElqZzRTTURwOFczQnc3?=
 =?utf-8?B?eFdXdU95VEZYWHFveHVKODNhS1JodTR5MkNnV2pZZ21OTTUzTjgrZmxpMkly?=
 =?utf-8?B?OXZUb1pHMDNVNHpqUVBDZENsYWY4VkNSK0tDaG03NDNOc3FUcEdROWdkdkZk?=
 =?utf-8?B?RlU1QmFSQ3NtWUd2cEc4dlFTTkkyTmhNRFByWFFjL2MzaVMxTmJ5dlRraFpD?=
 =?utf-8?B?M0FMOGp5NzA5cUFhTDhCcEJTdnN3RDVpcWJ2ZHc2Um82clZQNm9vU1IrL1E3?=
 =?utf-8?B?L1luRmttY0p6Mm9rZitzVDNrT0daZXowUWJ5S0g1Vjk2ZmMvRVRDVWMzNHJG?=
 =?utf-8?B?ZHhlWW1oS25KaGRzTldiVHhXQWh5M3Q4bFd3cTcvSmxQNmd2OUxqYjZqMHF1?=
 =?utf-8?B?SlY1SzBGNWZhbk9qKzdhdVdiZ3BUazdRNDlEWCttNlpicWkycEljS1EwS2hr?=
 =?utf-8?B?T21FbXU2aXZ1K0VlOWRtcUhzcGIzcU5ZS24xbWhaTEFNRHU3dTNJR3I0Wlo5?=
 =?utf-8?B?OXQrejZLQlo0TTVGcytnaXlVUUk4YUJyRzVFazdZN0luNU1yQzJidUFXRFlh?=
 =?utf-8?B?c3NSVkxmTDFWMmVvVHM5WW15V0g5cllvNVVCeWRKV2Qvd0RldWRUbnNOS1N6?=
 =?utf-8?B?YlA4QmtMODA0cjJhV2lZNUJ3NlRtWDVNV1Z5UXZnUXpvNk5UMW15NlJwL2Fn?=
 =?utf-8?B?MHgxSnVuTDRxSmdCcnREVUUzL1dsSnE4RzdJZGx1WWhkTTFnSkl3cDNSRFR2?=
 =?utf-8?B?bU5qaTJhWGxpK0JweG1OM1lQdGNZb0F1elYwUUtKOGdlV2dHZjFJSC9NQklv?=
 =?utf-8?B?NHVmM3h6U290dDQvVlpveGFxSVpQRXJyTHlVd2o3M1llNUVFNGplRTFzeVRm?=
 =?utf-8?Q?8sgWIQ5L20Rg481lo2ME8cq1QJnWXizw9WyGD?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0de216b3-4206-45d6-6b7e-08df600bbe7a
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:12:46.8141
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WEAij/q+sQOoICDC5czz25UnwBMcwn7oBV5Gywy5oIShE3TLRyEbQu4lDMIPZcbrzG0M4Z9kBzcI88E7cTK+FQBvA5erxztwEr/BnJ8ZI8tENB4eBG6EoVCgRvjpp7Dk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9374

From: Sherry Sun <sherry.sun@nxp.com>

The i.MX8QXP-MEK has the PCIe M.2 Mechanical Key E connector to connect
wireless connectivity cards over PCIe and UART interfaces. Hence,
describe the connector node and link it with the PCIe b Root Port and
LPUART1 nodes through graph port/endpoint.

The M.2 Key E connector is powered by a 3.3V fixed regulator
(reg_3v3) on board.

Known other user (U-Boot) doesn't enable PCIe for the i.MX8QXP-MEK, so
this change won't have any side effects.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx8qxp-mek.dts | 59 +++++++++++++++++++--------
 1 file changed, 43 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts b/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts
index eb994f3e2872..b606be69acea 100644
--- a/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts
+++ b/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts
@@ -40,6 +40,39 @@ memory@80000000 {
 		reg = <0x00000000 0x80000000 0 0x40000000>;
 	};
 
+	m2-connector {
+		compatible = "pcie-m2-e-connector";
+		vpcie3v3-supply = <&reg_3v3>;
+		w-disable1-gpios = <&pca9557_a 2 GPIO_ACTIVE_LOW>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <0>;
+
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcieb_port0_ep>;
+				};
+			};
+
+			port@3 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <3>;
+
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&lpuart1_ep>;
+				};
+			};
+		};
+	};
+
 	reg_usdhc2_vmmc: usdhc2-vmmc {
 		compatible = "regulator-fixed";
 		regulator-name = "SD1_SPWR";
@@ -157,15 +190,6 @@ reg_3v3: regulator-3v3 {
 		regulator-max-microvolt = <3300000>;
 	};
 
-	reg_pcieb: regulator-pcie {
-		compatible = "regulator-fixed";
-		regulator-max-microvolt = <3300000>;
-		regulator-min-microvolt = <3300000>;
-		regulator-name = "mpcie_3v3";
-		gpio = <&pca9557_a 2 GPIO_ACTIVE_HIGH>;
-		enable-active-high;
-	};
-
 	reg_audio: regulator-audio {
 		compatible = "regulator-fixed";
 		regulator-max-microvolt = <3300000>;
@@ -696,8 +720,10 @@ &lpuart1 {
 	pinctrl-0 = <&pinctrl_lpuart1>;
 	status = "okay";
 
-	bluetooth {
-		compatible = "nxp,88w8987-bt";
+	port {
+		lpuart1_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
 	};
 };
 
@@ -732,9 +758,6 @@ &pcie0 {
 	pinctrl-names = "default";
 	/* This property is deprecated, use reset-gpios from the Root Port node. */
 	reset-gpios = <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
-	/* This property is deprecated, use power supply from the Root Port node. */
-	vpcie-supply = <&reg_pcieb>;
-	vpcie3v3aux-supply = <&reg_pcieb>;
 	supports-clkreq;
 	status = "okay";
 };
@@ -749,8 +772,12 @@ &pcie0_ep {
 
 &pcieb_port0 {
 	reset-gpios = <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
-	vpcie3v3-supply = <&reg_pcieb>;
-	vpcie3v3aux-supply = <&reg_pcieb>;
+
+	port {
+		pcieb_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
+	};
 };
 
 &scu_key {

-- 
2.50.1

