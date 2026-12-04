Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796371140;
	b=f78/25Yo/CD3stb7DoWmSOgdJoJ7qwag5wpS2iKei7R5Zei/9E5FTO7kSwYQrIyOBpbt
	 pxkhtOuwB26vQxbcef2u8OkqpaLLAeWOhogVe4gnB8zLWvP0447PJg9I5+xR5WPkY+lKQ
	 SShOBj1S9MrfW0YqmnrVwsAPyUJgpbh/jgvNK8w78zaX6hDSMtnn75vwWu+ONHbW9Tz0t
	 zmnSHt8Epm8+Lf/HxFtzvG2LzaTL4crIQl3dH3GaHRuy0vbRmUITALK1BWtYIjncU1ieK
	 79KIQo45KaySJ8A84vbToj1xs0K6DtvawHnAKZhkIyTyNRuq1nlYLxCB8ccFlhgfJ5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371140;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=/Qo2U/K2dMdRJLfLw5SZAba7fvBc7e94rSrV4Iksokg=;
	b=MuFVSMVgcZowbgMPNODKz/U8cN8w3iAt2qTK3VRdsK/hKNTHnp5/VhUWHw+JyZTMMLLB
	 hXOLdkSZSyd1kht75Frm6X1zp8ljxBuqW4MrvEzEU7xDCtux2JVpi7LT/OCCk4pke045H
	 IsQ8V0SjAhUR3Z4AxhYAPM1vXkZ4nXaidOeuBa3XOU4uTjh8lphUoUMpT7Kr3fsjByu0Q
	 Leu2eVANpZnnVFtnNTPTJFPVrInd+cMZ+vNndXY+FQ3fa3Hcu8Cg1+4taKthHtar6ZAt4
	 jZrQgYhdjwE68iIs/LAfqubCJGjkVuuNmzvVA3xEPbCoXkoCTgv7ifcTDZ6+bqbjsZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ex5dpsA+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.5
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013005.outbound.protection.outlook.com [52.101.83.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80226606A32C
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 07:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80226606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ex5dpsA+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fOPGTFqgOPzYkvrSHM0Yc+fbFI8qwx37e08pOR6LmOCnJazwkgUrFcJLuB/KC2ahdgP0XJpIfzkAPmhUDgHyR/ET/kZxl/PyWGQJfYkQ1g0Y/i1UTn8ZAK6jO3i3lnj2sv0ZjMi82Biz3kEwbZbscdL701+4ZhkKbyJc8IPysOrkm/xij2z081Mio3PyTV4UuX4HDasSWy20bJoNYnNJU5xxKHgDuGX7KAXAM3l2CmJmvNbBy3+VJWCbkBBrpdE8/LH1FfnBC/U57DOlDEic8fcPw4rzeZCHZ7/qUeLYavf8k7qzp2nOQt31ydh4/6npgeG3ajw0Z1Vb4EGx6ExR7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/Qo2U/K2dMdRJLfLw5SZAba7fvBc7e94rSrV4Iksokg=;
 b=kq2tss5SnmFB3M3Vzo+t/uUOvS1mZ1eO9bsiyGsFZrJAGQ6Kxm72JHFqNAfdOZUueb4PqYeLAWT3fPJuuWdf0koPIiXWFnyLAze5y5LKhOohDXP7B+iZS5EWqikgJvWwiphqNdbUDR4cs5Sg3OSM+BfGtXuuZK0e4RxYufnyQdzpBuvKy5X9bSOaFOA6/tztePtsIK7O/Vjtcs2bOG8roWhuxTRW9izAhkXQk1gB45jFjJcDgrZZTx1slC4KDuIpItP5LSZQz91Yz6gbjtLFC7TJ/ANluJ1avFNXA7aXV75TNIwzZmpykngHzjapJLy/vor7Fop2NketJEpGxUEJqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/Qo2U/K2dMdRJLfLw5SZAba7fvBc7e94rSrV4Iksokg=;
 b=ex5dpsA+gGC5MQOhQ754gxYwtfBtnNuoZzXkqZaAOoLVyEGTT+4Hmd1mC3EjDRKdu2UA/Nww/5zLkm8xJN7UX3FNKU4mZJ0/3LKXifWvbR6WSkQQgbOHUuVf4Ee2sEnSkG7o8JvUuHArR4qOuiHk5R6fxVJa1AgFwlAJ2pdIDFAkRKhEg9zVPb6gJpaGuJYaAoBtI21ij7OoDYAHRs98T1JfI4pCxnPkB18jbvuLt2FSO4H+FLUHQnE9BD4Q0nYbInC+EY36jrm6arLWYszPbIKB7egbvUf7D69R2wAafTJtWKiZ+T37CKFxKjxj02tiBbTjtBZJlItUHzSwTUyCpQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by MMZPR04MB147093.eurprd04.prod.outlook.com (2603:10a6:190:51::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 07:58:55 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 07:58:55 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Fri, 04 Dec 2026 16:01:37 +0800
Subject: [PATCH] arm64: dts: imx943-evk: Add Vaux supply to keep M.2 power
 enabled to avoid false wake-up
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-943-vpcie3v3aux-v1-1-022877cfc1b3@nxp.com>
X-B4-Tracking: v=1; b=H4sIAGFzEmsC/x3MQQqAIBBA0avIrBMmlaiuEi1kmmo2FkoiSHdPW
 r7F/xUSR+EEs6oQOUuSKzT0nQI6fThYy9YMBs3QG3R6clbnm4Rttv4pmjySwRHtQA5adUfepfz
 HZX3fD8JDAMthAAAA
X-Change-ID: 20261204-943-vpcie3v3aux-ca0c208036c4
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Richard Zhu <hongxing.zhu@nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, sherry.sun@nxp.com
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371313; l=1882;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=OSqioQPWtevAxymuWSoBY523rq5LAV841l6xvLLA3ak=;
 b=33PclqzIVrQIPlZdOHTVkxn4sRh3P7tesyJikWXutto18/cwB2Agm04fK+skDmKCuedhTskCD
 RvHuTQJBNOTA2L9Y/bdTKB2aRprlZzF6Ll6E3Tf4H0o63jZB+lTSheI
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SI3PR02CA0007.apcprd02.prod.outlook.com
 (2603:1096:4:295::9) To VI2PR04MB11276.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|MMZPR04MB147093:EE_
X-MS-Office365-Filtering-Correlation-Id: bec11f0b-7ced-41a3-0299-08df51dc71ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|56012099006|10067099003|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	ZyRqUEWvckSXpKBcoRSmOGfpgNMAA9h9C98PDyabTPuzNk1wAMxnvIVYbRzviH483fP9Zbqdlsg174bnQF5chHmZAzojbWrBk+IbLDcRuRXx+5MzrkVpwI2tmQnGsNy6bRoOhLD19f2ZBtGvoB/nCvD5CppImbGpkVEw2ggUNYnoOyZm50faoij2bc26yJNTHtsRbMKseLWY6u0cQULlQbn1TMNUmWRl4DTEG4AaBO8oJvwMROxFi2JsO3xAyiA8Hqj8nXd/HcI3ssHLIvXnfhHMYXtb91t+tWzbLiVHgyjhC8vJQkvxenguXE6tRIOSQJBFtHwGX6flRzOiPacy9KGsk/Ewmdv0wealWUgpXsKUYnqudDDRhqFMTszjoe8EGM6N89vDXf2EbGh2wKpYwbMO4X+6L3U8sTgu/nYEaOyRkuMI2sJFLhZQQyOTg2HLn19ps1UYvARvhVOjU8PfpKURP3GQpvqtDrL55Xynqql3+WtSHxUdh7tl+g1g+01R5glK2YfFmp/IbBDQjlizdaa/pS0033fXb2tTCfpPQB4HPWL3TMNwRYhEY2cGSQnQ2KAetw3s3gaokY37ztk9DjZGXk1TR99QbXkVaF5jBYwt3AYHqwhpyfYmqkVHY3gBFPsdB74w/pQmXOmUp/aaHJqwq06axg2UyeebqYUTIgY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VI2PR04MB11276.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(56012099006)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cC9aT05jVmh3Q0xwZnpOMk96YnVIeXVKTVVlQTBKdVkwS0ZnU1QzVVpOemMr?=
 =?utf-8?B?d3hhTVQrbE5zcVpZM0RPRG1IYUwyekVCLzBiVkRXR2Z1YVpaK015YW1GRGk2?=
 =?utf-8?B?SnFaeE5hSnZDc3A5WWsrbWROa3RpUlYvZ1NxenlzUWJCeWV5K2FkaUJyVjhP?=
 =?utf-8?B?allXZ1k2SmFxZUgzQUhoS29Ecm9rRGpUTWJ2ckxqR2dRZG1FMS9tYXNjL3dj?=
 =?utf-8?B?ZE1temNtbE9Qbk0zaVFvRUU3ZC8yNGVFb01kRWtLV2xpMGVZcFU2bW4xRG42?=
 =?utf-8?B?T1Q3K3ZHL1BZb0JjR0RXS21PUEpFNkxjb3ZBY1RXejkxd2ErQ085YlhJOHQ1?=
 =?utf-8?B?TUNvRklua0NNK3RrNjlZNFFGWG5pZ24reHZTNXR5bCs4UDhRaVlvYWsxcUx0?=
 =?utf-8?B?TysvZnVneHBSa3lKZTRrVVNhME5mRXdCczZLYXFGZ3pVWmg5b1NuTzBJbDJi?=
 =?utf-8?B?K282MTQ5S0RnNW91ZU8yQUh4Sy9GOVBkWDJSSVhSZHJnSzNTYnJzcUFqb1lm?=
 =?utf-8?B?eVlBalAvOUZVU25EanpBN1A4S2ZPOW9zdmNTdlNJM0NlcG1YYVl2ZDdWODRa?=
 =?utf-8?B?WktxNGl6ZmJkd3ljMkQ0N3gyYy9JcUFka00wbDc2cDZ5b0RXTDlMa0VhUWgw?=
 =?utf-8?B?cXIvZTNyalN5TUI0MHQ3QW41ZW0zOFhWc3VSQ1pCWXhtWE84ejBVYUg0Q3RR?=
 =?utf-8?B?SDMxSEtrZ2ZEcnJvU1J3b1hpTWRzT3RwQTNlcVhGdkt0QVhOSWVjaHJoKzdk?=
 =?utf-8?B?YVNQVm9XTUZJamw2R1FTb0lGc1JORk5LMFF0enZFSFJnSkJvLzBGTFV4cWdD?=
 =?utf-8?B?RTJyKzUwQllDaUtVbFJ1U2hDYU9VR3BPUXI5YWVOOUxkM0puZ2E1eUVlQU5z?=
 =?utf-8?B?Zzk0MlorNXRJYkVaOXk5YlpjRmVQUXVFQjM3L3E4OUk3bHFFMEhVTlFPVG5q?=
 =?utf-8?B?ODB4UFRIZWU5R2xvaEx4Nkg2Rmp6cmRBejlWMVFsdmtVSkwxMTQ4Z1FoVHNL?=
 =?utf-8?B?YW00U1JtTDdIRHFFMTE1YmRkbmdrQW8wYmtvNDE2L20zb2h5UzM0R3FVOVR3?=
 =?utf-8?B?WWtEanRxQlJNaFBIS3lPT1ZMcnRoQmpMSm5aY1gwbXVtazQ3NndiOW4zK2Qz?=
 =?utf-8?B?RmdaNEZsMWUwYnovM3kyVTlldVprN3lRRlV3QXhHVk1RdHpQQVlzL2FQdXIy?=
 =?utf-8?B?MEtVSEVaa3RXU2VEQ281aDBVVm85am4vUlBDN1BMaUNmZVdlem9idW9aVXNr?=
 =?utf-8?B?cThVN0U2aFM0Nnl6N1VrVDAzM2M1YVM4RVRzdVd6LzZkUzAzelN6L0c5aThl?=
 =?utf-8?B?SEVZT1RBS0pYUVAyRFJkTUxjVjBpYnJnVk45TXRPVFpDOFJwV0dkVWxTV1RW?=
 =?utf-8?B?MkI3ejdreFZrOWROaVc2eGM4N01qaXRhaVc1ZWlsaDV5OEtSdll6NGZUSXJH?=
 =?utf-8?B?WEs2SUFBS0N4NTJURnlxRk51S0VNNTN6QVdpWHVSYXlkV2FkSXlvNnUxZEl4?=
 =?utf-8?B?NXJMRUFYSW5oeEcvV2lub1RQYUFEaXpUemVGdjN1enRvRm5RekZTK3dXUDdl?=
 =?utf-8?B?WVhPaGpwUXR4Wit0OHFnT0Y3Z1d3aUE1YVQ1bktpazVPWG4zTDJDcnFkYnor?=
 =?utf-8?B?TFFhZXpSU0dPVERTUHNXdVBJWDBDYy9zdm43SHFPam9zb3pTbzZwdFNFSXdo?=
 =?utf-8?B?SzBTWWkvZVQwWmo3SFNabWZLNStKT0E2VDhDVXE0VWd4VWFmUEhiRXJoZThX?=
 =?utf-8?B?eXdYUDRvSWdhVGVvaWFJeThjQUlwc0t0bDVYcDl4ajlOT21wN2lmaURSTExS?=
 =?utf-8?B?alFrckJHdWtWVlpqamNlRzBzYnA3cUE2N2orM0I2WklQREY3NUJMZGRCbGVz?=
 =?utf-8?B?T0xpWDVLQnVXeDZOVndjK21mK1NPTkR5NUlPOWFYV3I1NjlTelBFK2k0WnRp?=
 =?utf-8?B?bnZiWFAzSi9EVWdlOXNSc1AvdG9TcDRsdmd3ZlBnNXZEWDVxZHNuaC8zcEpE?=
 =?utf-8?B?WFJLdi9zUm1nbis4clVHNHg0THZycGZESURpeWR1WU5PWkVYUzBEL3p4UWlv?=
 =?utf-8?B?SHA5YUZlTkIvTzNKMlZZdllTNkRrZ0JabEVDekNSN2YyZ0c2VzRNWWdYcmZ2?=
 =?utf-8?B?dDdzTGk1aEtRRWNpRHNjVzY2UDV0WkFtQnJuNW1tVmxpNzZvMVNUMmlPTHM3?=
 =?utf-8?B?UDJGUmpYejVYcGZoZkE5L2Fnb1l5emZVLzNObFJ0QVRKdTJHQkl4Uy9kOVRY?=
 =?utf-8?B?TVMwZUpDNkhtMmVRTmJPeGtuY2VwSWphRyt0bGpPQ2NlSVh5NDlRTkV4WUpC?=
 =?utf-8?B?dDhiK0RQY2xvR1h3dlNqUXdxQ0Z3dVpNVlVOdjU1b2pHMkhSc3lmWkFOOGh3?=
 =?utf-8?Q?wMStzWlDbURWoHznWST2IxPcSdo0lKqWwBAvv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bec11f0b-7ced-41a3-0299-08df51dc71ad
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:58:55.5703
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I5Y74m04PLJftJVq+NbO9gPCfbvJVLE1zuN8amhy0RtT9g3a259tLyqlA4HbHPVpHVcUcOVWoQ95/RJXi0ByPFZEzD4jYhWQ2GzExbJ/l0TvkiREgbJe96TGr5Hl8CVi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB147093

From: Sherry Sun <sherry.sun@nxp.com>

If the i.MX943-EVK installs a PCIe M.2 device that doesn't support wakeup
or cannot generating PME from D3cold, the skip_pwrctrl_off flag in the PCIe
driver will be set to false, causing the M.2 power to be turned off. This
will generate falling edges on the BT_Wake and PCIE1_WAKE pins, falsely
triggering the wake-up signal and preventing the system from entering sleep
mode.
Add vpcie3v3aux-supply property for pcie0 node to keep the reg_m2_pwr
enabled to work around this issue.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
Fixes: eeaf1a44be83 ("arm64: dts: imx943-evk: add PCIe root port node and according properties")
---
 arch/arm64/boot/dts/freescale/imx943-evk.dts | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx943-evk.dts b/arch/arm64/boot/dts/freescale/imx943-evk.dts
index d8fe04b64191..2a445d21821e 100644
--- a/arch/arm64/boot/dts/freescale/imx943-evk.dts
+++ b/arch/arm64/boot/dts/freescale/imx943-evk.dts
@@ -1428,6 +1428,16 @@ &pcie0 {
 	clock-names = "pcie", "pcie_bus", "pcie_phy", "pcie_aux",
 		      "ref", "extref";
 	supports-clkreq;
+	/*
+	 * If the i.MX943-EVK installs a PCIe M.2 device that doesn't support wakeup
+	 * or cannot generating PME from D3cold, the skip_pwrctrl_off flag in the
+	 * PCIe driver will be set to false, causing the M.2 power to be turned off.
+	 * This will generate falling edges on the BT_Wake and PCIE1_WAKE pins,
+	 * falsely triggering the wake-up signal and preventing the system from
+	 * entering sleep mode. Add this Vaux supply to keep the reg_m2_pwr enabled
+	 * to work around this issue.
+	 */
+	vpcie3v3aux-supply = <&reg_m2_pwr>;
 	status = "okay";
 };
 

---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261204-943-vpcie3v3aux-ca0c208036c4

Best regards,
-- 
Sherry Sun <sherry.sun@nxp.com>

