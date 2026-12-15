Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335366;
	b=AlqoTI4wqBVyfIcnCC+kEgLAv6ZpcMzr3BnlThnMIm2CTMTKTOJUYTdoVcdGDObbs4h1
	 N0VpyHJ7N0HhB5dcZ8ovtI8Wjl9EHmGA4M+AUyJrxsGJkrzPuEIs3rF9t7yPnZ3yvTDJ0
	 ijAYp+mkDYnOL3iJ2tRSEqWiUXXyFR5+HwyY7gtNtLaDwo974WlvkBZP03Dtzv1EaN4PQ
	 aosPytgLFH28PeykKadzwPpgEzlxm6zbyHd3Bj7GcSG6hIBKl3G9Y78WDVanq+ewVREcC
	 cffPSZOQGlXH9XvgpunZJ1CBI00wUKfuLsPyuU4sX26U6pTXD7lt4tXRC022UCO1/BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335366;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:X-LD-Processed:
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
	bh=+NdamPsmYA73/pDiOE/beQPO184CDDJDzRwLgFYqUu4=;
	b=4sUD2IQmT5kyU//362nBr9/cvhMd87Me5QRNFG5OO9YH81Xla+L+w32tdExuapqzypcP
	 0n/mzGeIuhMsC1iY2BphtTRXfK2KXRUiAPYGtffvEZGCX75NxiwfLn+mUPSxYvq+Ti5mY
	 ONJG43niB6KOxSG6KdhBcEdNFVwIgtgmZLi4b9L1Cmc4pp3ubTBVjjoSDLWZ85fM1wgG7
	 pYtkHWlQgheanrYdxpMW7kYeTEd6Yp+VZx728BaPo1KX6jxEHEJwvfTYX5fpUv6jxtcjd
	 aUiL31fglmCHZQpj6cxhqLrh1/Df0UVCovnn/htdmQpJxMF5uT2O6IF+/+r58ev+ABw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=r1mIAjha;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.55
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012055.outbound.protection.outlook.com [52.101.66.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2BE606A321
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 11:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2BE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=r1mIAjha
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bvyr3HoNMWzuIc2dXUyFVY11/LxwyDhGTxAh0lr4nOqRfXx8BO9HYm/CAXOHnGb+jCakhVNyKYNrv8VnuZ93XTaxDmDKF5AVzS2dL+/El957hRUps/T4yv/xUlhU8N6EygACgX//8t83ciWFLNO04bXNojYUlmP2Inf/F6kZKbbYtqut2ErCBcqp09+pvT1mOXJSpAYjKVoDeqe+0Ewuqmct5K9BQRjPENT+SI0uEzpGuVVj+qcJQT5wRy9ph+NSKWISuIs/EskAqgOs9BHxUaBvXdfy4Ax+jXD1sIlzO5Y/oNz6Wx1l4ZapziewNbIDlnMrhGeVixtpHp0MZagmOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+NdamPsmYA73/pDiOE/beQPO184CDDJDzRwLgFYqUu4=;
 b=kuqL2+RxiV/SEyhqlOe9GoqtQqsvDEns1s3+lIwltXqjBm06hJN2UyPXYGJ4euiKjkldesaTMl+2DK9mMwYkykM3ZoG4AORaXZkBDv6mL6fQig7h87c/5dYZaix6/VWtxgMDGVKeeNiplG4oj/Buxd2eDZlygxdkNLafRZGn6BEGkiPOdaCD8swwK3Px+z7XgJJUtoHyHlvVtigpctziP3r4eEl6ssKypCquvgJTGRiPTbeTCGwsYuEJDrJbmBV6tp0+6kySwIHCJlUrvwsUsceC78WjE6Ym2AC4WsqiT+Rua/zv0W3hkPufH7e6g6rKDS+uEc3cB44zZYrOyec3cA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+NdamPsmYA73/pDiOE/beQPO184CDDJDzRwLgFYqUu4=;
 b=r1mIAjhaXkRq5bxYf8fFLro4r0/YSPOaCSVb3nrSvVh/H/0Hov74894zWkUx+K0Ki8opKo8G2iywitDG5pqVjYIxBq1PKhY5Gqv0bzH+cLm3+4ekh/upLBgXFL9Ff+vUTDBSAHurXmEX75msJYI4MT9XetDZdmBQp7lIGgzIEAlcfC9NuWnmU+i4gGRrjCLcbQv5aiUvlzdvmIFUHpfFG2i6UXpsBJaydhZFwpCWExCkwXUEWX3MGfPeTg1slwFPYCWeM+f9y0jwTDqN1Ydv+m7125NCnLIB52+GwO5VomvARQa3eOrEqjejlVXGYQRmCREXANqdGY3WQS6ryxvHrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16) by PA2PR04MB10277.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 11:49:19 +0000
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de]) by AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de%4]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 11:49:18 +0000
Message-ID: <2749805b-5e67-4cab-b78f-d3cdef2e169b@oss.nxp.com>
Date: Tue, 15 Dec 2026 13:49:15 +0200
User-Agent: Mozilla Thunderbird
From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Subject: Re: [PATCH v2 3/7] irqchip: Add NXP S32N79 MRU MSI controller driver
To: Enric Balletbo i Serra <eballetb@redhat.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>,
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, echanude@redhat.com,
 aruizrui@redhat.com, Radu Rendec <radu@rendec.net>, clizzi@redhat.com,
 NXP S32 Linux Team <s32@nxp.com>, linux-kernel@vger.kernel.org,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, imx@lists.linux.dev
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
 <20261210-b4-s32n79-mru-msi-v2-3-1a6a67d990c8@oss.nxp.com>
 <CALE0LRv4YnST=TTzXAe8T4UEpr_byEAuQnhKE75cLPKN2wPYaA@mail.gmail.com>
