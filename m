Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335399;
	b=KbmUXiHFmVdQj3SS1SktQ94Fq6Zr54OsUEZmtzBt23eJCFcLqXUrTiPWrC9ecmbqa5ZL
	 WsNlPNFRkBYwKb5AzfDykpXfu/v5ONn1pAul05WahVgoMx7g0ZOXUZsWZYpHdlX2WgQt0
	 KoTHS6o0menMR9cuE7bayX5n1Hqu/ZXdEDg+VwHyVnYJaAxiryuky/GAUWXHZ0+Yc6ZVW
	 OAPogzKdCFsL2Knadku4JEL3wFO9aq5Tlx585ldDKnHjdsgokhfkyqJRM5EzZAgNgBxs7
	 CuZUlXgdfTLnrYA3K77M7ctma+vBpfy81d8djgF4QueqZE1WsDXPwDi2Ni4HDPCA+vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335399;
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
	bh=HOUAWKmVcX+yLB6jMOEZPaWEbEmZeJF3DZSYnH8mi2g=;
	b=HlXzRp/QpvvwN12Yfhmhu8zQm8lh4Jt1sa+aqt0j3mbPOmksWVqND8TCnAAEsbyoDN0H
	 MnpRwZDwHMgE482m8G/34mKmTRt1n+QTI7UR8YSGSSclBi57bc69dktBFMcEnA2ySaRi1
	 xSpBEqkCCsDgSW+NQga8ILHYrPrt9Uc2xQ8jvPwQPpo4ZoAXFSFBay7PGLYXxqxcXDqIu
	 9cy2rgxRIJLMWtP2a9WntcUwdTgoQLOrKMmAmPpHJj10OFSPCRMB5aCSMaVmZwzXcDTaG
	 vwoMxrfzESgXu2dr1+VnILBx0+kxoqAtq55eWZuqx03JPfQ9msmBdcHxJ57jX4z4+3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=I9N6bRKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.20
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010020.outbound.protection.outlook.com [52.101.84.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525F6606A321;
	Tue, 15 Dec 2026 11:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 525F6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=I9N6bRKd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VxnOs/DO16fvpccoutaRUC5tZNnYIY6lE68qxtj1h/ZEHptV/g9IN8IpCH9OmDXRmDEOog1NzyLtUqJx1G/ec0qTMki/uUmbNhduowZ62g7/Li/Ig/UWrQvjrWtKZ1LtAZPD5555yfh1ndvwFqfz1frJsMYCfGor6W3Xr4Rth1FSoqKXrluULNdIHIvXa3RlEQYIS2fK4hzF3349pkp8aOgwnxPe6VVy+epxbjAdeOYj2M8kk9Owy5Ey6j7Y43zcPZP/XkCZm72QKtmr24lKjaH62VGMdw6xoY8osCkRo1EJsd4Yjp3U8DsCNoR74519L2NZvT6KJSRUtI2Ei3nmsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HOUAWKmVcX+yLB6jMOEZPaWEbEmZeJF3DZSYnH8mi2g=;
 b=LfZHgZMLutzvVTQxDNuYaJLUt5YieTJC/oG8CVaB9/PILz1TgTA47bTWwsNKcNhIM9J/WvjUSl53c+IDXInGNyPCHM+Oyn+uLPSqtGqNiGeeRAif1N2+x1CbtulhPCxk85W4Rtw6X7WBnWcgTbM7EiLDHPi/qfX67dcS83tXIfvaRUpS/fHtP/AxzYsl1ngEdGpb3p6ylLyFFR0N2D3/tfAnJ30qsmAEis2x3mUdoN0BkKf1yM68zS9/O5wG7ZSerDpayNw5b9S38ClGeuCsNhnY867hnxoCAti2itXbBLm66egBDiGQX5uRPm7tqH+d7O7r+6h+bz4YRhHVbZtyNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HOUAWKmVcX+yLB6jMOEZPaWEbEmZeJF3DZSYnH8mi2g=;
 b=I9N6bRKdh4a1ZCTVghcbF+3D8sytU8dpl8Ny3tyoneo0IGPmYCzhhDZlPZvgC/SvVKRQgbKeooz+Tqt5EDvwcfN2a1KRrl23/WWWrd5KhHG9cNSw4KE914JTA4XKNLlYCG+g92CciJ3uKwTCrIK9VzbOsTkMWsWrAyARxF0A8taeQ3Ie4anvNLT3ZehHX+CUeDgh1Zo9JK12UIylWuPg2tJLVi0VWeJdQke4OGXnySmGdpT3goHeX5f8X51wxLaWBMXinQWjx8Hyxn0ctyAYToKq67Zv3pUiDWAbLIOdyzRCJINGqL2cbWR+SawShxah9RuGturqRyR1RgHnx6nzRQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16) by DB9PR04MB9579.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 11:49:53 +0000
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de]) by AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de%4]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 11:49:53 +0000
Message-ID: <c11e780f-7303-4c1d-83a1-f9c8520ee04a@oss.nxp.com>
Date: Tue, 15 Dec 2026 13:49:51 +0200
User-Agent: Mozilla Thunderbird
From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Subject: Re: [PATCH v2 1/7] dt-bindings: mailbox: Add NXP S32N79 MRU
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
 <20261210-b4-s32n79-mru-msi-v2-1-1a6a67d990c8@oss.nxp.com>
 <sashiko-outbox-260982@kernel.org>
