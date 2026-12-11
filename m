Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017157;
	b=2wJ7sUCUv0Gy8uxPpA9BcuAE6N0xcgRzXxLWa0yAgYBrH+tRNZo5TcfR88SMhhQegD81
	 X0hap+s5oR1dryNmgh6fjEBYwkLXDviPjwquUgkmEEbFerAaqALOz9jZN0wbBfFL2zJLf
	 CJm3uxf7TDuRpDQWsDds9Isy/v5vR4lhNO0H4IVH6Kwkzoboa25TJM12o8YtaB7zQ3suV
	 ZM6ML/Kx2Bn6Yk0GqZWxszZ1htXshRsKtusYj4dfkUt7XigJFZisqJuML+zAy+O6uKKTl
	 L/1LS7d38iQh1+SPYQE1tzzUuZqlXZcP8DNgN1U/3UWFLd3Ilz6hqXz40NDvLCTRLrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017157;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=r/KVJQth8hnVxo+pHNAUAH6uCnk5czzCzwONtLhE3+Q=;
	b=yKHRMicv/uyfcfK0MmD7eVP9efZC/1oG32UxTy27TSeidif/gVzsuhPyku+QD2iB8T5D
	 eVFHiaq/I3UUnrx4zq+rdR6vCb1OEakV+bEfraVVJvi8WOC0KfKE4j34FsxJOM9ZYDg0k
	 dKfL9VECmTbxlCiJrxaFnMuYDLt5ModN3Psgzfce254y5OtmFlJYQO+gBsDsRLsieCLnw
	 RY55xKEIzB9kI++MvK2fzoSLNlmEhu47RsVbymLsUo8oSTuUefr1+Btfvc4atetyNvOE+
	 WkIkcqXTJkSHwA1M/xsCO1cOTXogbCAdvYtEMJyhrBFlvl85QCy+/JFKwRMhBD+B3qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=n6JLsZTd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.65
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012065.outbound.protection.outlook.com [52.101.66.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB15606A31A
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 19:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=n6JLsZTd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XnvkIxh9zsbjIozU+gj5/8n5/Mst4GstUJ8s8JB/fsP7WlNqzidrbjPriVn4x7NU05PbKEOiLdY/j8bqjjEvu9wp02IdrEPM//XrC+hx4fJXAgZNTAL+0F7yTgdAOJUDA2plfALGUdZu/k4KpnQ1vxGHO5bJnMXJ+9hCfwgjzaeW+H07UqGeDCqSi6SGkO9fEXFRr938Qej0WmxNiiI8XC800YOm8bapquTuIYJ1EWgC+r8soDXe5tO7u2OKpo0hM720Rxi1fFP87yN92SKzhIg0Hcas2h9toVzcoZa7HQjQnRyj0fhhbSl3qaKEfVyZOVCPKyny+XJbpXyror4XBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r/KVJQth8hnVxo+pHNAUAH6uCnk5czzCzwONtLhE3+Q=;
 b=WeBTgVhd/eG8lsC+fCiS0kLK8amWR1S1Jly+AC9VPFwhe5IbWBZs+IEl37hD/1tvreSHgQae8yaFqtV7wB+zdmDEJXbWLzYxYhbe4v5U2emVhpfyTPDVcJCdMrd832NjEgszZOmUcHrGPkkHk4r8YNzQOnWti6Zdn7kxXMKDaa76A33+c49oFME5BsJb1f6odEh7bzw7u8FWPlqRHthHqlX0zmn/55qQWNTeHOW/H/hZZRYFArEpUBGirarSP+Cdt7K0R6TovEvsN5JQN9vfa8j2VrFBKAirKsIyenHeoDIKbQ2CZZxjlkIiEmFFv3/AugDVH5SF5FP/safgVd3zGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r/KVJQth8hnVxo+pHNAUAH6uCnk5czzCzwONtLhE3+Q=;
 b=n6JLsZTdP4mV/swNJEqJZHnuQHWJG+qo/LhM0BGKovmPbkSrRDzczOpokGtLvDKYvuPFnDti4rzah80V3iK77DV/N+Mce1BbbdECBAJV6rXpd8qumA8oAcHRFqAxwwZEw56WG2zeTF8zelQjvoAYVMNJWHhc2D7T4aL2KknszHhF/EUU8k8wUgcC+DmbY5vIAr09NRl8n5H+vdbq+ysAQEUuAgqFjxAk+CLx2PqPbyY8X1+hlmzGIoWwLbRvYh7aepeWvbGUqT0T5N69RQDCoMuDJ7hTceYU4b9sarlUdvFiy13CWCUx0mhrA5kHPU8QgPRZ+2Fyafk3LFFXeGIZ4w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA4PR04MB7984.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 19:25:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 19:25:53 +0000
Date: Fri, 11 Dec 2026 13:25:46 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Frank.Li@nxp.com, gary.bisson@boundarydevices.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY
 addresses
Message-ID: <axxOOgt85PIwkN9n@SMW015318>
References: <20261211155536.916824-1-festevam@gmail.com>
 <axw0mJn6rK93onna@SMW015318>
 <CAOMZO5Cfsbj5YvSMNoaGxV0LnXJpan+iOPrzwn2vQeWVX2xSog@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOMZO5Cfsbj5YvSMNoaGxV0LnXJpan+iOPrzwn2vQeWVX2xSog@mail.gmail.com>
X-ClientProxiedBy: CPH0EPF000005E1.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::628) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA4PR04MB7984:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2b475dba-6953-4194-8a79-5831c4eb3da2
request-id: 87342371-9059-40f7-3596-08df57bc92a2
X-MS-Office365-Filtering-Correlation-Id: 87342371-9059-40f7-3596-08df57bc92a2
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|19092799006|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261022075727099003|261009223027099003|261021121427099003|56012099006|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Xk2HlAMZpt7l3J+VjsWqYbSi/6/+08OpTDcxgZo2wojv4guehNuAFWhGbEo2vCmel6Ld1FneynMLPH6bRhbD6n1LTGlViUiHQSbs5L7mlrMPFACuqPqmwPfihIQVSMQlLaAXNm3DKev2fyCilDX56yzvPI5rfvPNDtegFx4yqgu4ZyY7RlDPSTo3NSdCLjKmyMRbIIqrkH1ht4+h2mx7P+ZuWryZj2fxXpXZo2IbSh99gd7sd9Z8E4gs4umvJFu0WenFIfV2oLfEY/8QeC0ZHNY7tbg+2ecENLTTnYi3oZvp5q7CXqty3O80HEFD4E4adpeES6Ry5xsl6SfI4+BDx3p9ChdaWIweAxIxGbIYFHCnLZPKRt/e15mFVdlaSNvMyUu9hM6Br8YWLsaPfSQ4s7llu4G+ZFdyhR7Oy3ox14ELamv42ezBeO8GvYPUDPZ85vDHhnJckA3chMU8NmJO3A+EE7XtLn6R/bpB11+xf/7+O38s2tcQBH2nG7ZsSwrRyauhtxB66TtLmr504FLBfICUlp6wMvT2VxEX/Ge8VwaCBMB/OnVbgia79SYhh7M4BN7ls7Kzfokciw2p6fIooPfCJF3SPK6QYHtbxLLonmaRK2A6at0VzErkA6wSxCgUeBAe+3YknxMmpj9fp6gpkuh6kQXkl/Wd0aRnMvthTZM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261022075727099003)(261009223027099003)(261021121427099003)(56012099006)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aWZJbGU3S3JjQWh6R0lwV3JWY3NhcmVkQjJSSkQwNmQ0UTFqYmUwamVZOHRO?=
 =?utf-8?B?djNwcE5VUjV0bnIrUGdVVWFpTURuZWJPeU44eDBReTMzWHd6cGQzZXpuWjFN?=
 =?utf-8?B?QTUwUER5ZWE5bHR5UUpwUklHRGdBUEhaN3hJWmc0ZVhUUE5oT0hzOC9IZVlM?=
 =?utf-8?B?ZlR2YmtRQ2RkQ2tCaHl2SCt5QTNaRlM1V3Q2OWFvZ0dpWENvVWxWQm5tWG9C?=
 =?utf-8?B?WWcyakNIQy9oMEJpWjhhWWNtRUMwdjVRSlpsZVdKR1AwTFdYaW1vSitzVTlH?=
 =?utf-8?B?d2pLQzZ5UXc2OTVkbkRyOVlmSDBwMFQ3NmV5endxVjUzV0JTOVp5SkVyempY?=
 =?utf-8?B?enRKL3IzNEZIdEdvSTdEOEdrWXdRaGlUT3JIVnZPeWtMd2dtdWtJY0lyK3Bp?=
 =?utf-8?B?YnZvcUpPUFQzYnZyVDM5bnVoWnR1bUxsM2NtcjhnR0x1cFJEQ2xTbzZrNDYz?=
 =?utf-8?B?L3Z1bnlCTjhwcFpWZU1TVERGRjVYM2EyTTJnLzhUMUZCQkM5Rlc1Z3A4Wk10?=
 =?utf-8?B?Zkp6bTZvRVVYeUIyWmNRQTUxdmVVUm9DTHJhRmN5NFNUQSs0dE1EVTd2UkFX?=
 =?utf-8?B?M2NjM3l6OWRNT3BiOUd3dksvWFBVRmVuTWk2OG1TdVYwME95ZHJ2eW04Z3pO?=
 =?utf-8?B?ZHh1eGZ4U2ozR0pOaHpsbGVnaW5CREx2bjRzc3oyRk05Z2dZck9HL1JCKytC?=
 =?utf-8?B?U1F0R3BNbVVRR1hzeHFNcnhySWRDVDVlZ2RoT2hkd1h1cGRjckQrODZkSUp0?=
 =?utf-8?B?U3RmUm1FZFM2bUR3UitFM1JmVTk2ZVo2L0hpVTdja09WYU55UzA0S3dIMzBB?=
 =?utf-8?B?Q2pUaU02NnlxK0Q2UDhYc3NIeTk4NXJrNE94MzBvSlNjRXg5emRhcnVXeU4x?=
 =?utf-8?B?ejJkOHFEOTNURnc1UXF6TkVQVTdlU1RyVkpqRzFpVWlqWjkzOEJqM2FqUVNx?=
 =?utf-8?B?akpHajQzMS84a0o0WFIyazY5OHhLM0ZlUHpkeElGZUJqdlFLdE9hZXR2OGJC?=
 =?utf-8?B?di9iMXppMFU0OEVLc2Y0TDhBUG9VaDdiL2phMU1OdEdwYUVvcDdZTWhDWGts?=
 =?utf-8?B?SDl1OEpWU01hY21EbHlONHBBMXhZTjZ6UFFSVTJ2TW9nQThEL0pFSTZMRUwy?=
 =?utf-8?B?RXU2UE9KTDNhQnVDd1ZudUFZNjFNSkpTREN2WW1LMzJvczdmQ3NLWDZQTlpn?=
 =?utf-8?B?UHlkV1JJNkg1TlQ2QlRCZVJwQ2JWMytJU0ZOMWxIQ0pFVXJNeGlPSWVveldL?=
 =?utf-8?B?WjluV04yNFN3M0Z6cXozdnBMU2ttK3hjbkdZRndYT1k3UlRKM000VGdPc1Na?=
 =?utf-8?B?T0VkZGc4TWFianRhZGY5WmEvSFhaUjdTd2VkZzhpQ2F5SFg3STNRc0c1YnFS?=
 =?utf-8?B?T3N5d1IzTW9tK1ZIbWpWdDE1eEMzdFZOM3pReUNPMWNVcWNVamdLUExmd21J?=
 =?utf-8?B?UzRFV3F3cU9kWnVTR2NVSVNkS1J6d2Zmc2FLZFM0UTlRbzFBdkFPdFJvaGI4?=
 =?utf-8?B?aXpOcXpsaEhEa1psQkc5cStqQmU1RjBwUnZjWFNpZmwyMXNmcWVoblQxaGZW?=
 =?utf-8?B?emdaOGRIQ2s0RWZUaC9qeFJ3MTJBRHpjcGFna1VHa1E1Y1oxRHB0aFdlK1k0?=
 =?utf-8?B?Y1lJYjVOcklTdzloTWk4S1JIVmtVd1NQOEZZZDFlU2xHUVBKUXNud25mOFFZ?=
 =?utf-8?B?ekQwMUVyREd5U2VVWGdBUTk1MTZOdGZWdjJkS2RCZ2xtem5hZG5DNCs1eCtJ?=
 =?utf-8?B?Rmg1S1FZWW8vb1ArMWNwelpZelNYUmRJQyt6UVlVZ3RaMTZOdVdGNTVuQ2xx?=
 =?utf-8?B?azVRaE41VzlxUW5HUGY0b3l4aDVjRW9lZFRHQ1c2d2d6MTVjTjdvV2toNGxP?=
 =?utf-8?B?OSsvTmY5VHorOHQ1R3Y0ekQvU2NsRHUyb1NKakRxazh2WnRlQTJCalVmcVQw?=
 =?utf-8?B?elJYTTl5Vmw2amVOT0c4djlhekwyaFExcERrWVp4cXhySjdRSGN3UWFiN3l4?=
 =?utf-8?B?b0dUc1VaOThTOUtkb3ZUR3JzVTh5UEE1c2RGQzM3TmVLcldvOGZUMWZLZlNV?=
 =?utf-8?B?eWxWekhsYktJa2RSckVXODc1ckgxVG04Wm5tbnY3QVptc28zNXlQN2U4NTJ5?=
 =?utf-8?B?S0FSSWRzUVlJcllRM0pxL0ZlU0JweDFEUkxPZ3hSQnhidGpJdjlKVVlZbEhN?=
 =?utf-8?B?NGhlT0E0d21SZHRtVlpnRUFUVnV0TlFBNXg3Yjg4MnZUYkJObjB3eGpDN1Nh?=
 =?utf-8?B?ekRpems5K0V5MTRjWWVjajhHR0gvNlY1MVZaMmdEc3RxY0hsT2VrcFkxNnc5?=
 =?utf-8?B?VGRuZHZJR0w5RFZUbUI5V3QwTUlpYkJLZm5YNGRvbGV3MGRSaWpsbzdMRTlX?=
 =?utf-8?Q?yjRIslB19pe+T6cN3HcIKuL3ifPCOI7hmSnix?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87342371-9059-40f7-3596-08df57bc92a2
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:25:53.8062
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3fi32NfIBMyPyo93Oba3at6Nj60huU/awVO6sWs2TdowXHsEpcTXpA6MmGXJ6RlBywsLHgvZrAOqsu7JOAgYeEs76j8bQz7vfiWXODRnwOAVq3250Dl1n6wc2HAFu67h
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7984

