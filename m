Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796268367;
	b=yJXvncGiqeDtAaNnWzA273zoi5m157U0+Z8kkzcs/pqBm1nZb8W/IMQ/eYORg4g2bNyG
	 ydyve2WnPNmtlMRpuUh0Ix6PiN7UI3WJG0PmKBUWGytJCZKjQesww76k7iIGHWy31kNqk
	 v1mjcg+2oGCY27z9NhGYeG8h24ZtawcY0RYftd6cbhL5YVfkbvDjoKsnj6ItkFI/QT6PC
	 IXdv6JWhtQgbqwxcGRORrbTQUAbLM9URc8bUG0dyW+FnObn37yJKOi0OYUYlFvY5wpij9
	 qyAZ7g7k/8At7hhGaoSY6zDkXp5mi5pDSYVQz3i86y7TGl5GoglROBTotUVP0SA/B1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268367;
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
	bh=InxQXIcAwr7srxXtbTLmz0B38ok6xcxGLOUIE+RklYw=;
	b=ymO2w5E+EplDdzRz+mSyQVnOzHpZ2PBWFRQ7V9J0TWWmlcHBefY9HKAS62tI2eK+Vpjr
	 yv5Qo8KCQP+Z2+f327hauxwgxRUJD6mvl33nSZn7luOf2uHaqH051ctvyQzMNqntLoYh6
	 Y0xZjF1aSTjhNrbD5o1+sayJ5s+XqchRsPetaUbvylU6T5KIED02FTt8f+G+BD9p7D+81
	 f6ROBiMdkpBQ6lVXrVl8WdLJZSmqP2JuUcQmKwRVnAmyVr5Qf82hQoHs+YH6nP2Lw+A+1
	 S4BMwF2sI4nIN3gNkdC2fPz3sQrdYgOuoCXWm1+cOLMf+MVtKepSRVcltI6OYlEXahA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="nw03Lg/+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.33
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010033.outbound.protection.outlook.com [52.101.69.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF35606A332
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 03:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF35606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nw03Lg/+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HofLBvq8eyQGsA4+ekGuPQWg7y0aO2dGTg2bZdbHSYBTlGSe28j9naAY/L6y3JVjMu5t5Pe0/IQpUsuaSc53N5MaTgsaAh4wkrhZILFdTKwEn8x/oyDPp9ob/DdhbFijzc2O+yIWDnmcn7p42OeyL5RpEFVsumOOEWrdVR/C203Pj03Ab0djs39oDZB31vQhvVMD2DG1QascCiM2pLxOkx+focQlEkB4WgkObOXM98DfuwpQdTAnkSVRvxRJI07TK76WZPiRHHdgdJREjHcZhBBlN27qE/kV7I+0KrgyF127SNraFGJig6gMlG4RzbFUOVwfg9FRtSBSLB3zpBgIzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=InxQXIcAwr7srxXtbTLmz0B38ok6xcxGLOUIE+RklYw=;
 b=P+EjVSgGf5XODomwl8JzigG2U7cJ8t24xUpRrw6V+dQuBDQN1hiVk3Ml+sA6VLxhZwdw0Jv7OMxa0UJZDNlts1Bk7bJvLLkJHua5Qezm/fNyNqH7vycqmfqgNYyfEEuMLEEiTmRzzvALmddgnFELSal+QF1hTTz2/WiXVYu72cLILcmujEdA4Cknp24izR6PdyM5IVNQbD46AkjwRmMs7gw9cGHyhbomM1/16Nc0cgRO3aUB0EkAYPn+lYIBU1IF0sf2jcrkEN5RvHnWygtF8MgH1yeyMYT2y56CKTbnKXDqFdHOashAEsb9z8GIqKV1aS4gkeyV4Ku3mfpvoCnATw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=InxQXIcAwr7srxXtbTLmz0B38ok6xcxGLOUIE+RklYw=;
 b=nw03Lg/+2rFq4jtxwLSrYaAA4z5UJbjdoadBvPgxUj6l1PmG2UsX8Jsmgj76kV0t10hg55WJyQajz5LP0yIUM8HF34XxS8X/SGZlE/GIOcvtSOABn9b0r30GxIIVrxKP9k0Ps9Vk67go/H2QhfO5U/G/B0S0WM8Zx4+O/cRkp5fhVxbpyXZl0YtAKW0Oi6Ys/Gf5fCK+Om9VynO98NegVOR/orcHgx3FTd2JDzvkZmH0V+lFHJo1lzzHtpfCG/phO6/3ITQXHcKYFw+db5CBMjjPIqanhEApXigp3CHG1LdhoPKk7L3l2EmUWl6kw+xynASHBoNJBx7DaKS5HHVjIw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by GV4PR04MB570241.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec
 2026 03:25:59 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:25:59 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Date: Thu, 03 Dec 2026 11:29:58 +0800
Subject: [PATCH v6 5/5] media: imx8-isi: Add i.MX952 ISI support
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-isi_imx952_v6-v6-5-ec7be34825aa@oss.nxp.com>
References: <20261203-isi_imx952_v6-v6-0-ec7be34825aa@oss.nxp.com>
In-Reply-To: <20261203-isi_imx952_v6-v6-0-ec7be34825aa@oss.nxp.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Guoniu Zhou <guoniu.zhou@oss.nxp.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268633; l=5890;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=NKuKCVvG3K8g3QUnb3Hd6cWuyzIK44droZOcH22ZfVs=;
 b=mfTgEj0bRxjoTahpt5qs/llwThJFxv4bjncTiO9Q0UkV0+mk0oDvuPlLB8hqjyMCrKkpFi8JR
 x2RTcE1Rc9FANGRZsSIvzXBOC6OCmPsx3VAJ83xqIWrZaQRvrRjTTft
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SI1PR02CA0050.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::12) To DB8PR04MB6667.eurprd04.prod.outlook.com
 (2603:10a6:10:10e::22)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|GV4PR04MB570241:EE_