Content-Language: en-GB
In-Reply-To: <CALE0LRv4YnST=TTzXAe8T4UEpr_byEAuQnhKE75cLPKN2wPYaA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS9PR06CA0055.eurprd06.prod.outlook.com
 (2603:10a6:20b:463::6) To AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: AMBPR04MB021426:EE_|PA2PR04MB10277:EE_
X-MS-PublicTrafficType: Email
client-request-id: ae938418-f07d-4b54-89c9-35aed44a32d2
request-id: b6835bb6-b7d4-4add-b8f5-08df5aa173a0
X-MS-Office365-Filtering-Correlation-Id: b6835bb6-b7d4-4add-b8f5-08df5aa173a0
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|7416014|11063799006|4143699003|22082099003|18002099003|56012099006|6133799003|10067099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261102130727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
 vFooW//TniM2NG2MG6CsDwpaPNmGvyEBFkNU++8Mq5JjseqCS3bvgGZcm+GghmEUpWq1q8r6x456V7akiLoCckN/2GsmhirLwq2oLQ4p62bc/4G3Cl2NG4j6YD2umQbLwwUo1bQoSNpIvaW+Qb9AiGZG422fDa3+Lif9lW11z0Nh2A9YonuXRle37eQE0Hh8peN1D0WAdjWCMkSkPkEDdpSavuhJV+Vv7+ibacnmACzaCOzxS/grWRCu2E92y2xBI6wKkhxTY3SaWw+wp7vZ59aUiaI8QTXp5+ifIAPU4AvtorLKxuu4QC+q28i03GCAVp19/bI2kE9zcPL826N3Mzciqq6FwdSnf2IUJsGTeNyqLJPeDx7MSh5pf2nH3dtY2KhzyikjIZhe0haO4/4sKeJWO6BoRFkMr1NUY5IgbDyJhz4SNizvXeQb/Wa8Wx+RcyMkUoRSJaktbrKYCCvUO5739j+Qe5t4Kv676yChYhQ6Y3t0mJMV6Op/EVPz952W8NWUeBI/6Xja4EE2EMySsXEYaMUTFnvT3G/7a9Bu25fZ2lih5E+5udnk1KcSxsVhFnmCWOyCRl8CPjNGdi6rrZi1IE4dKpf+9j8oA24T0cAT9uYCYOWxkFIsChjvAlaztz2kuYRhCNnlQILNuSP6b/kfukh0PsH+oQYhzwNxLIk=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(7416014)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(6133799003)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261102130727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?MElXZEhHU1RzMThQZWFGc2xDSVNpMzdLQXpIU1kzUUhndVNSK0VsRjVDOVRw?=
 =?utf-8?B?Z0E5WnhQOVYxOGxsVzR0ajZDZkVjYUdWTndlU0tNMlR0c1hnRTY1THo5UDNL?=
 =?utf-8?B?UUEwRWZFT1ZBbWkrb1hrc0lIZklkY0VVeEtOZDdpcTBGYisxZWo2Lys0Q0tv?=
 =?utf-8?B?VmtRZVhLUlo4MnFweHlxT3dLY0xkVWtDTU45RDN5U3JkQk1pOWJoOEM0RmJY?=
 =?utf-8?B?L1pmRitOUTRhbEVFMlNvTlF3YzJyZkxUc0JXM0ZuRkd6Mm15T1pkQi9QendB?=
 =?utf-8?B?a1RBU0JnUkN2QlFsWTZJdHF6alZqTXE0TzJXeS9NL2J4TEpJM1oxMW5Cd1Va?=
 =?utf-8?B?VXMxNUdxdVExSnExV28rUzVhaWNxczhGQnF4aWs4aUtsbURRRU5WREdQQkg5?=
 =?utf-8?B?Y21oLzlvSm1MdmQxVjcvY0dzQTM5STl2Z1h2NkR1dmExbFpQZWdidkhNVzRx?=
 =?utf-8?B?OUtTaXc2VU5qTTZ1UUNMbTA3Q1BmQVI3T0l3aU10OElzcmVuRkk1UmVkY3lI?=
 =?utf-8?B?ZDVxOGtySmd3SUtJaDVwTEJZYUNhRW5RNTBZWXJBY1hiT3FHSUIraTc1eXIx?=
 =?utf-8?B?WFY4TTRxWExjL1Z1UkhJUGhDRnBJdG4rS1dGb3pDMThhaHdDekhZVjMwMmZM?=
 =?utf-8?B?dURtRkVoT1FsdC9BU0xUSjFlMVNuM2IxWUhTWXZ0UndOMm9nVHA3cFdMbCth?=
 =?utf-8?B?Zk1TTEEwSVVLeEd1WmVwd0hsbVBTWStrUTVYRGtodnEra3dIRU9IbWhHbXR0?=
 =?utf-8?B?cXBGSXBIUWk2UlZXd3dxTmZ3UUl4UmxYaCtGbG1HbWlIMUg4UWpvbWErYjhE?=
 =?utf-8?B?RDM2UHZXM28rUzI2Sm9DTFZWVEJodGFxWFUxdzJ1L0N0QzlFMmJva1ljdDEy?=
 =?utf-8?B?TlkxRk5MSUlTd2JNYlhhVXBJSmM3NkUwcmwycDcyTFMrUW95bHIrYUc0TVlQ?=
 =?utf-8?B?UysvaWpySm5sQ2oyUlpBNU5kaVQzVWVWMzZ4dGd3T2VPUWRzbkJhVFNKejdO?=
 =?utf-8?B?VEQrajVLWUJ6czZQOGxVc2VmbFJrbERoTHhOS3NKU0Y3emJqM3ZWejlRQkpj?=
 =?utf-8?B?NCtCcmFuNERlbklBaEpBUHA2OHNxcW1IYnZ6aVRGY24vOHlXUlRKeG05dWdr?=
 =?utf-8?B?bzZhVGZObC9RNWdtMUQzeWpQU0M4K3NtOHpSQXVoYnh6VGhNNFh2Ky9aSG40?=
 =?utf-8?B?TDJBRlpMNjFod0RZM3Nkb1VDNTdpZTRrM1R0QVl1SmZudWhVbkJhY0EyaEtH?=
 =?utf-8?B?ZFlCT0NPczNKRzN3UkNHRkcyaEg3T0NDNzJZWVI2d2RIdSsrV3hJQ2R2VmRF?=
 =?utf-8?B?amU2WWIyZkM0eUs3elNUdjNKQmtWQTFnWmFLZEF0STVNbzFSRWEzUFpEWmtV?=
 =?utf-8?B?ZGtrOGh4aWxQLzZmajdpcmxhbVVyTG5GQllwRkQ2UmxuWEo1eXhtVDNTeTBY?=
 =?utf-8?B?alRaNXgrRkkzTFM4aHN0NGwrWXFqLyt2ZHZXNVZIeWNwTGN3R2tqZjVRbzJB?=
 =?utf-8?B?OXlpRG1JR1gyLyt2amRmVE9ZM3MvZ2FvTVhIOGZJTE82SytzVzBLTW9wS1pW?=
 =?utf-8?B?UzRLRnJEUkxoUnh1eVF0L2xZcjdCaEJPYTFxaWhqRklWYnFvOUtQcFZVWjFX?=
 =?utf-8?B?WTJaN3J5OGxmQWtJQkFVNXlMRXJoOVZTMExtTUMvWlZyeDZGNG1wYjF0UFhq?=
 =?utf-8?B?RWxNdFZFQWRDV0J4V3pEaGo5cElwYmJSRENNUXRPUHZBUEFsY3NkY3hNN2J4?=
 =?utf-8?B?SWlyM2xTczVmaVZxNmE2eUNHaUF6eG1pdThlV216WnBnSitseXVNZ0c3c2Nr?=
 =?utf-8?B?UjVBUm43UHVxYTJtQ0VNbGRBaVVYS2hUKzRjakVQQTZCMk5rcmZBZ0JxR0pO?=
 =?utf-8?B?c2hhYTZYWkx0cUpUZjR4RHpISTZSNkV2cDhBSGVHWkM2czRXSFhlWk83bEth?=
 =?utf-8?B?WEcrQU9Pd1ZYS0Z3aDBMbGhUeGEwZ21mQkdPSDBVSzl3dnJTRkNhQWVWb1hW?=
 =?utf-8?B?UmV6QVZOVUNOd1hMK1hPOWp4LzZtK2IyYnhHSTRaQmhrc2lQMFZDTHQ2dFA4?=
 =?utf-8?B?TzM3UWRDamI1SHpaSlNlTi9UVmRrT05ySTlBV1cyd3dRb1FMK1VZZFh6MXBC?=
 =?utf-8?B?VGU1cElrKzNGNjBIbnAwTmkvTEZCdGZRNlJTZ2VOaUltNmhNZGNsdlFRUHI2?=
 =?utf-8?B?OSt3eEdmUTdoWTRsaHNiRnVxOWc3RlhmTTBnWGc0a2dNQnBZOTZaYnF6dXNZ?=
 =?utf-8?B?NWRDTTRSU1h1eVlrbUFYM041MXU3NDB2Q2QzelU2eXFBU2ZLKzdVdVlOR3BT?=
 =?utf-8?B?N1IxUzlQTkdyVUNmTXc1eUJrVElCVzJKdzM5QVJXWHpoMXgyeFk2RnVvU2R0?=
 =?utf-8?Q?SNkE7JhaV1daTFQ4=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6835bb6-b7d4-4add-b8f5-08df5aa173a0
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB021426.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:49:18.7179
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BmVPwUqu4r3f055fB8lli1B8o2noGNAcgwWzDOHxetzfTmplLTpueABBxfLKMSM0YXskH5xdvFIvHWYqB/+x4TTRF5SdK8mqd8rkFo8UMJE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB10277

