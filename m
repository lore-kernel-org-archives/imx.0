Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796090440;
	b=LLODbgRbAFJF/jiumdJDMEt5QbR9SAQO7ZAfqnGUUT+RnnXjsYtMqfxsZ1rbXFoGeTto
	 7ZQFRCsGMfTWF1DXQ4metdnEd6bqR9NqWvUKuaflnYq+DAUgm6W9DoiLZLMb6j2vOHRbR
	 Wc3/JIhz9c6DYM/xNJUfCIo/8KK6JSPbieq/LoiDp9o1CFUjzpjmpknXSynscwmyB/4tf
	 dH2dcIym/yixoE3gi5/GmezZGQ58sQb7qdtlPHoHJ/42MNAL0Yr0sbh8fm0hLvRoumoPD
	 9Q9PyACIJLcucvtAJFCRTN24ekNg9Sr+B+jM3TR3UfO6uPOTdZn4f88uVz+kOIqkkUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090440;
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
	bh=E0gs+RVNohT1k+eBRjI/YgUUbPyUKOe3HftC+dLsD+E=;
	b=O71YEFXs8q8gFw1yu6ze9Gcx32gnpM97gsGdYRidJUZly5YwD7MjIPfRonfJwLR/CFGL
	 Ia1h5ZOXNThMvLpUvJPFvzW6ynqICjl4GbMNO0zIt6atBUtfURYNpcEY2vVegh6ihI0BG
	 vgJXW47S5FwAerXdviUuTLjEBvsKv70W52b0Hgj8q5ERyFBTa7TlRag5Df+WVvQo7A3AH
	 Q2u7rV+GQGasfc0t8LLFttFZ43yEWGLMdYNH9BvIdaRtoWhiNWFqcOv8YSE+I8uE5qAWH
	 FVFn79jn2CAvMSkp22sqpXFFZZ5Fh5235TttEjho/DTds7caTAbG5Y/igEKK9zIoAgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=BON6EgJz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.36
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013036.outbound.protection.outlook.com [40.107.159.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC82A606A320
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 02:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC82A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=BON6EgJz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zHdDz4q8WKmNt1yFdxVF7ru+ArENMeUgdRbnUe+3x+M+AKBt9sUPG8Bw074yIgWEWo4fHxcmiHg0uVPCmNYb/O4RGOGnPueMVTPuQpDAV4riZldqvrNBQVTISRW5Q8YJM7m1VqPhNXrwzvLtidmLBikAq1yffzii443QqddDQN1h6F9prcFgFZFtgBUaY2zqR/vhdLhLxSVHc1qpx1ruBCDYRRf5tHLtO1MnDinQ2jPpiQCG0XD/aAuoZNX3Y2bI2EbaifIhW+G+1k3y/gHPwFK0b8H1U/6adEZb9CWSdvjUG5zzuXkXsuCAd0RyggL4w7srX1rmxxkPovYcq6S56A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E0gs+RVNohT1k+eBRjI/YgUUbPyUKOe3HftC+dLsD+E=;
 b=N57LJphqqUlYJM/4/EyIB0hKMaUlw3I1siCbv7SCki91zS8rO1sFj71sKtEtw7XL+KzYGk3f9+C5ZZRjeuqxzaSmiP9i+2Y9a9ANkGVr/CpOlNtjEnt6QGeDBw2zFhoqaLVBNS5dHGYjJQzBIMCB4Hxu6V1+dToQBwWri6v5UAF6ivUMDUvVKR4cY5X5ijm/moTJRIRLnQWEZd0yowxyqOXc73vhvkR4PD/qiD/rruFGhqDu5FRr6OlEoj99QTKcRm8ieOONliQ+9ynX598udlIi64dQfQpRADfZVcySRdtsIpToXduz2Md6R9q1sfxob4dr04M5esAUUAzqBM/umw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E0gs+RVNohT1k+eBRjI/YgUUbPyUKOe3HftC+dLsD+E=;
 b=BON6EgJzMk0qMLqs2P6VkjkzYX8+nQYIzDn6XvjXDoksBkexXg89PgPFeUFoJg3t5nC1OssoBEsrgAU01BUB+UwDGX184TdSgw4JjfoiUskilw/cJDzk5w/SVB/Fc4A8HjyoA1AAh0x+iioWwv36LR8oL51pG/VkQ9agIJh8Ab4H3RlJZeA6Pq0AFVOW4PaI78ZhVKRVK1Cqb1iHTCiT5ThaMsaHFxWN0BSxued2qyRx5z7Xk+9NAhpaMSfKIthVs1ca/icZCQqibMqAovsorgMHYvPd1vGXkwOKLO9cZ3xxqTCPWIiTsSwaxty1wEaiSe0BVNtILuWsZL5lJ9nfSA==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by MMZPR04MB12604.eurprd04.prod.outlook.com (2603:10a6:190:10f::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 02:00:36 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:00:36 +0000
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
Subject: RE: [PATCH net-next V2 4/7] net: enetc: add i.MX952 NETC blocks
 control support
Thread-Topic: [PATCH net-next V2 4/7] net: enetc: add i.MX952 NETC blocks
 control support
Thread-Index: AQHdflSt6oeSF3XxMEqvuESzMa96GLdHcVRg
Date: Tue, 1 Dec 2026 02:00:36 +0000
Message-ID:
 <AS4PR04MB93386AAFEF068C4FFB63B727884D2@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261127094729.1061755-1-xiaoning.wang@oss.nxp.com>
 <20261127094729.1061755-5-xiaoning.wang@oss.nxp.com>
In-Reply-To: <20261127094729.1061755-5-xiaoning.wang@oss.nxp.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-01T01:55:09.0000000Z;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|MMZPR04MB12604:EE_
x-ms-office365-filtering-correlation-id: 16b35193-8a7e-4622-3f9d-08df4f4ee427
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|19092799006|38070700021|10067099003|11063799006|56012099006|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info:
 n+Qp+dV+J4Z6YrbRzV4MdorwyY9rpvDaceDq+wALgvI+X+6OjDDOLFLarKqEx2bFEpXtg0cJTBeG8pQxoL77WNmOupubUpSBvlW+xRCsuBMJ8SSX7loLvPpCWTquOubKywcT6zfD9VoJ3s98LmRdeTrj1iZGM5ohkDVH7Y9iQDlKh8prKwwvHMA7k79Q4PSRrOLh/KgEtOKR8LAQpKWUtqWYrBowguMO4kQSckdURzfBD614QfCZ68o3UtuntOmOlr5dVqVpaxgbcWF5q6as4xt6fgy9VyDh3cTM/PkVHJy1wTeAjc7NHvcTexzeKcuCy6uVUIQLBjhxs0AnmsXRYVkNtn7g9UZK8Uoa5Zear+qn6qiXjwynFnWV2U1OK7+ShCc4QImvDX9tiF0Dv9DWuF36CE6avErqdjI/IJe7NJGHO89XmGdR0yTsoX2WJKk/wNC+AngJnNDQ1WOaSDZYnd0PjRPOaUEjpxi41oWdsQzkeS2EgyZDbud5p65zy5bmqR3vGFUuKlQZJKIhvsyQA8DwYi0e+hFuKHb1+6BRopli1uNjnBnTZv8nOlGvTuqFTRSE9JX5FMhyGzI9iPCpLdU2rZoXc0ZnT+CJ+MXzNWw3eILFCHN51VIxcCJhF2pQdPPQkot1ZTFCOlKWFMCyjD6l080rT/we9kTd+8NGYad2FyipRB9Zgap9nFWoOKEQzqfmEAjV2IqoEJQWJdMOmQSj1jyJt/sobu/ubajTrFY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS4PR04MB9338.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(19092799006)(38070700021)(10067099003)(11063799006)(56012099006)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?A6XgGKS83e0cUWkipDL6GT8/6mBdXjSCA1aEg+xteK3RKlQPljv2wG9BMUll?=
 =?us-ascii?Q?855ZfX0Uq+JF2DfBYWXQ/Bokevyqub7ytUBwFE5kC0dA1xhbudUJcs7mjnK8?=
 =?us-ascii?Q?0XdeXllX0JKkDiPwtTrdLzDwy9iz35aFvi6G4fSbEkmzkTieGQk8IabL8e63?=
 =?us-ascii?Q?8//n8IcV1DM1bPcBUxt2ZPIfFK1DvCtOlSsGBwpw1PZPf00Q9xAiNKH8juf8?=
 =?us-ascii?Q?APzCUsdI6SJNYLl7gt9WMhkcC7YtfHckffJjvjbfF4Kt8njLY4wJm+h6nb9j?=
 =?us-ascii?Q?bjhHeJ0tQhqNCjuM4J4ECHNP6N8BCe9r5avJyc7M/kmgSTURrBYDhQrY8NHy?=
 =?us-ascii?Q?epcQ2HwLA9vMOv8RgXo1yCu0r0RqeBNWMHEO+J8ApWWQc+ujmQTU7rd7cL+B?=
 =?us-ascii?Q?uapwkM/EBqKjxe2834cP1lIyq8mYwBl2aIXZ052GbKlkTbX1BF3mZEBUnwKs?=
 =?us-ascii?Q?VfmJp/j6+vZkI0TcUl5ApqE0tRrYCqbtsyt63Xg+4ZlZGspNtv7EfmSNKIDy?=
 =?us-ascii?Q?HPBwcB7HuNqErNZDwaQjWsyV875G5YPJHbA+sMhNSUhoI8Wt98jrHN2bKLwj?=
 =?us-ascii?Q?6hHiAJaUwzYld2b9cRlvjNrbP35DfomMubwV306ecFE6RQ0rlmKx2NK55atv?=
 =?us-ascii?Q?BZghu2XpBaR+aKb8QiSlPNO8TI9g7gJ/zL0NmT0R0SUKrSsKSnKtQNHGKN0K?=
 =?us-ascii?Q?wDk0gfdhxqG0iKp6h+zD1XYyEFl3jZVKrwYxo6LqTvrhI/blPG66pBNdLEhZ?=
 =?us-ascii?Q?lQcEzY4jn6mr5PYAgPgLxTR4ambyqm9bwJwxKv2COV5hhlUDPmN2Kas+GJZI?=
 =?us-ascii?Q?jo9ep9GIe3bRERz8x5FxB5fc94fX+rDqZUuXzUOTSF831XPk23Zm/jWSYP5X?=
 =?us-ascii?Q?IcOd9vpyAtBAGhl7mdV4fVV2Aiogc9QAz5FkJTtGsR9C0rJ1Ymlac7p3jRc5?=
 =?us-ascii?Q?i7onqK9IvkE766NDNwCs+w2BG0bm0Gp1M2PmR46CNl3/6zd3H40Q82uPTqbu?=
 =?us-ascii?Q?Y4cmZxwG7WpbbP2CLetQqsp1D3CQPT2EDW7a8VnoP9qz7UqEOwBcgMHOFD1i?=
 =?us-ascii?Q?Otmxpx1GHVR1kf+SluDX8FS5ZX49pAHvv5xOLFZg78QScAbdHltiyC79kTO3?=
 =?us-ascii?Q?3+AFZWUi2GaYBDOWI+Q91r1UdGTfntqmtWT3SyehDP3OpYjp3029NhitKNkC?=
 =?us-ascii?Q?7vbruWdAfgomksolM/T3gEK8GfLdQh8s2Rv9+3sekknRi/CgJnaXK/ixrl7G?=
 =?us-ascii?Q?I8ZnkVTdDKXKZz2IxKrYmpGBKxMkSGxsJ/BFdAjYY8v45zcvlK+Dxw1/RbwY?=
 =?us-ascii?Q?UDJIwW77FioCp4VxHAnXuuHHICk4wHVGj+Cf8OeXp6yimAlKc6KYeGVa8cif?=
 =?us-ascii?Q?JCOEBgIx9T+SMBny06NEiDTp7bZkpU8E3zG88tOFaCH0cCprSyxXJcdWQDPZ?=
 =?us-ascii?Q?GHRVNZdyjp1y6gXjzlp7mVCOqX4+bK8w8HyW4ytESnMXYNBxQU9gwt8SqyUW?=
 =?us-ascii?Q?SOXT0ld0SepKYXkoF2Kfo3Z7gEYGaDgHpl/i4XSXeTNB+a8aM9xoifxb7cIu?=
 =?us-ascii?Q?W3KxMMFhi6D6QDHlQuGzFfgI/fEFYZr05kRSi75N9mLaKBKXQXyWSrWjUGTx?=
 =?us-ascii?Q?/2KLt9YWi9rbR+8wJ6qyHw0Dn5he+MWmrz9Ho8xwsaH1KlwdHVn6t+K2kjdd?=
 =?us-ascii?Q?etATGPcTUaIFsxXFHnlDyxsmcdFAFjs+lqDEmdp1jxAiek9H?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 16b35193-8a7e-4622-3f9d-08df4f4ee427
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:00:36.3370
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cJIzlhObG+g3zHxy3c8pIt1/kjEE2FSSzFj6e7AaS3DT8HcStMhDEFs05ozRw8corezqDmN0jHuMsaWYPL3/0w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB12604

> +#define IMX952_ENETC0_BUS_DEVFN              0x0
> +#define IMX952_ENETC1_BUS_DEVFN              0x100
> +#define IMX952_ENETC0_LINK           0
> +#define IMX952_ENETC1_LINK           1

Combined with patch 2, for NETC without a switch, the enetc link ID
and ENETC ID are the same, so we only need to define a common
macro and try to avoid defining similar macros for different platforms.


NXP Confidential
