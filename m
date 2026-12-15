Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335382;
	b=IEnBcSf2TRKIeM3JkTFcrqv7gH6wxdHFOva5IfqKL7caJ++a8Y+r3Izr0g54eu2b4Dy2
	 xzeThfT9zN2fkyl4Rcl93CtLMdBprQ2My3gKZH3qwkg+O/WQqBTLHVUxhF8bQWGwxkYq8
	 nIu4o4y0NA8fifRSPPddO1kl3cY2xLjIiqxejbREq6xh9MOEJKbIXxOUCueIlR3dznslX
	 qATwslJCR5KwwmJLKuhJynDbnk5UdPUFGjEgjsUdUgUzkjoy+NqoxdjVrzeu6/pDSaDUh
	 sR0/UtFvS+SXmgWkPEFdlZfGVJMLYEAgta1CT9HMRGgnmuIFCqfGCW7rsnP1OdZBblw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335382;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=oZyBIAjieAduvO8gYlGTif8YX4vvRldD1J4Jx100O4w=;
	b=lfCE6YSvW6ADaDd7+eL1ZjhmkVtjV0lwmBupXvRYTjdFjF9IPRC2wa4lYFzwntaFW9P6
	 k4Bo8NxkSPscX9+T2yVPsBI8YJC2DCpSSJ8ZRZOTJ0W9ivlFJOkfzZEbduK20GrAaCcBq
	 IylPL4/vjMoDs2N7xVzvHNsbokjgvVsDq2rlx8i/OktadpagCVhNziB8Zwg/dHveTDC3a
	 miihYS7ti6vwjovcGxsA9gLSy5olLcYUeWz+OqYMbRYgbmRywAo/EMwBq2A1yr2S+B2j6
	 uykSPEQlFCgKyCt2Mbx6HrXHbwSDD0m5DASAwxA/AxNbafZwQ9unWIeA4YswTUkIChA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ltqI1ALX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.70
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010070.outbound.protection.outlook.com [52.101.69.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEB2606A322;
	Tue, 15 Dec 2026 11:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEB2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ltqI1ALX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N9AQUFbvhOEyL6nhkPMNWPjdvbMoB8XZnRFLyrm/f8et+DhtPXWWQrt9c5RO5SXFwG2cfsadHdTfbCDTuZJn77uF4nUudaWoVYv0+QRZMNbMD2HSv8Axf12abYEtXT+n+2zppIWIESicyJTd5s58gqSoQkCDmy/wEWEaksxjl+lWuTsrfVur0YzKbHAmP+pDdTBkpT7OuRfSqC+nGwRyeFwaOhNBCJCgRrN5rkTIfczinNSB8XCqGj1uHSo+B//8+Fh+GWpDXwaIwtIfniDrNNV57vhI6BVkUBBVhqfskeo7XGn9vEM8RCFzzSlecF5nX/pvslyvh5xugEohxAGogg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oZyBIAjieAduvO8gYlGTif8YX4vvRldD1J4Jx100O4w=;
 b=rW1RxTJjzXI9BQgU4ri6mYZlPJ+Luss9lGYL8B9Tq3tIILsGpbd6hQdUZRjMk2I7S5OLQvMI4/IrLFmHJ1g+3ObHpUIVSNywBjg+iLM+KSccq35gZsJ00ApbSLpGFJ7Hqr3mq98srvpw5jZsFAUNBxZMnq2hPeU0IQGp6d5hUwT2qBv3LLWeFjULjqEb+MVpBy8vm3s595gxpqnvkbY1XCXeEa5mg8m1IKdK8B27yXiY0TzNZXLuQVZddhzeZMvulrT6hopTcSIMv5JjqnBUype9WfDpQXkjmO50Y8bOrklj2VmT7ksnMCwwvMjpD0GkAKCdmhKsJ4x+5tyZJ5kKkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oZyBIAjieAduvO8gYlGTif8YX4vvRldD1J4Jx100O4w=;
 b=ltqI1ALXcbC/4VGFCM1gPKSJnX5lOfc0carlzkZmg8E4vX5T2MBNNgUNYOdupX8sCNI3kzUBkv7qx9Vwp2dndcceMFb1Zugv7HUa7Pb62xFcK3mAuV5qnZjwZdtvupewppAdbsUdLm0qeDjZS7aQY6izvVzMVaE5ry8C4wx2m/GfsW7OoSR0eKhA55GqqOFbsnvowisDedNlJpktU16MAm9UWUpm8hh2bHEprtiiGvNfYznZWaoOC0DhKUTdvjbr6AVFfOz6N32AhUd7LelLyVgRlD7bJzv5+DAUPmAkkqJU8l1H/DteADq8VhAtysbwRA3ZcQML9qPAdxEJuohYFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16) by WA4PR04MB803417.eurprd04.prod.outlook.com with
 HTTP via P2P; Tue, 15 Dec 2026 11:49:37 +0000
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de]) by AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de%4]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 11:49:37 +0000
Message-ID: <2394a49c-d0d2-4bc5-a153-caa6060212b6@oss.nxp.com>
Date: Tue, 15 Dec 2026 13:49:35 +0200
User-Agent: Mozilla Thunderbird
From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Subject: Re: [PATCH v2 2/7] dt-bindings: interrupt-controller: Add NXP S32N79
 MRU MSI controller
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
 <20261210-b4-s32n79-mru-msi-v2-2-1a6a67d990c8@oss.nxp.com>
 <sashiko-outbox-260999@kernel.org>
