Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585922;
	b=2oQPiaWgfK5X4VzIh+wLbsKkUQlD27hxzIGJJgHP96g/AKiSpfVXRMzL5ufH1Dkus8LZ
	 lq1borDd3/IcsL/2Tqbhy3jbHZvEIWqv/XFwD06BIZOrpBkuJPAEGlR0D2NmcEj+2wsYZ
	 09kyl8RToB/22ViH8jb77giC0wtsge5240crQl+/Nbb7WZ9i/wvVvYlHKVgK1qA/O+eMi
	 wQ3Qpp2j8akArB78d909XH+4LuA4ZM3QV+ziLDdbzHs2fcnzgQ3dhlJ+3qNvgQy9i3LSu
	 kSH5pCepzpYOEeK1dEYClltJAsIWbickdxplbn3/ZfVlOv+iSacjzai+NZL9c8bSJtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585922;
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
	bh=fslYYJMZnQGxCt+lQt6z014UJ1elzcfXfCB+DhrbMnA=;
	b=abD051js3bW6camJCmYW3t8nxv/9uYSlqFyXJJpX+RsQftfoWiZniC5meYHIzsR3lC6v
	 cHf4K+q+XM+SQlqszjXJ0hBiIsg3PLFSfGtbLsyizN8pZbK+jvnxjDa5YfkqiYK6Saj6Z
	 VFRJrJMyomaWfZPriqTx3N9Ns/P5VVQL64umhOkXy5ojudVTqTEaqSz3VVP2c/VlGl9s8
	 7ciERfXPR6lHlx1u6pMpV3VlUvg9PXc10MlkFMUjEtaBNoe03d1mgX1r9PXSyYjwKh+LA
	 Uo24av6JhM89VBmN46pUmY0ktq4YO9EBV7OfwgjqD9XtGR39VvVxOV3bM+4Lefy8GWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=QbmtYWNP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.42
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013042.outbound.protection.outlook.com [40.107.162.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51500606A32E;
	Fri, 18 Dec 2026 09:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51500606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=QbmtYWNP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WlPqalyi1os8VmW1TgW00NiThANdJAbckv21IIe2a/8Q1aTVQaLWQBttKhKl4jihtgaTbbu1JrvZkTlWljVxDY7746xG5RXHlgB0iPZsy7YpedoUm3oFm0exp/lcXYs1x0KEeAenqhHVczWUJNXxn/l9t1xWdytQiZ2aYicUbl0MU2G0IhCnLllt38NOi+xO9m0PtD4x6EujKZZ7juEWnpvnJja13D5HKdcgD7lSzU1RDjymlc0BTE4K89Yu7sosb86q/5nvwGipeRG8vpxciZbToR2BeA2OZs18UjYqyAP4lEJodQFFST0UrZsDJ5cBa7TFvmbuOK81OsN4+Qfodg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fslYYJMZnQGxCt+lQt6z014UJ1elzcfXfCB+DhrbMnA=;
 b=Z5M05LWMnL/eg6ZRJ+3gvRXQdWfeWk2EV6cJjzRX5qW2NckvhhE8RFAphFNjHeUXJavVH1Iv4fdCPe3as2eKY0XG9XWULKHmK4X7VP6jXO1vajTyq0GceeIDzxUSO3v/tdMLaVIzGWePl4fm7dmMIAC0SIyQ37TnbEjTqcqyB6yyQUzUEumsLNm1KlGv6vEM5GJwbXxvJOLAO/OpA71CgFxOWXv8veckjz3Kwsum5+4kyjYkdkmNAvnb3Z54pzOw3ShM2xyi0Smlk9iTmVvGI+g3HF8dYk1xmQwgs60v0WncZsrX3lbTmDkUsiNQQUbzDJj5Xg0HsQ/4Chd1RqIxWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fslYYJMZnQGxCt+lQt6z014UJ1elzcfXfCB+DhrbMnA=;
 b=QbmtYWNPRKjtyukNSHDw8M4nkObgLd8FjpDEWFe/1YqFMxWMhgCYO/XAxeT0Vh10XDXQgljkW70tlBiUNeeuxtchdwgAjQ9gr2Kf1QOymSqDFXQC9+qULXG6vvhe07qJgjKfpbncjqVXPCr63sMH/ZuWNnhBy2TrynePRifuZmaZLPKlmO0H6FUgMbOZPfjzYwxUI7Ab5j34X+n/K/oNFt1vHQcw1O36oxWCmiCUX8lrzn70M4NPTtV7MlptKKQLf6zYTuEmyEGGplfUqd2JAW1KxoAm0hNjTWg8q2ArsVIQq2GeekAil4masW1nNqrQvC1ud7kUuQynxm9GM7QYlQ==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by AMZPR04MB527544.eurprd04.prod.outlook.com with
 HTTP via P2P; Fri, 18 Dec 2026 09:25:19 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%6]) with mapi id 15.21.0709.005; Fri, 18 Dec 2026
 09:25:19 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "robh@kernel.org"
	<robh@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"Frank.Li@kernel.org" <Frank.Li@kernel.org>
