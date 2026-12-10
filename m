Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796875851;
	b=4p1/nJ5N1LVSz3+12pqcrIs3PsDmGlR1vBuK0dLSXuPnd4KExbm04jOYXiidahzrwXLi
	 nH/j4UKm4a2NfKuEql4m2YZ6gILMobp03lJDS40xSq3hK9nm/w4onz7wJ+f16CBk0F7fT
	 azmcDOcwxpzKnF70aO4n6iSu/knTsFyxFTbeHVJJmbc4Ku7EEVLnDOY71vzL3d0Vzl4fm
	 9+C4CAAC477ib28ForZ6tAuiavlNg0LvwKP8fxvLBwEt1vnGKdYo15xghtfc6SdsiPaFn
	 61ZFsrQCLea/NiBLI+gHiuwC1uGr14cJ+magWUwA+Wq+f4JFqYfZgWTgYsfjtF/dsfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875851;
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
	bh=4i8Y7/LYPUSA5timf9/vrxGmmrNGrTTKw/l9Rf7PQFU=;
	b=gk3uwFNh9Nldq+4wmO0/Zfor17VXO2+Kwv3kZPtkZnduCu5DECnWfxxvj7ItdEOLBdbf
	 tE3d4VbLr1GBzo0ulF14zAoaidRL7UEsiVkqFIhHT2xYzsGY4P6Mo0re5mbrvADCaHdYC
	 g6KhifFJt0QdIXp9Kh08ERsGuSF2ar129YCDMK6e/QTYefjqbahALhMGSrRKMvUcGGZDq
	 iPr6pAG+7xs8Yv+amtcIzEg96ov9LeOaJc7aZ8lq5xzMEGeBa5jeQrMlLI/GJKrgfuX4Y
	 QckeS98Lhkhj+bL7rBl/OoLIydTSgFXArmJiSLFDfw9gXjNudrVZrw/owqV9+5gBgxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AL9dNgVl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.55
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013055.outbound.protection.outlook.com [52.101.83.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762A6606A31A
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 04:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 762A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AL9dNgVl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t0S2RYnvnhXdHZL38eQTD42QP2Pr9Xndfzdl6pa9vyU3V2oOPtFFWXH3O+DZ/8rteM4olpNWb4iDCX0sRnPQ4bD7kEyf2kBE+8vqIzCaqS4geJyQcyaoAuGxRpiXOFUWJx696TNfV5nrgSh/8JnLXhQjkYlOpcIL5CD4TG0DYq4/TUA1lbU7oDySrc13Q7yzzchnotQylX785QyuegF8F0jaSsU24mlxq2xykp+6RijdV2zwkB3Y4AyYI7w8jczyEV29vAgdnM2ENtFwmKxf3SMM5viV1W8CP2TKn10enlypZEBfF89vrzrB99mz7sGmox2IQWBnQwoH6taImpCsVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4i8Y7/LYPUSA5timf9/vrxGmmrNGrTTKw/l9Rf7PQFU=;
 b=vEK2eAgFFFTZ53HN7rRfvEitVnHcKomKwMwmkbNb4qOX2eLwJZJ22Rdum425UKpN/KxMltKiKyAQKQkz8NZEBPuBpn7XTuvhmIhv48KXaJj6khHmcTVPQUDTtwzLZRdYriTOiXq9D/b5umEOZ0vqexieSdM9Ofwc1q52FUNw9BayR+Vhx/3XOnj7LG0ICCxLZzJYZ4u4UBcPwFc1yiabUFRHqDpI5LBkGtgQ+8W3topWFbYOxEo+NxuHuGh3JVrPyaubh1C7dCgm5Eb07JSDCDY3JEK2HbWobWJdXVBm3spIFBQMDgOtY4XKmp28spcSrswpPIpjBUWU3yYaajsbvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4i8Y7/LYPUSA5timf9/vrxGmmrNGrTTKw/l9Rf7PQFU=;
 b=AL9dNgVlpE1iQJzN8GW+InV+7VTiS/6Kz1MUuDVjpZ5I2kKos+AZdDieVo2fXTFBkgLlk2NoQ/3y6zLj6++6LdL99/Ht22Wr2eVa3lU3JqNNmghG+jqpzRgUS59Jr9Wi138PWiEJ7/0+I0qwbwI7n8st5ZW5nkrvVPPq25Ds8AvB6L5EnVqftOUhpxJjSDdS1sQoG7WvndMND/M4AVLHkfcyTEzosxtxeP3oROQt57wDrk3DcxMWNlQI5w6gSU/BQZq0KjqjKns+zZfhvxCw6005oJ2+FL9TKyuAIyQtInJkIYf6BODVkaNgiE+gHRST8OyliXdLZ5cEq+d4tePNtQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI1PR04MB5807.eurprd04.prod.outlook.com (2603:10a6:803:ec::21)
 by AM9PR04MB9001.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 04:10:46 +0000
Received: from VI1PR04MB5807.eurprd04.prod.outlook.com
 ([fe80::3da4:2827:d637:37de]) by VI1PR04MB5807.eurprd04.prod.outlook.com
 ([fe80::3da4:2827:d637:37de%7]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 04:10:46 +0000
From: Joy Zou <joy.zou@oss.nxp.com>
Date: Thu, 10 Dec 2026 12:15:28 +0800
Subject: [PATCH 3/3] arm64: dts: imx952-evk: Add PF09 and PF53 thermal
 zones
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-952-thermal-v1-3-40ad2068ea44@oss.nxp.com>
References: <20261210-952-thermal-v1-0-40ad2068ea44@oss.nxp.com>
In-Reply-To: <20261210-952-thermal-v1-0-40ad2068ea44@oss.nxp.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Ye Li <ye.li@nxp.com>, 
 Jacky Bai <ping.bai@nxp.com>, Peng Fan <peng.fan@nxp.com>, 
 Dong Aisheng <aisheng.dong@nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Joy Zou <joy.zou@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2PR02CA0163.apcprd02.prod.outlook.com
 (2603:1096:4:181::18) To VI1PR04MB5807.eurprd04.prod.outlook.com
 (2603:10a6:803:ec::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI1PR04MB5807:EE_|AM9PR04MB9001:EE_
X-MS-PublicTrafficType: Email
client-request-id: a60d2845-4621-4c95-b119-95ea02b2c49f
request-id: 7bff5f13-9f36-4c5f-6426-08df567390e6
X-MS-Office365-Filtering-Correlation-Id: 7bff5f13-9f36-4c5f-6426-08df567390e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|23010399003|366016|1800799024|11063799006|261009223027099003|921020|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	z5JJ6yE5KYXi6ZCNeYsbO5DYOEPfdfPFzytfuEU16KjC988TWixKJz9xOGVPCqmSWI1VsZ/fFlZn9B7uOqQQe8xbASfPZElukRovEWWECMhUW1ecE0EswMrIbJ+YQbps9M7Aw5UwK0TZhbuDTNCYQUCV3jQAzmEeGO/TfXoPNFaNvjup9Bez0Z2wiVCI2ZcK4/DNnabWwh/ZXLRZiQFM0C6Ub/vK9Ovf6P01SvDHhTxlrd2ZSQkftwTvhhv2x1iZpY4PhTblu6hMQgEFX8Z5HqkSn0lj0BvYrt1MEbW0PSGwIEMl7Fn0S/d9eohj8N4vBfM2Q/bH8IPuZGYq/XNnsNw2RpSruIcv8BadumWc5Ntah6rNweE7m0rW+uswnVTgINPBAwbWACr63bLHtJNO1/5jzQlIM5txi9EUgBZmSm/4At2ngxVkNvg7z2gdi2qZclMRQdZU+uzY31qqFFrwRAN7Q6wodbmuLi/wyWrCbdGx+PFe5lWhii/tR+sTZ3VzYjUs7038B1DswhzUWfT70xo+4cnkYl4W/Von3Bgl4xrLNgoyS9YhaxE8RdV8c/9hjtENOBpkyPCkE2nsDMp2bEfai7l6GyQHPzIN5seIpVelsEM1a0SYjgmKgLHuaIJx4pDCsU4rNuZr9L7euCC8esrlj7N05iEgEhSFO1e0ATsE/yU1mwBYXjbkppSNlhf4t1dvUJBHarJJJVnRTZGLfQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(921020)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SWxHNjcxWEhYcm1jb2dNS094NkY5WlEzYXhmeXlJK1RDMVRIZDluVTlJTVpv?=
 =?utf-8?B?Vm5md2UxejY2Ui9VVi9NUFROL1Uyckc0NXhXcm1Vcnl0OUZaajRKblJQN05C?=
 =?utf-8?B?V2Z6MGxsaUxPNEJlZThyTEpRdXhraVhYSzhOVS9IYjBGbFAyS0JFZ2t3SXpS?=
 =?utf-8?B?VHNEMVVoQzdkTHR4Ri8zd1NkZ203eG9zZ3VBRGx5ZnplZndnUXRvQktWVWJn?=
 =?utf-8?B?RXpOajRoN2hYL1lVVjFyOGhGSVFRLzVMMEZqVzMybmFrWVkwZG9jVWJGT0wy?=
 =?utf-8?B?bHkyT1BQS0ZsdzRoSDRZLzlMY2dMckVHVnBtM003Z2hxZkFSQTR3Qm9zTkNw?=
 =?utf-8?B?QURHVHE5b3JwZGZ6K3pMeEZ6KzdhQzlNYUlUZnpVYjdaSnk2K01aeDMrQWx4?=
 =?utf-8?B?ZURFeXlITHoyZmN6aG15d0d6WG1kSEFKdyszeEJFZkN2Z0VpNHNTZ3RGcWUx?=
 =?utf-8?B?eXM2eCtRNksxQUJDU3EwajFybWZ0aEZhdG5XaFNGb3VyV2JyQVdOWWFSVDZZ?=
 =?utf-8?B?akVLaGhIWUVJS005TTBzejN1UzNwSW9wemswR0JSNENlZlprWTNpZEhMNkhS?=
 =?utf-8?B?Y3k2QmEvZFVlc2hTRFFvNHk0c0tHT2gyeHVDOTQvVXovVm11MjdrV2Zvaksz?=
 =?utf-8?B?bVNocC9KclUzU0ZmeThhdkJLaXNYWk1ubHo1RGE3N2lDTk0rL2dTUGdoT0dK?=
 =?utf-8?B?N1RFY0hVZkdtRmRTSU9kQTdQazRzMCtTV2VRYXhLRXZyaE54bDZnNkg3NnR3?=
 =?utf-8?B?VFN4aFJFWG9BTFI0SEMra2J3RVNoUFVkdmUzRHBlNUhjbGp1RXE1L1RGaDB3?=
 =?utf-8?B?Zm1naU95STZnYVRzQ1grcVJxOFpmVG1DSkRTdCtwV1pNSExPSnRQdENaNkxB?=
 =?utf-8?B?U2dEci83ei82WFE0TXY0Y0hNbVFYRStPdFB6ZU11TXMvOGl3TFNmMkMyV0dX?=
 =?utf-8?B?OEgzNFFBL2tLUkFkNTBpbWtla2NmejgycDZXQVlYYjZjU0dxdVlJLzB3Tm16?=
 =?utf-8?B?cHlnZ29BbnJVZzREb3hoSVFVajNpV1NNdXNCWHA1dW9wRFdwNXEzMHM4NnNr?=
 =?utf-8?B?UTY3bjdGOVBTVDJlVHdacHB4MDl4YkdxQWtoanFNamYvODdqMnhYQnBnZTdO?=
 =?utf-8?B?VzhhT29VenBCTG9kSTJKbEpsd2kxMG9NUDFaNVR5c3hEQnNmU1ZWSjltNkRW?=
 =?utf-8?B?RlBRamRpWFRTOTdvTENQT1pOVjQ3dHRlZVpHc3RVNWJ6dnYyWWUwUUpCUWJ1?=
 =?utf-8?B?KzI5LzhmQ0I5ZzE0d1NsRlZJRERpQ3FybGsxOW9FeXFnbzZqa0tLOWtMWXNn?=
 =?utf-8?B?dy8vcGlzWTBCS3V6ZXVGRjJZazdvMWllOXNKRGtFcU5TN2pXczNNK1RzSVZs?=
 =?utf-8?B?azM1NkVPZkg0N2xpdkpmSCs2Y3FnMm5uVmx2RGtBWnoyS3krU2I0QjNsUElF?=
 =?utf-8?B?cHdiYVJwckswT1ZOODBSc1RKRndHM2FnT0dzR1lTTUZkUklRVXUvUmRKcHFF?=
 =?utf-8?B?bkx3eXBKK2hFNHJ1NmQ5Z1I0a0s4MHBnQ2dQS1lFd3RtSVduWVlVUUJrYzVv?=
 =?utf-8?B?VVFlRUpxZFdXYXljRHNnZUtmeWlwZjB0aWJiWnU0elRsNkRHMkE3R3VRUE9Y?=
 =?utf-8?B?UEtwUUdXRkQ2MTd0QjZzTmpuK3FMU3FPajcrVDNkZDVYblhPM0w4V1FmMHNi?=
 =?utf-8?B?RWpEUUZ3SU50K3BQWkJwVWdEb0IxNm96QlNSdVR6NUV1blVlUmdiS1VCMlgx?=
 =?utf-8?B?MnJTbkFrR0pMNjloNkpFNTNaaGw1TVZMelZuQUtTZklOQXZ3L3lOUk5jMjgz?=
 =?utf-8?B?ZEF6K1JvMDFsRm0xVEF5WUQ0eTJEMkRzOTg5dnVkM1dzcEF5MG1NMFhETkVT?=
 =?utf-8?B?RmRqR1dWVzFrRER0UFM4cm1LOWVGTTk5aFYxWSswa085N3U0amhZa1JxRHB5?=
 =?utf-8?B?M0xSWWVOUEs0Y0dtNlVHdEVLZEFRRm1RenpSRm5pNVJTaTA2d2Q3cFNoN0h3?=
 =?utf-8?B?Smhkdk1JSUpoV3VESXdpSXQ5S0VKSllFdDRCbG5RMENGcXdGS3E5WFo3WFNi?=
 =?utf-8?B?R2xZblBCdjkrcVUrcGhLVGd4R3VoU3Y1b0hBQjVpc29zdzNJTFdoOHpxWlJT?=
 =?utf-8?B?bWpqR2dDYWJ6MHVkQ05Vc0VFM0xQN1QxaDFNWEtBc21yU2lOWEg4K0hxcTJz?=
 =?utf-8?B?bmd3WFlCd25heUQrK0h0bk9LcVBSd3hWNjBXS0szUkhtN24zRlE1Z1ZTek4x?=
 =?utf-8?B?UTcwNkdrQ3d6cGg4TmRlN25BK3MvT0RIajFIaThaRkJsTWtnSVJIcXZyNlVt?=
 =?utf-8?B?a3oxS3hDS1NJWWN0MjQ0SnFQZ2hSUFJBYlQ2WXhsQzh5SzIrV3QxYU9uUlBS?=
 =?utf-8?Q?LZ2PQ6fxNmLRV4Hvqgis1BDJbFaohcKcK1g3L?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7bff5f13-9f36-4c5f-6426-08df567390e6
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB5807.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:10:46.5075
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oUBLplSGrl/Vc6X9KqvMv12vehI9vCsAeKUxds9vaVViWjGBUwzOSw8kVN2B5KN4fgw/wBlDoouAgZyYxnSveAASGlG66TmICyaqPvrQttqqAuUb5JsX1Imw28VxO/Os
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB9001

Add thermal zones with passive and critical trip points for
PF09 and PF53 using SCMI thermal sensors.

Signed-off-by: Joy Zou <joy.zou@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/imx952-evk.dts | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx952-evk.dts b/arch/arm64/boot/dts/freescale/imx952-evk.dts
index 241a200b43ff..eeeb067b006f 100644
--- a/arch/arm64/boot/dts/freescale/imx952-evk.dts
+++ b/arch/arm64/boot/dts/freescale/imx952-evk.dts
@@ -621,6 +621,44 @@ map4 {
 			};
 		};
 	};
+
+	pf09-thermal {
+		polling-delay-passive = <250>;
+		polling-delay = <2000>;
+		thermal-sensors = <&scmi_sensor 2>;
+		trips {
+			pf09_alert: trip0 {
+				temperature = <140000>;
+				hysteresis = <2000>;
+				type = "passive";
+			};
+
+			pf09_crit: trip1 {
+				temperature = <155000>;
+				hysteresis = <2000>;
+				type = "critical";
+			};
+		};
+	};
+
+	pf53soc-thermal {
+		polling-delay-passive = <250>;
+		polling-delay = <2000>;
+		thermal-sensors = <&scmi_sensor 3>;
+		trips {
+			pf5302_alert: trip0 {
+				temperature = <140000>;
+				hysteresis = <2000>;
+				type = "passive";
+			};
+
+			pf5302_crit: trip1 {
+				temperature = <155000>;
+				hysteresis = <2000>;
+				type = "critical";
+			};
+		};
+	};
 };
 
 &tpm3 {

-- 
2.34.1

