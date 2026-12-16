Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797401952;
	b=1NLvuBvPfrvFJnU9yc01qOwpVoM0BTwLwTtzgkAtrVMIXV9TUJBmW982XyDc17AI5/7w
	 SObyEyvbwLvoPpq3oXKu6b1HQpR/kTBxzmCR8vO8YEfgihgeq20WV+JJn/mNvp1Xg30+/
	 zuZUSEIUlEdXxshAj5xGARJpP0EqHqh80WNSdjUkqB/17MqN+N7ZJtZAlj8rLDddhuBwT
	 Jfneu22eSOxlQEs1+DFGP4wiuCV8qCI3qdh3tFhRbgz60o9M+ujHnWAQkHL3ozZydFnQU
	 42bb7JeDmJheFQzbzuTU74pIT5Nk6h+U9pD4R4D2vqPufykMVhL08y3yAwgQ8Jp49uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401952;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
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
	bh=b1rT+W1AU7AeeKZNR9T1n1OXQ4j4pGOd92GkUcdx0+0=;
	b=KOT5lWLFGSQD3LVIdlCfPRKAOWDSDjJflNAnKt1RRVgRK3ZWj9meYrz3QFzg1IhHkjD5
	 nhHMQgGPKGlBpjz6Kn34/hJhH1UL3yGmNFhpPgqbAr4RNymyfuJdWxhA/3Xl8b2h1YEEd
	 YKEVHw9iJGRQfcy+nY4ZT0w4I53Y76lWG5tiVlKYKYFRo+62W02F5ZNeu6dWIsd3Nf38N
	 GzF37IA/zKDWXWlaXEHj4qrqMgveVBGtIAi8yjN25IAc+wVEzIas2FzRc3xomkRd9mtFw
	 bKHLM8bEMjIMlxpoYVqn9AWwAz1Kcd/t/qjAxOAfCzO/Z2TgYnF9hIf/EhwxQEj6SMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ym5RZdV0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.27
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013027.outbound.protection.outlook.com [52.101.72.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5CD606A31F
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 06:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ym5RZdV0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WG1PDec8vEkiWWd+8pSaDjfNUBbHMCmDe4hyuLm0SEIeklHdYZiVSvb0A84/F9p8C/RZlLogDO0hQ2iFrt1XCKY2cJ6tFRc//1VZJssRkeRPujR2s8JUTKOlZimQIXq2g+ndK/601pnC/Na4mmBwHr7pihzRDVHS2IX4le91lzyL9SRFn756BvpwpbfXp64yCbubR8EwoG6YB8akQY7U519C4huMqHp8jiULi7xV8eg6xSYyo7AZ/cb2wTA1gaTZL8bs5/+rVawSDxeUzQHrqiaFDwuxsC/gcyYUL0V8a90jRFMT4AVHoA3vPVpxxYJpOIr2+/fFRyzlu9LQDtpBjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b1rT+W1AU7AeeKZNR9T1n1OXQ4j4pGOd92GkUcdx0+0=;
 b=o1mJGWRY4e0dScSz1UzmSicMfHYB5CoYOadL8kXgbeWmM3z/x9DhQtXLysKISMv/oObTKWyS335Qq8JStLnxLNdLhq8H7Umlo6sNK6bFAGrtvlFwfDfKJHkZKn4E0Urq/WQqsm0nsQR4p+MkZnMauOf2muuls/EXNf70mWZ3yzWOPGsmuNhBJR1sKwMngcH11p+etKipM9t9Y6lEsUo5zesKaApcUMazZJCm4uFd1xahiYkjUo3XoGLNasHEdofYwB+KTGX9YilkRRnV8UMkBURTaFNNyDqPRnqGq+obaUkKr7/5yqMiezYgq3QNF439O7nF37oC7aJifcZ8eTsTRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b1rT+W1AU7AeeKZNR9T1n1OXQ4j4pGOd92GkUcdx0+0=;
 b=Ym5RZdV0qHZ2phuDMgrU7IzdY282lbE+faTJ9xV0aEJL3+PEddO9u+xCK7blXPWVA+pgvkE/+MTBCrHf7J076IzsHCFR9GZJWR31OC0YtN3ZJW7yWC8U0PVXMB8Bts8lkl1cVNGLfy7tdXd3PJHc1Hx6DNtRVKWY3IfmT4dz/6jEnPjuIgWAhOkkJCJq8s/6A35s9S2QLWJCrtlKIvTGa30MndhBHBMWt7jvLNYnoPHcf59l/Xnr7rrJMwChPpWsLY12Dnvma4hdIInRbDDpW/8hene6pek/bYYctGM9WM6raRQADhXNfW/hPwTZdAYv9K2KQZ/752Ogup4y3lUfFQ==
Received: from GVXPR04MB12158.eurprd04.prod.outlook.com
 (2603:10a6:150:2bf::14) by DBBPR04MB7609.eurprd04.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 06:19:08 +0000
Received: from GVXPR04MB12158.eurprd04.prod.outlook.com
 ([fe80::d658:d51d:2d08:4df4]) by GVXPR04MB12158.eurprd04.prod.outlook.com
 ([fe80::d658:d51d:2d08:4df4%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 06:19:08 +0000
From: Jiwei Fu <jiwei.fu@nxp.com>
To: "Daniel Baluta (OSS)" <daniel.baluta@oss.nxp.com>, Stefan Ghetu
	<stefan.ghetu@nxp.com>, Frank Li <frank.li@nxp.com>, Sascha Hauer
	<s.hauer@pengutronix.de>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Pengutronix Kernel Team
	<kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, LnxRevLi
	<LnxRevLi@nxp.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] arm64: dts: imx93: extend NPU SRAM to 384 KiB
Thread-Topic: [PATCH] arm64: dts: imx93: extend NPU SRAM to 384 KiB
Thread-Index: AQHdi9KONbX3VZpUt0G0nxlgYXenG7deCWQAgAEk0WA=
Date: Wed, 16 Dec 2026 06:19:08 +0000
Message-ID:
 <GVXPR04MB121584B3FAAAF8782D6969D38965E2@GVXPR04MB12158.eurprd04.prod.outlook.com>
References: <20261214135337.2117379-1-stefan.ghetu@nxp.com>
 <27523583-df52-49ed-ae9e-f5a359e9c407@oss.nxp.com>
In-Reply-To: <27523583-df52-49ed-ae9e-f5a359e9c407@oss.nxp.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-16T06:01:43.0000000Z;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: GVXPR04MB12158:EE_|DBBPR04MB7609:EE_
x-ms-publictraffictype: Email
client-request-id: 521bc46c-c720-434b-94aa-fe5f3b056477
request-id: 2446a222-28aa-4b30-8617-08df5b3c7e26
x-ms-office365-filtering-correlation-id: 2446a222-28aa-4b30-8617-08df5b3c7e26
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|19092799006|1800799024|23010399003|366016|11063799006|56012099006|4143699003|261009223027099003|6133799003|38070700021|22082099003|18002099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261021135927099003|261021123027099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 uyzE61RIU1m7DmIW9d16lG6LB2Z85DbBvtvEEUiQG9ePkJsrhC+70rAZ/CphWM+dMtyfjt2kRPtSB+7w8qQn6vgJRBC53+EInLpR23nROkxFHASabV3YvpOUDzmLVErzAuMmDbBU8AUB7hE3dtWqjif6nkfFP/YDeNVeMY7tvdhnmbFKILkT1niTWv9njqfb0khOqC0b2Ri2Bp6e+BeTpJin8J3sAbhkEIqIwoUcLtF5lLnFEJr6vO7mRyJ/Lv4oZu4v8EaHNWkJ3+treS8zKOcS3GynXVILq2cV5um0qn2JI9PEunGTXW75P42/ZDwZLRRwbsdzqlYCoI2vXQPZdqbJHXzoBWZ0cspK0oZ/iRrKaXJQV03r8xp+u5XnNlknHt4P2ofTt+1OWkegXOqw9WMUD7Fr9+uHyU3Jau9AafDpSn+rlA9yzMG0No6fE6sfH0q7GvkEpUkmHEWmknPOFOPbWEQDIQI2AgkWM/3D0WLvDRYY/aNc9zZsel2MnThSapxQbujqabsFQcp3cR+RKIdnXo5CUqu73+998H79pszSt6xzWMBDD5jafnqC3HbiAh/Vz7WSYmhDh87KNNhADYXyyvxFgywSoCSmXGqEprsRv679Vgk0l5ram5IHBjPBC0JDII47yfAMMxbJUkiaYXFJOZsv4cpsUymwT8CA1OsF6ztNfSzA/mKKwKWVX2zj6df+8HUA820h8/LyZ7SyEWJHDBr/wflqsZ56JIYdLKE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021135927099003)(261021123027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Z29kOC9YS051b0RmWENvNTIvUzRBSlJiNjVNRVVGdTBLaXUrL09GNjdPS2cz?=
 =?utf-8?B?bHE2WDEwWHJ4SnBGdHVSdTdxN1prRE9jdUFLVFdYMktNUnc0UGExZlVpKzZG?=
 =?utf-8?B?Q2U0azdnODZpWEV4eWJPbU52NGoydTVKTkdoanhVdDVreGZLTXhIbkJvdkZ0?=
 =?utf-8?B?amRJYjFUNFpPeTdYbGpXZlEyQnpMeCtTZkZCMDdtcVdFL2E1clV6emxpdzlR?=
 =?utf-8?B?WTdBUzNrZThza0p0RXhGMEhud3FNN05YckZlcHh0bU9TbmNpMG9KU1Qyek5h?=
 =?utf-8?B?NmY4c3BjSU5BZmRmdTcxTWRENUo2ME9UbXRsMlRvbjVUczAvOGIxN1pJRExY?=
 =?utf-8?B?RzZacXRUdEZMQWRTaEVOc3RuSGZ3T2VNYmh6cXNLUk9iMVdaRzVJblhMTFhv?=
 =?utf-8?B?WUkrWkoxOTh0VnhpejdiWjBSaWI3RWRGb04zYVEyWC9IVCtLTXF2ME92NzVV?=
 =?utf-8?B?SGZIZjR2S2kzWVVYaUhuTXZXaHFtMDJUbVJad3lERHArZm1HWFFPdWxqS2F2?=
 =?utf-8?B?Z21PQWh4cFlsOWZkc0FYQkF0Zlc4b1k2QjNpVnJxbGVSTkN2NFVycnNSeGN2?=
 =?utf-8?B?enZPdWdiOTVxR2NNbUM1QVhSVmZmOUdmVytvYkJ2SXl5OHNrVmlhcjlUWlF4?=
 =?utf-8?B?NXhUclNPdFJOdkFxUVNYZFp3Z0l5bGJEVEhDOHZsZ0c3ZStmN0FOWHpxN2lN?=
 =?utf-8?B?UXVJMG5SdCtxOUt0ZEZFQVhwdUw2U1hEYUZJUFdzNFR0MndIME1mVkZ1T3BE?=
 =?utf-8?B?V0VHQlUrOFI4bWR5a2pnOVpBSXk0SFhwY2Y4SlFYMlhBMjRGYjdJWjNvcmNR?=
 =?utf-8?B?eHdFV21ad0hucFg4cDBCTGdCUVlVRzNQczF2Y1VFQXA3MnhvQStNK1gzM2xz?=
 =?utf-8?B?Q2hsY1JrYjFjL2VrUGFSV3BvK0U3dXlaM3k4VmdJR0pkS1U3WW5NdXhPNXBr?=
 =?utf-8?B?aW8rK1FXNjlleE41ejdxZ3lYelFJZjFuRTBmM0EyQ0lhVUpUZ2R0dG5kdTZo?=
 =?utf-8?B?aFFwZkdQVGlCMXZyRERBMy91V2tsbjJubUVJL2pUQkVkYVZjQStVZU04dU1C?=
 =?utf-8?B?Z0EzL3gwQnFSQy9PSGg2aG5FVFllRUsxMEMyWDlhQmtpQ0tVVlNZdDdLd2Yw?=
 =?utf-8?B?YWppQUZxa1haRVpmd1VUUXpBbXNaQ0p5QlV3K3h0aExRUiszTGR1UFRnY29V?=
 =?utf-8?B?L2pXY0ZXNmNsWXhSMERLa2RNRGl2aFJlYWFzVlB1WlNDQnl5NTdBT3paQmlR?=
 =?utf-8?B?RWIyU2syd0VJWHlVK0NmRE1LaGZiWUZ4TEtEUDR3eHdWZE1qaU1RRW5ENXFL?=
 =?utf-8?B?RW5vMjMvMlF4aTRpd0tKdHRlVDVFQnpUNGxiYng5YnE3Q3J6UTc3QzdxQjk2?=
 =?utf-8?B?MVRrYU1iNk94NkFuSzMrSWxNWllYY0V2cmhneURmQlNINXpIZ3ZVZ2NZVkIw?=
 =?utf-8?B?Ykg0bUR4M3MvQUhrZWZucytCOSt5UjVZV3hlaUZ1Z3V5NERNanV4YU9qVnBF?=
 =?utf-8?B?VmM4YmFuRDJlRjV4V2UrWlJwYlZ1RFRSbW9FL3QwdHR1MTUwajZ0Y3ZWQlB5?=
 =?utf-8?B?L3A0VnN1czRWV2MwSnFiY1N2UnZSTWluS3VPbWF3YTU2OUNWS1J2SUN0a29N?=
 =?utf-8?B?M3pGUUdoc0lqakw1Qkg1eE1FdUN5U1V0WnVhb3hRRVdFNzJMR0N2czlSMEZB?=
 =?utf-8?B?cnhyaW05cG1JNlZHU2pRTldjK2owcUl3VHVWSG1CTzBhZkQ2S3FqSCs1U1VI?=
 =?utf-8?B?WFpuSU1xSUgxSjdiSnVldWM2WUhFUCsrWHNpWTFxelpzVHNYeUozbjJkcEly?=
 =?utf-8?B?ZkRIWjBFNkRpZ29UenAxaml4TWpRRmVoVC9hdHJFOHJicngySEw3dkZaQzN0?=
 =?utf-8?B?RDVxUmt5ejFES1ZiZVRaZThlRlgyMFA1TzdWYWhybk5OSGRNVWVaUytldlNQ?=
 =?utf-8?B?WVlmdVpGTzF3Z2tQbkxWVytmd0ZpVjk2Y2pFcE5RRzExVTVlTlN3emlFdUhl?=
 =?utf-8?B?Z082TVZhbnhUa2g5VDdzWjhwaFNCNmdTVW9yV0xwa3NvQXVYNmZqRCtBRjZH?=
 =?utf-8?B?WG9pRDlkekV1aFB1dW02TFBLdGNRY3dnaVV0VE1RNFE3U3ZlL3A0YjJOSmdo?=
 =?utf-8?B?ZUJZQkF4UGxuSURXcXd4L0lBRTdwa0lUMWZyTFlKWitZRWY4bTl1MWNLekx6?=
 =?utf-8?B?QjBBbUxzWVM4bFNaNFg0RmN6NVpRSFVQZFhSVnRiVTJsa0o4eGFGdkxINmk2?=
 =?utf-8?B?T3ZaYk1MNTJ4eHc0OVdQSGdZaStmQ25kMEc2MWtveG5PbFRDMjJGU0RIV2h4?=
 =?utf-8?Q?X8M8o0kUZRvQrcgkxO?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB12158.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2446a222-28aa-4b30-8617-08df5b3c7e26
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 06:19:08.2346
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e5TV/1d0fEoqgJ63bezIZGnjJ1jmizUFaVvdanZUnfB5DxlF4jox3XvrF91OfpF6rSLCc+QedTuFwJkbov3zVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7609

SGkgU2FzaGlrbywgRGFuaWVsLg0KDQoNCj4NCj4gY29uZmlybWVkIHdpdGggSml3ZWkgdGhhdCB0
aGUgTlBVIGRyaXZlciBjYW4gYWNjZXNzIGFsbCAzODQgS0Igb2YgU1JBTSwgYW5kIGl0DQo+IHNp
Z25pZmljYW50bHkgaW1wcm92ZXMgcGVyZm9ybWFuY2UgY29tcGFyZWQgd2l0aCB0aGUgOTYgS0Ig
Y29uZmlndXJhdGlvbi4NCg0KWWVzLiBJIGNhbiBjb25maXJtIHRoYXQgaW5jcmVhc2luZyB0aGUg
U1JBTSBhbGxvY2F0aW9uIHRvIDM4NCBLQiBpcyB3b3JrYWJsZSBhbmQgaGFzIHNpZ25pZmljYW50
bHkgaW1wcm92ZWQgcGVyZm9ybWFuY2UuDQpUYWtpbmcgdGhlIG1vYmlsZW5ldF92MV8xLjBfMjI0
X3F1YW50LnRmbGl0ZSBtb2RlbCBhcyBiZW5jaG1hcmsgZXhhbXBsZSwgd2Ugb2JzZXJ2ZWQgKzM3
LjQlIGltcHJvdmVtZW50IGluIElQUy4NClRoZSBkZXRhaWxlZCBwZXJmb3JtYW5jZSBjb21wYXJp
c29uIGlzIHN1bW1hcml6ZWQgYmVsb3c6DQpTUkFNIEJ1ZGdldCAgICAgICAgIEluZmVyZW5jZSBU
aW1lIChtcykgICBJUFMgKEluZmVyZW5jZXMvcykNCi0tLS0tLS0tLS0tLS0tLS0tLSAgLS0tLS0t
LS0tLS0tLS0tLS0tLSAgICAgICAgICAgICAgLS0tLS0tLS0tLS0tLS0tLS0tDQo5NiBLaUIgKG9y
aWdpbmFsKSAgICAgICAgICAgIDUuMTcyICAgICAgICAgICAgICAgICAgICAgIDE5My4zNQ0KMzg0
IEtpQiAgICAgICAgICAgICAgICAgICAgICAgICAgIDMuNzY0ICAgICAgICAgICAgICAgICAgICAg
IDI2NS42OA0KQ2hhbmdlIHZzLiA5NiBLaUIgICAgICAgLTEuNDA4ICgtMjcuMiUpICAgICAgKzcy
LjMzICgrMzcuNCUpDQoNCkFuZCB0aGUgOTYgS2lCIGxpbWl0YXRpb24gaGFzIGJlZW4gbGlmdGVk
IHVwc3RyZWFtOiBjb21taXQgaHR0cHM6Ly9naXRodWIuY29tL254cC1pbXgvaW14LWF0Zi9jb21t
aXQvNDc3ZTk5MDQ0ZmVkYjg4ZTRlMjYwY2RmMzAyYzI2MGIwMWIxNTVhOSBMRi0xNjY5MDogaW14
OTM6IGFkZCB0cmRjIGNvbmZpZyBmb3IgTlNFIGFjY2VzcyB0byAzODRLIE9DUkFNIiBleHRlbmRz
IFRSREMgTUJDMyBESUQzIChub24tc2VjdXJlKSBhY2Nlc3MgZnJvbSBibG9ja3MgMOKAkzUgKDk2
IEtpQikgdG8gYmxvY2tzIDDigJMyMyAoMzg0IEtpQikuDQoNClJlZ2FyZHMsDQpKaXdlaQ0KDQoN
Ck5YUCBDb25maWRlbnRpYWwNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTog
RGFuaWVsIEJhbHV0YSAoT1NTKSA8ZGFuaWVsLmJhbHV0YUBvc3MubnhwLmNvbT4NCj4gU2VudDog
VHVlc2RheSwgRGVjZW1iZXIgMTUsIDIwMjYgODozNCBQTQ0KPiBUbzogU3RlZmFuIEdoZXR1IDxz
dGVmYW4uZ2hldHVAbnhwLmNvbT47IEZyYW5rIExpIDxmcmFuay5saUBueHAuY29tPjsNCj4gU2Fz
Y2hhIEhhdWVyIDxzLmhhdWVyQHBlbmd1dHJvbml4LmRlPjsgSml3ZWkgRnUgPGppd2VpLmZ1QG54
cC5jb20+DQo+IENjOiBSb2IgSGVycmluZyA8cm9iaEBrZXJuZWwub3JnPjsgS3J6eXN6dG9mIEtv
emxvd3NraSA8a3J6aytkdEBrZXJuZWwub3JnPjsNCj4gQ29ub3IgRG9vbGV5IDxjb25vcitkdEBr
ZXJuZWwub3JnPjsgUGVuZ3V0cm9uaXggS2VybmVsIFRlYW0NCj4gPGtlcm5lbEBwZW5ndXRyb25p
eC5kZT47IEZhYmlvIEVzdGV2YW0gPGZlc3RldmFtQGdtYWlsLmNvbT47IExueFJldkxpDQo+IDxM
bnhSZXZMaUBueHAuY29tPjsgZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc7IGlteEBsaXN0cy5s
aW51eC5kZXY7IGxpbnV4LQ0KPiBhcm0ta2VybmVsQGxpc3RzLmluZnJhZGVhZC5vcmc7IGxpbnV4
LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogUmU6IFtQQVRDSF0gYXJtNjQ6IGR0
czogaW14OTM6IGV4dGVuZCBOUFUgU1JBTSB0byAzODQgS2lCDQo+IEltcG9ydGFuY2U6IExvdw0K
Pg0KPiBPbiAxMi8xNC8yNiAxNTo1MywgU3RlZmFuIEdoZXR1IHdyb3RlOg0KPiA+IEZyb206ICJK
aXdlaS5GdSIgPGppd2VpLmZ1QG54cC5jb20+DQo+ID4NCj4gPiBUaGUgaS5NWDkzIGhhcyA2NDAg
S2lCIG9mIE9DUkFNIGF0IDB4MjA0ODAwMDAuIFRoZSBzcmFtIG5vZGUgdXNlZCBieQ0KPiA+IHRo
ZSBFdGhvcy1VNjUgTlBVIG9ubHkgZGVzY3JpYmVzIHRoZSBmaXJzdCA5NiBLaUIsIHdoaWNoIGlz
IHRoZSBib290DQo+ID4gUk9NIHJlc2VydmVkIGFyZWEgc2hvd24gaW4gdGhlIHJlZmVyZW5jZSBt
YW51YWwuIFRoZSBST00gZGF0YSB0aGVyZQ0KPiA+IGNhbiBiZSByZXVzZWQgb25jZSBib290IGhh
cyBjb21wbGV0ZWQuDQo+ID4NCj4gPiBURi1BIHBsYWNlcyBCTDMxIGF0IDB4MjA0ZTAwMDAgYW5k
IGl0cyBUUkRDIGNvbmZpZ3VyYXRpb24gZ3JhbnRzIHRoZQ0KPiA+IG5vbi1zZWN1cmUgd29ybGQg
YWNjZXNzIHRvIHRoZSBmaXJzdCAyNCBPQ1JBTSBibG9ja3Mgb2YgMTYgS2lCLCBpLmUuDQo+ID4g
MHgyMDQ4MDAwMCAtIDB4MjA0ZGZmZmYuIFRoYXQgaXMgMzg0IEtpQiB0aGF0IExpbnV4IGNhbiB1
c2Ugd2l0aG91dA0KPiA+IG92ZXJsYXBwaW5nIHRoZSBzZWN1cmUgZmlybXdhcmUuDQo+ID4NCj4g
PiBFeHRlbmQgdGhlIHNyYW0gbm9kZSB0byAweDYwMDAwIHNvIHRoZSBOUFUgY2FuIHVzZSB0aGUg
d2hvbGUgcmVnaW9uLg0KPiA+DQo+ID4gU2lnbmVkLW9mZi1ieTogSml3ZWkuRnUgPGppd2VpLmZ1
QG54cC5jb20+DQo+ID4gU2lnbmVkLW9mZi1ieTogU3RlZmFuIEdoZXR1IDxzdGVmYW4uZ2hldHVA
bnhwLmNvbT4NCj4NCj4NCj4NCj4gSSBoYWQgdGhlIHNhbWUgcXVlc3Rpb24gYXMgU2FzaGlrbyBp
biBvdXIgaW50ZXJuYWwgcmV2aWV3Og0KPg0KPiA+IFtTZXZlcml0eTogTG93XQ0KPiA+IENvdWxk
IG9sZGVyIG9yIGFsdGVybmF0ZSBkZXBsb3llZCBpLk1YOTMgVEYtQSAvIFRSREMgZmlybXdhcmUN
Cj4gPiBjb25maWd1cmF0aW9ucyByZXN0cmljdCBub24tc2VjdXJlIENQVSBhY2Nlc3MgdG8gYW55
IHBhcnQgb2YNCj4gPiAweDIwNDk4MDAwIC0gMHgyMDRkZmZmZj8NCj4NCj4gPiBUaGlzIHJlc3Rz
IG9uIGFuIGV4dGVybmFsIGZpcm13YXJlIGRldGFpbCB0aGF0IGNhbm5vdCBiZSBjb25maXJtZWQN
Cj4gPiBmcm9tIHRoZSBrZXJuZWwgc291cmNlLCBhbmQgY29tbWl0IGQyMTM0MDQ2NDJhZiAoImFy
bTY0OiBkdHM6IGZyZWVzY2FsZToNCj4gPiBpbXg5MzogQWRkIEV0aG9zLVU2NSBOUFUgYW5kIFNS
QU0gbm9kZXMiKSBwcmV2aW91c2x5IHN0YXRlZCB0aGF0IDk2DQo+ID4gS2lCIHdhcyBhbGwgdGhh
dCB3YXMgYXZhaWxhYmxlIHRvIHRoZSBub24tc2VjdXJlIHdvcmxkLg0KPg0KPiA+IElmIFRSREMg
cmVzdHJpY3RzIGFueSBibG9jayBpbiAweDIwNDk4MDAwIC0gMHgyMDRkZmZmZiwgc3JhbV9wcm9i
ZSgpDQo+ID4gbWFwcyB0aGUgZnVsbCAzODQgS2lCIHdpdGggZGV2bV9pb3JlbWFwX3Jlc291cmNl
X3djKCkgYW5kDQo+ID4gZXRob3N1X3Jlc2V0KCkgdW5jb25kaXRpb25hbGx5IHplcm9lcyBpdCB3
aXRoIG1lbXNldF9pbygpIG9uDQo+ID4gcnVudGltZS1QTSByZXN1bWUsIHdoaWNoIHdpbGwgdHJp
Z2dlciBhIGJ1cyBmYXVsdCBvciBTRXJyb3IgcGFuaWMuDQo+DQo+DQo+IGNvbmZpcm1lZCB3aXRo
IEppd2VpIHRoYXQgdGhlIE5QVSBkcml2ZXIgY2FuIGFjY2VzcyBhbGwgMzg0IEtCIG9mIFNSQU0s
IGFuZCBpdA0KPiBzaWduaWZpY2FudGx5IGltcHJvdmVzIHBlcmZvcm1hbmNlIGNvbXBhcmVkIHdp
dGggdGhlIDk2IEtCIGNvbmZpZ3VyYXRpb24uDQo+DQo+DQo+IFJldmlld2VkLWJ5OiBEYW5pZWwg
QmFsdXRhIDxkYW5pZWwuYmFsdXRhQG54cC5jb20+DQo+DQoNCg==
