Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903315;
	b=Xl/EqQc5rRyHv7ByNpqbuf3xESpeN5N6Y/HIq+WykQpBm2MgQpRBi3unF39t39GEn+0W
	 gul4g0gEE23iqRLYzQBHdWr2YuO+6+ZJqcTZSKuQqsiiJrTZVxJeDd5EOxUri+zfCwLEX
	 cLVfZWaPypwIypuJheYAR56AAkceMTVfCcAwtPyXi9muYlfsA424ryMh3deIofweMIDtN
	 LaYiwO1ZdyJ0KAQSF5qp+HY59NqFLouKbbk1wuNWJr0P8kp26OC3bu5esWGd7cy//GKzU
	 +fADiYffNywaYhRmJaahvKxdRRranjTjrzQPKgq0WEiSotTdUxYVydnISapodKUAqqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903315;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=FOphlBYSihmy67bJIMqs08AzJH3HQOsUAJOLoLH08AY=;
	b=4fVfY9m8VdKs0iRXuKW/qAxSAirxfhyknCLq1FybSz0/UecG0MyqDC+nyniw5rfn/qFV
	 XNemeHcHO2z4Uoy4SPmleqjeubYveXD6eZjCkU3JEtxO+D+0F4uSRLkA31FFN2JdZKRk5
	 SORWLTYkADCQ/lacQzLgL8mZlFk0Rf4ItnW+oin7/2Bsmi4GT4BWnmcdcPaHbkXFkRHs9
	 /TW52TtYzEnZj/ibFhp7bDRXS2YgXPYWRSjC55cL/GJdqytNVQdICjA1k3cRlaf/AzA9G
	 dlq1QDUfwcGzy81oyzkGYIz5tdwKYBEVrShJLsTAXGfHMveu+8vtEvmKCEgXKIgx6+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RupHeoTX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.2
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012002.outbound.protection.outlook.com [52.101.66.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFF4606A327
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 11:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AFF4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RupHeoTX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zDefkOO2Rtynkfe6slU1C0YNPeXDku+0yFKQ+J7Abz5gH1NJUbMUNneZ41MvhfX/bCsyNeS8wIrM2ZAromzIL4q415G/QxNyGCmfl0YR6le9VtE7vn04dAaMRaV3EOq+6S5PQJeqz7ESaTE0AvbWUrGrlDZFrwSVrnvGCMse4/5pPyfYlhr/vPkVRT2Yt2eb5qDYUYufHnC4/owmIJsrykhsbNYH4QYodrTY3NK5MJFOUZ82O2Zq3bwk7T1q/s3gljdm5OoFa9DRbYxYfQNWfbtNtB6rNidQ01IBFHDZapqo1lnXVjVgsaxsfLSCCgFOc/kBNtZKBbxFgU4KhZqNTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FOphlBYSihmy67bJIMqs08AzJH3HQOsUAJOLoLH08AY=;
 b=kC4f2MUbj2L9+wiihGqczS05lJVmYvxy+lXzhB5gZ9KDixPZndvmRm2OqouCb55+dzmJVcoj9sCF53gx7aYZYQ9u2jeDDautkKuhUlt8zUh7YIatEJ4w8WLuoVkGuFhI2mTPQUcRBKbJ5ynnaoZKpNyONP10nt9UA5aWghvYqkHmNdblDKW+rkDZoPAi4i2V2xt16PlBcQd3EFbbZNX7KXnDS3MOCs84EkBkamlcqv2YJtsuMKbn2DcXcgEKUPEw2U01zUnQa7t1T0fthornwMSB4ywapOVF221LWNl6zOXr1yMSDncJOsV2p8eD+cg0/y0jSJTrV1t2d9TQQUd39g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FOphlBYSihmy67bJIMqs08AzJH3HQOsUAJOLoLH08AY=;
 b=RupHeoTXtBds6FGye6ko+x2RsS56kVrtoWZcuO8kvcASi7x05jbdYVVxehk+0fizDd1yyOQklU5s/bJCn/2Ei5LD3M4bVL7+aZTd9gjXu01bhDVX0r46sCOR63+XfYlDRE2IU8hJxVJQkc4X4M1kJaimUpO4iQqzhYX5v3UB7X6P1UwA2XwmGI3mofQdscucGW/DEFTQrHcOAeq90rJnN61/SoAoXmiBt18vINMs4ihmepkeC1K/YLTyNOS2R9/Q/9muyL4WuY9M5fW8TIz68Py7uBgwOx/wruyplqJ9daEfSGAS5XWSUnKf3SU3DX5upvr7GmSXysFaxo9+1PYPaQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16) by VI1PR04MB9907.eurprd04.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 11:48:29 +0000
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de]) by AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:48:28 +0000
Message-ID: <cc8222c8-91da-4c81-bc66-a1d9640fcbd2@oss.nxp.com>
Date: Thu, 10 Dec 2026 13:48:26 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] irqchip: Add NXP S32N79 MRU MSI controller driver
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Frank Li <Frank.Li@nxp.com>, Conor Dooley <conor+dt@kernel.org>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, imx@lists.linux.dev,
 devicetree@vger.kernel.org, NXP S32 Linux Team <s32@nxp.com>,
 linux-kernel@vger.kernel.org, Fabio Estevam <festevam@gmail.com>,
 Radu Rendec <radu@rendec.net>, linux-arm-kernel@lists.infradead.org,
 echanude@redhat.com, clizzi@redhat.com, aruizrui@redhat.com,
 eballetb@redhat.com