On Fri, Dec 11, 2026 at 04:00:02PM -0300, Fabio Estevam wrote:
> Hi Frank,
>
> On Fri, Dec 11, 2026 at 2:36 PM Frank Li <Frank.li@oss.nxp.com> wrote:
>
> > > -     phy-handle = <&ethphy>;
> >
> > Needn't phy-handle now? If true, use sperate patch remove phy-handle
>
> Yes, FEC can attach to the PHY it discovers on the MDIO bus when
> phy-handle is omitted. Russell did the same for SolidRun, where the
> PHY can respond at either address 0 or 4.
>
> commit 2cc0bfc9c12784188482a8f3d751d44af45b0d97
> Author: Russell King <rmk+kernel@armlinux.org.uk>
> Date:   Thu Jan 14 10:53:06 2021 +0000
>
>     ARM: dts: imx6qdl-sr-som: fix some cubox-i platforms
>
>     The PHY address bit 2 is configured by the LED pin. Attaching a LED
>     to this pin is not sufficient to guarantee this configuration pin is
>     correctly read. This leads to some platforms having their PHY at
>     address 0 and others at address 4.
>
>     If there is no phy-handle specified, the FEC driver will scan the PHY
>     bus for a PHY and use that. Consequently, adding the DT configuration
>     of the PHY and the phy properties to the FEC driver broke some boards.
>
>     Fix this by removing the phy-handle property, and listing two PHY
>     entries for both possible PHY addresses, so that the DT configuration
>     for the PHY can be found by the PHY driver.
>
>     Fixes: 86b08bd5b994 ("ARM: dts: imx6-sr-som: add ethernet PHY
> configuration")
>     Reported-by: Christoph Mattheis <christoph.mattheis@arcor.de>
>     Signed-off-by: Russell King <rmk+kernel@armlinux.org.uk>
>     Signed-off-by: Shawn Guo <shawnguo@kernel.org>
>
> diff --git a/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
> b/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
> index b06577808ff4..7e4e5fd0143a 100644
> --- a/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
> +++ b/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
> @@ -53,7 +53,6 @@ vcc_3v3: regulator-vcc-3v3 {
>  &fec {
>         pinctrl-names = "default";
>         pinctrl-0 = <&pinctrl_microsom_enet_ar8035>;
> -       phy-handle = <&phy>;
>         phy-mode = "rgmii-id";
>         phy-reset-duration = <2>;
>         phy-reset-gpios = <&gpio4 15 GPIO_ACTIVE_LOW>;
> @@ -63,10 +62,19 @@ mdio {
>                 #address-cells = <1>;
>                 #size-cells = <0>;
>
> -               phy: ethernet-phy@0 {
> +               /*
> +                * The PHY can appear at either address 0 or 4 due to the
> +                * configuration (LED) pin not being pulled sufficiently.
> +                */
> +               ethernet-phy@0 {
>                         reg = <0>;
>                         qca,clk-out-frequency = <125000000>;
>                 };
> +
> +               ethernet-phy@4 {
> +                       reg = <4>;
> +                       qca,clk-out-frequency = <125000000>;
> +               };
>         };
>  };
>
> I think removing phy-handle should stay in the same DTS patch that
> lists addresses 4–7. A phy-handle selects one specific node, so
> pointing it at any of the four candidates would break Ethernet on
> boards strapped to a different address. Keeping the changes together
> preserves PHY discovery as we replace the addressless node.

If remove phy-handle firstly, which should not impact because only one
ethernet-phy node.

Frank

