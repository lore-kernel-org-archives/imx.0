Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903418;
	b=AzwGoy7BKvg8Stya1Vb5UiYciewb4+XwqlzOZ0NcjvnPUyK3366CyqNOS2DOl8FECZdq
	 bF6oqdiWLUs1DtQrwD7sohzyfQWNFNCwiG7qMgvmyJmqb3DPbKEN/f1/XAaR+mF9KaFYW
	 gKmnnxIi7uMrq8Wy0KtVTUDHzFOAUMr+H3drYykwa36xueIplpJ/bCAOpoZi7/80AJKZv
	 QqGbXZ1hRx2m4BQlTP25RrZDYFI4dnBg2UIDk7XwF6FtJtai+uwuPJCD14UtMkCaSLZpw
	 OqUTAQv9q6R49mYNhyHg1D4Gi85OeBO+V2NKyjVXjTmrIQNUKQDeDDBnl23EvVBOB+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903418;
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
	bh=k2LhhQIU58dnctjiEUPb+pjT/eb/6mnbx+U2Z4ZviMQ=;
	b=NNVK8iqXZ5cvQ5o51FfisQwhJ/K/01g7l9L5k39B4zv/Ht2qBLTrJdrcnd36j9V6t1ds
	 gkezeypjWHlrX9gC0X5HNQ8mgaMT4J1YMsMsieIIhBfmP59ZYq6wxgcPSqAUvEUy9n5pG
	 ClVVSxaE6hufvhfUEC88Zr9s2hFw+sLUyMdJair5fXOWDLyNS/vYOBlM/pa1s4nB63pwu
	 41Fn1v1umZUxpx0/MF9ylkLEC2y7MOhAxELS1895LePxNPDKCIQ4CWH5gVsec+SyJOSjp
	 27YkJtJocAf1bYdFRzR5ZmQqH5beABuvvfD2IxE9TpGpYwc3KjllM5ZfJ0r4ImECeJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=K7xSYDe+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.50
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012050.outbound.protection.outlook.com [52.101.66.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12ED606A323
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 11:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12ED606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=K7xSYDe+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E/hOq0NX6kmgqS5Ih2Hru7BNn/xBfNJ6AyBYMIOTG3qgJjtzGBdFwBrC89pWD8CPsmBZc9vASlARw/CIQbxanhAOkltPHqP9OCkRGGs66lEXtJayK5bXR0G3UspRjkJgHJuse6WH0OR4vvGGILRevmUUl73zw0IPzGn4bgzVANcEOq1Vg62dS0/do5zz1NlxacSoP+Ng7/l5II4eykew6SXo2iHrXfT0GaY9HFkLOZMe0Hv/q7PpNuH95Oy88gn9delArBePvb7MaGVJFWKkjruYtjDeWxsvWOLEoqR2ocGd1jGrzwLiH1YNlD14oAMcd7PkOUT9dl2ycL6OM2PArg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k2LhhQIU58dnctjiEUPb+pjT/eb/6mnbx+U2Z4ZviMQ=;
 b=N+gI0gU+Mq847Vt3HEbaxLoX1qVReSBds8ta6i4qKqYiUp1tSYAib7E4eCHly0W/NK0trP8fMMqhxmV9CvU8iMRX6m52VUxUdN6G2/vI6e7XfaTrxTjK3tzENTdx4KDnYSG2eDwSDikzYyPDRWn+xBhzY0G3yN5JVUfoZ0cakYEpWROMujI5UI2HvZJgqrmKzPcn7fvALR8AL47PihkbWGyZHX0IeRjRd0eYJRoEnVwJCIZA5v7EWcrip9PR8romu+wBG+20COhn3hggU8jHS5JbPjyjPQOzVLlEQmuNAKfKX6euLABmLwkBuOJdoqUakFqrNN65JreOQhyLtaRZdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k2LhhQIU58dnctjiEUPb+pjT/eb/6mnbx+U2Z4ZviMQ=;
 b=K7xSYDe+LcAyPIt1GhDgX2a6SpbBZHhtyqWktkUj/jeqichio/MOBHF3pHcDe9rvTJNEUCzjCuBwKuKwLPCxV6nspLQ3gdt0x/FA+d5xULaiXhji2SItuGhjv205BS/MAhTOD0uhQ4l2UEz8LyPTOltXBLDZLXlHmgBz02BIApFGOTtCClAS67DhsmP9VRk/jzEpAsTQGOCcte1tJ9kM30yEntSRSGJzeXc5pJ/nF84ktAwQi5jitBYWGV/6Dhwpl3poMcPm2DDJPShVA9Qrspi3JL9ehknMQixhn2KAQ0UdJJKZIrRLsQJSWxlQ+JXM7WvCb64e5AyikLLvarbNsg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16) by GV2PR04MB399010.eurprd04.prod.outlook.com with
 HTTP via P2P; Thu, 10 Dec 2026 11:50:11 +0000
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de]) by AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:50:11 +0000
Message-ID: <fe26edb5-5b31-4c0b-8aa1-8a5731d0af9c@oss.nxp.com>
Date: Thu, 10 Dec 2026 13:50:09 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] irqchip: Add NXP S32N79 MRU MSI controller driver
To: Thomas Gleixner <tglx@kernel.org>,
 Ghennadi Procopciuc via B4 Relay
 <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Frank Li <Frank.Li@nxp.com>, Conor Dooley <conor+dt@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>, imx@lists.linux.dev,
 devicetree@vger.kernel.org, NXP S32 Linux Team <s32@nxp.com>,
 linux-kernel@vger.kernel.org, Fabio Estevam <festevam@gmail.com>,
 Radu Rendec <radu@rendec.net>, linux-arm-kernel@lists.infradead.org,
 echanude@redhat.com, clizzi@redhat.com, aruizrui@redhat.com,
 eballetb@redhat.com