References: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
 <20261204-b4-s32n79-mru-msi-v1-2-e66f9b0dfa79@oss.nxp.com>
 <axL9o70N2XhDqkgo@SMW015318>
Content-Language: en-GB
From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
In-Reply-To: <axL9o70N2XhDqkgo@SMW015318>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM0PR02CA0151.eurprd02.prod.outlook.com
 (2603:10a6:20b:28d::18) To AMBPR04MB021426.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR04MB021426:EE_|VI1PR04MB9907:EE_
X-MS-PublicTrafficType: Email
client-request-id: 812fa1f6-aee4-45a6-860c-ba3d52faad48
request-id: fe6a6668-9db3-4994-ee5e-08df56b381b8
X-MS-Office365-Filtering-Correlation-Id: fe6a6668-9db3-4994-ee5e-08df56b381b8
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|19092799006|366016|23010399003|22082099003|18002099003|261022105027099003|261028144727099003|261102130727099003|261022075727099003|261009223027099003|10067099003|261021121427099003|261102123227099003|261022113327099003|261026140227099003|261026121527099003|11063799006|56012099006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
 nQ0fKvecbi36NDtaiPvLaA/2vaResJvtp2iqbfFiJBRhT53acoIFZUhQeB1NG55fvM4lgJGPyyVltE6K+z8E2UaHLgiEHqcna71G/n5jBW4VLyrqPWDN/E/CvNoQVhTNSAV/86JQRv/yzpA6Z6KAlbFuXGSGM7jUqtsoxuWzmwU2ebiEttiLvEWIr8wiAmg57BHd9z/rsGgC+2MMYg7hNed6c2+YfVSH+ClIoisHI2SZu4hOWu8zYd8f34xuIarrBbjAuidVqItTXK6gQgvCH1D96SmTue8O4yKUIFPbV8neVHDzgTUtd98j1hJvqsiJQsJRO+R9WtbuABrnXu1jZrM//vKK1ugyeWsR/TC+azpHfMqzuqaP0Uf0C2+BlZCzFOiLQqCiZtz3fH3vQScQWrNJ77PIfm753rj9VKNeblkze8Mte41j0D8O6H9+qNd5len15GzFKTbsJG9xaviJnR7UOjuxdNwGOp7IXy6OwnIPkl35Cl/bzeqnGk/ApyFGQla6Fyfn5ZEBdv2+Kk7itV2KnoJZNXSUGXkbGNXWToRwyFMVhx8912/vrJ+sDDiGCKsjb6Q4h/ofnzrKR1qQand7dLXLjaA+bZ3ZX+zmgttPl7AOnKJ67rZKdgRb73vI4Bj8DMu5nDqMBVTaWHBWM2A0csDC0s3IzNbTEBfUDTg=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(19092799006)(366016)(23010399003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261102130727099003)(261022075727099003)(261009223027099003)(10067099003)(261021121427099003)(261102123227099003)(261022113327099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?My85Zzk3c05ucFVlVlBNUzROTU4yZXZOYjh2RmV5TWpVdHUrMHhwazB6cHlN?=
 =?utf-8?B?L0RTQmVzaWlDWkRBalBFUTcraWZGeEhFM1Z0MEcrY3dOY0ZwME9aeEY4ZlBq?=
 =?utf-8?B?VDBXRHNTTVRBVUdoTVUzZXpEc0ZhNlluQ3lhQkxVZXU0VUpmSzd1SGdsaDBz?=
 =?utf-8?B?anlZR1RjcUZnZE1Sa01GQW9yZ0ZwL1BNd0x3L1VUZVhRc25MTDZhYWVwcy9X?=
 =?utf-8?B?QUsyMXFSaXF4V0dwa3Q0cHFPTjZsdytoUXFpTC9yeGx0Tk54Y2lHQXdNVnNL?=
 =?utf-8?B?VkZxdmsvK1c2VDdUcWRiZG1BS3Q3MDRsbEdwUkNiblQyYm42U2FtUVdrSmEv?=
 =?utf-8?B?QUpWU0tILzdLUHpUTjBaaUJXQ0VYUTNlSjJLaDMyOWRyaVFMQ1JMUHo2YmRi?=
 =?utf-8?B?SkhIUExDejdLYWdNc3pQVG4rT1Ftc2MxMmJQNDJnYUVRVzhieHh5dyt1bk1R?=
 =?utf-8?B?bjA1Nk1RR1pqK1Y0R00vaFpjOXJlUjN6QlVDaHZsZUo4TEZzNUlYdlV6SWRW?=
 =?utf-8?B?QWw4YlZEMlN0UktjdGlFczJDZElzVnUxaExleFBhcFVRZlFNRUNacldqU2FK?=
 =?utf-8?B?U0dQaVFsdVYwelBablV6VXNzMVVUZyt3Y1dFU3lJY0ZBc204d2Y1eEUyRUtp?=
 =?utf-8?B?TFV5Z05KbDhpNTU5cnZyU1phRytPS2NiWVhLeU1iZmluendvOExGZkFoL3ps?=
 =?utf-8?B?RTcxVm5DZ1M3V0NxcWdWMnJEYmJVZXhhRnRzYXdXQ3h5TkhKdEJFZndvZWY4?=
 =?utf-8?B?WW5hcEt6QVpWUUpDZFZxZ3BqY25udzU3b1R4WDBxQU1IdU9xM0k0SEoxL2E5?=
 =?utf-8?B?em5rSzhEL1BUS3hsVU92WkQrVDNwc2l5N3lkTHFjTk1wekhzK0s3QTBuSklz?=
 =?utf-8?B?WWxrQUl1SDBIZGl1T09XMGFaT2l2ZTdlWTFpbUMxaFkxdG5EK2w5VUJkSnFO?=
 =?utf-8?B?T1FhRHBhRzVVN3NJaEluTUFlcGIrS2pOVXRnTkZ2bzRGMFRyRGhhOGYzdHFN?=
 =?utf-8?B?VjRxOUJBUS8wYXR1OWdqSVdTMFhmNi83WFpTVzZOOTB1NkhOVnVLRTd3OVdz?=
 =?utf-8?B?VFlrbDUwenFud2dxeC9INGthYmNXZm1odmgzVlpuN1ZmbkhWdm8zWmphdWxK?=
 =?utf-8?B?dGZ2VHNsRUVLbitkU1NGOFVaTktzbnpkMDUwTC9Cc2tJaVMxWWQyakdLWlJ3?=
 =?utf-8?B?Yld2Vk5JWFJTYmtNRGRSZmhyMkZESWRBWldBVmlpVWVpUlg1V0VHb3lDV0c3?=
 =?utf-8?B?bmh6c0N3WXNBRnFYQzk4TldKcURhYmRCbkZzZ294RUdLUmpsNllsUjNYUFJz?=
 =?utf-8?B?OEhrMzA4UUZRWW92V0l3SGlTWmlVTURjNUpwV0NxRnZIWFlaSmtaVE1PMXZS?=
 =?utf-8?B?WlFnMHlKQUtQaDJUTEZ4TVdkTEhJVGs4T0JaZmhsdkt5elNpdE9mWTNLN05p?=
 =?utf-8?B?NC9obk1jUjJJUGNMS0xpWWNXQmFVb2JVckVzQVh2ZWYrS1N5Mzl3alFMUzlK?=
 =?utf-8?B?dnREWEhTcmd3bE0wc1ZVeG5Bb0JHM1VXRFlkTS9ZRFR6Um0zaXRVaVpBZ2hP?=
 =?utf-8?B?WEk3QWtyYTB4U3N2VUZvcE1kUEdNWldMNXBiMHdINFQwdjN1a3pmSkY2U2lL?=
 =?utf-8?B?ZFBMUFdUbEhGYXpWTCtoUk84QktxczE0eVU5TmdXeVVDWDFuSmJ0Q0MvcHpx?=
 =?utf-8?B?NnVTZlhLQXNTTUN4NFVMSGx2RjJ5RE1MOEdDbEl2QUlrSlkxL3FwVjdyOEVB?=
 =?utf-8?B?NVFjaERFY3pXbXgvNnFMNjhxV3VHcEhXK0Z2M0JTbzJ3NmVSTU00Yi9MOTVj?=
 =?utf-8?B?UE5sVDNRWGtabDVkVTE3NWd6K29lcmIxSitVRUFOd3hHbWVJWlZhZnRIMEYv?=
 =?utf-8?B?Z2FtaVprRlpCQXZJblRpNnlyVjZtOFRZOVpvR1ZKWS9aNXlabVEvbVpiL2NY?=
 =?utf-8?B?bzloVlQ2azd0a094akpOTmNhNGdwVEcvSThqQmZpME5lSm5XN3VlaDJxYlp1?=
 =?utf-8?B?bkRUWHdReGFBUzRlSDhsVTd0T1hCWlgwdG9tRU9seGJFb0ZTeW9HQWt6NGgr?=
 =?utf-8?B?YUN5S2RTUFV4aURWZmFSVlRYa3Ntd0FHTFJQNTFLNmZsM3VKbmEyY05sNUV3?=
 =?utf-8?B?WDhMc2xheGN0MTBkbWd4dklVRE03WVpNVFIzMHhDbTl6RXg0cnJkRlluL1JS?=
 =?utf-8?B?ZmU0a20vUTBPQ1g1STY5WEJVRVlxN3ZBZ1lBVUpaUkZjcVNlTkp1OWJKaW50?=
 =?utf-8?B?bkt5aEZtczVTU01tZnRiR0NvdWx3V0VveXJWNEFobHJzTEZWYUlRL3ppWkd6?=
 =?utf-8?B?MGVoTENZRjlSR0NNMEV2czhLemN4QVB2T0xJNGpKaS90MmNaQ0pKOU5YREFR?=
 =?utf-8?Q?ui7F8kzDmYJAujd4=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe6a6668-9db3-4994-ee5e-08df56b381b8
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB021426.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:48:28.6355
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MoAZhrlWK5UQQwCGNC0btYrKkk8EbGE6RbSSSymIOjKaV6vy87xJgEbcc7oQ43YBrHuZsgyWgK/KdV7q5WhIIF5+61ucyjRHxZGmfG+w6dk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB9907

