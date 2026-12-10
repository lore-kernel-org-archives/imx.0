Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796875843;
	b=JNsYlYynyMPUGaoBglJfDuk4VcIdc3ZJpi2uRBAIW2TbYgrT1icsguEWgbKIMrbDkUbG
	 ZL4OvMB4TJxwg1qZraXjSMhlxv2hGhTJiesNYXz3BlhIbnunFvghR+EjFfZdEkub36sb8
	 p9zsOCzaNOZUha8Sn+/rwMbhqehmteug1BGC/2Na6junwIqEqYb9KzGY2qI9ajwRLIk7n
	 gW90eDOr/yKt50fYUY+AWqkEMy9SuIO7aIZH4QJR8XpdfwgPxX1FLR2ojoM9ECyn6PjDa
	 1r8aagUikWl+DtqtUC/ICCVNzM8yauzrXgxUAcJT2gCTn8eid/OQcxCc8ykMsjekpGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875843;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=tRHJHbAP1fpMIiTdDEhEDc29YgRd6ASIijX1rKP6qNQ=;
	b=k2QCHDEBuLK2/EM9GOmiriX6+1jExvN3ApDu1irOvmI7dwgIySoOKsmXVgjlb0Mhs5hB
	 uoEFSf6gftwX4kmCrSQtLRhxjpPvV5JsAvVQGtU3nUVT6nPCgwiJHh1SSD/cUnQaQUpqe
	 71Ynve/LfvL59z8LAMlFBgdWlyi7nX3cam03pADfSDgx3EZNRyeXA+zWJdhWWZfkrFgIj
	 UPaHoWJqA51C1Wsb9E8oDycHfFz2k/g24kF/bXEnSiJUXaFYsRjxNjmMNYT5g9b3DnK3Q
	 H3i9jrVeIzErgbqyBvET50a0e84uGIg7eCXJ4gGUm+noJ5mq65M3jrJ+4+iSuyCbjrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=e0ZJMBBz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.62
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013062.outbound.protection.outlook.com [40.107.159.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37866606A31A
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 04:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37866606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=e0ZJMBBz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k3DAjwxMLHHUXBGvzHRdPGCnUWv6VNBFL2wnwnrMfAC4KkkEF9FtkgG+c67B01F4i27PgzUojKxjO4X3w7hQgXmgnvVGBmY1yn8YOEnyRU4wB7V4oOFsWYcYmHEGnn2lKWCVwze7KcyfC39z81fUYJvc78Owo9yBU6e15kMph9S4gMUvrjMqBNr0uV0WFOHqsFZYGEMlRVnGi0k1yJMBnZL/QYp7nRTpE82ijYcc6z6f5sPz+dPVOiHn8QwDtK6ic3vUqbgeCOQld8srmor7K/I8vHWiv+rJRz05QJpdX0MBD2DNdDeje0CfD7ifCQradOWQJvzEfaD2FHrb7WGqnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tRHJHbAP1fpMIiTdDEhEDc29YgRd6ASIijX1rKP6qNQ=;
 b=r7qZhd+LFLpPue3hu339HlQsIde/CielkIKJHygOLQr3M0b+F9cFsAXdhTOANBaAeI43HgDs74yM2jynajgH9/6KwRP3bfnO+V1d4vuhXRWn0bvlcn/OfrgS76fFMlsNz6ZWyFIJTSi7iYf6gyWemDss1SG6ifEaZ6hnqIbG0yjwHVjTkBSUmpGnQ6ek3QTKrfSLt3B/7PnqX2ELAUsk+0hJQmJ1hTQZpLA2e4BaQHAHcn49ITQchyNny7dVndVZN4zcv9oC5PvCEjT4O+KTY6+GZ0vD2QF9tSqioCWbsRS///WTgY3h8JshvqmI84w1wydwpXpJj4NPMf+IlT3bmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tRHJHbAP1fpMIiTdDEhEDc29YgRd6ASIijX1rKP6qNQ=;
 b=e0ZJMBBzXlXIFnirHCEewHmuC0/ejI61L/9g0EeM5wbnxtltbGMEks0rDBmksS6gDWCwm3OCic55mX8Pwu+mMtLZGJGPwdAOvlfkLiJnbpBAY9XWYx0hoc9y+BLc17gzbVwrbQbH1ybW1CdJ+vaI0z/VooOqh0xVEKAmpdtp63+itSj9D1wdFKW9rKeGlzoC4piqA4awsncBNOE6Xc7QMjGjaAComQX+1NnEhD8FD9J9RCrnrYHaT8gWHm9Exa0nT9emuTWNX1yNbO+FOVHFti9ZNpuOrrmQ+jpN5lODLsNyZPR8G+BNm8o0c+UO8crtNdopCeyFRoIeDOmT8Xobpg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI1PR04MB5807.eurprd04.prod.outlook.com (2603:10a6:803:ec::21)
 by PAXPR04MB8080.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 04:10:40 +0000
Received: from VI1PR04MB5807.eurprd04.prod.outlook.com
 ([fe80::3da4:2827:d637:37de]) by VI1PR04MB5807.eurprd04.prod.outlook.com
 ([fe80::3da4:2827:d637:37de%7]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 04:10:40 +0000
From: Joy Zou <joy.zou@oss.nxp.com>
Date: Thu, 10 Dec 2026 12:15:27 +0800
Subject: [PATCH 2/3] arm64: dts: imx952-evk: Add fan cooling support for
 the A55 thermal zone
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-952-thermal-v1-2-40ad2068ea44@oss.nxp.com>
References: <20261210-952-thermal-v1-0-40ad2068ea44@oss.nxp.com>
In-Reply-To: <20261210-952-thermal-v1-0-40ad2068ea44@oss.nxp.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Ye Li <ye.li@nxp.com>, 
 Jacky Bai <ping.bai@nxp.com>, Peng Fan <peng.fan@nxp.com>, 
 Dong Aisheng <aisheng.dong@nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Joy Zou <joy.zou@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SI6PR03CA0002.apcprd03.prod.outlook.com
 (2603:1096:4:285::13) To VI1PR04MB5807.eurprd04.prod.outlook.com
 (2603:10a6:803:ec::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI1PR04MB5807:EE_|PAXPR04MB8080:EE_
X-MS-PublicTrafficType: Email
client-request-id: e44b8a1e-847c-43fd-98f1-f3150c6b4f3b
request-id: 9bd338f5-f811-45ee-4886-08df56738d52
X-MS-Office365-Filtering-Correlation-Id: 9bd338f5-f811-45ee-4886-08df56738d52
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|376014|23010399003|1800799024|11063799006|261009223027099003|921020|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	GqFmopHjugyLFUxzEfba0Cq4YT8h6HRQEZksv0mAwsU6+OxEocLENH+wsWDauAMdiGIlPegd6E4Ln5oqx015+Z45euGjvGXyeWYVakm/NApKCO9IdmsAcHeETM+uA7CX/yB/kuv8SOehwkAzpVNryVNjHIOheV4u1X0Q6hgdUZ2PyoxVyOuUbrcn4fkg6k9hKgyD78T8TaCv70vuHe/aJqjRsNk7hoJ3WA8h6FsJBHEVi8QE49isupT+QXtcbffdgfaWdVv6dCor/qcmQYP68Fy4Jvy9hUQYIiSltZOWzSjC8Q5A7URWL9t603c/+Ta0rfakGFOD1OCUR2F151SS5LCvaOTMUoEkVtGDsrKdH/+HElRn15pTBvlgFQRtWchmTZyjUdiINcSwPiP/ZgUTWE+g6ev/F9GlrdjrxVLClkb+GBcSriLSUTcAympj80yPFfuNHJRpmeKqksuRWIMKVeAmuGGgXtWhK5ty1WNd0IPY8vaQQPfJMLuV5OGlUAt5TbiWweWBRxzeCbdd/Fb6m9PJxE1cVN6Hx5VvRyIkmglkiPEkEyvZOUqDnFI7oGWldAYm1xWIe89u/0fF2q+ZgKCjdqcVE8Qcic7WqW8GgbRDnF0cp1RquXt+50IKbnsHC/5UGrsaSrpjcg1k3jwzDTqZFuzFU2/tI6XbZbSaEKm9ZXvDyukT01VVO9QYgocF99SRG2PQUiGs9YdHS2H82g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d05Qa0RCTTNueHcySFZuTnEvRGQ0VGM5VFgxUGx6RDdveWF1b3E5NGVNbGpV?=
 =?utf-8?B?VkpsVFJZOHd3QzlWbS9ZaWlRbUFXWlhZcm12amp2c21UM3RqWGdXaFRaSzE3?=
 =?utf-8?B?anNMS1c1c3J6SFNlS0pSOEc0ajE2bzdGV1RQL1o3WjZpUjFiNWNMbkV6RTlM?=
 =?utf-8?B?VmV0MGN6ZFB0YUJCTVcwOHovY1B5NnB2M2ZVTjd0RkRrMGZ0a2IrTWlJdURH?=
 =?utf-8?B?dWRDUEkzT29aUnBabC9LN1ZURjZ1VUhZUkIwVWN4bEwyT2IwYzVKWFlNSkRo?=
 =?utf-8?B?Umo2UlhQQnZpL0kyNGJTazBUNmhsRHdGMFdoRE1uTFJkU1JIcjVQUC9PY01R?=
 =?utf-8?B?aUFkbTA4WjVNS3dkazJIZ2dYdDhNS2VDbnY0TWFPN3hFUXZSS3JMa0tuYkNZ?=
 =?utf-8?B?aFZYck1SdStYTjBoMXdDckoxRFdrWGI0bUpEVHlWSWY3Snd1bENJeGdtNUpR?=
 =?utf-8?B?Rm9tNHhkRndLanRoajZpVGtWZWcwcjUxS1lzeWlHY1JvbVA4ZEJWK2pCWFVH?=
 =?utf-8?B?OXB5NVZVNksxZTZrTDZUdEl3TFJKOVR2SGF0ck9Va3V1aVA1dUdtY3JUQXBS?=
 =?utf-8?B?c3JoN3RVYWxxdWwxS0xISnZCZnN2L2V0ZWZ1bDY4cUJDYytaSVg2RjF6UW5s?=
 =?utf-8?B?bWxJZ3F4OGZmS0k2UnVYUUxMVWVQdFNoa3hqWEM0Tm5sWHViS0JyUDhkTUFB?=
 =?utf-8?B?K3BUamdhMUNaV2FVK1lNc21mSHFBMWR4MUxWMnR6Sm5XU0VGY2JpdnNLTmNT?=
 =?utf-8?B?TnNUMzh4SHBOaGo5UHdGWVN6cGQyMzNNYmd4UjVFUENkYk4yOVVybGNvZU85?=
 =?utf-8?B?S29vREY3am9rR2VXMkFaclFDV0tNanlyMmk2bC81MGV0MnpKV3NTWFQyVDRE?=
 =?utf-8?B?cFNWMWNkSGFRTDl5WHYvVjQ1cEM5ZGRRVWRpcTlWMGZZT1A1WU5yTU1uR3h0?=
 =?utf-8?B?ekNEY3ZnS0VzS3YySFBhMGdVbE50YkNmNnM3RDZJUkpiNTBocEZya0tmeXpn?=
 =?utf-8?B?cGhtWmswN2pZblZ5NUluU0YwTTZ5YzB1aUFobUc2SnN5SkxnVHZaTDZra3BJ?=
 =?utf-8?B?MUNXdkpzWk5jNzJhK1h1NjBBVi9TQkVxSzdlRWhNSVprRFlhbjVXRVNScVhI?=
 =?utf-8?B?QXQyRGxYVElNK0ZsaHhvZW1VemVYblJ3b2FTNzVyZFNvSWNMUjg3NFd6R1pG?=
 =?utf-8?B?Y2pWNEJyR1ZxR1ZIcDQvVkc5MDJUZStwTDk2ZUx2azJ5VDdJRmxML0M2SHMv?=
 =?utf-8?B?K2poRS94Z2pNV2Zvc1MxTnpFMTBBcEt5a3hPbWtSV28rQ2xCSUFhclg5Vldh?=
 =?utf-8?B?T2cvLzVLUHdjd09pc0EzOWFWT2Njb2llZmJGMU9heDN3cHFrUDkxOTcweXcx?=
 =?utf-8?B?QU5MYUFZNXlxSUV4aEtMRis3K20xUWlDNEZyandJcHFobG42K0s2aEpsTzNr?=
 =?utf-8?B?ckJSeFpxUHJIRnppNVVUQjRrcHhETUxaUitUSDd3cVB0Q0Jyb0xqR0NvUFFK?=
 =?utf-8?B?cWZzdkZaM05WN2M2Q1Jxb2lBWmVQQ3doYTY5aDNubHhyaEF4MVdLQkxKTWph?=
 =?utf-8?B?WXRDck1qOGtKWnVUL3R6TFp4enpKTTZJR1laejU2VjJKcmFXNnpDeEpvdUdO?=
 =?utf-8?B?NDh3bGVzc0JrSHVZZGZNeWdmbnl5RDBHZlNwYTJ0K0dwKzZxZUZWSnJUTFI5?=
 =?utf-8?B?QktSRGdlYkN6OUZpVlNXL1I2QTVHTi9ERGlpK01HVVlLdE9IS3lNRWxoRDln?=
 =?utf-8?B?THZwMUZqMXROZVJ1ZC9DMWR4VzNUbHZscXg0TUhjQnpBTEEvcDJtaUJnaXY0?=
 =?utf-8?B?Syt2WFB4ZjZEaFlZZkdOTWp6T09qQmI1dm1OT3JYUWt2MmFmendRcGp4bmRI?=
 =?utf-8?B?MFkzWkpaeEN6YVVEZTNPNDVDa3JOdE0yZk9QcFN2d0pnMDZXbmNHamU1Uk05?=
 =?utf-8?B?bzJtUlhMNnRtSTV2QmlpcGw5b085ckc5cC8vUjA5K3ZUVFRodE0xMFBERld3?=
 =?utf-8?B?ZU5zeGRFY1BtUDE3SmFjYUtrNUN0Njhtb3Zoc2VTMG9sNlRaTEJCTS9KbFh4?=
 =?utf-8?B?dlZaZjZtcjdqcEdXdk9xU2VYSHFpT0NJKzJvQzBIckt6dmsvcGlDajRHNGF6?=
 =?utf-8?B?RDVGRUtSRStUenV0Zy9mVURtT3JBZE5mMm9meU44WkZ0V0RDRnJNSklHWnhz?=
 =?utf-8?B?cXRDaVFyL21mQ1NqMmRmcW5odk9RYkk0TmIvZ3FjdE9YREwzWjhSZzhueDNR?=
 =?utf-8?B?QW1tMHU5dWh2eFFEbWJKME52QkV0c1BabytncHJUSktDZWtuZlVzZlpubFZ0?=
 =?utf-8?B?L3FDMVNIczhFb2NUVDQyeUM5bnJRTVFHQ1MyTTNXdW84ckpFR3hDMUVpcXhu?=
 =?utf-8?Q?x7sfKFnliHmpOyVi/KzT5TY2U8IRtgc2gjB6V?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bd338f5-f811-45ee-4886-08df56738d52
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB5807.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:10:40.3399
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2mzbqj/ogq5YOTv99uq4RZBdmI0XvQ9DUd6JAW8GOWx6zUcpkmFspb2NpsCxlf7F+lVxKAJnqc6OnISs5PMhTzwNEqt0wXTWvsmAjEt49HCM4qxXWMnTYXAiDaauyv+I
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8080

Add three active trip points for the A55 thermal zone and associate them
with the PWM fan cooling device.

Signed-off-by: Joy Zou <joy.zou@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/imx952-evk.dts | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx952-evk.dts b/arch/arm64/boot/dts/freescale/imx952-evk.dts
index d98dc1358fd3..241a200b43ff 100644
--- a/arch/arm64/boot/dts/freescale/imx952-evk.dts
+++ b/arch/arm64/boot/dts/freescale/imx952-evk.dts
@@ -582,6 +582,47 @@ BRD_SM_CTRL_M2M_WAKE		1
 			BRD_SM_CTRL_BUTTON		1>;
 };
 
+&thermal_zones {
+	a55-thermal {
+		trips {
+			atrip2: trip2 {
+				temperature = <55000>;
+				hysteresis = <2000>;
+				type = "active";
+			};
+
+			atrip3: trip3 {
+				temperature = <65000>;
+				hysteresis = <2000>;
+				type = "active";
+			};
+
+			atrip4: trip4 {
+				temperature = <75000>;
+				hysteresis = <2000>;
+				type = "active";
+			};
+		};
+
+		cooling-maps {
+			map2 {
+				trip = <&atrip2>;
+				cooling-device = <&fan0 0 1>;
+			};
+
+			map3 {
+				trip = <&atrip3>;
+				cooling-device = <&fan0 1 2>;
+			};
+
+			map4 {
+				trip = <&atrip4>;
+				cooling-device = <&fan0 2 3>;
+			};
+		};
+	};
+};
+
 &tpm3 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_tpm3>;

-- 
2.34.1