Subject: RE: [PATCH 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E
 connector
Thread-Topic: [PATCH 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E
 connector
Thread-Index: AQHdjsVP1IjVZqmDDE+1mUMKEKTGLbdicDwAgAASCHA=
Date: Fri, 18 Dec 2026 09:25:19 +0000
Message-ID:
 <AMBPR04MB484752DD6C1F308074B1A6D57C925C2@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
 <20261218-imx8-m2-v1-1-f7607dc37f5c@nxp.com>
 <sashiko-outbox-276965@kernel.org>
In-Reply-To: <sashiko-outbox-276965@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|AMZPR04MB527544:EE_
x-ms-publictraffictype: Email
client-request-id: 97c3e6d7-4547-4f06-aba5-c8758280e48b
request-id: 595b32d7-d9fa-40ec-4533-08df5ce8d5c1
x-ms-office365-filtering-correlation-id: 595b32d7-d9fa-40ec-4533-08df5ce8d5c1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|1800799024|376014|366016|23010399003|11063799006|56012099006|4143699003|5023799004|6133799003|3023799007|38070700021|18002099003|22082099003|261021121427099003|261022113327099003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261102123227099003|261009223027099003|10067099003|261026121527099003;
x-microsoft-antispam-message-info:
 J2DXD9lHbx+FIyDgSZUrXXvinG5Ix/iVkxHqs2o3FScSX95GY8kutzJuxmDshve1d88UxjCzJE0EzPegsuzuh12uOkg3LjuWLYmGogJh32jrMxZEgkrorFkOwjTCpXSkGq9kwrOxCMAT3HFbRIxHV2m+6ZG7FdqkqqdzTFS/mSZGZX/ni9HRtWGb2vAUaPJWX0XyFEgXXk73iu4XD/b1fEW1PrMkJMNfxzFDuPOHc6FvEm3cTEUJdafYjUaevU6jRoX8XAANsjo7P76qkxnd4TuRoXsRyruPFl3XIVjJAPu3kJFk3T2wjCVvXnAhdj06KKioL6blttUzq3cOeBLj+I8s74Nu/O4DKDuP11o/nyEuryLN66tWJW3c+w9KzDq5+SWjHeX4a2f0yX+61isrkdus9W/JABfcQd093I8lbmxPxh+RCUhhTTyZ3mvIzIb3xIY5joZTiSjmSLXFXHHtx9nvTzgfhDSxUVj4okhQgoYBeCcpZoVkTxJXAVl7znSyEIJOjZ+eD5qbVsViMbLS+LM/HbltE6MZWd8w5Q7TPUwsBB3YbMA1fKqTUZK6KlwtLVabrRFRror6R1KrCXg//IbExpbN63rEQKnvN9O06ysxV4Gmpm3CU6It53bUwvfPxAMy9nHGI+ipGCqN4z/5aNqs9YrI+h3dro6XqKFawBhNABsp7b07B/8SREhSCPSteXsXg7xgL9k6ZNZLRfbUNABorcs5NQZNKdAztL1/DEI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(366016)(23010399003)(11063799006)(56012099006)(4143699003)(5023799004)(6133799003)(3023799007)(38070700021)(18002099003)(22082099003)(261021121427099003)(261022113327099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?XPikklygJU00lU9S4sE5rdqTnrNTCtJqTnFLWOI81ZzCh9YuWqicCWAKnK6Y?=
 =?us-ascii?Q?e4BKDLgYKqvNSu0rJ96RBr6mh1szdJtef8UsEWWmwsIXsZkSInI6jFKvNHeT?=
 =?us-ascii?Q?GPiqrACDmzTr4AWZ+YLAdscp/gIYhwiICl8c9hmZWM3iwed3Y+ShGBLgSl3v?=
 =?us-ascii?Q?BwqgR91oYBNepazh6WpPzo+PSiwSkQevLwoR34FGB0cq3/GqDIPy7oPE84B6?=
 =?us-ascii?Q?z6A7iCLjsPWAnzFZY/d7qJykstQkU1NPZUgV9x43LMzPDxQFz+D371CcM+bZ?=
 =?us-ascii?Q?BiwbTQ+Ak+TpI6oxDnRQsO03dpi10VgC2r70oDJaCCU3xZaGYL947Xcjer22?=
 =?us-ascii?Q?Q6aKPJXh8LqGmDwNyRIubXIHifuIU/phVEzUbSY233AsqRsMQycHWEo7JuS9?=
 =?us-ascii?Q?f8BMiv4g79hy4LE40ix7JAuOvqhTJ+CqVJ5Ks2qLq9wbl+Jg52GDiU6I2GDd?=
 =?us-ascii?Q?j4ZT+44wDyj7E2eyb7ct6WNXS+rgdtCL6f1l58Cvuxp5tQ1sMhC3D0Dl18tC?=
 =?us-ascii?Q?TTeH1uRjVTBz2woaYbA53JIiVhtJXoyc6iefF+5VqkV/Nas5h69DeY3ljT66?=
 =?us-ascii?Q?SOJtiHM2msB3MOUNAjJFjYr54zS+tPQub/cAmU3bgyZTmzl3OKJGUpgiqxef?=
 =?us-ascii?Q?GcGvhREogzX3rpG+TiBOx0RfC9174h0+J2IlcVTcC/axMD9v3UqNRZePBxll?=
 =?us-ascii?Q?tyLk+eneZzGRQQ0qkjYdC2Z3MUQ3N/pyyc4hTVQ+glW+ex9bgTk94fjWQ8IS?=
 =?us-ascii?Q?boXp9kOYwoTJGN4P7F4cul4mGrnozQtVcNrhrTaw9qovftMy7wWeiHy1y12N?=
 =?us-ascii?Q?WnZN1cL5pDJ53A3oKHARrvAwGemRE1JzqTGE77SJIuIAPKNqjv8lXkM0qxLn?=
 =?us-ascii?Q?T4ij40/oAf7FHBRwxdn4EBs4bwBOGzorHfXARAWpyrK26qj65rjUaGIAk5tK?=
 =?us-ascii?Q?wlSmMHzIGkhKSLbxJ24efHoHjlBJOYQNbre2801eDo2hh6uXdssBd5E+OZsz?=
 =?us-ascii?Q?AaQsrqSnA82j1OTSpvz5/Z+d2JQtbSR8npJH0oKXd56Biq6HPP1VUMV8l1Eq?=
 =?us-ascii?Q?abUisAcOFDPDvCMarjiqwKFSdO4Pp2alZX9X5oxVQMvlWFOxODoviDSVJshf?=
 =?us-ascii?Q?rsMNZc4EkYSFGN9lmvtnnxqwxw3NNjYh5Iklxh8ELSsRxr9H2P0IOdBtlvc6?=
 =?us-ascii?Q?kmEJN9h00XOBeJmYZNFSkWp+W1PawDP2rQikOm+8csSduZTeE214Bju71r+g?=
 =?us-ascii?Q?L5vi/hc4eEtPAsuzX1w+kxAmBpXpWqjPnggCFZK8UiCgBo1RV/10HJiFtzLQ?=
 =?us-ascii?Q?dvhrCV6O7kHQVpyLRY84P1mAsPOt0AWD+MRBuXKUoYhSYgtK2tQvy1gtrgVw?=
 =?us-ascii?Q?TEsnNABd8BSXY0xACkN6UiavTVJTETL2TMBlf0i8iiErsnogIXF7mF4iXrMe?=
 =?us-ascii?Q?oOBVLL54vMe9ZL0HYdXGqVg6YOvWadJ9pahCT3c8Cwmw08scwmPIVlPQ0tlM?=
 =?us-ascii?Q?6IBqB7btg/hpMZA6cbez6tJZo8Ox/F1VlWbLTFjQxISWy+VYm7egN4R4yoU9?=
 =?us-ascii?Q?LrNNuxKDUKBVTiJWHs0UZ4nzibpsMBTgOJe3avhvMW82ba3QOPPObel9rKen?=
 =?us-ascii?Q?KRvWdK9LhsOGqJwMN2FN4gUrS7AWcFm0qLIiodjyp9HPkCxg2fvVPcAYaPKB?=
 =?us-ascii?Q?m0aHK2rJXDButjJTHnTk3FSfHZckA/xMupEGZfpF7+EVzmNC?=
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
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB484752.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 595b32d7-d9fa-40ec-4533-08df5ce8d5c1
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 09:25:19.7912
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bf85pe9vqG2eRPPxx97J8Cy1ZlJaWSUmpptyWUld9eDgT7azNn+axGbe7S07fQXBlQFGbSZyPBzUBKO4lZWkPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMZPR04MB527544

> Subject: Re: [PATCH 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2 K=
ey E
> connector
>=20
> Thank you for your contribution! Sashiko AI review found 2 potential issu=
es to
> consider:
> - [Medium] arm64: dts: imx8dxl-evk: PCIe defer without pwrseq-m2 and DT
>   ABI break
> - [Medium] arm64: dts: imx8dxl-evk: W_DISABLE1 GPIO toggled on cached
>   pca953x in noirq PM
> --
>=20
> commit faf366058763c97d6240a4ce8e180670383a2cfc
> Author: Sherry Sun <sherry.sun@nxp.com>
>=20
> arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E connector
>=20
> This commit adds a pcie-m2-e-connector node for the i.MX8DXL-EVK M.2 Key
> E slot, links it to pcieb_port0 and lpuart1 via OF-graph endpoints, and
> removes reg_pcieb, the legacy PCIe power supply properties, and the stati=
c
> bluetooth child node.
>=20
> > diff --git a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> > b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> > index 71eff3efa6d32..d2dd83cd60001 100644
> > --- a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> > +++ b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> > @@ -42,6 +42,37 @@ memory@80000000 {
> >  		reg =3D <0x00000000 0x80000000 0 0x40000000>;
> >  	};
> >
> > +	m2-connector {
> > +		compatible =3D "pcie-m2-e-connector";
> > +		vpcie3v3-supply =3D <&reg_3v3>;
> > +		w-disable1-gpios =3D <&pca6416_1 13 GPIO_ACTIVE_LOW>;
>=20
> [Severity: Medium]
> Can moving pca6416_1 pin 13 to w-disable1-gpios cause W_DISABLE1# writes
> to be silently dropped during system suspend and resume?
>=20
> pca6416_1 uses gpio-pca953x with normal PM ops, so pca953x_suspend()
> sets its regmap to cache-only before imx_pcie_suspend_noirq() runs, and
> pca953x_resume() runs after imx_pcie_resume_noirq().  Previously
> vpcie3v3aux-supply kept reg_pcieb enabled across suspend/resume.
>=20
> During suspend_noirq, imx_pcie_host_exit() ->
> pci_pwrctrl_power_off_devices() -> pwrseq_pci_m2_e_pcie_disable() toggles
> w_disable1_gpio while cache_only is set, so _regmap_write() only marks th=
e
> cache dirty without an I2C transfer and leaves W_DISABLE1# unasserted.
>=20
> On resume_noirq, deasserting W_DISABLE1# is also cached.  If pca6416_1
> lost power or reset during suspend, W_DISABLE1# will not be driven in
> hardware before PERST# deassertion and dw_pcie_wait_for_link(), which can
> break PCIe link-up.

i.MX8DXL-EVK board installs the M.2 pcie9098 WiFi card by default, pcie9098
is wakeup capable and can signal PME from D3cold. So skip_pwrctrl_off flag
will be set ture before suspend, so the slot stays powered and neither susp=
end
nor resume writes W_DISABLE1#. Even if slot power-off is not skipped, the G=
PIO
writes are coalesced in the cache and the pin stays deasserted as long as t=
he
expander retains its state.
If the IO expander loses power or is reset, the old vpcie3v3aux-supply vote
would not restore its output before link training either. That is a PM orde=
ring
concern instead of  a regression introduced by this patch.

>=20
> [ ... ]
>=20
> > @@ -623,8 +645,10 @@ &lpuart1 {
> >  	pinctrl-0 =3D <&pinctrl_lpuart1>;
> >  	status =3D "okay";
> >
> > -	bluetooth {
> > -		compatible =3D "nxp,88w8987-bt";
> > +	port {
> > +		lpuart1_ep: endpoint {
> > +			remote-endpoint =3D <&m2_e_uart_ep>;
> > +		};
> >  	};
> >  };
> >
> > @@ -677,9 +701,6 @@ &pcie0 {
> >  	pinctrl-names =3D "default";
> >  	/* This property is deprecated, use reset-gpios from the Root Port
> node. */
> >  	reset-gpio =3D <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
> > -	/* This property is deprecated, use power supply from the Root Port
> node. */
> > -	vpcie-supply =3D <&reg_pcieb>;
> > -	vpcie3v3aux-supply =3D <&reg_pcieb>;
> >  	status =3D "okay";
> >  };
> >
> > @@ -693,8 +714,12 @@ &pcie0_ep {
> >
> >  &pcieb_port0 {
> >  	reset-gpios =3D <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
> > -	vpcie3v3-supply =3D <&reg_pcieb>;
> > -	vpcie3v3aux-supply =3D <&reg_pcieb>;
> > +
> > +	port {
> > +		pcieb_port0_ep: endpoint {
> > +			remote-endpoint =3D <&m2_e_pcie_ep>;
> > +		};
> > +	};
> >  };
>=20
> [Severity: Medium]
> Does replacing the direct supplies on pcieb_port0 with an OF-graph link b=
reak
> PCIe probing when CONFIG_POWER_SEQUENCING_PCIE_M2 is disabled?
>=20
> With an OF-graph port present, slot_pwrctrl_probe() calls
> devm_pwrseq_get(dev, "pcie") instead of requesting supplies directly,
> returning -EPROBE_DEFER indefinitely and blocking
> pci_pwrctrl_power_on_devices() in imx_pcie_host_init().
>=20
> CONFIG_PCI_IMX6_HOST selects PCI_PWRCTRL_GENERIC without selecting
> POWER_SEQUENCING_PCIE_M2, and POWER_SEQUENCING_PCIE_M2 has no
> Kconfig default, so existing configs updated with olddefconfig leave it
> disabled.
>=20
> Deleting reg_pcieb, the legacy supplies on pcie0 (retained in commit
> c4dad11102b3 ("arm64: dts: imx8dxl/qm/qxp: Add power supply properties
> to Root Port node")), and the static bluetooth child node on lpuart1 also
> breaks DT backwards compatibility for PCIe and Bluetooth on older kernels=
.
>=20
> Even with pwrseq-pcie-m2 enabled, Bluetooth serdev creation is now limite=
d
> to PCI IDs in pwrseq_m2_pci_ids[], contradicting the commit message claim
> that this change has no side effects.

The pci slot driver requires a matching power sequencer and defers probe if
none is available. But POWER_SEQUENCING_PCIE_M2=3Dm is currently enabled in
the arm64 defconfig.

And older kernels won't follow the connector graph and will no longer contr=
ol the
slot through the host's vpcie-supply. However, that is the new-DTB/old-kern=
el
combination. The DT ABI guarantee is that newer kernels continue to work wi=
th
older DTBs; seems it does not require older kernels to support newer DTBs.

We cannot guarantee all DTB changes work for the olddefconfig. New config a=
long
with new kernel should be used for this new DTB.

Best Regards
Sherry
