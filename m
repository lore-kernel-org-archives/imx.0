Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580608;
	b=uiNVG3lLfGKqB453BLd7POO5f925qLWRGkoLW8sQKH38PksoLE1P5L7eCmMDfNkERyJl
	 VJ1K2qnVc5HGzU53Wmh60x989XvE/8Qy1n/Ug1LCx3uXxFNTwEQXAuqRErf6Yu2IGY+Rz
	 MEbJj7UtqkeCAYGKNCaZitt9gNvSFExhYb/O1CPwidZRPcbUIl9yLDQprF4khzhwHKKFK
	 6jR33V5cA6u/cmIVwmcZ4laz8cDC+t3CKLPmsRwnM30mvIsDtwSbNKtspEY7eLx6ZEhZs
	 0ulV0/IJ2kMLZgM7hSG0tekhDMWx9/dBXhgQw14gUJ2DWV7iKy7wYNArwWdJJEpWFyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580608;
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
	bh=BQ25t6hWqam3sQK2XeLyrOydUdXCIu8hzHcKtHwBsIM=;
	b=qXYEb8mNTfq2Z8Xezv3p6dm8t8khZ+rQy9aK2Sw7YzzBbXXOI92QBd87NRxpQnqhFUjS
	 tDg4sqWfS7g2T3ZHH+MnXp0Cju8//aLc8IGxBUtB2511CP7Ace6V+gUq5Br7SQ5tSl3GR
	 OlgnkCH2EzgUZ4j1ShLddBM70UaYfAX3mem9um/9kZ76Vqan6+zF4x1HTSaK/Y1Fld8Bs
	 rDRzSUtzUGCI0eJ9lVMqr51ndcR2jwi21hyTPDLGFnwkF52ejZA6I+WsYa565NX5lC1uq
	 fofOBzUNgU9OaiB8e+9AaFxqKwzyLYKMOYYzKK8gsJsK8SwJBf7Hu0l3eHm0eAKXNIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ekaw0HDT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.66
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010066.outbound.protection.outlook.com [52.101.84.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B27E606A32E
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B27E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ekaw0HDT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ADRt0urQ2j3ti9sWw1AU11RIcDt/XQLgUDlGWW5g6WY8Io2crteOFH5Ch2g+WvRicuoftLpseQHEy/ShNKVpmmfLsndNHNlqFP616zELJAGz5mRBng11B5jB2gQKHRQ3QwkBcxiyTMZEqBNUODZcIrzFoBCn9vrwiGjpPvb9cwf82CwqjwlqSVkxOhxMlfkYTT/kioJn9XOlOfWN+9fZ3V8qRfu/gFc3DNwFSVhEajjrZmTjn6HhSnjg5vKTAjyT3RvJqYZGX2VanigOiLCI0Z2hzy9IVVhY0ug9Zpus1tTbNElm6gsE/jthKx8Hc7QOr9XEvvq8PQcSaL8D6H88Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BQ25t6hWqam3sQK2XeLyrOydUdXCIu8hzHcKtHwBsIM=;
 b=veHqEN6UHC6JRompvy5Mx/B9LEiachOvaKdonGyhUyuPI4KZZELEOjqbFnNrq4I9AoV4UwgEB2WHHrco+dzO/faygTQIxg1f8ZxZh/V9JmU2M6H951Hw19KV5ychPWtQmNf5lBKm9o2XCypsTWnxBX1o5CRjphunqClRrBLZCRgK8+vTqFB5Wk6YhpCLhzPvVsz7lDcnD+fusN8+vVuiFPkzg6dYjrweU8EfpAVmeU21Kd1BT3NR2gJKdhPeRPRs4SSf2evufvBJKJcReHoUaunfxo/RSqMwIqX1By/uy5LbLgN9p5lUJVCcfRYsxHqJDKMi12bn3kCMwdG32HIy8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BQ25t6hWqam3sQK2XeLyrOydUdXCIu8hzHcKtHwBsIM=;
 b=Ekaw0HDTwihnHUXGdXyMOSjnkE2dkaTz4wYgV9eVWKgbx7tkKjDiOvzYCp7mpCnEOGfncjSPJWHQXhiWA5qCgpxgjH9jwJd2dVcjaSNTyDBi6lxa2K09hCmKK0c8jJrTRp77ZDXvPE/n2sP35gSPX8MEGRZqrrU4tkLEsqJ2e/d256jPJQMgv+A55hFZFGGuahgV2TCmzG5RiBaCvdIuYym+ecYPV9J4wE05+NIX0TeSOWv0W326UvhUJJYDPOuh65TwfGuok6HNUVXH/sEux+s0HA9MZ0kSoNGaBASIW0tnqVB5+tYY5vOOB7gnHmdCQN8UBGMx0J/DwP0o/oSROQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by MMZPR04MB234036.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:56:44 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:56:44 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Fri, 18 Dec 2026 15:59:04 +0800
Subject: [PATCH 2/3] arm64: dts: imx8qm-mek: Describe the PCIe M.2 Key E
 connector
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-imx8-m2-v1-2-f7607dc37f5c@nxp.com>
References: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
In-Reply-To: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797580770; l=3222;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=K61klRHR5DAl7QNbNuv/7crr9raZ6gWzODyHNp+R0gk=;
 b=nPqr6qS/WNFM6GGPl7lWLzS6P7o2EAWpzNglm01wykdJ0wJ4/qMdw8wmW3CvHzIY4/4HLBDIq
 ouEz/YUum79AWspaeT9mUKlaxK2O36Ptnn9ioYUJYYxh5qe+HYen1Ik
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SG2P153CA0032.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::19)
 To VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|MMZPR04MB234036:EE_
