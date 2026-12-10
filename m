Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903218;
	b=pWIDN+q+6FZlDqOvyenF+0W8q7n+c2Gvo4Z2zwmU2yAtovkcyb9ZfdVvapfPgSgRF9Eu
	 j18NF5qxJVUh5l8O3PlVlL1SbZ5TFrcgqNO4uTWRP4Dyu1MzegSBlsiI4fl0ztcHB83gV
	 QLme4G68PnsJGre822+h9x3z2g1NbXovmIxgySSq2wghsNzim0PpwK/f9Yeg/gZrRaUKA
	 4pjgyCn0xKMHdK/SRycak3aBwotKkVY5Yl/H3r3w3suWXItoct2HqDpZkX9A51WJt6GaH
	 DM/WIPHsysnMqC8dhZpqbvUaPS14k2+uOGDRu9RiRSVLDCyb/lakglgwUzirIW+koRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903218;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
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
	bh=PbBtjakX8I5htOtNrgBOuroE0N9aaTRG/YIeIOOACas=;
	b=RM6cduVDBVB6aUKPbZADFpnXUQFpf0YkQQdwkIjLTDgGlDuSxLTL4AZOeJUmRnkAu0k8
	 vsPiWjJG1lsejqaiz7y5SJCAQ3/o33r060KJZ/YagxYwD5xNuZFisd8uyRBaAWHAg0nFE
	 wisue1O9l2OIHr9vqDMBqU1nGUO4a52rokkzatVXTpNhZCu5HD/punNlFgbugYFTa9HHA
	 Sjk7LKMpToKKCJSQFWr7Yrl4YSU7KIaJuXfcSwixsgXSX8dV1UJA3vyCLuUSN2B2p2VQT
	 U8jzHdxJUrnzG1UPi5cfwEx4CjsTdxLerp3AzkrBa3G4QB+eL2lqu8R6lppWj12TCsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sIUwkSvr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.19
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011019.outbound.protection.outlook.com [52.101.70.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8B1606A329;
	Thu, 10 Dec 2026 11:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF8B1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sIUwkSvr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ymhNhZwhgL5GLZNR8mVSWhkjWFLZMFL0FhXfextYzwZdOQDxf9H/F6C552UeVnDVyoqLeWR3gJqfFRtrGwgnxqnct+gmsTZbsrDERnSxb3bWA0bb74Vap6HLJhbMbPD7emrk9IHbdDG98QyFS7zjtmBJfPAToKNdZre3w/1L09hJvYbhpdY6CH2qUvAu4Z9LXCWYvUgbEU0lflNWAJPXuE/sTWGpTqUgSC2S44C34RkH2VQBy90ktztxlqr2gBk9FjO0RFcF5fefk/3HUudhyIaV23DD8OV46PcyF5ygsxZomULN5p0ItkEC6HK4IKbPkt2Hm9JfXRW1VgGkC9Z38g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PbBtjakX8I5htOtNrgBOuroE0N9aaTRG/YIeIOOACas=;
 b=BRnG8obaskTjOh1AePyEdfK73hE3hwdrAQXwwugGqHnk5Fh+mWm5+vOlmPz6ZUSOksGYhXIbrq+W2k1uWrOUzTmFmNtk/4cW9sDkjbcAPJoDAKch4KHG81jbzeNWDP2C4xjWjcijMnbYSbOEC5lNukLr+Jm90+bUwQKKiW7sdUThXCnUZxBxW+0bk9N51X69TpCRaui6Fiy1ODobZZs7wZcuh32LFP3QbjnjU2+3C/U5ute7nlrg0/Mn8J/VBcfT1+sxfeQdmSujhLfGKaqqkDGnTkxoVg+sRqsCWUlipcrk/onEAVlyaQeCiXCj2ZVyuIDF0z4BaY993jc0JEFLqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PbBtjakX8I5htOtNrgBOuroE0N9aaTRG/YIeIOOACas=;
 b=sIUwkSvrGrN96XB7FvzJzbsIh5Rkwo+EH1diivYGknUSPUePC/DHlW9t7sBX11hO24oAZkd6z/oLUGVTMvri2l7eawLz+W9z928cMKN/iIg5YfQjrh8gn5Ut4F9SeH9/M68POL4Nz9btagJjQsL+Wv31icWCx0yDdqH2bo86Gthov4DZyUV4pYexhUh8yJ7eeGCXlThi5TFqAIw5H0A8Ol0+bWUyg6HysVqgACfijS6L4pQ9mpFYDlRaH5YjFDe6O1W/6+eaBmcgu1+ozXHmqm6ZbaWgxxwredjWKXqaLyQlIwZ654KbtpOTGJq7IpAgQDvreTBdYjgNydfAIAKLbg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16) by DBAPR04MB7205.eurprd04.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 11:46:53 +0000
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de]) by AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:46:53 +0000
Message-ID: <687dccf8-79b5-47ad-be1f-4e94d85a3650@oss.nxp.com>
Date: Thu, 10 Dec 2026 13:46:52 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/6] dt-bindings: interrupt-controller: Add NXP S32N79 MRU
 MSI controller