X-MS-PublicTrafficType: Email
client-request-id: e9ea2d73-826d-4a15-b9da-36ad31d86e6b
request-id: 5a9e0162-518b-405e-1401-08df50ed269e
X-MS-Office365-Filtering-Correlation-Id: 5a9e0162-518b-405e-1401-08df50ed269e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|7416014|921020|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261022115727099003|261021135927099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	G6xP+gM4j9mwmuXTxMLQuswbfSCzaiUnlhWV4glIz3zH1+5ZomlEwUk6tFC4gqirB/p7WVbmAg922mRVa4hAuCaVWz+vcZD9Ld6yNIsslxYiRRgqW21c4I82f+9Rx86uaI0MV9PF27tOt7ZqAYavTbB2YKPDE9YyZ4v1PBFRDak9yNwKh/DvbsbTIg4K5XX6En0iX9+YrcSNU63eLYwV5AqqubfSBYRHeOLCS3oqICVEo/0S/LfwUTy+xhRchbdsQTIb6Xbpq8HnEkRCbwavmBY+hEJnMaiZpI6cz2t2MrIAHb9ZJtxXWEHFJYT2ZP80hiOYdO4Fzy4zogz2VHih+gYpeLk7/4BcDme7ccX4+cHIHOz5ah+M70XzIKmN0llbZgMYESM6v7pFN3AK6RslAnLa37LfaMxAtBmUsOVY6hYH/wi92X4vMTsoXuHcjLLBqdPlJTWRA7jQ+S2bszGaXij8lWb+tyGA+a/80qD8MTZEofHjtNZlb5VmSEgGVFRzDHr8jytzdM+LLJpBhmBjM2jeLjL1kmcAcQiDpooXHA/z5K74PBRwUR/WYO8V9w5jklhNPFdKG4HvjmQrYVjz+cPszVZHN/YFcmLsABY88GzR3SBD6IEQFVHKMYRrf2B3Cw/u5ldb5y+a5Cx7zcdvcqr87cav+nDp+Nk+r3Z9EmKf5BdML+Vr8dZ7AiB1FLbyPQvpoyAgvyQnYi6ez2defA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(7416014)(921020)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261022115727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZTRqOWpFVFhvV1Z3dkFSYjZqdjRyUGFlWVZrSVNIaVprUUcyNTA4YmFFeksv?=
 =?utf-8?B?ampabnhUUnBlTFVaa0NQcHBJcVQ4eVlta2pwWVcyUWRrSzhuU3dUSlZwV2dK?=
 =?utf-8?B?cGpSTVIyRmY2endZdFhnR3QxMCtlYk1vSmNBdzFZQzNQOHhyd1d1WXFCU1Nl?=
 =?utf-8?B?STVzRnJmYUVKZlc1bzV1eUZSZzNTMzBEZEUxdmNzZGQxUzhtcExyOWhMTWh3?=
 =?utf-8?B?UG9PbnNIbGdHeEhXakpCMWRZejRNMmJwbXNsLzZUWEdPNXFmeG94TVl3citi?=
 =?utf-8?B?dUdpVGRmb1RYNi9PQzVFeVFGampwUGhUSDg0WWZoM1N3SzN4M3BMeVdOMHZy?=
 =?utf-8?B?RThtdXpqL0lWRWdjZnFCZ0NYS0w4eHVrQnF6b0tza2hYcDkrelBLZVRmYmlE?=
 =?utf-8?B?ZEM2ZjNRM0pLV2JaYm1LMUwwckkwYk9yK2Jydk5LQlA0TU5acmNjNXU4MDhS?=
 =?utf-8?B?SEsxbTFnaDRvdXcxZlF4U0d3UDViYmQ2SGl5NkJtandzQlh4UFpWM09WbVFD?=
 =?utf-8?B?SWYzMW94SGo3ZDlGQUl2cnc1dFBnbnRzN2g3NGt1Ylc5cTA1OWs0TDFkTDhk?=
 =?utf-8?B?bC9mSmRVYVFhZFd4N0twbHBGbDJDUXM3bDI3VlR5QUVvdFVEc0oxZGJaVERU?=
 =?utf-8?B?bXFWbk83dTl6enR1MzhzbnFvaitFbDdURnpSUXJKQUVUR2orQnNoay9xeHFC?=
 =?utf-8?B?eG1OK3R3bkIySTlRUmpCUXZUMnVXM0pXNEhyR1JDeTJzNWlmU3RNeG5ISWZZ?=
 =?utf-8?B?ZXNWeTZMd1MvakQyQ2RubGpScGl6NnZHcUx5RUkvNmtWcVpxZWl2Rmw1WkFv?=
 =?utf-8?B?VDZJcDVZRFFjNE1mMTNxSXJ6TmNPL2JzQk41U3lKRWFGWURqQS80WFR2ZnNU?=
 =?utf-8?B?QjQ3WnpoK3lJZFUwM3VhdFl6MGF2dXIvMWllK0NObjR3M3pBd0hYVm1Tc2lm?=
 =?utf-8?B?aTJGTE4rU3JYb2gxOW5Id3hJaDFVYld1K0JGZ3hqWmNUdDhWaGExRW1XS0c0?=
 =?utf-8?B?Z1BCT2wxMUFYckpUMkF5c1ZOSVZ3L2haTVVhWGp5ejFoNzYvRXRWM1hoZTAx?=
 =?utf-8?B?VFpzZm8zd1FJQVdoUzRPdE9QNG44VjB3bklpQm1oLys4U0t1OHhoSjJYWXd4?=
 =?utf-8?B?anVKTC9LYjExSWZZMlMvYkNZYzY0VzF4RjQ3ajBFeUc2dUlLeXBtd0pDT0JR?=
 =?utf-8?B?dnRDV0pZODYyUWxrVkEvQ09XbDNaMXpkZTBhZHB3N0twaHduazg3SC80U2g1?=
 =?utf-8?B?WkhFYk16ckpyVUxUSm83RmM1cDBBRlp0dW4vMTduWStvTU1jZkg2Ykw2UmNV?=
 =?utf-8?B?V2xwc2lqN0h5dFFoeGFzU1dMa2ttREtiSzAwYVl3QllsbTVENXQ1Wk5GSWRl?=
 =?utf-8?B?ZHR6YS9HYlJ2SG95eTRHajZrbllYT2dwZ3FnNmFNblNUMkhtUDlqV0tHT0gy?=
 =?utf-8?B?Rk9kWXNnZ2Z0VHhZZXhydjluUTF5c2pQUlVqNlk0NVhjaUkwWEV4ci9WQVoz?=
 =?utf-8?B?cldmMFNqNm9RMmt5UjlxZG5DVENGQXZXRThlVzR3eFZzRTRWZWRuOE1aQmVw?=
 =?utf-8?B?dVhaNWU3K3RxTzFyRkhwbEJVUUczM3RFdm1QajZFOHJHMGVVem01Wm43TDVD?=
 =?utf-8?B?VE1NVTBJYjNWd09hTDZhd0dVNmJsTHNud3lpMExDbnpxQ1BBVE1FdHA2WXpn?=
 =?utf-8?B?dS9GbDlOb1Vka2NQOGcxaWxydU9vNStEakZUZ2pZQ1JaTEYwNzJyY1hxamRk?=
 =?utf-8?B?bkhSR3R2VmxwYVI3WFRNeENxL2VoSHdUK0pucDRsMGxCWFhoY0x5YnpVZlQ2?=
 =?utf-8?B?ZzlUVGkva0kxMFU0OGVFYi9QK2E5bW9aZXREcEs1OEh6WW1WTVNLblZlczcv?=
 =?utf-8?B?NVFmTlpnZnhZNlFyOGhzY21zV2RyV3hUN3pJSzZBQko2Mk5jTzF1OTk5Nk43?=
 =?utf-8?B?Z0liT2M5TERNZmd4SWlKQjh6VitoTXN2NGFIalczWCtMbWhNMnR5RGVMQVdS?=
 =?utf-8?B?TGdDS0MrQkFTV0kxQXVHaUVEb0k1eUVXRUg4amNZMjdCdkVxM0hnaUNHRnFP?=
 =?utf-8?B?bHRaR2xFVTRnQUNBT0cyeUc0SXVRVE9UTzlaZExoZUdEL1NjN2dGWTU1Vnp0?=
 =?utf-8?B?c2hlYks3aHJZUE8xSzJJNllnU1l3N3F6SWE4MUFPRmViV21uVlRMYUtOT1ZD?=
 =?utf-8?B?bllHN1ZzV01oREd6QWcrc3BYS2xOcGRJQ3RpditxKytybHRsMVh6bWRPVGdH?=
 =?utf-8?B?S0pmWEtaZGovUmpjRHd6UThMOHdVNFdHNjRIeGNaK1VQakxaZERFUU5zelNk?=
 =?utf-8?B?ZEVwWmdOMCszcy9JWkFhZXBQYVRrNmU5bEJKeG1YYUI0L0Z6OEQ4bjlmazh6?=
 =?utf-8?Q?k7SQBdw9g7euZoly6GywA3meceozmcQyb0s3c?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a9e0162-518b-405e-1401-08df50ed269e
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:25:59.6169
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WnOj5EIWGtllcyaoMkT5qZ1GFBO3HalkVE8EnA7mqZBGOF/3P0z2aW/LPheBOdU46tLrStF8U6WbT02RFFIjQYAn5pWNzSAn+ivKc3kYq8+BAbWNzpCBiMF54BoI4l9y
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB570241

