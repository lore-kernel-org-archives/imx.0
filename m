Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797921331;
	b=2m9mdAqQbsuvPsXuwbnBMwvWa0nJc+XGdTmte9R0dXbjAwkHBwDzc2SiiYaSKw8cNu8x
	 Cr339xeg6JXa7Io2fLEoeEIGjo9r1d8kuB6YkatT1slFXJMgCHfU1KVdihAzxGWEzlhDn
	 mLFjBLqFQJ/qdYr/OR2ocufqZw0LBINd9188zcDNpXgq2sRg+xw5ioJGRKlNkJuuRyxHU
	 bXkJeAWdsfgLhDKI+jHLaYvVhr1TLuoq+nCGWM4hbZsNhYnu+ybiFpQDonMApbKpb/R/W
	 mG445hxtf8X7KS+JslihZdlRRliwrs+eGA2F5RNwJBet65dkmeh3iQG5NqOhWoAoOSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921331;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=cwEpXVaUND6BUw2GfGWHl8AzVzzDKHwNa6KV6S3A08w=;
	b=a77OKzt9jI1e9EcQ8Qm9CJzVRkVgtrLr/XynV5ijkY0V+pVobixbTUJGeaNZ6wKvKLom
	 44nvHIIPXNSP+H24flUrrF6LfOm0VnV3poJe0TjKXGfR1wVdL2wCbdeakwpd/lvwelf73
	 OCi3TGaFO3p+uQQD5lonWXQK5J4RNXMq3zQj74dFvum8gzEvqsSK9/71D/4Lz2FUypgJf
	 UKum4IcWz/DMr1vBI8/WzWNvSFlO5zl5ngQCvIiXn+VkxrmzJdvMmJnljiOr9VLiZWwWS
	 kYFb2XKJihnLGt0ZqnBF04IETrl1axHlc02yPlN/DgTbgmot70dyz+uy0UZTdARolAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bqy5inkA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.46
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012046.outbound.protection.outlook.com [52.101.66.46])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A0D606A683
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 06:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A0D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bqy5inkA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=molNRiUM0v5EKm60BV8wuf4rBHYJlZrL3blgPQd2Ax62hVOPIJPwsDfjZtf/lCftJ02lWQaa2KuUd40JeXiOQecQl65S1Klzlwj5my4Gkv8j4L0JVq4owQYmrguLvglomqsU3aandih8IKas7Ra6QdgazdV5bP3FsBysZ7U8YdskYxFHuGg/GR2sntMCvom8lsjvomDRr8WrV31Bfuonjml8FnaodBEDiWeG7ENyRYFilsylmxGujxJHQq7trNBTYFJpnBicc2NrdytNLk0XmPZOo9lZyCcSAnX8OpvkrKIOSId6JJQ3aWsKvPsHY9e8FiCyylZWXkmDhOcoEM/i4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cwEpXVaUND6BUw2GfGWHl8AzVzzDKHwNa6KV6S3A08w=;
 b=x2B5Y7NorKCUWsWN3tXpX3jTw31KTMYwE0zBzueoIEvPHUGMRBEYRS02lnVLHfktdVlwGQBUcbrneJSPj0aI3D/AQ23+UYksq7K/UbSMpgMksKU1lRuCPsp7GoVJZXNFRJZxyw9GRBuMX0+Y/zpFAGVcVzSzHciADOgkfFCaK3plm1XKKOlAg6A0BaKOAkrtWJEkyH/ydoCkrT3C2YGO4XysjpxgiPQTqykTIILgb/aiMxFQPTQY642EmgAp6WTGB4F4bKmB549AFVOFnORI3Uaj8YdvSpxtUBfmR0nf0KExXTayqJ7LqgDgR2ErzMJMM1MkkhIi37xCk10tlTP4eA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cwEpXVaUND6BUw2GfGWHl8AzVzzDKHwNa6KV6S3A08w=;
 b=bqy5inkANkbpcPUsCj4iPwrFhydi32tAM7A3w2cBPv2nOCtQl7BypYNxhjxZ9Nd9gYe8SOsuzNNd4VD/QhINUVbFN5QX558GQIM6AUd+h69rWnz82pgYTgtIS2+37mSfXqaR4zOvvCCRwCnw6UB+MhNqrc+F3BIJZfFEFtVb8U2iUO3GVtExrxwfmEWjkdUau9uJt/Ja9eow77ndOv6zTdI2UVwMeugJXQ/RuPAkrLiI/ZG+fHErT/oCsI+du1D8Q6/aoJGs2AFmVwxuWGJ+gEYBJyDxWDyrbTUEC0tkI/2bFCXw0N4n+i0dSO8u/PpEV5gxaxiD9FtAQ+xTlitFqA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by AM7PR04MB7142.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:35:28 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:35:28 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Tue, 22 Dec 2026 15:34:38 +0900