X-MS-PublicTrafficType: Email
client-request-id: a43e28f3-a40c-47a0-8d6f-87203c8906a6
request-id: 1df68d40-4e29-44c7-3598-08df5cdc7574
X-MS-Office365-Filtering-Correlation-Id: 1df68d40-4e29-44c7-3598-08df5cdc7574
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|1800799024|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021135927099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DxN245ciCHOgngH4rkiumCdSSmwZvL3dW6jcMym3NHFcmxPRyChJGMVypv693IykbLIoeldWRHreO7nTsw++Pq8pOfhdtZwe/9Nu0/xfTBOGjIPdudRhANT6dLiyGkt0RFGq89jdDNjIP5X8uiBEaTKk7mlhXjU5xXJ5a6YoOIG59tAGh8GkBpWgFsgHFGdLYKeGEpWqslxr61qJRgfj6YQmfcSFtenF5N3l3IUHOTRgECKTdbB6UYsV5bs+EqbdGDWUK+m0S0ALznDx/iZJdIDPfKfgEZc8g3ir6bGhI2/bJEwLNZnddKQRFXxHILPrLeaD5afCv2jOYtMRpjlEkAa04hDZktyXusK556MXm08/+ywfY1MSedN9fFbe0WIkXbe4z8raGcIIJ0iNsBvicH+JoC8xBomtpQMUW7DDgYYooO1oNqbr4AZWdJjj6NVK5t8bwT2d9rIEdA42BZ2KiX8ne9WqpZqkUONQJXHfUfCZlJ2htELgSI+W+rO0cHoNqAFOk0UaOzJh6yenGqP8Qk18BsiYNX6C2btnw7IOzuI5lu55ULCuE92B9RSblZjXCRZQHIbBwtjWCHu4oSDzsMTxFuclHTGZi89QXowhRzKanK3e/pSRZEnOLHtDwkf+4UHb+vWkBorPvMvzxx255tYMaW327LuXShAPSfOZc6U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021135927099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eTlrWGNDdnovd0FjMk1BK3NDRnJac05QOVNqVEFNaUJQZ0wzd0dTZnBoblJ1?=
 =?utf-8?B?MmlDOVNBUmZVRlNSMHZVdWJjOVE5bEpocVEvUzRkQUlQMzVoSk92dzJ0L2pQ?=
 =?utf-8?B?RzJhanhnbFFJc1hlOGhJMUFtR1pkUlJRN0RzT1RvOTM3OVNMRTFpQTZzS1Bq?=
 =?utf-8?B?cXUyWWwzTUpaUTZIeUdCUUNCNHlDRHhBclZmWFJyUkk3Z0FyQ3VWWmVrYklw?=
 =?utf-8?B?V1ZSL3NWTWtTdWlHN0pFNkdBVWJFMHcyemZ6K3JhTUxxdGthTjFaeDBpVThP?=
 =?utf-8?B?bURtR1BhUElzNUlzWjFLYjBxaUlRUUJXSFZQd1UvdFMwK2ZvZU5tS0tsczBU?=
 =?utf-8?B?S3hjNzZmNDlKQk9YbTd5MDEvMXJtYThtd0ZpNWNNUTduTmd2VHNFdXo4ME5q?=
 =?utf-8?B?OCtqSjVneTdVZzhnNC9RODE0YTh6Mng1VmtPTkdvaVh1eVUrdktLU043cVBW?=
 =?utf-8?B?VGl3RU5KdVpGNjhMczJFaVFVcXN5ZzFIQmF4WE5tVGUxcnpYSG5ZUmJGc05Z?=
 =?utf-8?B?UjhpVmNOOTVmeWxGSjcvU2ZTY21DQWJxekxsMmNxcmRWTWlDRFNueGJDd1ZR?=
 =?utf-8?B?aEc5WUlnUEZPdXNKTU9TT3hpQWx1U2dEa09EVDVTVnlMa0NWNXh4akpSNkNV?=
 =?utf-8?B?YnNUTlZMV1g2dUFsU3BMS1RPT2xqQ1ZKeVZIMjFQOHNzc09MZWRoU096VDMr?=
 =?utf-8?B?ZEk3UzU2Y041MjNJeDNIZXJwUXEyNC9yWmFUb25sZXB6ZExSZkt2ZUhiZE1o?=
 =?utf-8?B?blBSa3FYTTZQYW5rN0dOTkxTY3lTL2tDcWFhTWdpeTExZnJZSWhlU1dIL1NS?=
 =?utf-8?B?aC9LWVI3bGJyYXhCengxZ1dUeWhVWHNsNHIzZGJFYTR6TytCWnF3aDBHRTE0?=
 =?utf-8?B?QTlXQzFuT3NUUFFtQjlROWE5SWNBenplTmlmaEIwNzZFZTdPeWplcGgrc0xx?=
 =?utf-8?B?N3ZXUnl0eWJHcHdRV1VtVEpPVEF6bzR3c1plZEh5MkVlYlFYMWtHVjB6TVNU?=
 =?utf-8?B?UFByeU5mN3hlc0JUVXI4T2l5ZG5pUFZ3Y2tuQXowWjFHQllMbEE5Z3JyeTcx?=
 =?utf-8?B?dmR5bStxeSszMVlIazc2Y2dDTkZZSjQ5NVhuQjF0V1MweDNZVFNpaVBGZGNl?=
 =?utf-8?B?aG9SR1YrWmxITnI4MFJRNm9zWnY3UFVrL3dZbk1TZ1JrcWlNVE9pREkwclhs?=
 =?utf-8?B?RUZweC94dkM1aUlrcVlqTnQrbmZUUWFUME01Sk9sY2JHZ0xua050Q3l6MVdz?=
 =?utf-8?B?YmJ6R2RRNmhQMzg2Y01WUmhUWnRVUjRiRE9KRUEvQlhQY2ZiQndDL3BnYXJR?=
 =?utf-8?B?enlYcTFUQW00UFZwNi9DREhLMEhtaWx3emRmclBPMWFMM0svSkxNRXllM01n?=
 =?utf-8?B?K1F0MFh0Sk8zbC9iNnV0YjU4Y0g3K0YzQk1LWURZRHZiWWNjN3pyQVFGcFJE?=
 =?utf-8?B?d3FQSk00aE83dFRLR3o1ZDlHdW5NY0hXdzM1dVNCUmpMTU5nK2x3czR2U2ZK?=
 =?utf-8?B?aDdFdTBWZU1qYlJubEc3REx5anFJbFpCYzVYd0M4cW4yMFJKTW1ITDlqYmZP?=
 =?utf-8?B?ZVlxVkpIYklIalFDUGl0eVVsdmxwTVM5RFhYZWFwTjRyUWRWeTRudFR4SEdR?=
 =?utf-8?B?cDVibGRzYU1zOEIzaTAvSTB3TmZKWWdFTnppUFNZalBCS3pTNXk1eGpPUTFZ?=
 =?utf-8?B?ekVPVE9lL1J1OFB1L0lTZmVvajBnbmhkQ3NVWitMNVY1T3dTYzkxOGtQcTRM?=
 =?utf-8?B?YnlSUW81VG5pb0FEdS9EZUYyNzBJK1N1aFFwUFdQSTlrRHZYV05kMlJHbUVm?=
 =?utf-8?B?ZkhuSXcvbXIyaEZMb0piSXRvQlhzdkIrNXlPZnpkME9yRng5cjNmRVp1MVFo?=
 =?utf-8?B?aXpTUTExZmtXVGdhdnJCOG0rYVdqWTRPNUYzM3FoN1pCbklWS25kaTJ5NFBC?=
 =?utf-8?B?elQ0bVpvM2xrUEg5ci9VV0pCMjdtRmNwYmJrOVhxdFZYMjRnVkZHbHZsckw5?=
 =?utf-8?B?a2FxUmc1WncwOXNUUk5iS3Q3b2VNOStjbnNRY3Y2Y3lSb09mWTJ6UUcwelh3?=
 =?utf-8?B?bDI1SEt4Uy9CRmpmWXdRTXRCOExLTXM3UVZYVkhUMnhkWldlU2VFWUt2d3Zp?=
 =?utf-8?B?RmV2Z2tzSk1OUjBscmZBeTVSYUw5UG1lZTlSZ0k3Y3BpSW9aR09teUJCN1ZD?=
 =?utf-8?B?OHBHMXd5UWlSQXJENXE2Ri9CT2N6V0tZMHpFdHpETEtEczJQNEIyVCswbHhp?=
 =?utf-8?B?SVdjd2xqdyt6dGhrWjhPb3Z0b0xrZ3FlaFFnQnRoTEZSdW9Bb0EvcWxMQUdW?=
 =?utf-8?B?d2xTU1lDem1Ob2d3VDBYWUI1L2U0ZDUwcFdmL0sxNkRGMi9nVGdlNGxwVk8z?=
 =?utf-8?Q?OZpjKWB00opnhy5Ra0cpL2H4c3YXRRg40H3NR?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1df68d40-4e29-44c7-3598-08df5cdc7574
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:56:44.4359
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C1BDGfz2WZWPrpe4DApl52bTi4ClQWu8b75kTXzpsCfdyp8eZyN3KsU8qZIMLhu9DBbgO6cWCiA9xcbSP+SLGG3gviFU42ygZ8DL5ErwhZJMbtRdpPClmJ1WewqwCQ06
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB234036