The i.MX952 ISI is reused from the i.MX95 ISI with a minor silicon
revision. It can process up to 8 image sources simultaneously and
obtain image data from up to 4 pixel link sources.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v6:
- Update register field comments to include i.MX952 support (Laurent)

Changes in v3:
- Extend mask globally instead of per-platform (Laurent)
- Add Reviewed-by tag from Frank
---
 .../media/platform/nxp/imx8-isi/imx8-isi-core.c    | 13 ++++++++++++
 .../media/platform/nxp/imx8-isi/imx8-isi-core.h    |  1 +
 drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c  | 23 ++++++++++++++++++++--
 .../media/platform/nxp/imx8-isi/imx8-isi-regs.h    |  7 ++++---
 4 files changed, 39 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
index f2a8eb82fbfd..bedf8515b1e7 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
@@ -384,6 +384,18 @@ static const struct mxc_isi_plat_data mxc_imx95_data = {
 	.has_36bit_dma		= true,
 };
 
+static const struct mxc_isi_plat_data mxc_imx952_data = {
+	.model			= MXC_ISI_IMX952,
+	.num_ports		= 4,
+	.num_channels		= 8,
+	.num_vc			= 8,
+	.reg_offset		= 0x10000,
+	.ier_reg		= &mxc_imx8_isi_ier_v2,
+	.set_thd		= &mxc_imx8_isi_thd_v1,
+	.buf_active_reverse	= true,
+	.has_36bit_dma		= true,
+};
+
 /* -----------------------------------------------------------------------------
  * Power management
  */
