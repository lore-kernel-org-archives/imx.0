Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578873;
	b=lwn0zVeOqzUM6HsWQ8n5YRsNf/+Gq4EG3HQqUxhMxHogbMcRMtUtGTXfPhyn84c+JAIp
	 SD2oDfi34l25QoWd7K8lao8vx7/xrtTRCpW7NkNN6qqdYmU4+M77t3DYHFGIOn+yQaMPO
	 25FtpDW9JxPbYQLfG9YwZG5/c4XGC/FVmw6lcgwucH3Y/4PufU2gbHHmTNC6t6Giu4VDW
	 wRDhqeEZYhU72MDNBv1dvyeqEFp/EYQgPSLfPiHMqjW7qPLoAWRycmEezvYLcc8uKc3Ba
	 5h1ZT/K7OatKAebO+BzuutkHhyuOa8MbuKqjSkZeR07tlWbIzu1C3BZ6PpvM+OAYuVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578873;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=yiqL54qchZE5qKI4MuTWvt7kouN+BrbM9tHlSS485qc=;
	b=YE0JpI79poT+/DlJcy32T4a8hpp/JmEiaG5gNLr9wogP30PlNojGpKBWsdujBtauZM1e
	 /J5WAayft+rCW3HR/U7meoU6nQe6M/OvxGVyJmOVU9FYU0JNzXuouKkYUj+MtvnQb0S7V
	 CnXzerJ8tIwx62qiigdhItT7YRbiuOPpFgOnbfQ1f6i7MWJ+2wAK/mnX9Gy0mzj+AQ7vx
	 mJDcDEzUtSZTLL7u5PX2Db1FTmR6oN4lPQjtXlD9pqghybY06Zb0bnvH8M+1BKfynVELP
	 T5jg5WUbCausVt+qPMyjBIZkvkoiWlZAJ/BLHX6m/y/G+fl9VaDSpISxoMDK5Eg/0dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Wf1+ZIzj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.58
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013058.outbound.protection.outlook.com [40.107.159.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D607606A331
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D607606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Wf1+ZIzj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o219WZ4FNxiHQbbGwvjILXcLEH9jUkhG1bBZTcKfMBIk1gylnWiUSnnAj9FYviqJ7r/fiNcJ7p4ZNMbdX1Hv+TYo2LXPXPDVo0wlkYDbyP6lKryS5uSzoHyep52njkhmZYwQkmIEBanHz79tWVL+Dob+P3gOSBHVeUMvsf5GRRrcA6IJiM3iUj8hOJwMet3nS6CWSA9hc00Q1HC1S+IBfyrn5+DjH/31lY4D4fuQe7Ryb/Qc/HJwRTCJFQIvtaecPwSTEX1qDexlXhnTYC+AE47i0bRTpky8uxxFiA5tQjhPkN1Rfy43o5wNYeIq/hslmKkAGlCkFUMrsCHDQijbsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yiqL54qchZE5qKI4MuTWvt7kouN+BrbM9tHlSS485qc=;
 b=gvxu/5JQsin9UIexHLlVKzQQvdLcDWY+yNZQnStB+qY4wi/y3UaRniZGl/WeXQhmvKactayKwhZVUgFskh35Sh3oCkeMBvxJsinz3n2SaaPo9WuUb5j7INnk1iG6WlLV1fdUlM60qNTkccSbTQApB/WA/UTa6kHchV2Mo8c7Y28OtlrinKhyuY0bRLGDCQ8dryIlmXwH6+gQsEGLRuP5c9Z06usgvwPCp6Q26IkOUoeg1FvghS/x4FQ1HT65lIpKOSn5wMVHljUmMX+alRPQc9JKnJ8YNO1tlk7tLwxoKwN8ZcbYknlZ1KQ+AjigehoOgok1OPRQGnSBzxnHjDo3kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yiqL54qchZE5qKI4MuTWvt7kouN+BrbM9tHlSS485qc=;
 b=Wf1+ZIzjbJsQz67S6KtXgULw4ELv1P+Ps7P7bHSyHMmbYELdxmmpyZxsNnIaOBUdoi7069X1mrSiU6RVMBBD3xWRBfRA/4VTIYw4Vn4dcWhEQHK0mMGFw+2RgVoRRMmJKqdahblsDW8+rmqNzzNcYJl0xdoD2Obva7/sJCYxwrLeKczv+xEmSC+ckxSA0jNAnDIa2f/jlZNWcshwZYDB3EEkQC5akSWRDTfzBbAbfDqEacw209hqMIDbb0YEw7atLMQH6ZV5ojopdA8lPYhbF4Be5IC2Fa5zL1aWboYcaJ+LjyzEjmiwwLThLkLAcDKoGwwXd2VmHu+rAsOF+TEZkw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by AM9PR04MB8178.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:27:48 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%6]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:27:48 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Subject: [PATCH 0/6] media: amphion: Fix resume after VPU power loss