On 12/10/2026 8:00 PM, Enric Balletbo i Serra wrote:
> Hi Ghennadi,
> 
> Many thanks for your patches.
> 
> On Thu, Dec 10, 2026 at 12:57 PM Ghennadi Procopciuc via B4 Relay
> <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org> wrote:
>>
>> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>>
>> On S32N79, a hardware erratum prevents the MSI writes of the integrated
>> NETC endpoints from being translated by the GIC ITS. Add a driver that
>> uses the Message Receive Unit (MRU) blocks as the MSI controller for
>> these endpoints instead.
>>
>> The MRU instances are the child nodes of the controller node and form
>> one MSI parent domain. Each vector is the first mailbox of a channel of
>> its own, because the channels sit in separate 64 KiB pages and the IOMMU
>> can then keep PCI functions from writing to each other's mailboxes. The
>> channels are handed out channel index first, so consecutive vectors land
>> on different MRUs and do not share an SPI.
>>
>> The channel interrupts of an MRU are ORed into one SPI, which a chained
>> handler demultiplexes. Per-vector affinity uses the interrupt
>> redirection for demultiplexed interrupts.
>>
>> iommu_dma_prepare_msi() is not exported, so the driver can only be built
>> in.
>>
>> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
> 
> Gave the series a read-through and didn't spot any issues, but leaving
> the formal review to the irqchip maintainers. Tested on S32N79-RDB with
> ENETC — MRU MSI controller probes successfully and network traffic flows
> with interrupts delivered through the MRU MSI domain.
> 
> Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>
> 

Hi Enric,

Thanks for testing.

I carried your Tested-by on 5/7, 6/7 and 7/7 into v3. I dropped it from
3/7, because the driver changed after the review: the chained handler
is replaced with a regular one, requested before the MSI domain is
published, the status clear is read back before the vector is handled,
and the probe error path disposes the SPI mapping.

Regards,
Ghennadi
