Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796090062;
	b=h5KA6cQvT6CHWxtpbcWI3hABzYMFqKN1foFVN+dbulNLbGC2+3KB92h6N6Mi7RrJ3M0i
	 ItaCcL5VYCxIiUbpU3bVQKeHajmu3+kGoXgNZqIr2U6sXVOXpZjQKE34LVR53trroY74V
	 /uXHtNJbRrHRn+W4wveuzHen0XOO1pVEvkAHUEmoxFrU8afEFucojC8mXT+DmSDDiIx7q
	 ojFoGo9qy5zDg4sgox/g5phlZfRTOQ4nf4e9g3Zt5r51PoiyV82WO5JqW3Kz4dDYYF333
	 WHoUeor3qXR3gIA3HhFSdwquMWla+fnLSlbBXAQsF4UCnwS6PP7UOjTkKt3j8QnTPhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090062;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=lLPIzMSC6RpjxviEB0Jt4Vit2tnnWNDCNRpXXXi4Wgk=;
	b=To38UYUyvw++TvybengNbJb4TCDxdsQOlB71EXr9at3mjS7wKhJCP2Nhw6aXBtiP3V3e
	 3CyXEgd3cyIlVCUOoWZMgN4AazVPoiPDqvUlgYb0wtzNzkZMa1KA/nxEUBQ344GRtfIfZ
	 5JtbdUnVtDXpHb/0Uh+oAo9WlY1Uuxb+u1kDo5Z5KkYj8mS0rvrglsXwoVKkdn2PZFOJN
	 PRfNhiQjQHqisWNN358ssh3BAuvr0F+bwI3xdzyCTEiQcD1cHxkOlHA55QKQGewFBUeSL
	 XR92/yIlu3/e8Zs6XJ6eaxO45+lVzesXcVdYCHLPAllZ94kA20nVHeDfl0C5jPz8CYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=l3lzMl06;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.65
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010065.outbound.protection.outlook.com [52.101.69.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6D0606A327
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 01:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED6D0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=l3lzMl06
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O2eJqwi+9H+reTsQKAADw6vOrTUbJSNbbartRp4Z6gu9mBgpbjeUXd+7CLzNdni8p20wbJ9gU0Y4GiryFLNtdW6FRnJLA/dqdvnI1N1xIEERqRg4s7fRtl6hD05zcshuCOaSsHT7oeznrq7z8iMXlKjfYsobIJhiKy87SDsUgJo/KGr6fAdYxZbv8vE/bvZnIfbuPEzvky1ikrekgasWUiOxDW1iJDCvsb5cQDOWTbD4WBjxnQoO4jCTDcJtWt9/B7653yyZvj6XhbQBvxN7WI3asufdeev3kDObGThDZvuygnIE5jSm7j2UjbvJs6pcoefdjtmooxlMJ3dCHWh6Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lLPIzMSC6RpjxviEB0Jt4Vit2tnnWNDCNRpXXXi4Wgk=;
 b=v9C2jK2hGqfbMQTY23p2bEjoKWu2PQBoCWm+uDbqLtNrfGfGmlXKi+iChrSsI8ZmQTAofSQnIhLKJ1sAdVCK6qdGqMiceAWpZnTkYAc0TJGxWsAxpTJzAds4v5aeg2hWLLejmnRSRglE6zOLdYTxczcvj9cMcJtgck5TEmAM2BlorjDpsQE5Gxwupqj/cfgytNAxzEHQ48hRLTNnn4/j6MC3vJwE1j+WlZ3kzyGC7ysULfhNskHgRu0gKHiarwK0jXg7oQgEKwBG7tIMW78Pn+Ciy2xc6/OOO4FptQAeVrOEcCzU5vha2PaiSFimQpg/ZV6ckl5IJStzrWKwx38OuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lLPIzMSC6RpjxviEB0Jt4Vit2tnnWNDCNRpXXXi4Wgk=;
 b=l3lzMl06xFVQ31gwCPeh4iPOZRlsWzhN1AmlNf7Y3pjD2CEpI8WWHAPJf/+lWDS/ryJ6WRrG3Idj8hrDrbsQXOeiSzCorZYCqwAckFoTkjw1h8EF7v52ikTWq9JnCEt4xD16R2X5iB/Lb+oreuQcMdjYQSoTJLzPlDjpKCj2/xCr/P9KSoBJ+dYXI0Rgk46OV+Yg2C7sunjb+YO+SBXW9QgfmNSRV0sR6Ews1nbzblaoooJ7AXNSZbYPxghf4995T449sjR6nrBoCUttuREE5ibRGUlhwjHIFWwB0yJfqi44tT0R3Bo+sP+4ONXaY/UCFWBwilcGUFQXsdeP6Yj3FA==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by GVXPR04MB10449.eurprd04.prod.outlook.com (2603:10a6:150:1dd::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 01:54:18 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 01:54:17 +0000
From: Wei Fang <wei.fang@nxp.com>
To: "Clark Wang (OSS)" <xiaoning.wang@oss.nxp.com>
CC: Claudiu Manoil <claudiu.manoil@nxp.com>, Vladimir Oltean
	<vladimir.oltean@nxp.com>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Richard Cochran
	<richardcochran@gmail.com>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Clark Wang
	<xiaoning.wang@nxp.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>, "Daniel Baluta (OSS)"
	<daniel.baluta@oss.nxp.com>, "frieder.schrempf@kontron.de"
	<frieder.schrempf@kontron.de>
Subject: RE: [PATCH net-next V2 6/7] net: enetc: add i.MX952 ENETC support
Thread-Topic: [PATCH net-next V2 6/7] net: enetc: add i.MX952 ENETC support
Thread-Index: AQHdflSzFkk6DAuEJEetjOFYFfkbvbdHcEaA
Date: Tue, 1 Dec 2026 01:54:17 +0000
Message-ID:
 <AS4PR04MB9338AC2598F9F8ACC4363F4E884D2@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261127094729.1061755-1-xiaoning.wang@oss.nxp.com>
 <20261127094729.1061755-7-xiaoning.wang@oss.nxp.com>
In-Reply-To: <20261127094729.1061755-7-xiaoning.wang@oss.nxp.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|GVXPR04MB10449:EE_
x-ms-office365-filtering-correlation-id: 58b723de-e909-421b-84e8-08df4f4e0295
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|7416014|376014|38070700021|56012099006|10067099003|22082099003|18002099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 WEkoPGFkTq1TKbQmlfqRX5ILm1bjAvcFJfTYPI2Qfty8NdX0rcS6bKdvTXQR6hyfenlY+54amFtFcM1KlLkXX1coKoIpBPL9vaKJanrINbq0LqsKkHa/KnvDmrzwPNhDbwxp+3jpWptLh6m6cWv20YAnlbfRkXXoUPnZS2FTK2QrazujlePMp6R3qkGh7itu53v+/T0vh1zRT4fj9G5SkNClFr2AR5blU3hLevIZDrZS5Jag2JABRC4dMxZ0nn6/IUm8rEel+OJDTe6MyUa1Rp3eNCPYgGwIW5/rEZZy89EY48+SRtCquh2hoXKocpiwWagNSaIqMTgrp1J+bm414+gdGeackFHdVSq125Sz4lr2wMX2Pi5evgmIRsioGDNNl5gntj+bcXWM1lgnn/ajIlgUNRlNF8RLaAEmjHLf95i5VO58qhtou/Ap5SLlWS5Bo6ImDs4taZDHhgYLFh1kvdkc8Dax4WxR7ua776DDy1ykBpfJbrZF0STcd8dGdw8utOTjWfdkla+R3aPeZPee/okuIb3quLbaJ7M7Ip9a8NKvinx4gj5O5yhFdBqMLSIW053lGlXPvSvG485cPT1Ezj2fdaLVOBJvfyO9SlUSUaUic+060n2KDNguwSnFR5HUorPvPVwYNOFnQ0x1+/Uq93H9aB2KueCk/w/6bSv5xw8Xl1/Jcx3o+cV8B8/iHNvabAcPDTQX95beZ5tGfYgbP1cwEKweyl1m54UXPsoaPIU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS4PR04MB9338.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(7416014)(376014)(38070700021)(56012099006)(10067099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?lpD8zP2u03MPvw69vIpjRm3mtFf6cfGdmFTz+5CsQfBEOgCpPnekd3dfPui8?=
 =?us-ascii?Q?2IlunO+jh+53sczu+wo7dGQlR8ecLecGypduqZ2b7t56YB/M03xhfKKoUeNX?=
 =?us-ascii?Q?fo/LtQkT81D/yVpyHXHEv3gS8DVRayMHYPrrrBODwzu6APaVXWt3/vq9+apO?=
 =?us-ascii?Q?1dLpjTM+P7KrfLiXc7SDTFW3DYv9V8oFeuOr9cIFsN0rVjOBTrUVCV79YbQN?=
 =?us-ascii?Q?ssxnb8TrpTGetC8gIovo5O4zkC2d8msSFE08FW9eumee+4HV8GwCq3ip5Y59?=
 =?us-ascii?Q?X4tRd5bXO8T2Fq+/BOLReevnMCE61p3qSKQB6AlNfNJ5LRV7lelVOfzqjVf0?=
 =?us-ascii?Q?sTape6apbbJYtk8/2UvOq42UU5WTTPN+DFIQX97n/GOd7HYDxCd9nFzCY83F?=
 =?us-ascii?Q?X8B3FTFiY5SnvjsEEZwGxUJ0LrS1WUe6uS2LJEjbed9u/cq42asfwBEK28M0?=
 =?us-ascii?Q?GWUEX5LSswaasx5tHWhq7fWEVoJHTFF8vtzGsGKZjkC1QLpEpDeYsUqynX6r?=
 =?us-ascii?Q?RUYuT0DffU+NObtJYc7B8yTM6cjbMEVWbxsXISFTCod0/zwui5Oq6Owb7+Sx?=
 =?us-ascii?Q?OOZ3nmbS4u6SC+o6fha7K75IojJ9tufnkbNFuOn0qZP1xIylhdiQ37vvi2FJ?=
 =?us-ascii?Q?42GQxCFMC2rA5F2L7z8YcYlwWdv3zxDPcAq+XZYObjilhvMcz219Pw6vMjJK?=
 =?us-ascii?Q?ffXlLP62Sw2P2WECc18dVGdVW19SLjMYY1b8jwQ1jQC0mW2BJTCFdW+LfSU4?=
 =?us-ascii?Q?qGDwWhW01rYJiffjlXPGjAtoyEKN07BkXzqT0E+jbHjUYlevNRQCFoGepcI7?=
 =?us-ascii?Q?gTOISvB6sfHA4aPM7eUt+TydOcqCd/MC2DsJ/L4JvQsiSolHgjT0StKU2AAY?=
 =?us-ascii?Q?DOJAL54hID5YAEt6jKMPM2dSg26zK55uFQ4Q+M8qo5GNJOCQQfE78f+1VsBY?=
 =?us-ascii?Q?lwxvfG7DihJPUt42pXTWfRY7XUtk8IuHzxLqjkv0fzzvXZRrpRyHka2+d1me?=
 =?us-ascii?Q?8mEA+rf5xbeLRGpxCO/yGVQh7IUhJ8/e+OJqhvwakbIy5M0vvjYRk0B6JzGn?=
 =?us-ascii?Q?OM90YmTUHACoexk1j/2MK1+tQWrrB0WJSXYZZOAgENwmlV2QNI+nX4HIhkZ/?=
 =?us-ascii?Q?+TnHTlJJQy67/46rdcuLxRusf0DOb77xXhDmuT2lBlXej3GOzaGK5537x9/j?=
 =?us-ascii?Q?REP5XcrjY0sFZ2GhzEAiOdfaxqC71TDAkBrf7y38oNn0zpgG6C1J/XUezF/5?=
 =?us-ascii?Q?xnB1PFe7OAGDoUZBbIzfsyqBE7LMUXXdS13Zic9lOPKvgHy0Xdh7Zbt2Yd2f?=
 =?us-ascii?Q?SXvC+aWfZgCYXPpEES7IlvqH/IPOuFjFc8rtJY48p1GM3ajsv2mayho11GT9?=
 =?us-ascii?Q?vtAWptAlFysPX2tralT2nbJG84b6hQuMvu1EdmZnaAQ0bpqpWvxiFfY1h4cm?=
 =?us-ascii?Q?KYM8VHv6fW3o8LUJpzlrP0IpcyURUk/0Vwt84HNsLJzEfbg5GVa/I9dBjnum?=
 =?us-ascii?Q?DHtmUETGL1Spfmtqo4lHZmAEjQxCaN1VStBmjGvlULiwvJSYoHenGE9WxRta?=
 =?us-ascii?Q?dNhAr/Ryj2zohHFONHYYsyPn/KSayq9IslU1RH38vhaqxaSEMb/ICFH+Is90?=
 =?us-ascii?Q?TKD2FrlOt9Pr/mM/yra3b0wEaabhnVbKOiMDqIyulQdVXDJrPjxgRmq+TECc?=
 =?us-ascii?Q?yBNKVQ8K2Yi1FYlt8vWdxsVizl7yrhtUYnnMb10RtT47HXLb?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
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
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9338.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58b723de-e909-421b-84e8-08df4f4e0295
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 01:54:17.8838
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5/d6A0ucxs0qpzqVwfggvW6mCdkCpq5cCoBg7jhCCvXV2rLKvMXiEQbXt2U4+7oI0U5vzflGoxJAwveN3OvgWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10449

> +#define ENETC_CLK_133M		133000000ULL

Using 133333333 is more precise. It would also be best to add a
separate patch to change ENETC_CLK_333M to 333333333.

>  #define ENETC_CLK_333M		333000000ULL
>  #define ENETC_CLK_400M		400000000ULL
>  #define ENETC_CLK_500M		500000000ULL
> --
> 2.43.0