References: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
 <20261204-b4-s32n79-mru-msi-v1-2-e66f9b0dfa79@oss.nxp.com>
 <87fqwcn8z6.ffs@fw13>
Content-Language: en-GB
From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
In-Reply-To: <87fqwcn8z6.ffs@fw13>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM0PR10CA0153.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:14b::30) To AMBPR04MB021426.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR04MB021426:EE_|GV2PR04MB399010:EE_
X-MS-PublicTrafficType: Email
client-request-id: f92eb0ce-5d90-421f-a1c3-83beedc9eb34
request-id: b27b06f7-97c3-438f-ed22-08df56b3bed9
X-MS-Office365-Filtering-Correlation-Id: b27b06f7-97c3-438f-ed22-08df56b3bed9
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|18002099003|22082099003|10067099003|261022113327099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|261021135927099003|261022105027099003|261021121427099003|261022075727099003|261026121527099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
 rvYk9BlGBJyDnJ1GFB0A5g2kYWedhNUe70b4/BgGPf4WHGdhSbBmRe7rM4vPvyapnGEmII/blTeSW2K2RPcZe+i5bUFnnlRTs/MoVqgGzSYolx/Bl8bhtbUpEu6B3DCZk/OBeENDwc+86A2qx6LgHmDoqE2RSt/dlgopEmVJg2ACVCFhREzsixWV8BbUJp3pnmZDa5ar/moXwOVqZTE9rp+S5YsaYG+FIfe7qIwYJnuhHKqUyRXyc6GG7eJZuXB04ykJLHAN44wsDhRRe7HWIKngo9K7PBJ63NRLCYuH/L85TPMxZdbH2wsCAAKLe8anuRXFmRsCJCHCCcZAsYci2BYqfp3s/d6q63/iMM0VLLPgRMqSZ71xsELbZ+ghYCy880JDhm2L9j/sWLvq/azurSpbnAXH+8s90m3fKgodzQ+dAgNHQivjXrNhK1eXyDUF/YUK352dXSYtcEvr49xzupZI2dCUYn5fW4GQ5vf52dBnXOXDZq/i4uKw52m3pQR3i+/RfQNRYOqZUwrShkuPftrwPmOdXxBnC/k9UNM9JgFeMq+IjkFn/GRpzdtJpNRhsDXf8XBaW7McZElptXygCzpD0zgyOxmVe/nJ1lIubPNAxwyeeCmf6kB46RdSan9H
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(18002099003)(22082099003)(10067099003)(261022113327099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021135927099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?cGtQaCtCd09qVjFQdG55SXlPZTNIc05ac3VweVZUemlkRStQNEVYT3hkQmpr?=
 =?utf-8?B?VjI3d2NUcStkd241RXNraFFhRXV5YUtCVkc2dGFKRXFGT3R6K01kdDNQVVM2?=
 =?utf-8?B?eWR4cXZjTWV6aDZkRmNoMWFLM21nMGkrWFNHSWZiYWlKdmZMNkdvZnlvNDJk?=
 =?utf-8?B?STc3RHhnc2tuQ3ArSXFxM2tzQnFXZW9jNlg5Q1N1dUFhdUdxdEl4NWFDaXVj?=
 =?utf-8?B?aWRSa3UwVVlTcWUraStWOGRpaVdDM0xQOXBNSTZET3FDZVlmZUVMYThHVXJi?=
 =?utf-8?B?cXRhUHJkLzRFQXkzdkIvaXpDODBERlQrZ3VoZUxSNGR3NTdqSVNsRHA1dE5s?=
 =?utf-8?B?UTNNK1hKempob1RqMlcyWEJGMFRnaFErYWhNYlliNTIwZGpCZjRtUFB4UDJK?=
 =?utf-8?B?eVppVzlqQzJlU25yTWZUcktNNTYweGZhTjZUOW9NMmh3b3hPNlFDd1ZBUkRF?=
 =?utf-8?B?YnhkZXF4QVpNNFNzRVFWNDlyNVo0dFNZcWkrdGNGMXBvM1Azc2dVTGZnQ240?=
 =?utf-8?B?WDlOY21vMGlXM05GTkJCckhSUlVaL2FOUGFObVlKZlFTN251TXhVbUlaS0tN?=
 =?utf-8?B?SUFWNURuaHQ0aGFNYTlBZlYrQ0JuQWZySXVSd2xNTUVod3BVMHVOb0ZzNFVW?=
 =?utf-8?B?cjlUakJha0w2WkZrYyt1V1RLMUp4ZWNMeE9aY1NmSG5DVGFxRklNVzNGWWta?=
 =?utf-8?B?a1M4V3Z0U3FrTHFQNGFpSk40cVB2UFJEcDRFaWZYTmVCZUZaYkpWdEJMcmpN?=
 =?utf-8?B?cXdlYjUzemg2S1VEUkplYWphcy90STJnMUcwNCt2MXlVV05RTWtneWRtM1o0?=
 =?utf-8?B?K3JaR1Y4dTdFNEExUHE2Y3gyREhidldyaTQwQkwycitLczA2RllFLytiMTJW?=
 =?utf-8?B?MklqR0tzU1U3eEo2eXU1dE5STHRYbVlMUElsWUkxdEFmTnlMM3dORDhHWW9Y?=
 =?utf-8?B?dnh5V1FtL05lblpleHJ1UGVRTmlveVo5a0s5NDNaUnV6QkxEdWhKN1JxcnB0?=
 =?utf-8?B?QzNQT3hQbzVNNTNZSlo2RCtHWlc2NWlWQm90YnZaYzlVV24yRUt2UFBhdFBI?=
 =?utf-8?B?cFFnbTdDN0M0Z2o1ZG9JbHBDcDJPcEpWb1ZSQmZBdFErR2dReGpEYnFkZlRm?=
 =?utf-8?B?SklQb0R6dzlEZHIvRGpTQklRdnFpWHphaU9vVXJkdmtjWkl4RVFuNURQTlNG?=
 =?utf-8?B?ZU5wYk1wOEE3ZitMcW93UUNiamtGZ3ovbHhEMHVvSTJRK3U2Q2VkRkpHMmN3?=
 =?utf-8?B?NXZoTjg2QkJKeHJmam5pdHZFdGFYQkM2UDQyd3RzOGY2RnRreXhJUmkyWXAv?=
 =?utf-8?B?ZnFNYVJsbWZYRmxsRUJGMmNUUzRKNnYxd2xmKzZlcFl3cElNT0RxVWJESnd0?=
 =?utf-8?B?eVFyck84aXFadWQ1NW5SNGdiK28yOGg2ZjlOaWlzNG15dzVRb1YzZUtKQ1M3?=
 =?utf-8?B?bEZHTU1YR1hJcWF3YUUwcm1FbHdFK1oyMVUxMkVlbHZ2Z0lLVmh4MUdvd2RE?=
 =?utf-8?B?ZjVtRENOWG1DUTJkemNzY205UU8yb1VSTU9hTmpIZnJyb2ZVVmtBbVEyemR3?=
 =?utf-8?B?UmVPVkt4SzA4OGhuZk4vUW9MaTQ5eEJTalF0NzdHL1R4OU5YTjZLQ3Jha0lX?=
 =?utf-8?B?RlBhQnM4aG42QmlvY05YZDg0enpCWllITWl3MGo0ZHNuc2RBSUowSG1oN0d3?=
 =?utf-8?B?VUQwV3dJK0FTdGxMc3lYREtwRGI0eXNXR1VDcjU0RGw3eVZScVdnaHRjYWZD?=
 =?utf-8?B?M291Y0ZqNitmZkVla3N2SG5JSkNvRFQwZ2NkN3VoRkd3U09oYThYVm10SzZR?=
 =?utf-8?B?aFVBaVdjSU5NZllPUkRmTjBHVHRtZmtHRFJ0Y0hQN3dxTkF0MllENSszbDlz?=
 =?utf-8?B?MXdNV3k3VjJPcFlOcXlZbm5yQ093WFhSQmVvWm10T3FoZjV5UWo4ZjNzQ0Zh?=
 =?utf-8?B?aTM4bEN6OTRBeE4wSk9heXFzQ2Z6NVYxVHMzMzVKVUdGZitHSFdEVlpoRVNt?=
 =?utf-8?B?eDlVcXQvSXIvSlNReEk3Vml4L0VVRWtpaW4xOExqUEdCcEZBZEcrUXk4a051?=
 =?utf-8?B?MzltaGZxM0l5bEtRMEJUYzJXU0N3NVR6Zkxmd2xUQ0ZGbU10Z1ljTHpsWHlG?=
 =?utf-8?B?V2FOeEhHUjJGVE9KVTcrVkdRdmlnTUhWS2h1eTlFdmRROC9QL1pzZnk2cEZF?=
 =?utf-8?B?cm5yV2didEFUY2VWMGJqUnZXaWNwTkRNNU05amJQSlQyR3A2Y0k0ck00TDIy?=
 =?utf-8?B?NU5BQnZGLzU0WjZ2d29KVGI5a3hwRlNqZnlneTd1R2ZGR1dxVlBTY2NRMDRO?=
 =?utf-8?B?N1Nhd3ord25Wd3VHUWovUURUbXlFejJlYkI2cGY1bzRmWGVsTmpyV25wZ2dq?=
 =?utf-8?Q?JpH1lj30k4i7iQ/g=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b27b06f7-97c3-438f-ed22-08df56b3bed9
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB021426.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:50:11.1879
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v1iCpugLAuAXeIxlPn8hiSiO5q6BMAFZjcNT+tCqFR9ie3vlLJOWCFp7XmRhXPKS1XKSpMJL/+IMaQ+dRKwU/a/OLMsYoWLSBufP8XOwrY8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB399010

On 12/4/2026 9:26 PM, Thomas Gleixner wrote:
> On Fri, Dec 04 2026 at 14:56, Ghennadi Procopciuc via wrote:
>> +
>> +struct mru_msi;
>> +
>> +struct mru {
>> +	struct mru_msi *priv;
>> +	void __iomem *base;
>> +	phys_addr_t addr;
>> +	unsigned int index;
>> +	int irq;
>> +};
>> +
>> +struct mru_msi {
>> +	struct irq_domain *domain;
>> +	unsigned long *chans_bitmap;
>> +	struct device *dev;
>> +	struct mru *mrus;
>> +	unsigned int nmrus;
>> +	unsigned int nchans;
>> +};
> 
> Please read and follow:
> 
>   https://docs.kernel.org/process/maintainer-tip.html
> 
> Especially struct definitions and bracket rules. Also you have 100
> characters so please get rid of pointless line breaks.
> 
>> +/*
>> + * The chained handler clears the status of the channel before it dispatches
>> + * the vector. The vector can run later on another CPU, and by then the next
>> + * message must be able to raise the SPI again. The flow handler of the device
>> + * domain still needs an irq_ack() to call.
>> + */
>> +static void mru_msi_irq_ack(struct irq_data *d)
>> +{
>> +}
> 
> It's amazing how much comment an empty callback needs. The two lines of
> code doing the ACK in the callback wouldn't need any and would actually
> do it in the right context :)
> 
>> +static void mru_msi_compose_msg(struct irq_data *d, struct msi_msg *msg)
>> +{
>> +	struct mru_msi *priv = irq_data_get_irq_chip_data(d);
>> +
>> +	msi_msg_set_addr(irq_data_get_msi_desc(d), msg,
>> +			 mru_mailbox_phys(priv, d->hwirq));
>> +	msg->data = 0;
>> +}
>> +
>> +static const struct irq_chip mru_msi_parent_chip = {
>> +	.name			= "MRU",
>> +	.irq_ack		= mru_msi_irq_ack,
>> +	.irq_compose_msi_msg	= mru_msi_compose_msg,
>> +#ifdef CONFIG_SMP
>> +	.irq_set_affinity	= irq_chip_redirect_set_affinity,
>> +#endif
>> +};
> 
> As there are no mask/unmask callbacks, this relies fully on the device
> MSI implementation to provide them. MSI-X must provide masking, but MSI
> does not, which can be a real pain as you have no way to prevent an
> interrupt storm from a malfunctioning device.
> 
> Aside of that usually the on-SOC registers are faster to access than the
> PCI registers for masking. MSI_FLAG_PCI_MSI_MASK_PARENT makes this work
> so that only on startup/shutdown the masking happens at the PCI device
> level, but run-time mask/unmask goes to the parent domain chip.
> 
> Just a hint. I personally don't care about debugging an interrupt storm
> on your SoC :)
> 
>> +static void mru_msi_irq_handler(struct irq_desc *desc)
>> +{
>> +	struct mru *mru = irq_desc_get_handler_data(desc);
>> +	struct irq_chip *chip = irq_desc_get_chip(desc);
>> +	struct mru_msi *priv = mru->priv;
>> +	unsigned int chan, pos;
>> +
>> +	chained_irq_enter(chip, desc);
> 
> guard_chained_irq()
> 
>> +	for (chan = 0; chan < MRU_CHANS_PER_MRU; chan++) {
>> +		void __iomem *mbstat = mru->base + chan * MRU_CH_STRIDE +
>> +				       MRU_CH_MBSTAT;
>> +
>> +		if (!(readl(mbstat) & MRU_MBSTAT_MBS0))
>> +			continue;
>> +
>> +		writel(MRU_MBSTAT_MBS0, mbstat);
>> +
>> +		pos = mru_mru2pos(priv, mru->index, chan);
>> +		if (!generic_handle_demux_domain_irq(priv->domain, pos))
>> +			dev_err_ratelimited(priv->dev,
>> +					    "unexpected message on MRU%u channel %u\n",
>> +					    mru->index, chan);
> 
> That message is nice, but that happens when an interrupt is not
> mapped. But what masks the interrupt channel?
> 


Hi Thomas,

Thank you for the review!

I'll address all findings in v2 of the patch series.


Regards,
Ghennadi