To: sashiko-reviews@lists.linux.dev
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org
References: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
 <20261204-b4-s32n79-mru-msi-v1-1-e66f9b0dfa79@oss.nxp.com>
 <sashiko-outbox-249852@kernel.org>
Content-Language: en-GB
From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
In-Reply-To: <sashiko-outbox-249852@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P192CA0002.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:5da::9) To AMBPR04MB021426.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR04MB021426:EE_|DBAPR04MB7205:EE_
X-MS-PublicTrafficType: Email
client-request-id: 58a842dd-6fee-4385-b076-7887845d8414
request-id: 121aa91c-c7df-4279-a01e-08df56b348fc
X-MS-Office365-Filtering-Correlation-Id: 121aa91c-c7df-4279-a01e-08df56b348fc
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|366016|23010399003|1800799024|56012099006|4143699003|11063799006|3023799007|22082099003|10067099003|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261021135927099003|261009223027099003|261021123027099003|261026121527099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	X4/niWN/OxjrTS/rzi9rV4w9iXXcnEwNTqejh+pPJOrLFf5cf73g34+PlRAmgZLcyCQq3egg1F3T09sK4DN1Y4jKtSA+QHxhQEi0sSeXOQLtTmrxMoazgi80vtw6KexQ5jnbukZd7G5H+mfC/JZI2I6urRhb9KPAdskI+83iMp6hx0VG6h8tKtQEsokH4IrPc4xY5VcZ/nISIouilSUvBUGFKBmtMHttjijQvvZaRLZhZxWPKMT8MvqUX5bQSWhhZNmZ9FLtSia9oiW1CUY7B67/2ZgU4+eesq7E6l6Zkoju2cjpD5No6EJvv25OWc76UVpEZlqIUHIwvCFbE3BZJfeFvJ+nC9YqRKUcWV9/SDQoqIruL7GE91vc18tEsqpLwyQPo05Kkcgd011aibMaH9G3kij+sW0fUE6wWTwuJ32qWpAPxgJespDFl6u97cg/EakWj/0J5iZLdS52Mrj01sDbe74hGrtqT9Mse6d1wK8qrQYzGCm/HQ1kyoMRHljEExRSjPGiVwThC+D3weW48HLopL9YMdgAFuUKPQvw4cuX5SNAUIrlP4kbz9hNOYsUH2CNa5NXef4wJkg7jriqTnXnZSJ5FQrd35raby1Odrk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(3023799007)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021135927099003)(261009223027099003)(261021123027099003)(261026121527099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dU5BVU12YjMzelUySGJyRElOOHRTdm96RTRsb05ObWd5U0FWdXY1L3dHTnRy?=
 =?utf-8?B?ZmQrN0gyTldaQTJiVzk2d0Fsa1hnYVVWOTY5bXZMOWhuSS93Z3Y2c1ovdlpG?=
 =?utf-8?B?SGdaM3MwcGgweEV0WVJvYWJrR2JvYkxvSG5jRUpSVjh1TkVuQ0xYMU05Rnl6?=
 =?utf-8?B?KzB4ZG5FYVNSSDZSZ1A4Q1JWSkdwS2ttUTN0UFRRY3pydkl0VDhWSU1nU0h2?=
 =?utf-8?B?N1dyMURQR2dGZytTc0xDK0wxMFdBZXJZNlEzcUt2SkJWdi9CWTZtMWFMTk9C?=
 =?utf-8?B?dXhBV2tQRjdlYVBzYXc0N2JjM2Z2WWRMYnFrWTF5Ri8yMW1SU3lCMlhLM2lq?=
 =?utf-8?B?Vk1DVm5sR0VqQ0VQYWNTTkp3STVQcXFXelAwZC9RWGg5M3NYQWhUZFdZckhZ?=
 =?utf-8?B?VnR5S1dBdDNCN2ZsWHg4dS81KzB1dnpScU92alVwU2ViSTN2U0Y5TXViVlhy?=
 =?utf-8?B?c3JIRllsL3pxNTRRcldKRWsvZzNGNWd4djNwaTN2NUtJNDFKS0pENCtHeGxE?=
 =?utf-8?B?cTUvV3pDakY4TlczRUo3RCtXVWpXYnpRVEpaejE1Yk1yQ1RNRmRZNDF0Y0Iy?=
 =?utf-8?B?OXA0VnRUOW9BWEFXbXcwYjFvZ3UwcktGZjY1QlJVbThFMHExb2p6KzhPcm9u?=
 =?utf-8?B?WEhpTUFHbW5aVlFrc3I1bHQ4dU5YMEVuRkNUaWRhZE91Qms2OUxqL25aMEc2?=
 =?utf-8?B?L1FtZVcwM0pDcy9kQ3YvY01OYTQ3VkphWk9icjFsbkdkclhkY3lNa3dMWSta?=
 =?utf-8?B?bkR4UExiU3hZRjVFbGhMOXJKUDNlNTlPR0tkeXhJYmxPYUFZa20rQUREV2xo?=
 =?utf-8?B?MUdKSWYvMTZFUS9vWUhvU01YZGhxMmt0SzlIYTlacWhYTGpCOTFPUHg1aTZi?=
 =?utf-8?B?VWJ1ME1tU3FGZngxcFlJT3U4YXltVmRxVHlPWVd4MExPWkhka1R4MlNGN0hM?=
 =?utf-8?B?MWs0cmNZbDdjZE1OTFY1dTVhOTkvbTQ4Y2g4LzE5UTBHMGttcC9Wc0N3b3NY?=
 =?utf-8?B?TjhYc1gzdTZKY3NZZy8ySXdYd0hoSXhCMzJxUDVnSnZ6OGhNUER2QWh0TERl?=
 =?utf-8?B?eUxpUmN6MW1RVzBEVnpLZ1RuOVRpdlowRmhCcTIzV3FUb2hjVWl0VjNJYTdN?=
 =?utf-8?B?SXUwUCtvSnRneXB6eWo3KzFJQXhMeEF4aFVxY3ZzWCt2NEJqejRhdlgwb253?=
 =?utf-8?B?MXc2dXF2eWFMMWo0QTBndVEyUDQ4WTY3NysrZ3NMOW56dFJOZ0FJMHowMzFK?=
 =?utf-8?B?VXhzcEV2blJJdGRLSEpZTkx0SUkvdzFVcnhDcWY2R2xSOHpLcHg5bmhxZ0tY?=
 =?utf-8?B?cmRTbVQwTHk5ZW90QXkyaE9nQlpaQ2ZBbEl1VjdVOGF0M0JDYWl6MmRDamIz?=
 =?utf-8?B?cDI0TDFQaFk1L3R1cXR0NVZBRzNud3N6YnJHT01hY3IyNDBFMnovNlRVQVNn?=
 =?utf-8?B?RFcrWG02UWtQYWZZd3QxYnFZeDJJZnBsa1hFVzlSay9QK05aL0doMklxN0dR?=
 =?utf-8?B?cTc5dFcwU3lzZlJUWUxXNnhSL2c2T2hacGVjdU9Nd1RIL2U0Q3o3VkdSTFVt?=
 =?utf-8?B?VDlFTnRzUDFWMkdhMm9uS00yRGVwa2xzQ0dramZBL3hKNzdyMVJ5ZXUxT2RF?=
 =?utf-8?B?WXhpak90dVdjVERnSUtnajlZNW1UZVN2K05kTW1QNXQ5aVg3aUNSSVdzNktz?=
 =?utf-8?B?T1hCc0MrS0JPSURjT0ZxSndSZ2VFQS9zSXp5RWZ1STZLRVBKcGVYK3ZkVjRV?=
 =?utf-8?B?Y1k0SHh0SmVmdTdLeGN6Q3NXT3liVUozczhweHZzcGlNVzA3Q1c1SkR3RnBT?=
 =?utf-8?B?WWxZQ1IzMys1N2NvVFhRQXY2WFFPSFpFdFpPWTFZMFNOVlFUL0NUQlh1Wi9U?=
 =?utf-8?B?TDB1c1habFVEZ0hGd0gyVm56WHVBOW4zSzROVjMrRy95cEJ4UlZ0c3hhaFdY?=
 =?utf-8?B?S2swOTdLc3pDenZNK1drTkxEV3NVWFkzdG5LeHpUR085TWU5aVk5eDFudDZw?=
 =?utf-8?B?Z3JmN1Uva3dneUxoZDB6NHRQVUNaSXcwdUVaak1Sc0M0MmYxbGttYmRmY1kw?=
 =?utf-8?B?ZUdtY1lyTzA3Nm1uWHA4VjZzS2RtWjJSL0RYR2lUcy9SelVEWWp0d0xkSU9G?=
 =?utf-8?B?bE16a0IvenlJSU5DalpMTTZodFJ6OElxWWVjUHVMKzBiWHhMd3E0TThwUzFH?=
 =?utf-8?B?d2RIMVBFWE0wSXk0czF0bW5hNzdoMjV5T0tPclNHZzNkajZzQ1k4a2w0Szhr?=
 =?utf-8?B?Q3Q1b3ozK0l0YjBXQnFwS1FrUXFmNytVdks5VlhVeHo4V1ltYXVLYTNYWnc5?=
 =?utf-8?B?aEdpOTNMM3NFeFVacDVvcnd4VWYwcVpaU1Y1Mm9mNXFSM1BVZXVFRVN3L1Jj?=
 =?utf-8?Q?G5uB/pVXeyGpKrlQ=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 121aa91c-c7df-4279-a01e-08df56b348fc
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB021426.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:46:53.4299
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TK90gEOlhmyk86u4IyrXFNI1j43X5SaBfRxUrnScNZhjlsF7G8lQ2gscMVpjcF1Cwj6/d54tDH9RhVoOz4S+c1FAGPhKVOsA7udoGtImWLY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7205

On 12/4/2026 3:21 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: grouping independent MRU instances encodes OS
>   MSI-domain limit
> - [Low] dt-bindings: nxp,s32n79-mru-msi: non-canonical property order in
>   example
> --
> 
> commit f6243ae11f12c6552a692bda81a7f63a3e9dcb26
> Author: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
> 
> dt-bindings: interrupt-controller: Add NXP S32N79 MRU MSI controller
> 
> This commit adds a Devicetree binding schema for using NXP S32N79 Message
> Receive Unit (MRU) instances as an MSI controller.
> 
>> diff --git a/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml b/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
>> new file mode 100644
>> index 0000000000000..a24dbe1bbd93e
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
> 
> [ ... ]
> 
>> +  reg:
>> +    minItems: 1
>> +    maxItems: 32
>> +    description:
>> +      Register space of each MRU instance, covering the channel control page
>> +      and the mailbox pages.
>> +
>> +  interrupts:
>> +    minItems: 1
>> +    maxItems: 32
>> +    description:
>> +      SPI of each MRU instance, in the same order as the reg entries.
> 
> [Severity: Medium]
> Should each MRU instance be its own DT node rather than packing up to 32
> independent instances into parallel reg and interrupts arrays?
> 
> Each MRU is an independent mailbox block with its own MMIO region and SPI,
> and the example merges instances 16 MiB apart.  Grouping them works around
> of_check_msi_parent() only parsing index 0 of msi-parent, whereas
> writing-bindings.rst says bindings should describe hardware, not OS limits.
> 
> Encoding that limitation into the DT ABI prevents describing per-instance
> resources such as clocks, power-domains, or resets, and forces rewriting
> the reg and interrupts arrays when reassigning an MRU.  Modeling one
> instance per node (like fsl,mu-msi.yaml) lets the driver aggregate them.
> 
> [ ... ]
> 
>> +    msi-controller@40a40000 {
>> +        compatible = "nxp,s32n79-mru-msi";
>> +        msi-controller;
>> +        #msi-cells = <0>;
>> +        reg = <0x40a40000 0x40000>,
>> +              <0x40a80000 0x40000>,
>> +              <0x40ac0000 0x40000>,
>> +              <0x40b00000 0x40000>,
>> +              <0x41a40000 0x40000>,
>> +              <0x41a80000 0x40000>,
>> +              <0x41ac0000 0x40000>,
>> +              <0x41b00000 0x40000>;
>> +        interrupts = <GIC_SPI 705 IRQ_TYPE_LEVEL_HIGH>,
> 
> [Severity: Low]
> This example places msi-controller and #msi-cells before reg and interrupts.
> Per Documentation/devicetree/bindings/dts-coding-style.rst, reg should follow
> compatible, then interrupts, then msi-controller and #msi-cells, matching the
> order already used in the schema's properties and required lists.
> 
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com?part=1

I'll address all findings in v2 of the patch series.

Regards,
Ghennadi