From: Sherry Sun <sherry.sun@nxp.com>

The i.MX8QM-MEK has the PCIe M.2 Mechanical Key E connector to connect
wireless connectivity cards over PCIe and UART interfaces. Hence,
describe the connector node and link it with the PCIe a Root Port and
LPUART1 nodes through graph port/endpoint.

The M.2 Key E connector is powered by a 3.3V fixed regulator
(reg_3v3) on board.

The Bootloader like U-Boot doesn't enable PCIe for the i.MX8QM-MEK, so
this change won't have any side effects.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx8qm-mek.dts | 61 ++++++++++++++++++++--------
 1 file changed, 43 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8qm-mek.dts b/arch/arm64/boot/dts/freescale/imx8qm-mek.dts
index 613130cbc847..3ad96c0ee896 100644
--- a/arch/arm64/boot/dts/freescale/imx8qm-mek.dts
+++ b/arch/arm64/boot/dts/freescale/imx8qm-mek.dts
@@ -22,6 +22,39 @@ memory@80000000 {
 		reg = <0x00000000 0x80000000 0 0x40000000>;
 	};
 
+	m2-connector {
+		compatible = "pcie-m2-e-connector";
+		pinctrl-0 = <&pinctrl_pciea_reg>;
+		pinctrl-names = "default";
+		vpcie3v3-supply = <&reg_3v3>;
+		w-disable1-gpios = <&lsio_gpio1 13 GPIO_ACTIVE_LOW>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <0>;
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pciea_port0_ep>;
+				};
+			};
+
+			port@3 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <3>;
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&lpuart1_ep>;
+				};
+			};
+		};
+	};
+
 	xtal24m: clock-xtal24m {
 		compatible = "fixed-clock";
 		#clock-cells = <0>;
@@ -310,17 +343,6 @@ reg_can2_stby: regulator-can2-stby {
 		vin-supply = <&reg_can2_en>;
 	};
 
-	reg_pciea: regulator-pcie {
-		compatible = "regulator-fixed";
-		pinctrl-0 = <&pinctrl_pciea_reg>;
-		pinctrl-names = "default";
-		regulator-max-microvolt = <3300000>;
-		regulator-min-microvolt = <3300000>;
-		regulator-name = "mpcie_3v3";
-		gpio = <&lsio_gpio1 13 GPIO_ACTIVE_HIGH>;
-		enable-active-high;
-	};
-
 	reg_usb_otg1_vbus: regulator-usbotg1-vbus {
 		compatible = "regulator-fixed";
 		regulator-name = "usb_otg1_vbus";
@@ -708,8 +730,10 @@ &lpuart1 {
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
 
@@ -802,17 +826,18 @@ &pciea {
 	pinctrl-names = "default";
 	/* This property is deprecated, use reset-gpios from the Root Port node. */
 	reset-gpio = <&lsio_gpio4 29 GPIO_ACTIVE_LOW>;
-	/* This property is deprecated, use power supply from the Root Port node. */
-	vpcie-supply = <&reg_pciea>;
-	vpcie3v3aux-supply = <&reg_pciea>;
 	supports-clkreq;
 	status = "okay";
 };
 
 &pciea_port0 {
 	reset-gpios = <&lsio_gpio4 29 GPIO_ACTIVE_LOW>;
-	vpcie3v3-supply = <&reg_pciea>;
-	vpcie3v3aux-supply = <&reg_pciea>;
+
+	port {
+		pciea_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
+	};
 };
 
 &pcieb {

-- 
2.50.1

