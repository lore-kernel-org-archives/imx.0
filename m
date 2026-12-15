Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797315830;
	b=vkCdQFXb5iXAjYjh1VC54RQ2HG+vx9rZXWvUKZpCmIyogzm/fN3mHz61Z+cRlCfD+TPZ
	 /SRYiNtDww1MbjHu6MqCO5ux1tiqX51sEWDhzHEBONAIc0Or4xJanOFmGcj49wFQUkDzQ
	 FInuDoq8h+xM0T6rfWdImkgE6gHZ5Dka5XIzkL4rbH6wQlcMw6jDCrsJrLBiqyopDZEbx
	 Ha6H35flDlRlGvbrAp1oD8YLo/Zb//XaOTSDJY8ai2z5laanwnzfkP9zuhkC3EyrEUOEI
	 JVLsSkzxo6wbEN/9K41Ts8c6s4U6CRNKla95AKYSBZzqxyXwNEFPOKOQ3VvQDU4+q7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315830;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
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
	bh=cIxx0E/SyTykrjN0Fv6snoB/Wd1i4PPkrVdUo9n3/I8=;
	b=HWrQW5Jvm0fF07uEUt+BDdYluP01tEaHQGzjp1bjyl5ZdVLMzaBDRlzVg26M2q3+pw1q
	 zU/efS1LGZp7JRxMjlv7Vf+SzWL0614jQtrXVyHlUaLB7BsUc3l4e3Hu+MV7KeQXjs7YC
	 jOCcYYpOnxfd/ketfB+FN98q1A0DfdDDn3vlenRYczaDWFJwFJ2nY/ScX3o/HpG7QR01S
	 LaEzknjtciJ1aJ2YPpw5+sHUIQa3QXA1gBPuyvM0zw98v0gSlgOgWApxB0wGkPrp96Lsy
	 llxXqM2+pcegYg06BAeTd28/lqERJof5YUOsPHasfRsoeB1J6gGbAvTOL2efDGHieLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HmBt09xF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.51
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010051.outbound.protection.outlook.com [52.101.84.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD84606A31F
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 06:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HmBt09xF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fBGLNKmZPP2C+GQlfEWLkojHeAtjELU1apB/SS6geTdGVYyDHvP3L8s5o3E2qOaGCsF5QfP/By7sMPpjdjC+Jkn5ixRfTk4R5riiFaEvwK/o2uTJJPxMAhROJ6sV0od4z0cK3cqOiZApB58TzLNNOIY7ZR5gfLKnhIZxcCqT0+8QYq32Ugq9Mb36hpzgj+Z/ymKd6qRQjI9Ugaoiql0+mbsBqjn0cinkNx364z31HpWKyYIeMtcJJm6oD68FhQ/sicCTbeAITfNibjn4lxFnwYcIm8bHtrxPHJA33SYijZU2SAbOgFHgRSS5KPAyGLDqseBBuW/P/4P7df8OHLDCNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cIxx0E/SyTykrjN0Fv6snoB/Wd1i4PPkrVdUo9n3/I8=;
 b=JOaQmQ4rdCT+10H8Jl7Q1gkNZZZLcfrO6YThVYZNHte9+26ndV6TmIsk45vzHOik7iBN16j/gUhLxytL2JJ9V4qm+70pd85hNdhx0otxEdcATYrV8Gyf5ftvMR+qqAHAvZZLbHjul8PNTJlZqE5HoXphBG7k4UQjMAagP6VyTEPIPUqlvUJi9mXFX8g8O9AWcV04SaDUqtAngZpyOGaEOy0nzWcXV13/84dR5riTnucrL5VYub0YVK/kt1VIqPn13/FxvVYxKH9jnEC5J8rpnpFV3TaOurzw4wJKkq4IIuFZnu+MTegm4q/daGMoxalrUBHJKMVyiKc77UlivcZrvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cIxx0E/SyTykrjN0Fv6snoB/Wd1i4PPkrVdUo9n3/I8=;
 b=HmBt09xF+GLOAckDSHFrJWuby0AffmtdYzP4/cO7KemR9aITfmifLnfsOoBoL+ce06HcQ9uiFwGUYPiz4xZSA2vzbkCyzaSvYjQlY3lsT2m8gTNgPPdKX6/wpF3RyzeMiL0IpQrvS+dj0W14wqdg7/3ROQemLl0vJjSeXzmagf09D7bv+W9bKbksenLVrWlGzZj3l/C9AD3C7Ig+jJju3Ce5mitGIM0pv6I4KbCnJGWHPZkrov9sg+Ta5kNk2b61UkEQRE+QYDYAAmmkDi/lVLYrOlFigtKvhNsNIRKC8qDkRrYg4DxClJusktJNsMHHHUgZunQyydricbqISQ1yWQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by DBAPR04MB7432.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 06:23:47 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 06:23:47 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Tue, 15 Dec 2026 14:26:31 +0800
Subject: [PATCH] arm64: dts: imx8mq-evk: Describe the PCIe M.2 Key E
 connector
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-8mq-m2-v1-1-8f6f434dd884@nxp.com>
X-B4-Tracking: v=1; b=H4sIAJbdIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NTXYvcQt1cI10jC+Mkc3MD46S0REsloOKCotS0zAqwQdGxtbUAHd8
 6nlgAAAA=
X-Change-ID: 20261215-8mq-m2-283b7703bfa9
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, sherry.sun@nxp.com
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797316004; l=2580;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=l42FRNRLXAc+WQFkXX2Y8TKkh9lSdjQ4F3mjeJrKZ1I=;
 b=mY09NyYxGxUaywG8KrPtT0iQtRlU8aOyy9J6M5p0bX8bqVMx7RO8Zakc6tv+ohtGI5FSgwjBr
 cCgpiEahe06AyBMahmWeKFvIhLCeuIQytsyThYAj2b6Joyx8vT+UBx6
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SI1PR02CA0008.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::14) To VI2PR04MB11276.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|DBAPR04MB7432:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4a9fe327-0301-45d0-9bfb-0c1dc04bffe9
request-id: ac70cb6f-b109-4486-373d-08df5a73f9a3
X-MS-Office365-Filtering-Correlation-Id: ac70cb6f-b109-4486-373d-08df5a73f9a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|18002099003|261021123027099003|10067099003|261026140227099003|261021135927099003|261022105027099003|261028144727099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	L+eA4NbNCGX2AasQFMe5C8/vHHmYzvoN4CwTVx0z2MYNoYUQcCIXtlsi3fWnL3faMcOXPXQCestbm90cuQgzQXcdmEIMl4H/bmpo8HXT0xLPY5R9wOCpr9PAteeJzO0+zKrPtm+CYKMMZTbv/4UgXOELLQ/XKGDPYTu8GG734rmiy9SrP8Oq63VoNj0IMrFZZidLm3uL1HCrXHKpy+QClvgQPGOQVboAl7lGfhnNwgzRIdNkp0fBfWm5t/L0RJxC2X7qDUCPE7Lzlkv6cqCUSwQ0tl8FF8vi9BfgntQdxbqafLZApQd8ukW2YJOQa++CIzbziblW2leM1i0CZ0fZWNanVIvKd92PJ6qazxoTMVhhb0Yv8SxH5jPv41/KFiAWhMJUP7YBJeow5FACgCdqaEbt/Tq68VGTyH1KEYMwrcxzL/8ZJrRlSZWKQf0j80QE9fScn0g4cugMu9Z9NvopjbEG4FYZQR8KgKrV1o/QyKogLWdQCF6EwL93Du9a0qlaT29S1YzAPeZnx5rBjypW1UbbRyq6l4wjwGuSdBxtzYsco/VNMHNuXck/jZUxj+/XFiLH+rgOw7ygQPDOeUthBOnsNAxxak2/2B9LmrAnDi+HTKS7t7NZ8+qFOuZtuGH9MefgP66ApODbZUY+2vNB76ahtTdP6md5rcU8ue5amYE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(18002099003)(261021123027099003)(10067099003)(261026140227099003)(261021135927099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NXFPRW5jbmpyUEpUZFYweVJGdzQ2YThSdU5VYkUxZDdXOG1HbStQM3k1YnRB?=
 =?utf-8?B?Z3E0b2NmTDNkU3lDb3I1TktXUWpndVZ4bWg2TUxSejEwcElPcGNJYXZuajlX?=
 =?utf-8?B?T2o3MzJHNWpZQmw3MXdHVlZzTXVmUTljZmI1c3NkMnNTRGZDclhlN0FodUx5?=
 =?utf-8?B?MEtCQ1ltZEpzSTNpUFhJdnpNdmtIR0xHTk50dVhMOTVSeE9vZW5FdE5VZVpU?=
 =?utf-8?B?RTdNOUxoWEhEcjIwTjJ1QzR5Z2UwZDBLd2RrS1Y1WTJpUTJGUEx4MUt6bSsx?=
 =?utf-8?B?T25PTElEVVY2bGxEYjRmU3pPa2hKSWNQbGE1NHZVdFk3TUNEK09scldMQmgr?=
 =?utf-8?B?eEhhb2FUcHM5eDczVmpQc2dSaGtnY3o1b2JReE5JNFNtNDRVdHJtSTFjTlBC?=
 =?utf-8?B?UmlQVHhzWUxaTDJhbWRITFRCYmdCZWVoVitJTmp5TkpuQTJFN1FDaEtBeGc5?=
 =?utf-8?B?M1hDNVhJdG9tL1grcFlRUVY5VElFQ0gvMFh0bTUzZTlEdHRRRWN5aG95MUhW?=
 =?utf-8?B?ZkwyU29jUnZRYkZ3eTg1a05kYkVpRTRwUGhZbkxwZllZN3dzckMvSGxhTTk3?=
 =?utf-8?B?U2h1RnhtT01GaVl6bnJxYXd6Z2FrMW5jeFZmUUJ3Rk5SenhPai9kSEVad3lS?=
 =?utf-8?B?U1gzLzZCVGZ4M3h1UWxVZTZ6WmE0dUZ0MjFKeDBjUHVSMERGeHNWanFIaGJo?=
 =?utf-8?B?dmM4RTdMSlFXV2R0RDE2VUMzVW9QWVRuNkl2N05ZMzY3cUpnS0xLVmZhZkNq?=
 =?utf-8?B?WFMrOVFTeUU5SzRjcUtjb1pkK2JiYXpUQUIrQ0ZLdVZ2M3hQU3FIeTRBK0pQ?=
 =?utf-8?B?MnUraXh6Yks0WHQwRjRZL2c2Mk1TQlJSZVQxUURIUVpDR0xSS2tBVk9hbENQ?=
 =?utf-8?B?K2huZmZEUmNHZ0J6am5DN3llKzl0QWxscUJYc25sRWVjZWtoMHZzVXIveitC?=
 =?utf-8?B?MUdHQUgzaGZ0YWZoMU5QTmlHTGNhckZlMVVEdnZkcjFiUi9xU2NPZlJBNmJP?=
 =?utf-8?B?WHVFU2xVa1JLZEVyUlAvYklsUG5RaGYzRGpLYVVWVnFFUUZaOTR0b0RUM2xo?=
 =?utf-8?B?OHVpWmptOC9uM1JGTXdmUDB5dlVHSDJ4OG9zMklTY3BwcFd6LzAvcnVETUty?=
 =?utf-8?B?Qjd3L01UZHd0ZlNmTEhOWUMxV1p2L3ZxQTgrQ2xaQzJYQTZxcUVOVWFTZGYy?=
 =?utf-8?B?cjBCcHRIdnVKWXF6d2owQytUU3l3WS9ycDd6ZytMQ2ZzR2EvM294L1JyNHhB?=
 =?utf-8?B?ZUdOdUxLMzJZY1NXWUkrcmNualgzZDhlQTYzT0VBZ2JJdmMzOUQxZnlsbEVS?=
 =?utf-8?B?QURxZitqcFdNeWc0aUZmakl0TEpMY0o1Wm5CM0s4ajFKalBHNTZ6Y2JBOGkr?=
 =?utf-8?B?R1JwQldLTTVkRUkveXNIbUFFQVovRFBvZTZlTXdPWFA1UURxZXRQTDNjYXhX?=
 =?utf-8?B?U08yZWJIemQ0QUsyTDloTjdaZkw5Mmo4TldKbnhJcXZHRTBVNkhTbGZVNjdZ?=
 =?utf-8?B?am1QWjgvVzBKaUVQcWw3eFdjdEFYbjVicUhieTVwNUtqU0RDaDhDTDRjczFp?=
 =?utf-8?B?ZHluRytla3JZWGE2TmNFQXlwb2JKZjg4MjlQby9FaExaUWxBL21hRnVvVXh1?=
 =?utf-8?B?YWgweGJRUnNhVkVaSWtxY1RTVmUrY1hZWjBkTFlsS2VTSW4xK29LdjdYSWNk?=
 =?utf-8?B?LytpaXAvY1VacTltQlR4eWFkVFcrc2tEOWJwODA1a2IxZ0E4dHNnam5pUGJB?=
 =?utf-8?B?MUxvZHdxN1AzYWdwbGxHVlM5b1ZOOWlSWExuSTIvZUhwVE8zdlNzZ0g5TkVl?=
 =?utf-8?B?QTRtdUdIODNWbXZuenpjY3M1R2lDVGNGS2h1WVFhMzhWTERBWUh3NzJWVUZZ?=
 =?utf-8?B?eFdvc1dhRXhEaGx0NWJoQ3pMS3dVdXV6am1ESUhZN09XZ1lxNC80MmpKQjM1?=
 =?utf-8?B?eFgzOVNQUm1WUTNMRUthYUVBSi8yZlIvbkpTbEEvWlZrS2o5TzE4ckdCTHVX?=
 =?utf-8?B?V2dhMDVNVzRRYThva1BNazRHRDk1RDh6aEswZ3M0b2hmcmNVOVJ0RndwdEM4?=
 =?utf-8?B?WmxjemNSVUtKcmxoTTVhblQ4d0VpbHhpbzlkVnp0bm1uQmdCS2JYMEYrRUM1?=
 =?utf-8?B?WnVDNEo3SXZyaEZHV1NJTU8rdTFWY0RvWmxiMWNuQmtGZFQ3OVdraHVoRmxU?=
 =?utf-8?B?MHJXSDNjbERRb1RhMHdHVFNqVHBkSHNRSzJadlgyQk13alJsSnd1blNMb0c1?=
 =?utf-8?B?bG5CWkllY05MWGZXNlF4ek1LbUsyYkxDWU9VbjZnV0Rxak1CSFI2dXJCckxQ?=
 =?utf-8?B?Tmlvd0hXdVk1cGdsUHVKMUNVNThiVkE2QTZ1dnBKNytVMDZwVjVSMUo4amE2?=
 =?utf-8?Q?bnkuCw4kgAbLW7hOyR+tWmjASuc7RqWCIXchN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac70cb6f-b109-4486-373d-08df5a73f9a3
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:23:47.2352
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +oCHus/m7+L+oy73ntGupXul9SvDnSXNLDhJDTn6spnlm3KqKkCgfZR+6it/rQzJRfjG7uYuxyW1o86wpUwyt8XdjkuanEGtInG/6VO46blrclLtCwMus+bu9kbtGiUv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7432

From: Sherry Sun <sherry.sun@nxp.com>

The i.MX8MQ-EVK has the PCIe M.2 Mechanical Key E connector to connect
wireless connectivity cards over PCIe and UART interfaces. Hence,
describe the connector node and link it with the PCIe 1 Root Port and
UART3 nodes through graph port/endpoint.

The Bootloader like U-Boot doesn't enable PCIe for the i.MX8MQ-EVK, so
this change won't have any side effects.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx8mq-evk.dts | 47 +++++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mq-evk.dts b/arch/arm64/boot/dts/freescale/imx8mq-evk.dts
index fc0303e44433..2c09f12cb612 100644
--- a/arch/arm64/boot/dts/freescale/imx8mq-evk.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mq-evk.dts
@@ -73,6 +73,36 @@ ir-receiver {
 		linux,autosuspend-period = <125>;
 	};
 
+	m2-connector {
+		compatible = "pcie-m2-e-connector";
+		vpcie3v3-supply = <&reg_pcie1>;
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
+					remote-endpoint = <&pcie1_port0_ep>;
+				};
+			};
+
+			port@3 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <3>;
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&uart3_ep>;
+				};
+			};
+		};
+	};
+
 	audio_codec_bt_sco: audio-codec-bt-sco {
 		compatible = "linux,bt-sco";
 		#sound-dai-cells = <1>;
@@ -439,9 +469,6 @@ &pcie1 {
 		 <&pcie0_refclk>,
 		 <&clk IMX8MQ_CLK_PCIE2_PHY>,
 		 <&clk IMX8MQ_CLK_PCIE2_AUX>;
-	/* This property is deprecated, use power supply from the Root Port node. */
-	vpcie-supply = <&reg_pcie1>;
-	vpcie3v3aux-supply = <&reg_pcie1>;
 	vph-supply = <&vgen5_reg>;
 	supports-clkreq;
 	status = "okay";
@@ -459,8 +486,12 @@ &pcie1_ep {
 
 &pcie1_port0 {
 	reset-gpios = <&gpio5 12 GPIO_ACTIVE_LOW>;
-	vpcie3v3-supply = <&reg_pcie1>;
-	vpcie3v3aux-supply = <&reg_pcie1>;
+
+	port {
+		pcie1_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
+	};
 };
 
 &pgc_gpu {
@@ -545,8 +576,10 @@ &uart3 { /* BT */
 	uart-has-rtscts;
 	status = "okay";
 
-	bluetooth {
-		compatible = "nxp,88w8987-bt";
+	port {
+		uart3_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
 	};
 };
 

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-8mq-m2-283b7703bfa9

Best regards,
-- 
Sherry Sun <sherry.sun@nxp.com>