Content-Language: en-GB
In-Reply-To: <sashiko-outbox-260999@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS9PR06CA0037.eurprd06.prod.outlook.com
 (2603:10a6:20b:463::21) To AMBPR04MB021426.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR04MB021426:EE_|WA4PR04MB803417:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8abb8ce5-79f1-49d3-8199-394ab7728240
request-id: 839d2db0-a67b-443e-08d0-08df5aa17e99
X-MS-Office365-Filtering-Correlation-Id: 839d2db0-a67b-443e-08d0-08df5aa17e99
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|261009223027099003|6133799003|3023799007|22082099003|18002099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261026121527099003|261022113327099003|261021123027099003|261021121427099003|261021135927099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mmpa2b7gIX+m0l1tz90epdCuzcjWP2DH8uQv7ducfxyY7eQoTbSta7/ls2navX422kNWZkCvvTOpE52Yo5r8pLucR3HXCi+I01dSJoUL6AGBPo9c7NOlIpxPHMDJptiSiI6pk0VHoljsWYZP2cGdH8qUZqw8epHOB0WsgG+A3bFWDNMe2od6sg1kpvhoyXzxe1cqTU+PgHN7F75VjkaxDJd1i4YmuBLG/OAR0g6c7IfYl1PKqgLhYLnlyhO7TVaWQRVqUXXpUkWUlxxGQF+GqJEx7Iz6TTQvZPpHkAOArCcxxZUPsjAjcZTc6vUqaZ6e0T9Si9/IJBwIFuUORjcnuBZdJLyKHDLH9SBnjAVzruo7GQy4204y2PeTV7zu19ay9fSxycyw44nj8SD2L1cSCSLUWaJ7o2Rmea6ar9HaTJODs3d69VaDVgRgUZc8KMzZqtTfgvWudkAFpYebm95OCBiZnbh9Ykrnv9YDqqPX+0Fyp90j9CJ486/OrxOS39rNBH7g66XR4xb6cJbtUaB+juGbZxqdPRmReK8nRbqdRNuxgDq+BJ0yl+KQ4JvZ2HKL4QhO1okyktzsXwKIXnQ7RDar0rQt6fJTL70GPTpzBGfx0L6ucK4jteMztVDBYZEuLTY5nKFExViyVeRFiLrumJqj5sseqQvXBN70Xy0jVKU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022113327099003)(261021123027099003)(261021121427099003)(261021135927099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Mk9LVkxUWHh6TGs0UWNNbjJNUE03YThFaVRaazB2WUZHRVhoUnhESHljQWli?=
 =?utf-8?B?SUxQcDVDdHFENmRCeVBkWE9GT0o3TG1ucnZwTDZtb25lSXd5OWdzd3k4ZnhQ?=
 =?utf-8?B?S01kamE3L3FQR2lCbGJKdVYzV00vZEkwQTJhNUpEWUtoL3JFQW93WEZiYmJl?=
 =?utf-8?B?Rk1lTS9xMlprVmU4Y21VMkw1S2hNN0Ftc0kwbXdLTmNMTHdNQ2RyWnlmdUVw?=
 =?utf-8?B?Z2JrNUNhRHlUYjVGQjc0RlJOS1ZCRjVXQWhET0t4RUwzdkUyR3EvaXhYbnNY?=
 =?utf-8?B?RmNqRVN5MVpIMkF2MEEyR0hFR2ttVzgvR3dxRWllMWNJckNTdVFZMUdRM0ZD?=
 =?utf-8?B?ek80blhYYUZtNEtzUU1qcHNKdFRadUN2VDJSTWRtSUtrN2RnWTB1bUNvelpm?=
 =?utf-8?B?MUZLMk9CQWc2ZnpWaTV6Tmp4OHg2Tnc4WG15Zng2SUNrUUI5N0VFZkFCT1JL?=
 =?utf-8?B?RzVTMENvTXdMMndob3dWRm1oNzBOb3NzNUREbDJWZFBKVHZwcllET1RPRDg4?=
 =?utf-8?B?eGVETXpTQjkrc1I3cDlOS1hqczBhTlV1Y2lBdG9qcG1xNXE3c3daRkxGNnNn?=
 =?utf-8?B?M1VRN1F4WmdmYS9RUDh5YjJTNitvazlJWmxkOXpXcnZBNU9HSFF0bkFta2ls?=
 =?utf-8?B?L3lDdzVaSkljQjBBVzdld3hWaEJXZVdrSEpwTzNTZEhhSmFoY09HK0hsWXB4?=
 =?utf-8?B?U3NuT1R4M3pGQktxc2orN1dOcjVzbkFxOTQ3QzZMY0NwZFhyUEF0ZVZqbWlq?=
 =?utf-8?B?M2NZRzJuYWtYTXNhRUN6MEpsQzVEOHc3dHI2K1N5N2FYeVpQZUdFV21KeWEz?=
 =?utf-8?B?QU5QUmpyUmt5RnlKdElrTjNYODkvdHc2Ukl0YzhSMmlLWnB0bm93aFdJRXJu?=
 =?utf-8?B?MWcrM0dhVFZmMVFBTHBUdWRoZkx6ZnpYRTFjUmdZTkdRcXVIekc0K3o3ZG1L?=
 =?utf-8?B?S1lFM055a0pvZU50enJZWU9URm1NYzhzOE5YZklXZGFpamlnSHd0bUszamN1?=
 =?utf-8?B?VmdhdGxndGpWZmVUSXdydUlZbVFkdU96VFZ3T2tRVGh3NWZxZHREdmtTZGxj?=
 =?utf-8?B?VDFaK3pMa0Nmc1dtMUx6WWwxZUFLQnVHZXRzMlNGcnZhSDkxNHkvRituSDZG?=
 =?utf-8?B?R3VlTzlLcWtVZXo3S1lZVlVSYmorMks0bENTWEtiS2FGVE9DQVVlQ3RLVzdV?=
 =?utf-8?B?TDg3OWxDRVZWSThodU9HSmJtdzQ5WXBNeHlKL2kycTQrVGFMRjdtOWV4aytk?=
 =?utf-8?B?Ry93RlJWNEtPY2IxRWgxNkx6VnIyRTNYcG5ZWk5OTVBhcXZRTUx1RS9XZ0tF?=
 =?utf-8?B?L0dsWkY5MUdhT0FYeXFoSEhLWmNJaDhaNmI2Q3hJcTNZbXhaRWdWNHZHSlVx?=
 =?utf-8?B?L3phSnU3SVBKdFJhMXduckQzcUdSUFY4WFlGZnZ0VllTQjZJc0lpZmo2MmZJ?=
 =?utf-8?B?K215dGV6M1lOb1Jhc3BqVktYZUJrOHdZeWtUZGpnc3RLK1dCWDVtN0d1Zm9L?=
 =?utf-8?B?eHd1TFcxRjQwUWUwK1FDUEt0M2F3aGdnblBHaUN1cVMvUlhocXlXRXNDb3NC?=
 =?utf-8?B?b2x4UzVWWDJoZ1p5UC9oR1V5djh3a2NscTRCeGdYc1lMNFd2OFlIeXdyaWpQ?=
 =?utf-8?B?R2tsQlhYNlphVUFRVDVKOGJ5NGo2Nm1QWjJIM0FCY0JybmRUOW5lNHJKY0tu?=
 =?utf-8?B?a1ZJd0RIUS9XZkZaQkdwVDd5SlA1ZitRQnBEcVdZYk5xdkFmZENidTd6bE9k?=
 =?utf-8?B?YXFEV2RMcWhXdWVsandMMi9CMGgvTWRhM1VFcklJTmRVR0ZSRlh1ZTZqckNH?=
 =?utf-8?B?cklqY2ZNd1BZUTNDREoxT2c1ZS9DbjNVeWxvTWVNMVhPSnREK0d1cmhQZlF6?=
 =?utf-8?B?RHZFV1RzVDJiWFR5L0JMT3ZpWVlIZktUYk5JNjI3NmMrSkRoUmFKMEc3b3Z5?=
 =?utf-8?B?Mlp3d0U4a2xXcXJsRndDOEhEMGZpdGR0MUptOTduQk52OXFlQ3VKVjZKQUJG?=
 =?utf-8?B?aFR0TkZLc1RBTHQzSnNqYm5NSG5qYUYzeHRyNy90dElmTlcyV3AwdklZNmFB?=
 =?utf-8?B?cjZ3U2JWUDJpeFAva092ZU5ZVTdEa1pqb3ZuNnFqaVByeXl0U3prL002WHg3?=
 =?utf-8?B?aGJOTDl0bXJlOFd1bjE1cFFDSWU4Z1lMaE44L1d0ZXE4UUo4dytVcGM4Yk5I?=
 =?utf-8?B?RnVZaXgrWDN0Q21weHE2V1ZkWEE4ci9idTN0SjJtb0ZaUi9yaXltSXVUL0c2?=
 =?utf-8?B?Rjl5MGF1Ym8vR0xOU3VubVVCd2V4bmM1M1RpK1dyWHJLeHR6VFdpQU9xTGl1?=
 =?utf-8?B?YVk1L2I0RXZHYUZEbnlqQXZmUThUNlBSWXFQOVA1cUg1RVF1a2JselpnblJI?=
 =?utf-8?Q?6xKYAV4fWRnM1Bs0=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 839d2db0-a67b-443e-08d0-08df5aa17e99
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB021426.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:49:37.0832
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ISweq6nlekhHZnvEDlINXKD6Tm+kDVfDWaWcIdWeXiapvNwyJTy2FSpOOCvgjJsrSypmjdUGCHHjH3g+ut5mU+n1u5N1efYKtYWFHLQNya8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB803417

On 12/10/2026 2:12 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: nxp,s32n79-mru-msi: synthetic container groups
>   disjoint MRUs
> - [Low] dt-bindings: nxp,s32n79-mru-msi: example lists interrupts before
>   clocks
> --
> 
> commit cc8f0bd749ba4a4690b4206c89401156a8bcbf76
> Author: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
> 
> dt-bindings: interrupt-controller: Add NXP S32N79 MRU MSI controller
> 
> This patch adds a Device Tree binding schema for grouping NXP S32N79
> Message Receive Unit (MRU) instances under a parent MSI controller node
> to handle MSI and MSI-X writes from integrated NETC endpoints.
> 
>> diff --git a/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml b/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
>> new file mode 100644
>> index 0000000000000..59b71d1f7a939
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
>> @@ -0,0 +1,103 @@
> 
> [ ... ]
> 
>> +properties:
>> +  compatible:
>> +    const: nxp,s32n79-mru-msi
>> +
>> +  ranges: true
>> +
>> +  "#address-cells":
>> +    const: 1
>> +
>> +  "#size-cells":
>> +    const: 1
>> +
>> +  msi-controller: true
>> +
>> +  "#msi-cells":
>> +    const: 0
>> +
>> +patternProperties:
>> +  "^mailbox@[0-9a-f]+$":
>> +    type: object
>> +    description:
>> +      An MRU instance used as an MSI frame. The first mailbox of each
>> +      channel is an MSI vector.
>> +    $ref: /schemas/mailbox/nxp,s32n79-mru.yaml#
>> +    unevaluatedProperties: false
>> +
>> +    properties:
>> +      "#mbox-cells": false
> 
> [Severity: Medium]
> Does nxp,s32n79-mru-msi model a real hardware bus, or is it a synthetic
> container built around Linux's single MSI parent domain handling?
> 

It describes how the MRU instances are used together, which follows from
the hardware. An MRU has only three channels, and each vector needs a
channel of its own so that the IOMMU can keep the functions apart. The
NETC PF uses one MSI-X vector per Rx ring, up to the number of CPUs,
plus one, so one function can need vectors from several instances. A
per-instance MSI controller, as in fsl,mu-msi.yaml, caps a function at
three vectors on one interrupt.

msi.txt does allow several controllers in msi-parent, but Linux gives a
device one MSI domain, the first one that matches. Pooling several
controllers per device would need a change in the core, and here the
frames are only ever used as one pool, which one parent node describes
directly.

> The wrapper has no registers, clocks, or interrupts of its own, and
> msi-parent in Documentation/devicetree/bindings/interrupt-controller/msi.txt
> already allows listing multiple independent MSI controllers (only Linux's
> of_check_msi_parent() is currently limited to index 0).
> 
> Grouping disjoint MRUs forces a 17 MiB ranges window (0x40a40000 to
> 0x41b40000) across separate clock domains and unrelated peripherals,
> overlapping the mailbox-mode MRU at 0x40b00000 in nxp,s32n79-mru.yaml
> whose #mbox-cells property is forbidden here.
> 

Only the MRU instances are described under the node. The other
peripherals in that address range are not, and the ranges window only
translates the child addresses. If one ranges entry per APS block is
preferred, I can split it. Each child has its own clock, so the two
clock domains are described per node. The overlap with the mailbox
example was an example problem: 0x40b00000 is one of the MSI frames in
s32n79.dtsi.


> Switching an MRU between mailbox and MSI roles also requires moving it
> across parent buses and rewriting reg.  Keeping each MRU on its real bus
> (as a per-instance MSI controller like fsl,mu-msi.yaml or via
> phandle/mboxes) avoids encoding OS limitations into the DT ABI.
> 

Yes. An instance is used either way, not both. The role is chosen per
system and does not change at run time.

DT maintainers, if you prefer a separate compatible for the frames, for
example nxp,s32n79-mru-msi-frame, I will change it in the next version.

> [ ... ]
> 
>> +        mailbox@0 {
>> +            compatible = "nxp,s32n79-mru";
>> +            reg = <0x0 0x40000>;
>> +            interrupts = <GIC_SPI 705 IRQ_TYPE_LEVEL_HIGH>;
>> +            clocks = <&clks 0x10a>;
>> +            clock-names = "ipg";
>> +        };
>> +
>> +        mailbox@40000 {
>> +            compatible = "nxp,s32n79-mru";
>> +            reg = <0x40000 0x40000>;
>> +            interrupts = <GIC_SPI 706 IRQ_TYPE_LEVEL_HIGH>;
>> +            clocks = <&clks 0x10a>;
>> +            clock-names = "ipg";
>> +        };
>> +
>> +        mailbox@1000000 {
>> +            compatible = "nxp,s32n79-mru";
>> +            reg = <0x1000000 0x40000>;
>> +            interrupts = <GIC_SPI 735 IRQ_TYPE_LEVEL_HIGH>;
>> +            clocks = <&clks 0x12e>;
>> +            clock-names = "ipg";
>> +        };
> 
> [Severity: Low]
> In the example child nodes (mailbox@0, mailbox@40000, and mailbox@1000000),
> clocks and clock-names should be listed before interrupts to follow the
> canonical property order in dts-coding-style.rst.
> 

Agreed, v3 lists clocks and clock-names before interrupts, in the
bindings and in the dtsi.

Regards,
Ghennadi