On 12/4/2026 7:51 PM, Frank Li wrote:
> On Fri, Dec 04, 2026 at 02:56:47PM +0200, Ghennadi Procopciuc via B4 Relay wrote:
>> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>>
>> On S32N79, a hardware erratum prevents the MSI writes of the integrated
>> NETC endpoints from being translated by the GIC ITS. Add a driver that
>> uses the Message Receive Unit (MRU) blocks as the MSI controller for
>> these endpoints instead.
>>
>> Each MRU has three channels. A write to the first mailbox of a channel
>> sets its status bit and raises the channel interrupt, and the channel
>> interrupts of an MRU are ORed into one GIC SPI. A chained handler reads
>> the status of the channels, clears it and dispatches the vector of every
>> channel with a pending message. The status is cleared before the
>> dispatch, because the vector may run later on another CPU.
>>
>> Each vector gets a channel of its own. The channels sit in separate
>> 64 KiB pages, so PCI functions that are isolated by the IOMMU cannot
>> write to each other's mailboxes. The channels of all the MRUs are handed
>> out channel index first, so consecutive vectors land on different MRUs
>> and do not share an SPI.
>>
>> Since the channels of an MRU share one SPI, per-vector affinity uses the
>> interrupt redirection for demultiplexed interrupts: if the SPI is taken
>> on a CPU outside the affinity mask of a vector, the vector handler runs
>> from irq_work on a CPU that is in the mask. The SPIs of the MRUs are
>> spread over the online CPUs at probe.
>>
>> When the endpoint sits behind an IOMMU, the mailbox page is mapped with
>> iommu_dma_prepare_msi(). That helper is not exported, so the driver can
>> only be built in. It is enabled by default on ARCH_S32, because the NETC
>> endpoints have no working MSI parent without it.
>>
>> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>> ---
>>  drivers/irqchip/Kconfig       |  21 +++
>>  drivers/irqchip/Makefile      |   1 +
>>  drivers/irqchip/irq-mru-msi.c | 402 ++++++++++++++++++++++++++++++++++++++++++
>>  3 files changed, 424 insertions(+)
>>
>> diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
>> index 136bab41f801..b80243d09791 100644
>> --- a/drivers/irqchip/Kconfig
>> +++ b/drivers/irqchip/Kconfig
>> @@ -852,4 +852,25 @@ config IRQCHIP_XILINX_SMMU_CSR
>>           ZynqMP-class platforms where a vendor CSR block mediates SMMU
>>           interrupts.
>>
>> +config NXP_MRU_MSI
>> +       bool "NXP S32N79 MRU MSI controller"
>> +       depends on ARCH_S32 || COMPILE_TEST
>> +       depends on OF && PCI_MSI
>> +       default ARCH_S32
>> +       select GENERIC_IRQ_EFFECTIVE_AFF_MASK if SMP
>> +       select IRQ_DOMAIN_HIERARCHY
>> +       select IRQ_MSI_IOMMU
>> +       select IRQ_MSI_LIB
>> +       help
>> +         Support for the Message Receive Unit (MRU) block of the NXP S32N79
>> +         used as an MSI and MSI-X controller. The mailboxes of the MRU
>> +         instances are the targets of the MSI writes of PCI devices, and
>> +         the channel interrupts are forwarded to the GIC as SPIs.
>> +
>> +         The integrated NETC endpoints of the S32N79 need it, because
>> +         their MSI writes do not reach the GIC ITS.
>> +
>> +         This driver cannot be built as a module because the IOMMU MSI
>> +         mapping helper it calls is not exported.
>> +
>>  endmenu
>> diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
>> index 16a5fd126c9a..379781d3e2b3 100644
>> --- a/drivers/irqchip/Makefile
>> +++ b/drivers/irqchip/Makefile
>> @@ -136,3 +136,4 @@ obj-$(CONFIG_MCHP_EIC)                      += irq-mchp-eic.o
>>  obj-$(CONFIG_SOPHGO_SG2042_MSI)                += irq-sg2042-msi.o
>>  obj-$(CONFIG_SUNPLUS_SP7021_INTC)      += irq-sp7021-intc.o
>>  obj-$(CONFIG_IRQCHIP_XILINX_SMMU_CSR)  += irq-xilinx-smmu-csr.o
>> +obj-$(CONFIG_NXP_MRU_MSI)              += irq-mru-msi.o
>> diff --git a/drivers/irqchip/irq-mru-msi.c b/drivers/irqchip/irq-mru-msi.c
>> new file mode 100644
>> index 000000000000..13d184b2ca2c
>> --- /dev/null
>> +++ b/drivers/irqchip/irq-mru-msi.c
>> @@ -0,0 +1,402 @@
>> +// SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause
>> +/*
>> + * Copyright 2025 NXP
>> + *
>> + * This driver exposes a set of Message Receive Units (MRUs) as an MSI
>> + * controller. Each MRU is organized into multiple channels, and each channel
>> + * contains a mailbox. A write to the first mailbox of a channel raises the
>> + * interrupt of that channel.
>> + *
>> + * The channel interrupts of an MRU are ORed into a single SPI, which a chained
>> + * handler demultiplexes. All the channels of all the MRUs are tracked in one
>> + * bitmap, ordered by channel index first:
>> + *
>> + *                ----------------||---------------||-----------------
>> + * Bitmap bits    | 0 | 1 | 2 | 3 || 4 | 5 | 6 | 7 || 8 | 9 | 10 | 11 |
>> + *                ----------------||---------------||-----------------
>> + * MRU Index        0   1   2   3 || 0   1   2   3 || 0   1    2    3
>> + * Channel index    0   0   0   0 || 1   1   1   1 || 2   2    2    2
>> + *
>> + * Assumptions for the example above:
>> + *  - Number of MRUs: 4
>> + *  - Number of channels per MRU: 3
>> + *
>> + * The channels are handed out in bitmap order, so consecutive vectors land on
>> + * different MRUs and therefore on different SPIs. The redirection only moves
>> + * the vector handler to a CPU in its affinity mask: the SPI is still taken and
>> + * demultiplexed on the CPU it is routed to. Spreading the vectors over the
>> + * SPIs keeps that work from piling up on a single CPU.
>> + */
> 
> Add empty line here.
> 
>> +#include <linux/bitmap.h>
>> +#include <linux/bits.h>
>> +#include <linux/cpumask.h>
>> +#include <linux/device.h>
>> +#include <linux/interrupt.h>
>> +#include <linux/io.h>
>> +#include <linux/iommu.h>
>> +#include <linux/irq.h>
>> +#include <linux/irqchip/chained_irq.h>
>> +#include <linux/irqchip/irq-msi-lib.h>
>> +#include <linux/irqdesc.h>
>> +#include <linux/irqdomain.h>
>> +#include <linux/lockdep.h>
>> +#include <linux/msi.h>
>> +#include <linux/numa.h>
>> +#include <linux/of.h>
>> +#include <linux/platform_device.h>
>> +#include <linux/sizes.h>
>> +
>> +#define MRU_CHANS_PER_MRU      3
>> +
>> +/* Each channel has a 16 byte block of control registers. */
>> +#define MRU_CH_STRIDE          0x10
>> +#define MRU_CH_CFG0            0x0
>> +#define MRU_CH_MBSTAT          0x8
>> +
>> +#define MRU_CFG0_CHE           BIT(0)
>> +#define MRU_CFG0_CHR           BIT(1)
>> +#define MRU_CFG0_IE            BIT(2)
>> +#define MRU_CFG0_MBE0          BIT(16)
>> +
>> +#define MRU_MBSTAT_MBS0                BIT(16)
>> +
>> +/*
>> + * The first 64 KiB page holds the channel controls. The mailboxes of channel n
>> + * start at the page n + 1.
>> + */
>> +#define MRU_PAGE_SIZE          SZ_64K
>> +#define MRU_REGION_SIZE                ((MRU_CHANS_PER_MRU + 1) * MRU_PAGE_SIZE)
>> +
>> +struct mru_msi;
>> +
>> +struct mru {
>> +       struct mru_msi *priv;
>> +       void __iomem *base;
>> +       phys_addr_t addr;
>> +       unsigned int index;
>> +       int irq;
>> +};
>> +
>> +struct mru_msi {
>> +       struct irq_domain *domain;
>> +       unsigned long *chans_bitmap;
>> +       struct device *dev;
>> +       struct mru *mrus;
>> +       unsigned int nmrus;
>> +       unsigned int nchans;
>> +};
>> +
>> +static unsigned int mru_pos2mru(const struct mru_msi *priv, unsigned int pos)
>> +{
>> +       return pos % priv->nmrus;
>> +}
>> +
>> +static unsigned int mru_pos2chan(const struct mru_msi *priv, unsigned int pos)
>> +{
>> +       return pos / priv->nmrus;
>> +}
>> +
>> +static unsigned int mru_mru2pos(const struct mru_msi *priv, unsigned int mru,
>> +                               unsigned int chan)
>> +{
>> +       return chan * priv->nmrus + mru;
>> +}
>> +
>> +static void __iomem *mru_chan_base(const struct mru_msi *priv,
>> +                                  unsigned int pos)
>> +{
>> +       const struct mru *mru = &priv->mrus[mru_pos2mru(priv, pos)];
>> +
>> +       return mru->base + mru_pos2chan(priv, pos) * MRU_CH_STRIDE;
>> +}
>> +
>> +static phys_addr_t mru_mailbox_phys(const struct mru_msi *priv,
>> +                                   unsigned int pos)
>> +{
>> +       const struct mru *mru = &priv->mrus[mru_pos2mru(priv, pos)];
>> +
>> +       return mru->addr + (mru_pos2chan(priv, pos) + 1) * MRU_PAGE_SIZE;
>> +}
>> +
>> +/*
>> + * The channel registers ignore writes while CHE is clear, so CHE has to be set
>> + * by a write of its own before the other bits can be changed. Only CHE and
>> + * CHR are writable while CHE is clear.
>> + */
>> +static void mru_chan_enable(void __iomem *chan)
>> +{
>> +       u32 cfg0 = readl(chan + MRU_CH_CFG0);
>> +
>> +       cfg0 |= MRU_CFG0_CHE;
>> +       writel(cfg0, chan + MRU_CH_CFG0);
>> +
>> +       /*
>> +        * Only mailbox 0 is enabled. The mailboxes of a channel sit in one
>> +        * IOMMU page, so a device that may write one of them may write all
>> +        * of them. Every vector therefore gets a channel of its own.
>> +        */
>> +       cfg0 |= MRU_CFG0_MBE0;
>> +       writel(cfg0, chan + MRU_CH_CFG0);
>> +
>> +       /*
>> +        * A message left from before the channel was disabled would raise the
>> +        * interrupt as soon as IE is set.
>> +        */
>> +       writel(MRU_MBSTAT_MBS0, chan + MRU_CH_MBSTAT);
>> +
>> +       cfg0 |= MRU_CFG0_IE;
>> +       writel(cfg0, chan + MRU_CH_CFG0);
>> +}
>> +
>> +static void mru_chan_disable(void __iomem *chan)
>> +{
>> +       u32 cfg0 = readl(chan + MRU_CH_CFG0);
>> +
>> +       cfg0 &= ~MRU_CFG0_IE;
>> +       writel(cfg0, chan + MRU_CH_CFG0);
>> +
>> +       cfg0 &= ~MRU_CFG0_MBE0;
>> +       writel(cfg0, chan + MRU_CH_CFG0);
>> +
>> +       cfg0 &= ~MRU_CFG0_CHE;
>> +       writel(cfg0, chan + MRU_CH_CFG0);
>> +}
>> +
>> +/*
>> + * The chained handler clears the status of the channel before it dispatches
>> + * the vector. The vector can run later on another CPU, and by then the next
>> + * message must be able to raise the SPI again. The flow handler of the device
>> + * domain still needs an irq_ack() to call.
>> + */
>> +static void mru_msi_irq_ack(struct irq_data *d)
>> +{
>> +}
>> +
>> +static void mru_msi_compose_msg(struct irq_data *d, struct msi_msg *msg)
>> +{
>> +       struct mru_msi *priv = irq_data_get_irq_chip_data(d);
>> +
>> +       msi_msg_set_addr(irq_data_get_msi_desc(d), msg,
>> +                        mru_mailbox_phys(priv, d->hwirq));
>> +       msg->data = 0;
>> +}
>> +
>> +static const struct irq_chip mru_msi_parent_chip = {
>> +       .name                   = "MRU",
>> +       .irq_ack                = mru_msi_irq_ack,
>> +       .irq_compose_msi_msg    = mru_msi_compose_msg,
>> +#ifdef CONFIG_SMP
>> +       .irq_set_affinity       = irq_chip_redirect_set_affinity,
>> +#endif
>> +};
>> +
>> +static int mru_msi_domain_alloc(struct irq_domain *domain, unsigned int virq,
>> +                               unsigned int nr_irqs, void *args)
>> +{
>> +       struct mru_msi *priv = domain->host_data;
>> +       msi_alloc_info_t *info = args;
>> +       unsigned int pos;
>> +       int ret;
>> +
>> +       lockdep_assert_held(&domain->root->mutex);
>> +
>> +       if (WARN_ON_ONCE(nr_irqs != 1))
>> +               return -EINVAL;
>> +
>> +       pos = find_first_zero_bit(priv->chans_bitmap, priv->nchans);
>> +       if (pos >= priv->nchans)
>> +               return -ENOSPC;
>> +
>> +       ret = iommu_dma_prepare_msi(info->desc, mru_mailbox_phys(priv, pos));
>> +       if (ret)
>> +               return ret;
>> +
>> +       __set_bit(pos, priv->chans_bitmap);
>> +
>> +       irq_domain_set_info(domain, virq, pos, &mru_msi_parent_chip, priv,
>> +                           handle_edge_irq, NULL, NULL);
>> +
>> +       mru_chan_enable(mru_chan_base(priv, pos));
>> +
>> +       return 0;
>> +}
>> +
>> +static void mru_msi_domain_free(struct irq_domain *domain, unsigned int virq,
>> +                               unsigned int nr_irqs)
>> +{
>> +       struct irq_data *d = irq_domain_get_irq_data(domain, virq);
>> +       struct mru_msi *priv = domain->host_data;
>> +
>> +       lockdep_assert_held(&domain->root->mutex);
>> +
>> +       mru_chan_disable(mru_chan_base(priv, d->hwirq));
>> +       __clear_bit(d->hwirq, priv->chans_bitmap);
>> +}
>> +
>> +static const struct irq_domain_ops mru_msi_domain_ops = {
>> +       .select = msi_lib_irq_domain_select,
>> +       .alloc  = mru_msi_domain_alloc,
>> +       .free   = mru_msi_domain_free,
>> +};
>> +
>> +#define MRU_MSI_FLAGS_REQUIRED (MSI_FLAG_USE_DEF_DOM_OPS |     \
>> +                                MSI_FLAG_USE_DEF_CHIP_OPS)
>> +
>> +#define MRU_MSI_FLAGS_SUPPORTED        (MSI_GENERIC_FLAGS_MASK |       \
>> +                                MSI_FLAG_PCI_MSIX)
>> +
>> +static const struct msi_parent_ops mru_msi_parent_ops = {
>> +       .required_flags         = MRU_MSI_FLAGS_REQUIRED,
>> +       .supported_flags        = MRU_MSI_FLAGS_SUPPORTED,
>> +       .chip_flags             = MSI_CHIP_FLAG_SET_ACK,
>> +       .bus_select_token       = DOMAIN_BUS_NEXUS,
>> +       .bus_select_mask        = MATCH_PCI_MSI,
>> +       .prefix                 = "MRU-",
>> +       .init_dev_msi_info      = msi_lib_init_dev_msi_info,
>> +};
>> +
>> +static void mru_msi_irq_handler(struct irq_desc *desc)
>> +{
>> +       struct mru *mru = irq_desc_get_handler_data(desc);
>> +       struct irq_chip *chip = irq_desc_get_chip(desc);
>> +       struct mru_msi *priv = mru->priv;
>> +       unsigned int chan, pos;
>> +
>> +       chained_irq_enter(chip, desc);
>> +
>> +       for (chan = 0; chan < MRU_CHANS_PER_MRU; chan++) {
>> +               void __iomem *mbstat = mru->base + chan * MRU_CH_STRIDE +
>> +                                      MRU_CH_MBSTAT;
>> +
>> +               if (!(readl(mbstat) & MRU_MBSTAT_MBS0))
>> +                       continue;
>> +
>> +               writel(MRU_MBSTAT_MBS0, mbstat);
>> +
>> +               pos = mru_mru2pos(priv, mru->index, chan);
>> +               if (!generic_handle_demux_domain_irq(priv->domain, pos))
>> +                       dev_err_ratelimited(priv->dev,
>> +                                           "unexpected message on MRU%u channel %u\n",
>> +                                           mru->index, chan);
>> +       }
>> +
>> +       chained_irq_exit(chip, desc);
>> +}
>> +
>> +static int mru_msi_create_domain(struct mru_msi *priv)
>> +{
>> +       struct irq_domain_info info = {
>> +               .fwnode         = dev_fwnode(priv->dev),
>> +               .size           = priv->nchans,
>> +               .ops            = &mru_msi_domain_ops,
>> +               .host_data      = priv,
>> +       };
>> +
>> +       priv->domain = msi_create_parent_irq_domain(&info, &mru_msi_parent_ops);
>> +       if (!priv->domain)
>> +               return dev_err_probe(priv->dev, -ENOMEM,
>> +                                    "failed to create the MSI parent domain\n");
>> +
>> +       return 0;
>> +}
>> +
>> +static int mru_msi_probe(struct platform_device *pdev)
>> +{
>> +       struct device *dev = &pdev->dev;
>> +       struct mru_msi *priv;
>> +       struct resource *res;
>> +       unsigned int i, chan;
>> +       int ret;
>> +
>> +       priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
> 
> Now have devm_kzalloc_obj()
> 
> 
>> +       if (!priv)
>> +               return -ENOMEM;
>> +
>> +       priv->dev = dev;
>> +
>> +       while (platform_get_resource(pdev, IORESOURCE_MEM, priv->nmrus))
>> +               priv->nmrus++;
>> +
>> +       if (!priv->nmrus)
>> +               return dev_err_probe(dev, -EINVAL, "no MRU register space\n");
>> +
>> +       priv->nchans = priv->nmrus * MRU_CHANS_PER_MRU;
>> +
>> +       priv->mrus = devm_kcalloc(dev, priv->nmrus, sizeof(*priv->mrus),
>> +                                 GFP_KERNEL);
> 
> devm_kzalloc_objs()
> 
> Frank

Hi Frank,

Thank you for the review!

I'll address all findings in v2 of the patch series.
Regards,
Ghennadi
