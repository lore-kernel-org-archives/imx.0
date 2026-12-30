Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798623974;
	b=zJLJcz9V5YakqS0p/wC48/MLgGHuZuqPVH9r2HeUWwfYgMEavfFS+B7Yj6rY+hbdfGrw
	 YMHJjP+hMojb7FgQCnTQGsOsJFJIYKRxtcvH9L8lQmkPhmIJam7oZGxFJHvgg3MiFLJtm
	 V6n7Mc844wtxopV3w49i/YfhuHAt1CMjgCECuu3dIH38nG+xBdWAI/izJn0Xstfu1DrLt
	 vB/ZCPUB8yB6PPeS91p4ZZkgIMJN7bwtbwINk6ZXY8xfMI1OZXVz5U6ai0o+shA8j5MJ7
	 2U35f4jRwuK+l9XloxDwZ9OWRYHGKXgS+YMVGksh7SVvVQ+ueFjAu1VSDH4a5bjBCug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623974;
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
	bh=E5J2yrDAiWMgkmkmrT9F1mnSUKZAVD0AKtLk4ltquQA=;
	b=Dax/v9HzeUk3XsnUz394RtqBk78v/WaqMIEaokXBQCUHmlajyOtWXvO44lKHfduWp4vn
	 me9Gob4wTK2Art7DRbefCjOKgSOOpKPXhdSUasHtkPsUCBPejvWJ0oD2JducY8xZDMJQd
	 A/hpfn4hTE68ODoXIcgThjS/hSCqmBPV9lMCTcQ63BuaElx0+hBfLsAeZhl8ZddxDvHmW
	 VXhs+eircw1VKlaetEzPipJ4MvNqM5Dfjt5JyP4M+tu0xrSVxUkzYdJF3smfhykub78PD
	 LsbIubApLQyqlfqqqG0XnoRwk7xjySrhPMh7/7TZ0vJUW1+NDO/q8cC+XDKG4ClF6uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bnnVg5vj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.34
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013034.outbound.protection.outlook.com [40.107.159.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFEA606A698;
	Wed, 30 Dec 2026 09:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FFEA606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bnnVg5vj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LBYPvdP+BIj9cQkrnJpY0CHEDU/krLAPcEg8dsrDulzpb2SBpZKHzs/kHnZImVkAOJymKCwjBcC8VubUvWa2WcZ1fl5dgfmU95GbUcDhojSYs45M8SdH7+Ag1AaOgqgRheg3+9Wph1o/5VFNZOhr2GfhBdMouLD51Zfep/YPLXBp7+ztS6LC29aamPs4p0oGt1cK0nHntXpww53enah026sW+5zgh5LGU4bZCJIG0aEqlAHC1HvdC0xssbxk+QhE0IVI06JAVdc3zytuBnXHeMFNifYwORx0TkhT9pyXfJwz7GaBwQzhsM8JK4CdUOX1IXFFmKJgVJek/GI5wyyLvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E5J2yrDAiWMgkmkmrT9F1mnSUKZAVD0AKtLk4ltquQA=;
 b=Ktl1U/6+WldCzQDvgDoAB7IelVaz0jCvk7Dos2JK5f86Tn8Na9WxCGX95GN9WKDFBcy4inmHBIdQPd0GpSZNAevwlOqMypidznS2OfUBVbl8DLlYvi2y7UjbwPZBg8CJBDuByWVmx5Bb6JTSX/cuaGUUkKpjDbykFCyekVrBePeeBmq6GZ76sKxwqm1C6/E+8a7P1YkakvBOVmkRaB8YFraJqOT5O56hcLjXK1WpD1QNIm+1UugVtQqmzBS3+P6X1EqVu98LTgAmOOrmEfecVQJ1ls0GLc7qAPis8kIhocZ8Nuef/ksQ2ZVEdEWrpcuHH5NdSwXvK0ZGZaBhTU1JFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E5J2yrDAiWMgkmkmrT9F1mnSUKZAVD0AKtLk4ltquQA=;
 b=bnnVg5vjXmiThCbZHXuFqqPy5pDNenTWbgAz1vbQoEsF8rgHleKwbMVvrWs96V5PyJMnyD+ldyQH8HiJQs46q8yElYqh0AcFEfxjnb4IZ4YM2DyGZc0eMnZzRpl7nL1qyIXtiNPEJNHO5ndBi0G5i54CfDk4lSC4lvb5xEij+if8/afjr7BkFQk6UYVqaBdKgqo7MwctCK21/RDj7I5DKIma/xIzTJN7jumFmA1zp4cCwJGeg/vdNe8Y93Kz0EUxV5cHFOtY9FwjXjr4m4WZ9uhSWmkCiQ5EmS0AoX00A053wpQ7KdwspRMiRZc5S91hdF5xZsX6IEyfVeflQLsOsg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM9PR04MB8353.eurprd04.prod.outlook.com (2603:10a6:20b:3ef::22)
 by GVXPR04MB9850.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 09:46:07 +0000
Received: from AM9PR04MB8353.eurprd04.prod.outlook.com
 ([fe80::46ae:f774:f04c:a1bc]) by AM9PR04MB8353.eurprd04.prod.outlook.com
 ([fe80::46ae:f774:f04c:a1bc%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 09:46:06 +0000
Message-ID: <9e98580d-13e0-4b28-913e-cce71b727dc0@oss.nxp.com>
Date: Wed, 30 Dec 2026 17:46:00 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/8] ASoC: core: Add an early card removal callback
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
 <20261225-for-next-v1-1-2fb051092f4e@nxp.com>
 <sashiko-outbox-288071@kernel.org>
Content-Language: en-US
From: Chancel Liu <chancel.liu@oss.nxp.com>
In-Reply-To: <sashiko-outbox-288071@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2P153CA0003.APCP153.PROD.OUTLOOK.COM (2603:1096::13) To
 AM9PR04MB8353.eurprd04.prod.outlook.com (2603:10a6:20b:3ef::22)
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
X-MS-TrafficTypeDiagnostic: AM9PR04MB8353:EE_|GVXPR04MB9850:EE_
X-MS-PublicTrafficType: Email
client-request-id: bb7bfff9-8fb0-4b0f-ab9e-8bfe8e8261df
request-id: 7185daa4-2bcd-494f-3825-08df6659b9b2
X-MS-Office365-Filtering-Correlation-Id: 7185daa4-2bcd-494f-3825-08df6659b9b2
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|23010399003|376014|19092799006|1800799024|5023799004|11063799006|4143699003|56012099006|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zfqHAMCTAMwhv7upXLPPgewPKlTkcG8B9opg3/bzlVyecv31Xb7mEdHmuac5YoY79xAFmLo0bB4bCf6R262i0Yx7oY59/JbdoeJuo2cW0Uph0zKvPZdj+uBBJOw8Mikl8c+Lvglbw4f//i3FkaVz9R1/gg7ZLEqP6aw0fw8NczBivbFm+cihAEyjyZbaFCDDRy6J8ljpk4+fk9VkoGUPzivT0gwIzXPdMiHVf3r1L6qjolavOrvOOTwU1VZgdc+5CTbZQNqoa+qFExmu4Qgs8vFqHuETNHl4HBtnpQ9pQSNLuO9eIXxbLl82NVYwYzYaHJIl/B64AOPuAPDUoNuQKpB73m1Zv2FOa25mYeyfyKtO3HSJCy3pG0aXhV4R6YZNZ9EO/SpGk9nTZVOoEEOjyH+GhDw+BJ7kPUo2wldg9oeMXbrT+eNgQj5jyGHVDetB1bx5fs10INoakUaPZQYzCzV8/SIPIogfaCM9Tjcp3q8TJcPmhFTItk8C98U62dk6a4FqKQs5S0qDmHgbPZmjQRgSvINkNBIRs7vIPQIQiZxgJFcOtBeHoHoqVr0nh3qXOhxRgk9k/TzvnbkRVNcSCpyjk5gBmbXcAW9Zz1tWjQa4j7tsu1vuPItYxlx2Bh6ppybtnAKxfufjXF3LBojuW+JLK/IjU27BJYrGzCcIM4o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(376014)(19092799006)(1800799024)(5023799004)(11063799006)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YXk5elF2Zlpxb2ZJeUpPanVKUk1VTCs5TTV2b3ZLUUQwa2xBd1FuZFJIVjUy?=
 =?utf-8?B?Q0J3SlFpSmlLQ20rc1ZSRWpCU1pWWXV1MWpkQlhVQmtGMi9Vc2taV1JtZHFu?=
 =?utf-8?B?cGJSTzFEQ01YMExjWXZqaUdVVFlEWGFyN1o1OGtORThCOHV6dWlTVTRuTEpG?=
 =?utf-8?B?S0t0dHRGR1FMMXF5NGNxVy9ad0pKaDJ3NHAyOUxIeTBVcmFyN2pQRndzZHE4?=
 =?utf-8?B?NFp6UklSOHQ3UE1BRzF5ZXh5QytneGxOaVpFS3h1MnUrdG92bWZZWnhWbnRT?=
 =?utf-8?B?Yjg0RjVVNm41TThRQkk3QVlacEJ5SlU0N2FtallaaXpRTSswNTdQcnRDb2dU?=
 =?utf-8?B?a1JmL29DVWdSTCtZMEptQzhUMzFnZUVrV2NsNytuOVM1cXFpTzJoUjBiQzh4?=
 =?utf-8?B?bzgxdG5zZmNZblgrYjZBTGg4UUVIb29yRDNORC9wU3ZHalJQeFFOMEhDU3Iv?=
 =?utf-8?B?U3dUNGdxUW1IRFY1N05reXdVaFA1eCt4S0FYc1FyYUo2c0htcGsxaDJEMkRm?=
 =?utf-8?B?VDVjQnhzZXo3NmI4YjBlaCtRRmwzZGVubGhuZzZFeEpRK3pUOXJXV0psVDdo?=
 =?utf-8?B?aWowVTRjZWp2ODh1L213RXVZbmY0bTVkYkpFbzF3c3RFMU9pdDVEL1IwNkNq?=
 =?utf-8?B?dERDWUlldmdkaGtvUmJxSC8zaEdlT1lzbG95M2tFQ2R1cjN6c0dpQVdSL250?=
 =?utf-8?B?dDhoZVRqdythc3I3ZG9XcE1Yb1YrNnFocjB3RmRkcW5LTW84clY2UFJ6Umx2?=
 =?utf-8?B?NDFtVjRRTUNnNTB2R29uc1BXVGM1aEx3MXFCU2FRb2wzZFBaVVF2clhtRU5n?=
 =?utf-8?B?bXRSOW4xeWNBSWZ4dEZjSER3eUNNTFdzOGpWc3pFY3ZDeFNnVWhJQnQ5NkQv?=
 =?utf-8?B?bE1JYnpHN2dpWTNEc1BUb3FOUVE2bVhjVUIxZWJodVVFb0dvUStCM1RZVWxw?=
 =?utf-8?B?YVZmNnZsSjN2Q1lJNXV2WWdYSlBZWnI5NW9ydEZ0S3hOV1NYQXZNUWI0aWk4?=
 =?utf-8?B?ZHdaTHFpaG8xeUh0OUltNzFXOVpSN1B0bGQ4Z0JTQnRjUXFlSWtnemdXbnVR?=
 =?utf-8?B?aG1lS3BJZ0NPcFNuY2VoZHN6MzdqSjFLVzNma3l3L1JFNEp2NkpuaE5zWVlY?=
 =?utf-8?B?TXdENC81eEFpTHBzaTlKcmVyeUNDRGZIQ2V1UkF3WmtKbWlwNlBHbjViUmZm?=
 =?utf-8?B?VkxIblgwM2wvc21hcVpuUlFhaWR4M1o4aVdGUS8xUW5YYTZtdXNJdnZYbW00?=
 =?utf-8?B?MGRTYWZwamtMZUdvOERqamhoY2V4K25HdXgxZXpnOHJESThCdCtYTzg3YmNC?=
 =?utf-8?B?UHBYYzRCYk9WU1JaWFZSZEl1RWJUVnNvZ2pNMUZ0aXpIcm1BVFl0MXA4ekxW?=
 =?utf-8?B?dys0SnZBWnRDdGtINGYzekVWbTFhMDBHWGJUcytYRVNHRGx0QU5weXEzZHlE?=
 =?utf-8?B?eHA1dXBZaWxPSmtla3prZ3ZXekJ0SEFDMlVQNFJjMW4xSDVQSjByRkZvQWh6?=
 =?utf-8?B?L3RidFJLRW02azhMNVZJTXh6Y3hrZzZRZ0UxWFA4TFZxcFpxMUNTbStDWEpN?=
 =?utf-8?B?UGJXTWswRVBCM3l1ZldCTjFlM1l0cTlXK3pCUWh6bC8wcUdGeE5RT1Z2RWV0?=
 =?utf-8?B?TWhBRk16UDZuem1YMHFicWZNRVJEL1pTN1U2K2pGQ0NrQWZST1loTitoVkVL?=
 =?utf-8?B?TjFFQXZ6SWQ1ZVlrZFV0L2RaelBNbmxhREgzSkdJVlQ5dFF2TCtzdmFPV0pv?=
 =?utf-8?B?QjJxUE5TOUhoWStRQk84K1VqNTlSSTFTTVBBbmdKRERJMGZPbUhJcFEzdi9D?=
 =?utf-8?B?NnhZcGVvOWxJRVJ0UGNpWjZETko3Z21rQ1BhVThocHRDcmpRTkpRTXg5K1Rt?=
 =?utf-8?B?ck5xNG1lMGE2Q3JERWNFdGo5YW9WRXZnM3h3dkROc0tFUmlrc1dOaDZqd0ty?=
 =?utf-8?B?c2VvQnNRSENLVjdPNDVEYjNaOTM5K0R3UlpJZzVlWlJ2cXR1cTE0NzVHUWMy?=
 =?utf-8?B?cFhnU2RpK1dPc0tITGt6MFdhalkvVjlYRzhWVDFVQ1FORzgrUVlKNC9yNHp1?=
 =?utf-8?B?L3RjREp4WUZlSFZ2cjZaRUgzTHlBRFhxVExXQW1iK3RWRFdMdEJzK1I1RGpE?=
 =?utf-8?B?Qk94Z2Y1UWFyd2hkYkJUK3Yza1JaQ0hlKzNmdnB5WHpmcTNXeWpqaDk1U01Q?=
 =?utf-8?B?V3RZR1lSMWlFYzdRV1dNdVFwZS9QeEcrSVZMbWJ5dHBSRDRUb0dkakVCeGZh?=
 =?utf-8?B?OEFmOU15UDJONE9ZazVpWGtJU2xaZjZJOEhTaytKQnZSTDdjZ3dZNFNrdGs2?=
 =?utf-8?B?RkpQZDFIZ0QzYVVJcml6Vkk0WjR6bjE5Vm83dEdQMG1ta3ZoN0Eydz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7185daa4-2bcd-494f-3825-08df6659b9b2
X-MS-Exchange-CrossTenant-AuthSource: AM9PR04MB8353.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:46:06.7231
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UDEHOdW10qHX8E1obA9fIoWbtBAItpvCT64OJJLLCuwDeWmK7AjzUF/vLgP9BHbIPanKJQ0tg44mB+lSMzbx+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB9850

On 12/25/2026 4:32 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] ASoC: remove_pre() runs after snd_card_disconnect_sync()
> - [Low] ASoC: remove_pre() runs unguarded on deferred bind with
>   asymmetric locking
> - [Low] ASoC: remove_pre() returns int and bypasses soc-card.c wrapper
>   conventions
> --
> 
> commit 0b6a9bdc8c55d0db3e5e5119ea5064fc2ed901c9
> Author: Chancel Liu <chancel.liu@nxp.com>
> 
> ASoC: core: Add an early card removal callback
> 
> This commit adds a remove_pre() callback to struct snd_soc_card and invokes
> it in snd_soc_card_cleanup_resources() after snd_card_disconnect_sync() and
> before snd_soc_dapm_shutdown().
> 
>> diff --git a/include/sound/soc.h b/include/sound/soc.h
>> index b8703e4ee66bf..6ad333b9b6f66 100644
>> --- a/include/sound/soc.h
>> +++ b/include/sound/soc.h
>> @@ -969,6 +969,8 @@ struct snd_soc_card {
>>  	int (*probe)(struct snd_soc_card *card);
>>  	int (*late_probe)(struct snd_soc_card *card);
>>  	void (*fixup_controls)(struct snd_soc_card *card);
>> +	/* Before DAPM teardown, including after a failed bind. */
>> +	int (*remove_pre)(struct snd_soc_card *card);
>>  	int (*remove)(struct snd_soc_card *card);
> 
> [Severity: Low]
> Should remove_pre() return void instead of int?
> 
> snd_soc_card_cleanup_resources() returns void and cannot abort teardown
> or propagate errors, so any negative return value is only logged and
> discarded.
> 
> If an int return is kept, calling it through a snd_soc_card_remove_pre()
> helper with soc_card_ret() would match the other struct snd_soc_card
> callbacks in sound/soc/soc-card.c and include card->name in error logs.
>

Agreed. I will use void as the return value type.

>> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
>> index 5cb6d11ce60ca..4f2e8c30c8854 100644
>> --- a/sound/soc/soc-card.c
>> +++ b/sound/soc/soc-card.c
>> @@ -621,6 +621,13 @@ static void snd_soc_card_cleanup_resources(struct snd_soc_card *card)
>>  	if (card->snd_card)
>>  		snd_card_disconnect_sync(card->snd_card);
>>  
>> +	if (card->remove_pre) {
>> +		int ret = card->remove_pre(card);
>> +
>> +		if (ret < 0)
>> +			dev_err(card->dev, "ASoC: remove_pre failed: %d\n", ret);
>> +	}
>> +
>>  	snd_soc_dapm_shutdown(card);
> 
> [Severity: Medium]
> Can calling card->remove_pre() after snd_card_disconnect_sync() cause a
> use-after-free on jack->input_dev?
> 
> snd_card_disconnect_sync() calls snd_jack_dev_disconnect(), which
> unregisters or frees jack->input_dev before setting it to NULL.
> 
> Because card->remove_pre() has not yet stopped jack IRQs or canceled
> delayed work, a concurrent jack event can reach snd_jack_report() and
> call input_get_device(jack->input_dev) without jack->input_dev_lock:
> 
> CPU0                              CPU1
> snd_soc_card_cleanup_resources()
>   snd_card_disconnect_sync()
>     snd_jack_dev_disconnect()
>       input_unregister_device(
>           jack->input_dev)
>                                   jack IRQ / work item
>                                     snd_soc_jack_report()
>                                       snd_jack_report()
>                                         input_get_device(
>                                             jack->input_dev)
>                                           <-- use-after-free
>       jack->input_dev = NULL
>   card->remove_pre(card)
> 
> snd_card_disconnect_sync() also waits for all open /dev/snd/* file
> descriptors to close, leaving jack IRQs active on a disconnected card.
> Calling card->remove_pre() before snd_card_disconnect_sync() would
> quiesce jack event producers before disconnect begins.
>

Good point. I'll move remove_pre() before snd_card_disconnect_sync().

> [Severity: Low]
> Can card->remove_pre() run before snd_card_new() or any probe callback,
> and with inconsistent locking?
> 
> Unlike snd_card_disconnect_sync() and snd_soc_card_remove(),
> card->remove_pre() runs unconditionally.  If snd_soc_card_bind() fails
> early with -EPROBE_DEFER before snd_card_new(), card->remove_pre() is
> invoked on every rebind retry while card->snd_card is still NULL.
> 
> The locking context also differs between callers: snd_soc_card_bind()
> holds both client_mutex and card->mutex across cleanup, whereas
> snd_soc_card_unbind() holds only client_mutex.  Callbacks cannot take
> card->mutex without deadlocking on bind failure, nor assume it is held.
> 
> Guarding card->remove_pre() on card->snd_card and documenting the
> asymmetric locking and idempotency requirements in include/sound/soc.h
> would prevent spurious pre-probe calls and clarify the contract.

Agreed. I'll guard remove_pre() with card->snd_card.

Regards,
Chancel Liu

