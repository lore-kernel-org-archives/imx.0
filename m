Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797318224;
	b=ZsRkUkTsMFF5/yzdxxMfaRp167BLlBVImBgBRf2Qdrf63SGbtInll72sGyLeTthxQJPm
	 3hhIeqUXFuukYy4qcGUoXHRbiaNir6O1xeHs2fDmCijpWZJVlFku9vyHlOMF99mV+yYgU
	 ckh0xKLLnPW12ReRblS7AjyDvp+N6xKdW3K/S0+d1dRqpTbkrBFVl9LM5er+A7KFM88dO
	 x8YyKy7l3qXdn+B2o/syi95P5uSvfeUc4uF3S+P6aFemBvaa2oSG5T0ykWqHWr89ysiug
	 QFOlAv3XcU8lNO8efnOIQ7pSlV4FMMCfMmROnRYeSWUDtVy50EmE0OILj7x/ud1yuZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318224;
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
	bh=WNQaU1d2hAhGvv28wOEBw28gdSrHWCYJ9KST2pXRjLk=;
	b=CddFBMjch2/Rkmutvy0aCtYas5QGxckZKVel0tHgsgsrxyg2DzRu3FgSw1NNyKt6HOCv
	 PicR3uVn8sWBC2SN5bHgF0ghmwYv0lYwSopYZCoE83O00sFooY+8ao0tgdFcz/D0QQhoq
	 TWIeriM6rs5cmU7zaeEYBoIaDJjloLmWtRwjpDrTTEkS1vPp9MdcHCQalHBwGV825N6Sx
	 vhnCrHiN+BLKClHsRMet+5Z5++0WvedN0h0HlEosO4ZjKYk57+esSG+EPKemEvmrlI2QL
	 7pTF+/KEUujLESuSnyu9ycQyCNFR3ybvPlBLDTHcGWumyWMzYBjszk3cyM3XScIUJvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="D/96idBO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.15
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011015.outbound.protection.outlook.com [52.101.65.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F405A606A33B
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 07:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F405A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=D/96idBO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dyvXYkc9mqk4mBsKn4VocMEAMs86Y2WJlxnAhIXDvi48VO3T5qRDp110DdtAeiCKFzxu8G8Wb8GkS/CBhhsLkkOSC8HmDLAKtjVdqkuLQHSTXE2RyZe7IQIBI5NXE+N5x4QhaM8GmdnZBtBT47b8acB66Rsht2G6jkraq7bcfaFwLGcpcjulQDNebPk+b/kbQt2mLgkK8RU1fVjoTG+8Ahlyu2tp9Eqlv3CCJ2hsxbW1sh1x+/DzWDjgye+eRWLWlX1i4PAY+1N4WFl1Ym6pfK8kd2xCi1tW2B1IChNPR4y/xBjl61egU0AV2jglJScyskI+5uiaheLsCZBIpuOMXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WNQaU1d2hAhGvv28wOEBw28gdSrHWCYJ9KST2pXRjLk=;
 b=N7ev7j2qXDg9zEf0Xg9bZwWPQEA3FBX5ZsBMbN0SGAQObzhr/Ea9davuDtRer1UcMKUz3vI504HZFijYX/jbb4FIIpOQKIORRavZZ8rjjR8+DLcnSQLt6juBshgNMDOTel1OIyY1F4naDhDdJhU+ufN0Uy5ZF2Jd5sa8x/Qkxjsir4m71meiCMYUN7KyWMdQdEZ/c9U2eBue6QxddMSEKX+WadJScFIr9HiksKttCgI22UIQoi9hvL8h6DEWU8DIfrZWbiRIuqHNpnZvqUB+SvEGrrNhRhFYonpsuYXCFvpjBqCY37dqVU2OBJyTmyyjcolHkiM3Rawwu6jA0dhZWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WNQaU1d2hAhGvv28wOEBw28gdSrHWCYJ9KST2pXRjLk=;
 b=D/96idBOPNm+60tsb/DTCY0IDN9R0/b0sexg7A3CS14PHbnFpJVjBcNUo+ELEVS4a4LqIs1C5yYoVvTmjpETlVpR+f04EKK51NxjbBUPvIZ8m4GdSO9cYt0pxseM9rv5AxJr3wr/kC4pqpO3tRt35Rm3KuDmXpDSxbpKdtpEpdzvwp0ryasaCJpdCMy8CVomTM8ToW9FXgUohEZ9c5/uxYCDXvHJK7h4FI1SBPfMN1Hkb446TkU2hvW48YD+3MVvt6wYYRCHfpOSjVoDX1XfdkUDITV3MQP2mksQMbPcwaEhfm1YJj4mlHR9ijLJaPYlJ4wvy0vrnIP3ii+PEVbmOg==
Received: from ZR6PR04MB587880.eurprd04.prod.outlook.com
 (2603:10a6:910:e5::15) by GV2PR04MB12101.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 07:03:39 +0000
Received: from ZR6PR04MB587880.eurprd04.prod.outlook.com
 ([fe80::2452:9c28:cc23:daeb]) by ZR6PR04MB587880.eurprd04.prod.outlook.com
 ([fe80::2452:9c28:cc23:daeb%3]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 07:03:39 +0000
From: "Clark Wang (OSS)" <xiaoning.wang@oss.nxp.com>
To: Frieder Schrempf <frieder.schrempf@kontron.de>, "Clark Wang (OSS)"
	<xiaoning.wang@oss.nxp.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "Daniel Baluta
 (OSS)" <daniel.baluta@oss.nxp.com>, Wei Fang <wei.fang@nxp.com>, Rob Herring
	<robh@kernel.org>
CC: Claudiu Manoil <claudiu.manoil@nxp.com>, Vladimir Oltean
	<vladimir.oltean@nxp.com>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Richard Cochran <richardcochran@gmail.com>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Clark Wang <xiaoning.wang@nxp.com>
Subject: RE: [PATCH net-next V3 0/7] net: enetc: add i.MX952 NETC v4.6 support
Thread-Topic: [PATCH net-next V3 0/7] net: enetc: add i.MX952 NETC v4.6
 support
Thread-Index: AQHdhi1BGjuTlfzFwEahH1TY29aLKrdS1ToAgArjOSA=
Date: Tue, 15 Dec 2026 07:03:39 +0000
Message-ID:
 <ZR6PR04MB58788012623763D6F09DFF810EF35F2@ZR6PR04MB587880.eurprd04.prod.outlook.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
 <cc58bfca-86d0-408f-aaba-c8f3f2d6524d@kontron.de>
In-Reply-To: <cc58bfca-86d0-408f-aaba-c8f3f2d6524d@kontron.de>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: ZR6PR04MB587880:EE_|GV2PR04MB12101:EE_
x-ms-publictraffictype: Email
client-request-id: 90354907-c80e-4132-abef-cd92def91451
request-id: 89cfbeeb-fff3-48ea-46ca-08df5a798bfa
x-ms-office365-filtering-correlation-id: 89cfbeeb-fff3-48ea-46ca-08df5a798bfa
x-ms-exchange-sharedmailbox-routingagent-processed: True
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|1800799024|23010399003|376014|19092799006|366016|22082099003|38070700021|18002099003|10067099003|261022105027099003|261022113327099003|261026140227099003|261028144727099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 LMJxsfIg1n3Ex65dmacVeYyexAJf8oa4uMgv4v5eVHhvAr/XuzuLOiBL5/S1GcjHsdPkn3vLD4VLrxnsvChiIDgibtd7HEnhkWyGhC6A8nXAFhUQvmE0igyu0VXkFcIj3rcs0IUp5D5YCfpMJHMX4I1P/Ruv9ImYl+x6gUOu8nheeZapSGLNBsY2A7D41gqVB+dQ+eSSiPjVbzoh0ws29fqgOERyhaBHbERI8xe+TK4TVeIDmkOfFUXf7nFeAKexnEu1HMBjgN4g99Y8faFmTemS+BI/SnC5129IgnRbo7AdiYzx9AnhpnzVUdMHBqu8t4YHk0BJCN+BOgZGuQlcnVStiW6ECApRQxp27zy7OwwGY1U71xcz/ALN3tTy8YfsEAC3ae4B4gYtpcHiSZGdgSSXBn6wGiKgzHwCGXbH/vsqWw07nisjxi+L94pEgrpfNkStoHKgYhbn19Ur+NBPOczE37+ktrHZWRYl/R4m7vsGHfYLJVMdcQkcrQ+HOpGBnnuYhHqGe7tJiZHGmejs9f3GYb3Olu+X0dYtoGwteR0UjlP5UW5eP5DEYt7rM0fMW30YmxES8YllpTVmygNF/lVtSLtCiXjyW62kWqhdcjGykvhvRcXx1EKe7SCy9AB0nHULzfCm84Z7yQwKSaNVxb7i5yL4dcBb3EOcmESzDGciLA1L383bV/LNbZJwPehRn0kmByCIqS4OSHuNCnA8Cy3xCo0ldJw/qastZdFHFck=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(376014)(19092799006)(366016)(22082099003)(38070700021)(18002099003)(10067099003)(261022105027099003)(261022113327099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?d2duZExWQU4vMFlXUDJLMGVDd1d3RXF3TGJMS0Z5aWlzWTZ3VXZnZ1o0bVR3?=
 =?utf-8?B?YWJZTHJpODB4Z0U0cXZseWdQVkJ0WEZGRDVHODJVcCtXYkk4OFNMMUZIZjZL?=
 =?utf-8?B?cmlseFdWeitWTFcyMEh5Mkd0eGUvejM4Z0JiVG1xdFBPOUFKODBTQVgrOGNL?=
 =?utf-8?B?YnU4NXpoRUI2NHR1Z0tWSlVkdXBoaGswTEozUjlNUlBMV2hMVkVOQmZMMXp5?=
 =?utf-8?B?L0w0MU9lbGVTd0JqQXlDakdnT3l5SGtIWHlKNzN2SllYckhKeVI3VGRGclJS?=
 =?utf-8?B?clY0bHNBdzBPMUtlVGFIemROWXRBOVpGUEM2bWJhYkpZU2FmS25STEp2Ymc4?=
 =?utf-8?B?d3RHbzNkNkFmSjRuTlIxNUlsWjRjeEd0NW96Vk1mVkhBQ01nRzFKMHVmYzdN?=
 =?utf-8?B?K3dEQmVzK1ZoUlVERFRCUnRtQ1JEUTVSbExHV0Zwd1N6TzEvWUYrMlRJQzRp?=
 =?utf-8?B?cjkxdVplWE9lRUtoaTcxWjFvVEFPT1NpRStOd0YwaEFiL2NsSDFvRFdjQXhn?=
 =?utf-8?B?N3REMUNPWGdpSkg1MGppK0lRUFNBc2s0L0hua2h2YTEwS1F4TU96dkdEZ0M4?=
 =?utf-8?B?YzNPbHF3K2VEKzczMzJVejlMNHdkcnJ3aDB3eEVWNDVQbDdobmpNWHFVR28w?=
 =?utf-8?B?Ri8vWHphemZDcXFWakc3MmlaK0pBQmhwZ2NLZEFGVnFFaGU4Q0xHcVE1SjFu?=
 =?utf-8?B?NUVXQUxKR251SnBDQi9SV3R5SStqaU83VERrbk92YXFNbis2QzRjd0NUcDJ3?=
 =?utf-8?B?aGRVZWRaYlpBQTdpckxqSkhhZDFETVhJNFZUcjEvZmVHM3J2UHVBQjJBZG1I?=
 =?utf-8?B?bUtRQU9CQ0VZWkZNNGZ5UGhhNDlVeWttSEdTRmtLRy9YTFNsTTRlVjJrWm4v?=
 =?utf-8?B?WWFXRkFkM29Gc1JPVU9uNEpzVVNadHNyTWp0VnFnRDROQWp2RElyby92TXpN?=
 =?utf-8?B?TXVMSjUxeUpUVjZ6UC8vbmR4ekFhM3BDU01aajNhU0VKN1lRVXYvNGZkanUr?=
 =?utf-8?B?dmxseVdqQUlSMkZENHN4ZzBDSmN6cUVvbGZ6WVRUQ1h6amczTFdNc0NkWllu?=
 =?utf-8?B?UjlUeVlKVEZkNDFiUE9WbzhsVGtIK1M2NHI4RlZwN1VKY1JxN2RiclZvdEN6?=
 =?utf-8?B?NkpHaTFZc0pWSXEzeVREUXJHbTAwVFZDdWczRnFnU28ySlpPTlpqakRXWjF4?=
 =?utf-8?B?bjVLbVB4RWR6aHlhdW53UU04MjFYQ1F6WmRaU0I3Wkh2bjhzZ09DYkNNVEdU?=
 =?utf-8?B?MVY5dDFseHFQYXV4enZTWU5RTFd1cVhIdFEvM2p2UmlWeFlhcThpeU4yTDla?=
 =?utf-8?B?S0tHajJZRkhpYitWd29IMVJCV2NpZGNJaXlTa3ZlNlNGSHJaS0g0bzRHRGdx?=
 =?utf-8?B?TkdUU3Y0SVNqdSt1YkV2NkNkS0F6WUU5blZHQTh6aVBJREp4eHVQNTU5QWZz?=
 =?utf-8?B?U2R5OGlScGZOTXRLNDNzbWZBeFNKd2RzOWRiUUZXVXh0VjAxZ01Xd29Rb0th?=
 =?utf-8?B?ajVxM3ZaQ3FkMytxSDZJSWxTYlZUd21xMmVYakpzVHE0cjM5N0dEWFY5eDVP?=
 =?utf-8?B?M1hjUjFZUXd0dzdFenE4b1F6N28rQjhoZWdCZDJuRnNaVkxDRmVRZkg0SXNN?=
 =?utf-8?B?WDdHTHYwdFF0ZEE0RWZrb0FqK2ZCMTlIcnh4ZUZFVW5UNFhWQWFzT3JvTWw2?=
 =?utf-8?B?U2ZwOUdsS1BPQUlMdzFLcHBhamZQNWwvR0w3cE9xY2V0RnBpSDczbTZBMnoy?=
 =?utf-8?B?OEUra3pCaUw2bjBQcklJRVk4dng3MVdMdk1oTUhCRFlKZ1M5bFdUWmZCZ0d3?=
 =?utf-8?B?c082cVhhek1uYk9yRnNsM1hoUTVnZG1KK1hmK0o0dklGNm1yOGZIZmlpZkhz?=
 =?utf-8?B?anlVbFFFMU1VY2JSRk4ybHBqZjJwWHhndnIzYW9DSEFkSGpURjY2QWJWZG1l?=
 =?utf-8?B?SHRBWUQyS1NvYjJaNm80RHhQTWlVZzBLTnVJZHRvYlkyZ0JsQUR6c3M1OGR5?=
 =?utf-8?B?a24yVTBWSlJnb3FrUjE5SS94eDh3V0dnTDArM2FYRE5oWGMwQ0YwOUppQUVP?=
 =?utf-8?B?Q09Oa3FSdWFZRmRhTXEvUVhWMXRVMHBTK00zY1dXTVRNUy83M0gzbS9GS3FI?=
 =?utf-8?B?RFAwMGVsUDJMaFlaMHlZYlE0cVprR3VhcTdEQmNpZ0JDTUFHS09JZzNmRzR2?=
 =?utf-8?B?ZzJCTmYrdHNKYks3QVJQQWVxWm15UEtxQVRTY3NZdTFDcU1pVTliT2ZEMGtP?=
 =?utf-8?B?RlZXVDJQamIrK2pYZUExdWtuQ1dXZEVuZWZxTWFJejY5YURmTU5FMENKeXVZ?=
 =?utf-8?B?Q3RMakpvRWxNYnRHcUx1OGlvZVF0a2trOTVoV1hzSHBybmM5b2U1dz09?=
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
X-MS-Exchange-CrossTenant-AuthSource: ZR6PR04MB587880.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89cfbeeb-fff3-48ea-46ca-08df5a798bfa
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 07:03:39.5546
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nw/HzTIWUc7CqgTaB1wuYOum+SEE9n3LGysWgv02nEcdQymUth7q93tV9DEKPSlnYHcr5kNwLO8+wpq72DCPsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12101

PiA+DQo+ID4gVGhpcyBzZXJpZXMgYWRkcyBFdGhlcm5ldCBzdXBwb3J0IGZvciB0aGUgTlhQIGku
TVg5NTIsIHdob3NlIE5FVEMgaXMNCj4gPiByZXZpc2lvbiA0LjYuIEl0cyBORVRDIGludGVncmF0
aW9uIGRpZmZlcnMgZnJvbSBpLk1YOTUgYW5kIGkuTVg5NCBpbg0KPiA+IHRoZSBmb2xsb3dpbmcg
d2F5czoNCj4gPiAgLSB0aGVyZSBhcmUgdHdvIHN0YW5kYWxvbmUgRU5FVENzIGFuZCBubyBzd2l0
Y2g6IEVORVRDIDAgb24gUENJZSBidXMgMA0KPiA+ICAgIChSTUlJL1JHTUlJKSBhbmQgRU5FVEMg
MSBvbiBQQ0llIGJ1cyAxIChSTUlJL1JHTUlJL1NHTUlJKSwgcGx1cyBhDQo+ID4gICAgc2luZ2xl
IElFRUUgMTU4OCB0aW1lcjsNCj4gPiAgLSB0aGUgTkVUQyBzeXN0ZW0gY2xvY2sgaXMgMTMzIE1I
eiBpbnN0ZWFkIG9mIDMzMyBNSHo7DQo+ID4gIC0gdGhlIHJlc2V0IHZhbHVlIG9mIHRoZSBFTkVU
QyAwIFR4IGJ5dGUgY3JlZGl0IHJlZ2lzdGVycyBpcyB0b28gc21hbGwNCj4gPiAgICBmb3IganVt
Ym8gZnJhbWVzLg0KPiA+DQo+ID4gVGhlIERUUyBwYXRjaCBzZXQgd2lsbCBiZSBzZW50IHNlcGFy
YXRlbHkgYWZ0ZXIgdGhpcyBzZXJpZXMgaXMgYXBwbGllZC4NCj4gPg0KPiBUZXN0ZWQgb24gdGhl
IGkuTVg5NTIgRVZLIHdpdGggRU5FVEMwIChSR01JSSwgUlRMODIxMUYpLiBFTkVUQzEgYW5kIFZG
cyBub3QNCj4gdGVzdGVkLg0KPiANCj4gVGVzdGVkLWJ5OiBGcmllZGVyIFNjaHJlbXBmIDxmcmll
ZGVyLnNjaHJlbXBmQGtvbnRyb24uZGU+ICMgaS5NWDk1MiBFVksNCg0KVGhhbmtzIGZvciB5b3Vy
IHdvcmshDQpWNCBoYXMgc29tZSBjaGFuZ2VzIGFjcm9zcyBtdWx0aXBsZSBwYXRjaGVzLCBzbyBJ
IGRpZG7igJl0IGFkZCB5b3VyIHRhZy4NCklmIHlvdSBoYXZlIHRpbWUsIHlvdSBjYW4gdHJ5IGl0
IGFnYWluLiBUaGFuayB5b3UhIA0KDQpCZXN0IFJlZ2FyZHMsDQpDbGFyayBXYW5nDQo=