@@ -574,6 +586,7 @@ static const struct of_device_id mxc_isi_of_match[] = {
 	{ .compatible = "fsl,imx91-isi", .data = &mxc_imx91_data },
 	{ .compatible = "fsl,imx93-isi", .data = &mxc_imx93_data },
 	{ .compatible = "fsl,imx95-isi", .data = &mxc_imx95_data },
+	{ .compatible = "fsl,imx952-isi", .data = &mxc_imx952_data },
 	{ /* sentinel */ },
 };
 MODULE_DEVICE_TABLE(of, mxc_isi_of_match);
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
index c5cceff67dd6..250e9d929a47 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
@@ -164,6 +164,7 @@ enum model {
 	MXC_ISI_IMX91,
 	MXC_ISI_IMX93,
 	MXC_ISI_IMX95,
+	MXC_ISI_IMX952,
 };
 
 struct mxc_isi_plat_data {
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
index 9f5bc437f1f8..0254c0ad7945 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
@@ -303,6 +303,11 @@ static void mxc_isi_channel_set_panic_threshold(struct mxc_isi_pipe *pipe)
 	mxc_isi_write(pipe, CHNL_OUT_BUF_CTRL, val);
 }
 
+static bool isi_raw_out_lsb(const struct mxc_isi_pipe *pipe)
+{
+	return pipe->isi->pdata->model == MXC_ISI_IMX952;
+}
+
 static void mxc_isi_channel_set_control(struct mxc_isi_pipe *pipe,
 					enum mxc_isi_input_id input,
 					unsigned int vc,
@@ -362,8 +367,18 @@ static void mxc_isi_channel_set_control(struct mxc_isi_pipe *pipe,
 	 * that unconditionally aligns data to the MSB. Configure the ISI to
 	 * select MSB-aligned data.
 	 */
-	if (pipe->isi->pdata->model == MXC_ISI_IMX95)
+	if (pipe->isi->pdata->model == MXC_ISI_IMX95 ||
+	    pipe->isi->pdata->model == MXC_ISI_IMX952) {
 		val |= CHNL_CTRL_RAW_IN_MSB_ALIGN;
+	}
+
+	/*
+	 * Starting with i.MX952, the ISI can output RAW10/12/14 formats with
+	 * selectable alignment. Use LSB alignment to produce RAW formats that
+	 * match the V4L2 representation.
+	 */
+	if (isi_raw_out_lsb(pipe))
+		val |= CHNL_CTRL_RAW_OUT_LSB_ALIGN;
 
 	mxc_isi_write(pipe, CHNL_CTRL, val);
 
@@ -424,7 +439,11 @@ void mxc_isi_channel_set_output_format(struct mxc_isi_pipe *pipe,
 	/* set outbuf format */
 	dev_dbg(pipe->isi->dev, "output format %p4cc", &format->pixelformat);
 
-	fmt = isi_out_raw_shifted(info->isi_out_format)
+	/*
+	 * Use RAW16 on older platforms to preserve the V4L2 RAW data layout.
+	 * i.MX952 and later can use native RAW10/12/14 formats directly.
+	 */
+	fmt = !isi_raw_out_lsb(pipe) && isi_out_raw_shifted(info->isi_out_format)
 	    ? CHNL_IMG_CTRL_FORMAT_RAW16
 	    : info->isi_out_format;
 
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
index b83a25a58ebe..123b1c1c1ed0 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
@@ -20,10 +20,11 @@
 #define CHNL_CTRL_CHAIN_BUF_NO_CHAIN				0
 #define CHNL_CTRL_CHAIN_BUF_2_CHAIN				1
 #define CHNL_CTRL_SW_RST					BIT(24)
-#define CHNL_CTRL_RAW_IN_MSB_ALIGN				BIT(22)	/* i.MX{91,93,95} */
+#define CHNL_CTRL_RAW_OUT_LSB_ALIGN				BIT(23)	/* i.MX952 */
+#define CHNL_CTRL_RAW_IN_MSB_ALIGN				BIT(22)	/* i.MX{91,93,95,952} */
 /*
  * CHNL_CTRL_BLANK_PXL: i.MX8{QM,QXP} only
- * CHNL_CTRL_VC_ID_1, CHNL_CTRL_VC_ID_1_MASK: i.MX95 only
+ * CHNL_CTRL_VC_ID_1, CHNL_CTRL_VC_ID_1_MASK: i.MX{95,952} only
  */
 #define CHNL_CTRL_BLANK_PXL(n)					FIELD_PREP(GENMASK(23, 16), (n))
 #define CHNL_CTRL_VC_ID_1(n)					FIELD_PREP(BIT(16), (n))
@@ -90,7 +91,7 @@
 #define CHNL_IMG_CTRL_FORMAT_YUV420_3P10P			0x3a
 #define CHNL_IMG_CTRL_FORMAT_YUV420_2P12			0x3d
 #define CHNL_IMG_CTRL_FORMAT_YUV420_3P12			0x3e
-#define CHNL_IMG_CTRL_FORMAT_RAW14				0x41	/* i.MX{8ULP,91,93,95} */
+#define CHNL_IMG_CTRL_FORMAT_RAW14				0x41	/* i.MX{8ULP,91,93,95,952}, used on i.MX952 only */
 
 #define CHNL_IMG_CTRL_GBL_ALPHA_VAL(n)				((n) << 16)
 #define CHNL_IMG_CTRL_GBL_ALPHA_VAL_MASK			GENMASK(23, 16)

-- 
2.34.1