Subject: [PATCH v2 1/8] media: amphion: Require runtime PM
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-amphion-pm-v2-1-95b9b4f5eb58@oss.nxp.com>
References: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
In-Reply-To: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SI2P153CA0004.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::23) To DB7PR04MB4698.eurprd04.prod.outlook.com
 (2603:10a6:10:1c::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|AM7PR04MB7142:EE_
X-MS-PublicTrafficType: Email
client-request-id: 10d8650c-25f2-47e8-82cc-1cc1780b3ba9
request-id: d21d0f2f-5dee-435d-f192-08df5ff5c471
X-MS-Office365-Filtering-Correlation-Id: d21d0f2f-5dee-435d-f192-08df5ff5c471
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|18002099003|22082099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	PXxD4xLqKZ7igcAPpv4OSLICF4ZXKTs3HLkL2kw8qOhbbaOu+iW1C9mGPouIYJwBEXwTpis2xLSzJcRdDnruKh5I5CbFmFL/+0PCnHhQcBoyNIgUTmke+PHauqvcB6EQsxG6m9sQjCSeGpUg9tcC5Cijfn2jdsXJeautI3NVgKjdqkdZvLkeU8Ksyir9cvH/m9MWPgbyQjKN5gd3J5jEgD2/4XXY8ZksntIwJKwxPzOsY0PKsZXdyIUKNKH9rPBHEyVmDceiGTy5tvSWbDT7meDdHcCF0befU27xX3+ojrNaRg+Ks76rLNl2rjkso+tpr95ybf7tF90NzAvFAwEPt5EtqJYXErZD2qkFmL1y0SqMLlNdX1rMalAW9enwiCJLJSfiovluvekXQzpZ5Qr0yAyRPM+zawLoGwiffKSXRrB0ICs/ZxJJv6OT4mLJpS95JCp1FE0U46a4M37QB0lwbVIKtevoR2oFYAoTxnA+CiHzPOv05pJpIS1q9xxDJ5lXhYD/RszLUzXnpIeanGRJ6Xv7+Ig3ou8mDx+SqhVRh66e5AMLBV//SlGiBfUN19tMDl+bRhgqePEKksDnKqJUJ/lWlnWd24bzdUgNafxyal/c1GieHc/D6lqOpcXnRy+T3jYg0z9dJ44+20rAuUFmqHyyA33kzPFFs1AUFjLvMdU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OXoxSGNTTVlxN2Y5am5vWk5mUUt4N0tvUE5vbHhFOXhtLzdnRjZqQmR3dG1G?=
 =?utf-8?B?cTFxd3V1T2daZ2R2dExZdktFakN3dEUralNueVNHQ1J5d1J3WUFzREZYajdJ?=
 =?utf-8?B?ajkzSjRCaDNjUGJDaDRNdlpaQ2lSUXJMVHFBaWRTa3NFQ0JscUgvbjFpQnQ4?=
 =?utf-8?B?eUd6Qm9SSDg4dkh0S2J6S2JIYmdISXhYbzlob1BOd0FpVS9GQ21zL28zNkNV?=
 =?utf-8?B?UVhkN3E2dmE5N25iRXlERkF4L1hySWs2YnFoNk5EbmEyVi9tc0kwem80c1Fz?=
 =?utf-8?B?MUNEd3F6bjJFR3FnVnk3WWxOYUl4RXdHYkdvck5jejdhbWZKaklKOUtwL0kx?=
 =?utf-8?B?WVBEdlVoZForTlR5UjN3T1FtNUpDQUJQVTVFZUFibVJ1UWJPZDdlZzBKUkRS?=
 =?utf-8?B?WFB4ZWJUYmpCWXpXQ0lLSnV5cVZRNVl2cnpCZEMwdVh2d2xMdHY0K1RiSk5k?=
 =?utf-8?B?SWp5TG9vc0tzUHJZMzgxV0ZmeWl4UmFiZk5rTWhucHBPRFNsZW5KR0JrSWhy?=
 =?utf-8?B?SGViWkN2NktkaUFLOEhQZjY5TWpiY3psQVdFd3J1eFY4UWk5S00raUJtTHhI?=
 =?utf-8?B?MmgzRFYzRjNHd3I4VXVYcGp2SDQrOUlPV1RsdHRXVlNaS1hpQnh3MUxmUW9r?=
 =?utf-8?B?eGVBaHJ3S1VxWmZ4aGVUV013YTFISEdiTlRlSlFVYWFYanUwUzZzYTFxbkd6?=
 =?utf-8?B?Y2JzL29MY0IyTnlpNzBoQ1hucTFQVkIxVUczNlJ6QTBtYTFGOENvTGVnMEIx?=
 =?utf-8?B?ZEdRZm9jWlFEZnlpKzM3Y2x5Y2FtcFc0NzhZNEd0UzVGei9BM1FoWklSdDlR?=
 =?utf-8?B?Yk1BUVZmelFtWUdiRVRUa2g3bEo3ZmNzaHdEMm1UV1A4WEFIWkFXT1FEN1pQ?=
 =?utf-8?B?TWJPR1dkYXE4ald4Q1lET0R5c1B6QkNFNXl0Uk5vNnhUZXZaY3N5eDRuc3g4?=
 =?utf-8?B?cWs3ZjhCeUdFQUhhV3VTaHlMeGdWdTVxenNlSnhYcU51Q0Y3ZUhOcE5RTG5l?=
 =?utf-8?B?bUNMTHlncVFmR2ZxVVhBQ0s2eWdySzZXT1Q1Z1NtMXc5ZlliK3JpZ1RFRWlr?=
 =?utf-8?B?TGw0YldwcTZ6OWhyb2lzT1ArdW5IWk4zSWtlSmsrbzFOdUFEbHM3a3VVODRD?=
 =?utf-8?B?VHprVGlLbERZRVBFdFU0dWJZQmxQNDZtalBkNnpIZy84RGROaWxsNXlUNE9R?=
 =?utf-8?B?Z3cwbUZXT2ViUnF0NnRTL2RBU21UNERvVFI1amNtQTZwL1piMk9NWDJSNlV6?=
 =?utf-8?B?V0hzZ0NYYy9Iajh0L1V5WjZCSnpUaDQ0NHp0ak1HZmhrQzFockw0Q2dad3FV?=
 =?utf-8?B?SlY2RWhHN3gzNXpYTE5hQVpGWnhGNnB4VjBrTVp6dFk1NFRIazFDT0U4WUds?=
 =?utf-8?B?ekZDUGwrQlNtbmdzYjJTL1JDeVU2MSszbkVOUVczTlhYcDdkU0FHc0NnQllU?=
 =?utf-8?B?SWloa0FWNjZuRzNIQjJDb21CaVNpZksvY1dUekhzUnQ1b1pQMGJzODRJeHps?=
 =?utf-8?B?TTNkTkZIM2J4Tk5iMStOMlNqVURGZW9DZDc3bkRsQ3U2K3RPMnEzYVRpUnVs?=
 =?utf-8?B?NDFET01uSWxMaGhKcVRCZWFrcUN6Q2hYaExwVnVTL0JXam0zbzdXaUJwQ0t3?=
 =?utf-8?B?elpNNjBGYzdha2pVbVdRZkJpcEhZeUhlMDV1OGFzVFl0dXp6WS80aVpTQ0t3?=
 =?utf-8?B?c293QlVVVlpZZFQ3TmZFWldheHF2THFLU2haV3o2UWlJWEVrS0VFY29XMEln?=
 =?utf-8?B?NkZHYkJ2YnRsMktVSjNCa2lIQUJlRktwdXo1S0lEZ0ErbkFMd2Z5UmdqWVNl?=
 =?utf-8?B?TjZNWlhRYnB1OFlaaVY3dXJtSkdNZ1l5OVk1T2UrdkhMWVFZaGpxenNvY051?=
 =?utf-8?B?WHRUcUJ5RUwvSUZCZldoQy9SRGI0UFhjVjFjcG1sTlJMZ25mdEhrTVc1STNW?=
 =?utf-8?B?ZmpiUzBQNEkwcWJUelRTKzMvMkQ3UTFxTXhyNG43Rng0NWRZMDkvRnlqUHBU?=
 =?utf-8?B?WnBDMmh0eWlIVXhtOTlTZkkwd2dTUWJxVVA3UFJQMUNqdEQ5K00rdSs0b2pp?=
 =?utf-8?B?MEVjUGExV1NtejN2Q2szTUZveG1ld1RWOVMrSGNVc2ViNkFBSHpSTERrcTl1?=
 =?utf-8?B?dXhHL042M1p5TlRoQ0YwSks4VVlFRFdLMFp3NHAvakNWUTdxVUFkUHlBTmRV?=
 =?utf-8?B?Qmw5QzI1YWRRTlc0Z01ZYnVhRkJtOWFwdzhwdWlNL2Y0aEdXbDlrMFRtblNS?=
 =?utf-8?B?dHp0U3ZHQ0hOeXJ1K2hWbmF4dlZTSUVwazdpNjBSTUJqVFB6MTdQeGFEcFFz?=
 =?utf-8?B?TkgzbFlIMDhFeDZVOEY0U0xtNzdtT2I3c1g1SHVrQVpCc25oTGYvMkpFeEc1?=
 =?utf-8?Q?+Zm2CBOxftNKeQk2+7RTbQ6aJZBV9eRXQ+6OB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d21d0f2f-5dee-435d-f192-08df5ff5c471
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:35:28.0468
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EbaZ176Mg3qWIOyK1FreD6xzDNye0kgU+uNowV9sBcWwl7oJMW/ECg84s2goB4ULOcKCjBgekBBucz8mMaT6jxXtcs5dvpBU6xJoZsjbxNybtpVJVCTqUwSyj/ruJHs9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB7142

With CONFIG_PM=n, an Amphion core can probe successfully even though
its runtime resume callback never runs. Without that callback, the
driver does not request the mailbox channels needed to communicate
with the firmware.

Require CONFIG_PM for Amphion. The supported i.MX8Q platforms
already select it.

Fixes: 42356ecbdb69 ("media: amphion: add amphion vpu entry in Kconfig and Makefile")
Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/media/platform/amphion/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/amphion/Kconfig b/drivers/media/platform/amphion/Kconfig
index 4a363e07ccc9..875dc480d032 100644
--- a/drivers/media/platform/amphion/Kconfig
+++ b/drivers/media/platform/amphion/Kconfig
@@ -6,6 +6,7 @@ config VIDEO_AMPHION_VPU
 	tristate "Amphion VPU (Video Processing Unit) Codec IP"
 	depends on V4L_MEM2MEM_DRIVERS
 	depends on ARCH_MXC || COMPILE_TEST
+	depends on PM
 	depends on MEDIA_SUPPORT
 	depends on VIDEO_DEV && MAILBOX
 	select MEDIA_CONTROLLER

-- 
2.54.0