Date: Fri, 18 Dec 2026 16:27:05 +0900
Message-Id: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEngJGsC/yXM0QpAMBTG8VfRubZyVjReRS5mDo7C2pBae3fD5
 a++7x/Ak2Py0GQBHF3sed8SMM/AzHqbSPCQDLKQFUoshV7tnDbCrqKqtcHBKFS1hnSwjka+v1j
 b/fZnv5A53gLE+AD3FINAbgAAAA==
X-Change-ID: 20261215-amphion-pm-69ac1dc8189a
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2P153CA0026.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::13)
 To DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|AM9PR04MB8178:EE_
X-MS-PublicTrafficType: Email
client-request-id: ab13b179-bbae-4f22-8661-7f9c17a54623
request-id: 58975892-3925-4501-db40-08df5cd86a59
X-MS-Office365-Filtering-Correlation-Id: 58975892-3925-4501-db40-08df5cd86a59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|19092799006|366016|18002099003|10067099003|261021123027099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021135927099003|261021121427099003|261102123227099003|6133799003|56012099006|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	WlGAlZKtv0oNNayIuz+qDeHl4eEex8ygPjC1TwY0fJ1t0ciHBX2wzq4zNxXlDqgGNAPuDytDKpLzVo1J51UeQdPSMutsjJwLwAL6dw4qSS6Bg5HLKDEMLxBd/wdw2v1xz2+itYTcFPymDQxiviOzetISJ2mYmTosWXT7g7EGLd8FuVqRcmkJm2KAPIeAf4F9RZALiWdQSeI7gHcXDvU7wr2HTfHbHbmT1ssv4+V02K2wwybBdzO2rRhxSTF9XbyX2wGvvJJqG2YP9lDUgnyX9RrfgvrcJjBAz971FAUQ4NmIutL7Q5CmknolwWdYBk0mLQb8Msw615tdiuX/6Ac5qQHcNFyrGQUZHz+IFASiD+5w5EA7ArF5KAquExLnVaS52LZiazrP12/Sdi2iY704KqQ5w9akLZoW4c9RLpTnJcefQA4Gf6VAW6Qi5Lfxm/lm/npWiwFWjlMAaJmFw6Q4gZD6UDhxzAEOTvX/Mtv3g/5vvEL3mwinizkFViJgCsBrLFK9eg7PooTEX5z72IiQW3QsRE5fAAFZkI/XpoccjMkM6lbr9bdN/2o/MXhEyVnLKZhHtjiTyvBPVDEM3wcrhuKcI7Mn1yPtgXRkem90aXgT4SOKAl0mtVBZerwLgYb5ZUo9EgtAMvqy5+UAxY5KBGuViKmGvckb4ZFXmz6c2M8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(19092799006)(366016)(18002099003)(10067099003)(261021123027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dFFpbXg2N1ZuM0ViOUxuVFJWNnNuQStpdERFSUVnU0FwelFIbHpKZW9VcGdT?=
 =?utf-8?B?ZkhkS0VaYXh3cEpzTnRNTnFvWVFYbDNXd0o1dTZDU1h5U3gvbUZzUjFYSXh5?=
 =?utf-8?B?S3g1MWhEdVdPQi9IcktjY2JVKzBVNXFlam0yTDJtMmw2TiszZHdXQkdDSFVD?=
 =?utf-8?B?TjRyVlZxSjQzLytudDVHTm9KS1dVSlVuZ29TSk5CVll2WHBZR25FU2VHSFBD?=
 =?utf-8?B?RGpMd3d1RlNWZzVRY1d0cnozMzlyQ0lkZ2RNV0hqUzVZeER5bTFwWFlhRWdl?=
 =?utf-8?B?WndFMlNOUnRXNkNiMGEzZXVqL3ZtTWZwRFk2L2NIWE1hbyt4d3gvT01PaHUx?=
 =?utf-8?B?VWxjQ2M4a0dxVU1xT296ZXFxTTZDRGZpTytHcWFlTU15WmF3YVBOYXRMUGhW?=
 =?utf-8?B?enQ2Z1d5dWlqWVZKa0c0Ny96VmsxcWY3NXhCbU54UE1FMlpVWGpadjh0UlNR?=
 =?utf-8?B?OU8xVEVXL3hHOUowK2xiN0ptbEZPVGx6WFliaTFXaWpOZCsrYTlKayt1dk00?=
 =?utf-8?B?b3BMTUNBODNOMlRRSVczNnRCdi9PelRTcFV4ZzI5b0pCNXBOWTV3K0NBZHhC?=
 =?utf-8?B?eU1yekwrMU02MjIrZ3ZRRUFTbVlGUzJidmxMNGJ4RU9WaGVBSzN5d0xEK0lL?=
 =?utf-8?B?UUVPNEVmd2J6M1ZuajlsTDg2dy8vS0Fock5PbkN2dGhZVndxNW5iMm5URXRz?=
 =?utf-8?B?cjk5MS81a3NPbU5RZ1pLUThXT3o2ZnMvUXpneWdad0FYNFp4SWFBNy81MlRy?=
 =?utf-8?B?QytqUlpOV013Z1YvalhSVnc5R0ZOTHBaby9xOWJuOHl0YlFMalhneVcxK1V6?=
 =?utf-8?B?QlhtL3M4Z2pzc0duRzMvZTk1anRsZ3JsY1VVc2tlb3JnSEhHQkNnek9hQUVD?=
 =?utf-8?B?UEF6dFJibk9qTlZZdk1WYjA0eU9UVW1EcWR1dmc2RjdIdWNjTDh3dm1RZkpn?=
 =?utf-8?B?dGk3MG5ZWWlydEhmWXdWNGRJaXNjSXdFOFNuYVA2WUttNVFEZ0xTOEdLLzRV?=
 =?utf-8?B?RlNHZlpnYm9kK1NyM2VYK213L1E3RXFQb3M5djdtcCs3UmpCMVZRNXo2aHVG?=
 =?utf-8?B?bG94dHlUNHVpSDlJVkZCU29SRE9iYjhwQm1VQTFKelIxL3RmN2xqZW9MQnFi?=
 =?utf-8?B?Szg2VWY2V1JzMGJEM0p4ZGtjazdudDdXK21sYnlwdlR4L2hCZWwxa0Fzc203?=
 =?utf-8?B?VjgxRTFMMEFyQTNrdXhwckVGODBZSDdUTDVDSW9XY1ZJazJNMk9ENm5SLzc1?=
 =?utf-8?B?M3hWNUdkSVJDdCt1MTdYYlRxaFdFWHR1ajdMekJsZ0NubnFhL3o5cnFpR3Mv?=
 =?utf-8?B?R3IxQjc1Vlc2eC9INFg2TlVJdFB1TUpDRWFOVjNtSkpBekRlV25hZmN0MnE3?=
 =?utf-8?B?R252WE4ydUVYZXpGZVF2T25KUHNNbnF3SFUrTlNiSWVkRTRYak1xd3BpdGRM?=
 =?utf-8?B?bS96c0dFR0tCaDN4M2hBZGR3NUlXMjdUckdKcG5hcFljWXh3dkQwVXpnZzlj?=
 =?utf-8?B?dWtYa2pOYnpZaWlLSmE0S21sV3p3emVWamlIK0NZQkNwQjVwd0U5aEdpMkNa?=
 =?utf-8?B?UHczUUk3QVd4cFNSR2VYWkhkTFhXdzlZc2RUZmtGUW16TXB4RWNlaW5xbm1S?=
 =?utf-8?B?bEgzSFlWM1RJUWRIcHJ5SnFhNTNnRjdYcm9PMkdvbTB3YVZFSWdtc0dRaHJu?=
 =?utf-8?B?Q0VVSlhNRkVQZGpFQmhWVWl1QjFjNzJTTzhsMXNBc0hhQjJrMGRnY1N5WERu?=
 =?utf-8?B?bTdPZTgrclFreHVlNG1WTVJwcEFUWE5kMlNvaDk2bEFXZkVKdy9KSVliMEp4?=
 =?utf-8?B?ZFVpMUlic3JXUktNTHZtVlIvYlFjSW1HZElDYmlEZGF2K2MxeURhd25oMnB6?=
 =?utf-8?B?aWFxam5WRGEyeHpYVnU4SUNzNmdaL3JpKytlU2p0NXQrUGVhdlpTVklnejVG?=
 =?utf-8?B?Q2F1bnZUM0VEYmM2YmJQd0lmVTd2aFRKNlhmMFhMajBFaHppcFBBSVdFNHZy?=
 =?utf-8?B?Q0dwRjBZUUhOcmpCcW90WlRSVEVVdjkvMEVpeE9iYk9XOFp6UG9GMkZwT3FK?=
 =?utf-8?B?eVljU1ZQd3FLMzk3dmc5eGMyK2wyTDRvVWhyak1CaW5vMXhYT1JIWTBkczNl?=
 =?utf-8?B?ZFVna3NiNlZ0dVR2SG1qTENRSmkrdjNwVHhLL3JUQXpSSEZZOFk5Y2piN1Vp?=
 =?utf-8?B?NXJCNjdPaU9oZnBQMFFsMFJ1MEhOQjVnYjdlTnZqRGg5MjNTbDhWaXNkZk8r?=
 =?utf-8?B?a1NVa3FHR083aGc0Q0EyZUJtWDVFUUkvMU5HYUZOSy8wZmNqQU5tc2JUdXhD?=
 =?utf-8?B?SVU5ZWt0YVNHYlRVVTVYUUxJZGMrRWFOU09iSHFSL3FRdEVQVTRpMnFnSFcz?=
 =?utf-8?Q?G5XK+jd85Izq/Sea70Bf05nFN5xxz3v7rBFQv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58975892-3925-4501-db40-08df5cd86a59
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:27:48.0109
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ia+ar18YjkKK3rKTt8WT2mc1K3HHaAZWnnM7/13f7dvXnY4J4PgvoZ4UAFFjiTe9JiFV8GTencjTTd1I9OkG4MpgGkaHiWUo19p+INmM77it4T5rSh6gVTnnMQZmyGp7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8178

On an i.MX8QM MEK with full runtime power-off enabled for testing,
opening the codec device caused a kernel panic: core selection read
CPUWAIT before powering up the core. Once that read was fixed, the
firmware could restart, but the decoder produced no frames because
power loss had cleared the VPU hardware configuration. Runtime
suspend normally leaves the VPU in low-power mode on i.MX8Q, where
CPUWAIT remains accessible.

Require runtime PM and power cores before reading CPUWAIT during
selection. Try idle hung cores only as a fallback, avoid waking
suspended cores for debugfs reads, and remove the unused shutdown
hook and its wakeup.

Restore the VPU hardware setup on resume and keep mailbox channels
allocated for runtime-active cores across system sleep. The series
leaves the power domain policy unchanged.

---
Ming Qian (6):
      media: amphion: Require runtime PM
      media: amphion: Power cores before checking state
      media: amphion: Try hung cores only as a fallback
      media: amphion: Avoid waking cores for debugfs
      media: amphion: Remove unused core shutdown hook
      media: amphion: Restore VPU setup after power loss

 drivers/media/platform/amphion/Kconfig    |   1 +
 drivers/media/platform/amphion/vpu.h      |   1 +
 drivers/media/platform/amphion/vpu_core.c | 151 +++++++++++++++++++-----------
 drivers/media/platform/amphion/vpu_dbg.c  |  11 ++-
 drivers/media/platform/amphion/vpu_drv.c  |   3 +
 drivers/media/platform/amphion/vpu_rpc.h  |  10 --
 6 files changed, 111 insertions(+), 66 deletions(-)
---
base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
change-id: 20261215-amphion-pm-69ac1dc8189a

