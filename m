Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796781583;
	b=PE4eG/rFqv5aKztmHA0GJhSrg38kXwaM6YjoqLgZtN45uA8zFRJGtyIdpjmafNxHWreO
	 +cplegeQkvVUd9u0Xc1N52SwZoBYwsQlWu1d2UIBzkhMTmvkD1qUnxA2Nn8tUYeOt/2Uc
	 DYr2cKxlqHUDb3Jm2J+WRmPdvuUoWlunND1TmRewOPh3klUrLeTSgIvVBk0xXnCD6k2ek
	 881JYK8+rLKw8cSyG5O/uuLNtqPFyPwdu0YTEdWz1nP/GLnzQ6qctj8Q7twcxmvGykkd+
	 VoxjiKrTWCyVsJF+ERHY3OKO3FruZ2eXulOemtr4wPYJIm9sDVA1U8rwpT1ysnKnC8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781583;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-exchange-messagesentrepresentingtype:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-sharedmailbox-routingagent-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8z2LgjGu5AiZRzg2oJLF97Qov6axpspJiISLDMSSZUw=;
	b=GYLX/OGM3HwiTElgDRlhrwjoX5vDY2/XREtK2V6t/brSoPK6zGwIdwt4e75E/Fp2Nubd
	 xoiEg7ZnU5GSypT56bZK/wEm9YU4bcdwAccvLFL7TP1jmH0hz2Njmjb+WTcUp8HvrdA1V
	 75F9USRBLNuHM1xu0V0Y7rb3rGfxyFY+cJB0MXu/zgHjAGDC7y8EpSD+otSFHY9rDzY7q
	 byPJdUJ0d5xY01t/yI1nbTM3zEGhxzjz258bsjIW1D6je8yxhujYqV1XnhTFGJApL2MlD
	 EnsQcIGVtNgTvG+hexXMfUMZGT0eqA0Nf9/Xzh14etXiasPe197GOo4oRdtwfr5K55Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ne3x5ZH4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.38
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012038.outbound.protection.outlook.com [52.101.66.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1A4606A68F;
	Wed,  9 Dec 2026 01:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1A4606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ne3x5ZH4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rAwaRcBiwISWJW8E9Hdiqg2dYrXjmnUjz59zEPD3rT/vm4ik5/MwW8aK/G6tP7erTw8zVqrahYHvJmV+9C/ZD8YiuIWQ3LNwyWpMWjlSGTHZFppoFBNFiODlWoBP4aGmhMhRyXP7qsxWqNHx0LcoW4wGV3atthd+TLGCNnVcXZl85Q4vGsLteWy9nTd+koCogSliuexzvsHHL9wM06MrDo20tLWwA8hSFwfaaaIMFLqfm/XmgDxgu4PaZxF1NUOsf79DKzxJq7A6ytswf6I2xH4I0Te5w22Q30Ns+AO0DKnOmugWaTfmXz7GNyLA2nPfK2LPZTxsNGGQgt4g21Jfjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8z2LgjGu5AiZRzg2oJLF97Qov6axpspJiISLDMSSZUw=;
 b=XbiHS6G2EiB3eTeBPA5VRJA7zH3AGG861/XXsH962IwFHgLwIa+n2KhZJrLgZdIKQHqiTE07JfeUPUeDTj00cfPJQwqgiRWKYTX99slG3TIFaSWrzuXruwC5gLlbVy+pyUD2KBJkcNCuJ2J0GqQkj+XZGQy/ZTSrRGbFk5o3QXZ+9EftLy8BnEpewIIVS4Lj6aTpTXV0ZPiLGWPLP4t4xyueLvaaGybcSHNxQ7noPYGvvKu+0eOayWV6BtBKJVqXIa+Mmq5reZh3/0m2V7sGJ1FACqW8T5GgCT5FyJGYQqLx4LDhI+Ne5XXbUPo+wgdsMlCLirmk101LdxuMZ+7RbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8z2LgjGu5AiZRzg2oJLF97Qov6axpspJiISLDMSSZUw=;
 b=ne3x5ZH4KDqqb3HVxCkhdPOROJbvNbBR1P7najAfQt6Fbv2Z68r73ufUPiBkegygUYizFLp41fa8NkqmhXeCkIvKnZmBQzYJwuEa6yV57unVZGiry/pQASlTz5aKcL0e40fUMXl5fzCqKRc2QABgt5lFkhEaE0vSQ2ToMRoLYtvEckwu+OzMt8vsyKW0BZDUKWhRzEMtYi8RD81JF7ft0N+50LuDPHaBCvr2JU3ArWgpIaghrHVeIyOGfT7achHHl/fYUqpl+529vZaIGKZvEEgE/rZqWxhSso6RvuJYjDJZ6ANszc4mIw/7smvi3FjsATZGE8Zr8rOeSUUXvl+PzA==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by BR0PR04MB205366.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 01:59:35 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 01:59:35 +0000
From: "Wei Fang (OSS)" <wei.fang@oss.nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "Frank.Li@kernel.org"
	<Frank.Li@kernel.org>, Netdev <netdev@vger.kernel.org>
Subject: RE: [PATCH v2 net-next 14/14] net: enetc: convert the RSST to the
 generic NTMP entry helpers
Thread-Topic: [PATCH v2 net-next 14/14] net: enetc: convert the RSST to the
 generic NTMP entry helpers
Thread-Index: AQHdhh8xU1U31Ht7h0+IyTaYqirETrdSxL+AgAEw4MA=
Date: Wed, 9 Dec 2026 01:59:35 +0000
Message-ID:
 <AS4PR04MB9338847590298E9DD4F47E7E88552@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
 <20261207075107.1711731-15-wei.fang@oss.nxp.com>
 <sashiko-outbox-255952@kernel.org>
In-Reply-To: <sashiko-outbox-255952@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|BR0PR04MB205366:EE_
x-ms-publictraffictype: Email
client-request-id: 37ef58c2-c30e-4e4d-9aa5-395020baad60
request-id: 1a75a2d2-960c-4acf-bddf-08df5598132b
x-ms-office365-filtering-correlation-id: 1a75a2d2-960c-4acf-bddf-08df5598132b
x-ms-exchange-sharedmailbox-routingagent-processed: True
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|366016|23010399003|376014|1800799024|4143699003|11063799006|261009223027099003|6133799003|38070700021|22082099003|18002099003|261102123227099003|10067099003|56012099006|261021121427099003|261102130727099003|261021123027099003|261026121527099003;
x-microsoft-antispam-message-info:
 n49yZbNoaY6tWVtyBMeB3o/fosqKyOGACUHstgdQaej00mutU82/dlyCBZJU0WzPSQznBjiVWcZrQOdrBVBN/jdPzIHO7GIyoxfULEFJFuYVXDk3yzz68B5sjBdPqoH7OXok2jGHdHGfriJE0OhFZsqNLnAtRvN97vFIN9eYfutxyVXVKJMs+ZWRu/ghvXdPTnFLaKzeZTRw+7f2iuUqADTdzEYYS7PrQQmmgwBBA0AhEl+Uq7p+LrGR3+zHlnICbemYqT8bD5aVVe8KFc8eCP4FNkAeF1D6+Qy4zSGU93MqzGNqnHs2Pr2Q342cwnCKj/m8Y0OPc5p6s5liXKl0GniqeTfmxBGBAs9xTpgBkHwKZJ0N0hGqUd1hyVjdRJXZ9TScCksdT7j057Zj7KmQTbvo89uCZaF7HEV8xnLi7ReRd86dWpOEmNi6YJXgzmiqi0WSx9TPYwA4AJaHC1guKPEPBnA6FUAS/UAf1QYs+CFPtfwRbKPRzN5mdTdYx748bY9TGwUMq4HVMxUDEifXFvMP/cGwcTmH5eTklq366hRQg1HH6JCD6cteIsjnB4REIgYgbp2dQT73ZRBquqCl6JZHgwFK7ZFn6CHQ+RtrObzO21hjOPJPsXtyTiLlgOZ5161hlSPJbw+EvOB3vjOcBKIoGDbuvbfN+2/VPrHr/siBFKUva2By6UkP/nvYqNXw6raaYcH1ltFA40aOuyZCHx0Y/1ZoPSbbQrn89sQRsc8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261021121427099003)(261102130727099003)(261021123027099003)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Q0RJS0Vpam5vdm53TGIxUkZYeE5LcDdCWlRQcTliZGtVRm1zd1Nlb2hhY0dh?=
 =?utf-8?B?dHl0b0YxOWlKK2FkQ2I1cmFpc2V4Qld5R2FLZWI0bHE3emkvSkVLR2FQY3py?=
 =?utf-8?B?d2NzK1UxUTJXNmd5QVVRVFJmRUQxOWUyRVN2RTRkVkJoK2kwQVp0VzJvWTVq?=
 =?utf-8?B?RWU2U2ZPZDVlMkw0c252b1FJalNMMDgvZWZKMkx1aE83a3lJS0JjRy9tRkc2?=
 =?utf-8?B?ZE12dDdxNi9CL1V4SU9JNllQUXRuVFowQ2FISGtsV0J2cE9FUlVBcUlEWm5Q?=
 =?utf-8?B?R2s2T1A1RGhtSnRFMS92eTF2RUNBMmFvQUNXa3NRZzNXTVAyRytJZW94ZnFM?=
 =?utf-8?B?eXVmTThoN0VFSFFISGFFTGVEZVBsekw2aEtocEV4QlRFcHRLUklaRHZ3WElU?=
 =?utf-8?B?ajY4OEEzWWVuaEQ5dE10QjZVeStXa1g4NHNra2p5L2s3SzlseFZEYlV5MTlx?=
 =?utf-8?B?QUVaN3FpUXB6NkU5WHJTMVY4MEp4N2lwbHppWFF6a2dGaWJ6WFNPRlVvTEpz?=
 =?utf-8?B?Q05ya3VFcWdTMHYwWTA5cERPN3BDVmR4YUNYZXFxMjVUeVZIUXpiQmZHTzhp?=
 =?utf-8?B?dmd2K2MyKzZCQ3A0SWZSUzgwZlIrUWZvT1lBbURQNmVnaU5Td1d6VEtJVG94?=
 =?utf-8?B?WVRnU3dzNzNGZU9XMmxBTllrMkl5d3dYSU9TRTJROGlqMXpQZm15VVd1TFRt?=
 =?utf-8?B?ZVZZVXZZOU5xSk1aaWgvdXlwcysvbDRrUjkzQ000UGxQeis0TG5zYisvTUJF?=
 =?utf-8?B?cVFZU0c1bWpER2ZuZ1NXNGFIYkRRR0FDQ2E5Tmg3aXRHQU1pUEFNT25USWV1?=
 =?utf-8?B?enVJTE0wdDdtQ08zR25sdVBjMmZnVEJKSE5YS09kNzNsc2ZPbTVmUitGaFZx?=
 =?utf-8?B?WEYzdGQ1UnplYm1JVEdrTGgxbVEzcnpYUUduWmJFTnlzZWN4SktkcFVMTmNi?=
 =?utf-8?B?QWJ3UThyM0t0VTRjaThoWHVKQWUrUzJKaTZHa1ZDZzJzV1lMa2lyallxZzVL?=
 =?utf-8?B?R3NmY2d2blFGdHJIOHhUbEpOUm5YLy8zWWZmNG0xMXgxQlVtcm5tampNc1R2?=
 =?utf-8?B?WHJycWVQSmx5TjloWUhiWGhEWjVJaFRWejNmVFFkblBabDUyQ0pEYkJCTmJs?=
 =?utf-8?B?MzQxR1BUeFdjcCtvazU2SlowYVViZXFmMWQwR0xObnFBcXpLRUxKdENCR2Vt?=
 =?utf-8?B?SVo4dHp1Skl2clBwZXFWcTg1VzVuRlNCVGpJNmF6aTdlSThPZWdRTGcyTE9O?=
 =?utf-8?B?Z2haUEZMUzVoZjVlQlc2QVB5bUJhREtQQXB3VVYySE85cnM1UUUzblZGclRS?=
 =?utf-8?B?YjBzWGt3U0ZyV2FIT3h3M2RWdTFnRHhyMG1SRGlZYjlCSk9vWjBlMTkrd2Fm?=
 =?utf-8?B?cnVYbm5QZnZKN2VycE00bDNFQVRhS3paSVUxZ29lUlltd1ZEOFhwaFNCbmJD?=
 =?utf-8?B?Rm1sWi8wcGpnSERmckJ0eStVWk1xY1B3UE91c2VsdWxKL0d4S3E2bS9EcmhJ?=
 =?utf-8?B?b3NDdFR1bTZVdlFMaHNGb29TWUlHSllZTmZwd216SEhPcnBhT1JsR3NqcU42?=
 =?utf-8?B?cE8yLzkwemRzTXdLUFdOWWJveHIycWZvblpBMTZBL3Z1SmMwSlJFWkNldkVK?=
 =?utf-8?B?Z3BXclJxV0Q4dDRMZXZLZHpKZmZaZk1yV3h5alYzOWpoMEluOVZXNWlBdHdI?=
 =?utf-8?B?QTdKYldneU9QaUxuQ3RlK2NoTUNDMndjNXh0OTBraVdWeGk0SGtxTkJLd2Ur?=
 =?utf-8?B?T3hYNGFGVE1oSEluZHNNeG9JOW5ZWVc0RzdraVVhaUcrNkhXMGYyOG5jbjha?=
 =?utf-8?B?OGNabllDMVRYekxOUTJUcDNZbWFuS1JGNWNFOXNnWUVsd1oyTUE4Y3hpdDh0?=
 =?utf-8?B?ZmFDcDZ0aUZwQzVITEJiNk1VcDhjNEh2UnB3V055RlFoeWd2cjFsYUMrSlkw?=
 =?utf-8?B?RDFYNURtSGQxSml5clFjcXJ1cUMxaE5TV1FUZ2RuazFXakJoa0NwWE93VzRq?=
 =?utf-8?B?ZmgwVjFudE0wREJSWUk4cUR2dlV2ZS9pRnVpTXMyU1BBL1ZkeGxPME5QM0xO?=
 =?utf-8?B?aE9ZWHFmTVRVWFJyWUVkcEpQWHA3NDVBaG9ROGl2aUdjaHdQb0hXb1FYSm4z?=
 =?utf-8?B?SmtmNDFBOG5kQXIxRFdZOWhES3o5ajFJNE9pWDJ1SzZ1eXdac0srVVhwUjVE?=
 =?utf-8?B?Z2NGWU84RTY3bE12QnlrQ1J4VVVSWFlvRlVFNTJBRlNPY1NScUVCa1hMWWw4?=
 =?utf-8?B?ZW83NXFaQ0MzV2grSnRpV3lXS2FFa0dFcWhhZ3JGTWhZc2cxU2xOU2ZkTGx3?=
 =?utf-8?Q?VgXvv1HGjZUNadguRU?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9338.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a75a2d2-960c-4acf-bddf-08df5598132b
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 01:59:35.4613
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SKpRhJsd2HDaxYI3atIvVEulfSau7ckVYP78wSn1vSd7bUhb7aadLcgxVqtaC+riT1LANdO1dxaG/cCTIXE28Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB205366

PiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9mcmVlc2NhbGUvZW5ldGMvbnRt
cC5jDQo+IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvZnJlZXNjYWxlL2VuZXRjL250bXAuYw0KPiA+
IGluZGV4IDRlM2FhNDFhZTgyNmUuLjVkOGFkOTE3ODI1MTQgMTAwNjQ0DQo+ID4gLS0tIGEvZHJp
dmVycy9uZXQvZXRoZXJuZXQvZnJlZXNjYWxlL2VuZXRjL250bXAuYw0KPiA+ICsrKyBiL2RyaXZl
cnMvbmV0L2V0aGVybmV0L2ZyZWVzY2FsZS9lbmV0Yy9udG1wLmMNCj4gDQo+IFsgLi4uIF0NCj4g
DQo+ID4gQEAgLTEwMDMsODIgKzEwNDQsMjcgQEANCj4gRVhQT1JUX1NZTUJPTF9HUEwobnRtcF9t
YWZ0X2RlbGV0ZV9lbnRyeSk7DQo+ID4gIGludCBudG1wX3Jzc3RfdXBkYXRlX2VudHJ5KHN0cnVj
dCBudG1wX3VzZXIgKnVzZXIsIGNvbnN0IHUzMiAqdGFibGUsDQo+ID4gIAkJCSAgIGludCBjb3Vu
dCkNCj4gPiAgew0KPiANCj4gWyAuLi4gXQ0KPiANCj4gPiArCXJldHVybiBudG1wX3VwZGF0ZV9l
bnRyeV9ieV9pZCh1c2VyLCBOVE1QX1JTU1RfSUQsIDAsICh2b2lkDQo+ICopdGFibGUsDQo+ID4g
KwkJCQkgICAgICAgTlRNUF9HRU5fVUFfQ0ZHRVUgfA0KPiBOVE1QX0dFTl9VQV9TVFNFVSwNCj4g
PiArCQkJCSAgICAgICAwKTsNCj4gDQo+IFtTZXZlcml0eTogTG93XQ0KPiBEb2VzIGNhc3Rpbmcg
dGFibGUgdG8gKHZvaWQgKikgdW5uZWNlc3NhcmlseSBkaXNjYXJkIHRoZSBjb25zdCBxdWFsaWZp
ZXI/DQo+IG50bXBfdXBkYXRlX2VudHJ5X2J5X2lkKCkgdGFrZXMgY29uc3Qgdm9pZCAqZW50cnks
IHNvIHRoaXMgY2FzdCB0cmlnZ2Vycw0KPiBhIC1XY2FzdC1xdWFsIHdhcm5pbmcgKGZvciBleGFt
cGxlIHVuZGVyIG1ha2UgVz0zKSBhbmQgY2FuIGJlIGRyb3BwZWQuDQo+DQogDQpXaWxsIGZpeCBp
dCBpbiBuZXh0IHZlcnNpb24NCg0K