Content-Language: en-GB
In-Reply-To: <sashiko-outbox-260982@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P195CA0043.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:65a::11) To AMBPR04MB021426.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR04MB021426:EE_|DB9PR04MB9579:EE_
X-MS-PublicTrafficType: Email
client-request-id: be3e1cc3-1df5-4a1f-82e6-bf5f0ec652c2
request-id: 6daf3e46-22ba-4675-17b8-08df5aa18810
X-MS-Office365-Filtering-Correlation-Id: 6daf3e46-22ba-4675-17b8-08df5aa18810
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|4143699003|11063799006|261026121527099003|261022105027099003|261021135927099003|261022113327099003|261022075727099003|261021121427099003|261026140227099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xrynlpAFwqV3KWaTgk7ThepM/6XFKgRCaWsUwHCvxqwtYTQpXNG+AdRQr0CxTkS7oBOUhKMvO0aB6nlbeTueZS8SWpjsfEbiyC49CkyUPtpj0ioTvT90SHE6B6kgMp3hNsqOXVk0aSqueHiV+np3TL423+3QqmefBZstGBOy8aFw3mJtSMgr6CHaZ2iRlBn1sZyVLjdpTfmadkXYB/ufde8ZcGDvOeCPD0gpRoaEosT3SAvvdO50CGg3vTOKSrtBTPBr2daBRVlOJe4qjVBeSC1cTXU5MLV8UkKfedw2U2xCVB4Bq9uCBffYthO2ee5BMpxQMcD7sjskBKe9xChxgVXzOUsNpkVHb7hEOHhn3zahpjU1nkMC3nGpG1iVPsBOQy8E3HpeKYSeAykS2032QajCt32Jn2YrBtlYQFEWw98l8OzTsan7+/xx8ioTpCwMs57dTP2BMP5jr3Ey2n8WRf0vAr1ASm9uunqfQSgtdbJfHsZnREfXzKRRUwHvfMJ2LDHXu3K/AwM7lPQ9IdRW4bAF3J47ACjzzO/FxL92EpUM2Vm/RXjoBkvr/hdEMYznHXeur+CPO44LJnWLtCD0JsUWBnOljnMK6F5YwdpkqGiTXbRfOT9CBXKt2JxJfkc75P6sy/uKcou3d8ulPWr0hfYb2t6hvkHp9bCIiG7kmbc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261026121527099003)(261022105027099003)(261021135927099003)(261022113327099003)(261022075727099003)(261021121427099003)(261026140227099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K2Y3YVR6d1BVVHBXTFR4ekFUWWJNVUo2RWhtZXlDNmFXaDBhL2hDWUVVSkda?=
 =?utf-8?B?a0dWcWlRSWY3NXRxNCtHczI1SDRXeVAvNmJVRC9NdGN6MmQ4MDQ0WDBlVTR2?=
 =?utf-8?B?c3pIUmsxQ2JoTGJPeU12NCtMUEJMQTcydmpyenpOR3dwd1VEUm9WcjFacWtD?=
 =?utf-8?B?bDd0WkJZTUNKTFV0bGh4ZnhTb3FBaFdyK3pxeXNDamlpTmd5UjJGQUFHTHNT?=
 =?utf-8?B?ZWhXRE9mZWcxMXlFY21McGk2LzVYNTR0TEdLUXlvWWhpTVMxL3pwZnVaMkM3?=
 =?utf-8?B?YkJxbTdyZGhSSjdXM3lwMDJlTTA5b3NBckhtSmtjYXFubVcyTmdpcWpDTUky?=
 =?utf-8?B?UkRmRHhGKytaSzliaUVTRzI1MHFWYTlIcUtWUnhlbnZuUUVzaC8rbEJrUGdE?=
 =?utf-8?B?QmJ5bU8wb0JRSURmck9mQ0xUMW13OUxkdlY4VXBUYWsrZjh2T1Rmajdaa2xI?=
 =?utf-8?B?Sm1OTEZsbFZHVktFZnE2Wm1aQzd2QzZqSkE4ejFHdWxiUjMzaFVQR3JNQURy?=
 =?utf-8?B?Rk5Lc1VvS3VZdmY2V2syeHJxVXE0TzB6QUhlbE8yRWdMS2ZoYTNhS3JwQk94?=
 =?utf-8?B?MlpwQWhWVmMrRFQvMFE2Y2dPVmorRm4rUGZTMzRmbkVSUTkvcFQrK0RvLzht?=
 =?utf-8?B?UnpVZ3l1endRdjlHNmRhdzRwQ3pad3lJRlRJdVJkSUFtUmRCblkzWVBXN1Zp?=
 =?utf-8?B?MWNLRi9nU0Z5S1JjRDZmVURjTU5vaFBIaFBrc3RwemwxTFAzclkzV2oxR2dm?=
 =?utf-8?B?STczdk5nOW5SM2ZQaktSK2h3WHorR0NTSlBreXRhVWF1SDBlb0NQRGNMZ3Ew?=
 =?utf-8?B?UGRzRVJBaTlDaVJFSzBRQXdxS0pQVFpDNEpKVjdQdm1LNC85T0F1bHFGYjNv?=
 =?utf-8?B?MUltWVUrTS9OeU8rYWc3dDJyQm9JT1hURkp6d1RWdVhDVVhOc2RHbXV1Q3h1?=
 =?utf-8?B?SnR6RjZiTjN4eHFQUXBqZmFnbGY2MXlSVDZrYVNZaytRRnNOeUloS1pQcENT?=
 =?utf-8?B?UXdtU08wWU91ZENpdDlBeWVCN1FIalpCWlRxb21NcnlXbng0blJkVksxaUNC?=
 =?utf-8?B?azJmeldNWTdNd2lIM0FPekZIZTBDai92cmJnbzlKMzFNbjhhai81UitYa1Jm?=
 =?utf-8?B?K3pkeGxiL2pteWJJYXAyR2ZBWGdGODhEVFU5OE9rQkcvYmpmSzRvR2tMTHM5?=
 =?utf-8?B?UTFRSm9QdjZJVzY5S3NVWXBNejBFWTJBSVdDSU1VU2FUZ3BPYmdGaGowWExZ?=
 =?utf-8?B?Q2FQZGNqZEYxclVxNEc3ODdaMysya2tyYUhMUHIzemlMbUJxTVMyNDNVVFZs?=
 =?utf-8?B?NjZTblIyNUV2d3I2WnJZQWZLcER6czQ1V3RvVGF0NERPbTUybjNqRlc0a2Vy?=
 =?utf-8?B?Z200YkNUeXNhNWlpZkF4N1EvdHdTVWZKREpBZ01rajg1ZEJnWmsyOGJMOGVQ?=
 =?utf-8?B?REJ1VGkxM05JVjQ5TUloZ3VkZUZNcFlTejBHaDcxMkdIc2ZqWnRjU3JRRmlo?=
 =?utf-8?B?STM5Q2hZNmUwZ21Rd2tlaWFYTENDQ3U3T3BTQnZEVTJkVmRDeHZDc011b1Jt?=
 =?utf-8?B?bHlMdlh1blorYnR3SEhyTWhKK29xSHlvTkovcHhwQ3IyY0h5ZFZwOHp0L2NE?=
 =?utf-8?B?VXVFZEhKaUZuNUwzMFkzWEhUSUxiRFlWaXZTMER3LzZic2Y5MWdyM3hZTE1S?=
 =?utf-8?B?ZHJ2NGhBZGUrdmFoNy9qOVI1cUVNSUJFVDZodEdFRFNzR0ZyWUJhcjNleWdQ?=
 =?utf-8?B?NmhYeENaVFVUSHpSNC9KK2Z0MUQzeWFKdjZURWZSQkNJQVY4aFJuc1FGR2JE?=
 =?utf-8?B?eDFXbUE2SFdtRUJqZ1J5Mko4YmFEaWtqOTM0ZitSVGE5MDA2V3QreExPdXNl?=
 =?utf-8?B?TlJYUlpIRmNrNXhiQk5BQnBabTFKbmxvSmdJY2toeVdGc25ONUtuT2xMR1c4?=
 =?utf-8?B?ZkppRWh5QkVLVE5kN1U5THZMYk9LYlcrcm5MRm1yV0RKZnh4WXpLSXNSVWU0?=
 =?utf-8?B?M0VZcmNOU0ZqU3l3WE44ZHNuaXUxbFJBTDBtMTVyUEdlekZJSVE1WUlZL2dM?=
 =?utf-8?B?d1pzTlNHaEdpZkUxdWR2eG13UVh5bXlLbFRoR2c0QlVTRTdTWkhXZ1FEMnpM?=
 =?utf-8?B?b282VElYamw3UWNSeVplQzNLWEY4L3AwT2VJUURibStOc00zWGxIbUJaVTVl?=
 =?utf-8?B?YnorUFRJNEkyb3hBbHhtb2t0MTVkZ2o5WUQzcnNkYWNxSzdxQlAyUnZjRTJz?=
 =?utf-8?B?bExUSVdTeDcvNFhaVWZINFdwUkIzZTBUUU5OeFRzdDNmNFQrTzBoR1ljS2Ru?=
 =?utf-8?B?ZWg1aE9vdTczc3NLNXdBRHVGUzBsRXVzRThNYk10cGxKSkVoNmlzUWl2cmxX?=
 =?utf-8?Q?QTtydbSRaEbSW9Qw=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6daf3e46-22ba-4675-17b8-08df5aa18810
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB021426.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:49:52.9499
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WlS3aI5rOeRO5Z38sz7LWbV2XIwj/UB9ePQfQ0+K7WMMp0uC8FJPq0S/qVy6dCzWoRPpxMap8cCjJmYHbf7YN7wPITt8HJunXjnLpUMtILo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9579

On 12/10/2026 2:05 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: mailbox: dual-role MSI reparenting drops
>   required #mbox-cells
> - [Low] dt-bindings: mailbox: interrupts listed before clocks in
>   nxp,s32n79-mru.yaml
> --
> 
> commit 01dd99506b433f1731347b6c6a2a7f0724b90cb7
> Author: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
> 
> dt-bindings: mailbox: Add NXP S32N79 MRU
> 
> This commit adds the Devicetree binding schema for the NXP S32N79
> Message Receive Unit (MRU), describing its registers, interrupt, clock,
> and optional #mbox-cells property.
> 
>> diff --git a/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml b/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml
>> new file mode 100644
>> index 0000000000000..8ab3c912ec4de
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml
>> @@ -0,0 +1,70 @@
> 
> [ ... ]
> 
>> +  An MRU instance is used either as a mailbox controller or, as a child of
>> +  an nxp,s32n79-mru-msi node, as an MSI frame.
> 
> [Severity: Medium]
> Should an independent MMIO MRU block be reparented under a synthetic
> nxp,s32n79-mru-msi node just to select its MSI-frame role?
> 

The parent node is needed because the MSI frames have to form one MSI
domain. An MRU has three channels, and each vector needs a channel of
its own, because the IOMMU cannot isolate the mailboxes of one channel
from each other. The NETC PF uses one MSI-X vector per Rx ring, up to
the number of CPUs, plus one, so it can need more vectors than the three
channels of one MRU.

msi.txt does allow several controllers in msi-parent, but Linux gives a
device one MSI domain, the first one that matches. With one MSI
controller per MRU, a function would get at most three vectors, all on
the same interrupt. Pooling several controllers per device would need a
change in the core, and here the frames are only ever used as one pool,
which one parent node describes directly.

The parent has no registers of its own, because the MRUs have no common
block. The arrangement is like the GICv2m frames: separate register
frames that Linux pools into one MSI domain. The MRU nodes keep their
own reg, interrupt and clock. Only the MRU instances are described under
the node, and the ranges window only translates their addresses.

> This encodes software role into the DT bus hierarchy rather than
> describing the hardware.  In commit "arm64: dts: s32n79: add the MRU MSI
> controller", the same MRU block changes parent, unit-address, and reg
> offset under a synthetic msi-controller spanning a 15 MiB gap.
> 
> Because the MSI binding reuses this schema for child frames and forbids
> #mbox-cells, #mbox-cells is left out of required here.  Standalone
> mailbox controller nodes can therefore omit #mbox-cells and still pass
> dtbs_check.
> 

Right, that is the cost of reusing the compatible. The children reuse
nxp,s32n79-mru because they are the same block, and the parent node
gives them their role.

DT maintainers, would you rather have a separate compatible for the
children, for example nxp,s32n79-mru-msi-frame? The mailbox binding
could then require #mbox-cells, and the mailbox driver for
nxp,s32n79-mru, which is to follow, would not bind to a frame. I can do
that in the next version if you prefer it.

> Keeping MRU nodes on their physical bus with #mbox-cells required, and
> having the MSI controller reference them via phandles or use its own
> compatible instead of reparenting mailbox nodes, would avoid both
> issues.
> 
> [ ... ]
> 
>> +  reg:
>> +    maxItems: 1
>> +
>> +  interrupts:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    maxItems: 1
>> +
>> +  clock-names:
>> +    const: ipg
> 
> [Severity: Low]
> Should clocks and clock-names come before interrupts here and in the
> example node?  The canonical Devicetree property order places clocks and
> clock-names after reg and before interrupts.
> 

Agreed, v3 lists clocks and clock-names before interrupts, in the
bindings and in the dtsi.

Regards,
Ghennadi
