Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911590;
	b=4g07XbopzSgbuGe+sgSGkGz6qFLyrCDzGdr9NynC3bi6DG4ZZs7/3IZM2mMdIQKhupNX
	 QUfOS4L/1C5Pe1ayPO4WsjCfRN+0h1rTHlAwqaQFfXv/paXoI74GztwlEIqAh4mLS7jXj
	 WTAYErLnn+lmJw7XdCkPSHw0HVGgZPCIDvTnCDI4zOV9qZelL2WemPRgfnfBM/2wNjGaY
	 4oV9MUR+d2ZoLr06hYYB0evRby/BcWnvc6XxcJIu9Rv0qusyXiIiCv0ePhhAJPRJ1CjWu
	 ldsFMQHdXQfW96TlTgh/m2jUFJZhTbmocgCDD+qsBIAGYmTC0uGi81f2vRTDoXKrpCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911590;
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
	bh=ll3Rp2Z+hXCbUDeL6kBwwNpwdcfk+NyjgbT0TncZIY4=;
	b=lrtgodXHG5dzMmqtR7fmp39oMXL1nLKvBLTSGTiIdJWei+FcCMAQsNp4ad220V6+DaNM
	 7Tz8vOOs6AU8agb3mbugbJ7oRLm4EZWrzxUydBtbP7Gy4nAlmkcdBBCRINVVGCC6c5hhy
	 PuztXwfZui/FRC08wM9RbaGq51sbQFPpPr4AqN3eEibjM42woPelYu22fo75RV4kSgrli
	 Oycb3qUNsOuS6+q95a1C5UqaO2t0aEFogc4HgIxct5urNjbBsSTMmxDatwwkczeRrfMFG
	 j2aqlbOKxR693IuIPy8Gzbv05zl/Db0ZLEglVglYpckplWc+eR65H+rA6kw0X6+AcUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=SweDr0wK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.3
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011003.outbound.protection.outlook.com [52.101.70.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7579606A31D;
	Thu, 10 Dec 2026 14:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7579606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=SweDr0wK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b2HTDuXCl9DTFWXAF2TFYMFKCf213sSwqO+nqxZ1hBr5+Zmd/8t+vOPDf8zTifEgJhZbsLeJW+ziVFgapbuOUp7dvrrJGP7EBoU1Q/NBsXLZP3naJMiprFEcB/G+eagkn7Lom917jFNgtTnQHCHUPpfxdJ7RdcC+gxlm9H7OE87Gp3eY3xeArxUqHZY+pNt9msEPuAqjiUmC4RUPmKclXHd6d3n8fhu/PuPFuOtDRAbVVurfm4YFMkdzgMFiuh+obOrku3Tw1AcYq8quKQ0YUuwUBk5fYNzGh6kM/vGaPU6z4ndDXdyo6tTtg7zrKDurj9wu67LS6X1WUYTsQZy4ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ll3Rp2Z+hXCbUDeL6kBwwNpwdcfk+NyjgbT0TncZIY4=;
 b=gR3gdpUoLZp3Ed4qQB6RCcbKrfWi4kp6RNZHBaBX8aDHBPwva0DOgYcpU1MlmY7LNQlMMW7UThNsRyLygB5+o0JYZ5syJKdWLDggTtnIoyFmI32o67hrSZu5+cpij4EGoKtkHTUTflCfw3oEejHiQm3ZfyR0KnRRfmgJLCW0oukzkP8OL61X7ZW5mXf59pvPSnK4dkpy/RcrIP2futexS2EZ3uD5D1hQLVjK96q0X1mWDPBj2DDwmpV+KGDTA60d4lX/iYv9qNyXdummDszQ/D+41aLnnWpEyRnPkA0YDYL83PbvRHCS3S/X1m707K8zx+rU/h1V0YvePfm2Ks6ang==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ll3Rp2Z+hXCbUDeL6kBwwNpwdcfk+NyjgbT0TncZIY4=;
 b=SweDr0wKE1wlanBbC7a+Vwpw+Q/Zd8bA4f2tQIDiQLackz2qTU8zeQF7i++U85SP1tlE49gZBfCabCveFJJFbNJz6HtRk53EbfosYnyb0AIGOWGAsir7KQ8lY5zC2L0HXlQZAp4Y9XNb0G1AdoEeITdpH57kZb6g0FPsGMRhtiRgmgidhOaP3AQXJ3SUvekRYYOtGjAWw7EzgFylciQVqZrcuvtkr0R9QTNNsXfsFX+y2H2AkDcwtzdiDnaPTE5QkCb4A+KD6NJaYihR0pNRTjAz0TxMejIs/9jHiisTEJ7a3avba94Cl6xdQxckkhsLXuK6DbQW3kSyHGxtV6GVWQ==
Received: from GV2PR04MB11740.eurprd04.prod.outlook.com
 (2603:10a6:150:2cd::13) by VI0PR04MB172310.eurprd04.prod.outlook.com with
 HTTP via P2P; Thu, 10 Dec 2026 14:06:26 +0000
Received: from GV2PR04MB11740.eurprd04.prod.outlook.com
 ([fe80::ca5f:7e1c:a67a:a490]) by GV2PR04MB11740.eurprd04.prod.outlook.com
 ([fe80::ca5f:7e1c:a67a:a490%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 14:06:26 +0000
From: Claudiu Manoil <claudiu.manoil@nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "Frank.Li@kernel.org"
	<Frank.Li@kernel.org>, Wei Fang <wei.fang@nxp.com>, dl-S32 <S32@nxp.com>
Subject: RE: [PATCH net-next] net: enetc: Add VF workaround for erratum
 ERR053454
Thread-Topic: [PATCH net-next] net: enetc: Add VF workaround for erratum
 ERR053454
Thread-Index: AQHdhylCHmPr+JPqeUGQnkJVoWjU9LdU1pCAgAFblPA=
Date: Thu, 10 Dec 2026 14:06:26 +0000
Message-ID:
 <GV2PR04MB117400B01B1CE2DFE389EFB5096542@GV2PR04MB11740.eurprd04.prod.outlook.com>
References: <20261208153150.2635334-1-claudiu.manoil@nxp.com>
 <sashiko-outbox-259053@kernel.org>
In-Reply-To: <sashiko-outbox-259053@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: GV2PR04MB11740:EE_|VI0PR04MB172310:EE_
x-ms-publictraffictype: Email
client-request-id: 8a225062-9662-4da6-b480-0df84ffb1e36
request-id: 07238773-5f78-420a-5e3b-08df56c6c786
x-ms-office365-filtering-correlation-id: 07238773-5f78-420a-5e3b-08df56c6c786
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|1800799024|23010399003|376014|366016|11063799006|4143699003|6133799003|261009223027099003|38070700021|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261028144727099003|261021135927099003|261026140227099003|261022075727099003|261021121427099003;
x-microsoft-antispam-message-info:
 xGOprPKAlmp/qeXGMoVqpItfxkFgnkDI+AP9ElE0l7rqU9BL2ZkPXRaPAtU+uWRIJd1mUXA2nLG+Ge3+U0zn+u8uUmxRHgKOKgIt/sl7lRLaFb8UFY13DgZFZzLme9SlWOExUml3O8MR4j78QK78IVmyYPAg1X8DppBM/7uvV6+rcLiXfiptXIg3Edp3bmkI97fX4jG2lbgqBvr8iIK/R1gHEYKGtInOBMDIDc5CNkXLMj4pLGIOyhwaQ47+fflWIJ8n0EGcX+fmKqRuMSesHTfXtXa3gg2UWMjlVx5CyFPk5ZiAI/3HoyvoBN8Ia8Ucb9oTZYmlsu8QICFRPR590gBcg+sFkpSY8pHDf1rgV3tj6irGVARQQ7OsGMzP617H4r1EqNS4l0hIA58KbgT2opu8MCcB54G1NLzd1GIY/CxfPbibFQjZgXl1fehfH9OyLxTm0LDzc4uYWbtY426mbUTmr8WS+aaTvA0PNj+QAWkVVBFrR3UwFgQSTHhcF//YlsNDyhqmLLBqPh4Po4OEiZfzOj4xz+TKIg9HXOk4li9+6jAsLDPMiIZX45L23Xn5wQUYsfI7laUDLMC6ZkehLFZy/A9sxf3cLqPstaL2dTMcrVle1p+dTxcDjrgLUxBwvJvp/HbGR2Pb8Ag78f/w/0RUjqgjdd/VzJzlWHuRsgQrwDCae9R3caq5gOeM4OfPZHXhwLdKdTyBdn02ZwBjNG0GZr/zPuX5NBHtBnGaWJ4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(376014)(366016)(11063799006)(4143699003)(6133799003)(261009223027099003)(38070700021)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021135927099003)(261026140227099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Yk9qQEXffA2jOd4OcFW57txJHad2RRDIREnwimn10c0vrhwkfKC2Ft3IXID6?=
 =?us-ascii?Q?4dMn78kj0SSU/og7r4aDoldFFNvbjpAuVlDvJUKEt9NB7n1lkfAeQmSNFq+o?=
 =?us-ascii?Q?7bKzQ/fAtTV6Z2A1EqC9jW0+5NpNupBQnAerjzTMJ97ytLXEelfJ0dxKGllK?=
 =?us-ascii?Q?7K8Q/vxH29DgmkS3oGD3hARpEcDcFLP+CFUJo+8COSWX3HTodc0NnRyYTYkg?=
 =?us-ascii?Q?xLYTc1vl0rxyfgQs39JIIDlvAvwlJSOhuFJS9jnA2gnvy46SyQxprh320MQW?=
 =?us-ascii?Q?jAnWzZluMdy4nC33QdbDTafdrv/GAAXyNynSJ5kUIq00kApqzvPRN1awzj8S?=
 =?us-ascii?Q?sh/om4+TIDuwMDyqRfyKnOI6X2Zfa78GqCmMSfb6cEF0ugBy3RLbJy/rp8tZ?=
 =?us-ascii?Q?Rfc72jU8IsETWZKjiaxY6gmDbn/BuIQUbvISL4IDTC33YkudTfF0PUj+CzRC?=
 =?us-ascii?Q?VWsumvz85zqGw7vHg5gm7b8PtVgdyuGR71xF1kJP1mT4ifEfBZb+rZQBWzgW?=
 =?us-ascii?Q?PVvRbANDypKakG7QUI5IcTGrHfLLw04ACGty6src7fSnk6B0eEUJiTcj848p?=
 =?us-ascii?Q?BbXk0c/+pxEEhKO5by6qrvibl3it1sPWpHM51NnK9uF83qGyaAOmDOewZ0o1?=
 =?us-ascii?Q?XTGTbR9AY7CLzWk63Ri3jfgAG8JE6guLBY3Fopele/O4c/zUB2GXYRFLBHlq?=
 =?us-ascii?Q?fW9vywHs3EkoiMJ6EKWYnIZBbtdE95yWC2aixaArYb6VHcehLD9xYWKAVAFN?=
 =?us-ascii?Q?x/Ms1ssOlJiAhFIIXIsSRDJoFV8+lze35qWM8ikngK0TyjOXeubc0LfDO46b?=
 =?us-ascii?Q?wpLAvI3Q/cutZl2GdmO4F3fSYoYo8QjYV1sbYj7o9NrZmFTyY27eAr1fanLP?=
 =?us-ascii?Q?JM0AQ7TRb+pM66kbxgNyAapMNJMge3iZA/8oSMj/dY0s1Wq1SazHf6Cz6KYY?=
 =?us-ascii?Q?ViEMbvsoisfDEYSMhTngebEC2AyGXy5TSLOsZvNtk3OFZVTxN1V+o2e4ES87?=
 =?us-ascii?Q?Pbbhs+RJb5et+1mbfnJghMssX5slijXYpPK74l35Xd58vi/T5l4kB6XM8rFt?=
 =?us-ascii?Q?lz3iCYquun9Vg5akVoYzctPNkTcvSq1Xa4zgFVhhCjkEvccL2fUyLcIKM9Oe?=
 =?us-ascii?Q?Jk5mO3NhEp1EqpE9e6Eh/cufJYgXhqekF+yIEJyPw4LPW4q7hgsvwaq6kUEt?=
 =?us-ascii?Q?xi/mpaxtnLXAN3t8NzVyUneerzTZWshhohaSnlxg1HXMVTSEtgU85YxOUxOf?=
 =?us-ascii?Q?J5KxzGoGaUGWTSP7Zjj8CIDL3niQ/IQubHNp6aBBTprFUSVnAahqCnAsJhEl?=
 =?us-ascii?Q?DwMhHGU4h/xUOuC1IeB79+Xwc4E95vRJI2vFuS5YvnMVgklA9bxrFdqaSWSB?=
 =?us-ascii?Q?0q8TqVFs/Nh/4b9P77xBpG6OmuAUqcNzJlB9TkENogZDrCtNtWefK08UT5QC?=
 =?us-ascii?Q?6SfZ9vgv/0+rmCuVXCrkQ4tzEe9R+YTGVE5uUmgcFoAoDNk/CHQDZe7GryZd?=
 =?us-ascii?Q?+TcVBgd/FG6uPXx3mzFUMqz74gbSHM1+JsRH3Epnzm5YIPljS9QOse7bxIip?=
 =?us-ascii?Q?Vnx9QXm/gFjnH/kZIySA6hMDEdY33cP/lUZE//kerGbUbNdDsYhnJZ1TfD26?=
 =?us-ascii?Q?6mWP5dl3S7jv2SGKBk9CSu36fzjNSKEI3L5b9AG9/PLx3MPBhhfOPO8+8eka?=
 =?us-ascii?Q?iPwFDPCWsQEBmQiDA9HjNHf/eI8Tp04pE1Vc7utxBJXJ2RhwhmWXkazIC6aM?=
 =?us-ascii?Q?H8zew9QrQQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB11740.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07238773-5f78-420a-5e3b-08df56c6c786
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 14:06:26.0826
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dVj4ODoI0Y+Rz5LimRWt5P0+x5BwIsJ7IFU+fi1KEnhpN1Js05+5lqPXTLTSnFUIUWYRud69caNEcZ8fYru3CQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB172310

From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
Sent: Wednesday, December 9, 2026 5:32 PM
> To: Claudiu Manoil <claudiu.manoil@nxp.com>
> Cc: imx@lists.linux.dev; Frank.Li@kernel.org
> Subject: Re: [PATCH net-next] net: enetc: Add VF workaround for erratum
> ERR053454
>=20
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] net: enetc: SIBCAR/SICCAR restored too late after VF FLR in
>   enetc_pci_probe()
> - [Medium] net: enetc: pci_set_master() called before VF FLR in
>   enetc_pci_probe()
> - [Medium] net: enetc: VF FLR in enetc_pci_probe() lacks
>   pci_cfg_access_lock()
> - [Medium] net: enetc: ERR053454 workaround in enetc_pci_probe() misses
>   PCI-core VF FLRs
> --
>=20
> commit be9ff4ab73bca3a0d38fc662d997935132ee96ed
> Author: Claudiu Manoil <claudiu.manoil@nxp.com>
>=20
> net: enetc: Add VF workaround for erratum ERR053454
>=20
> This commit adds a workaround for erratum ERR053454 on ENETC v4 VFs by
> saving ENETC_SICAR0 before the probe-time FLR and restoring ENETC_SICAR0
> and ENETC_SICAR2 in enetc_configure_si().
>=20
> > diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c
> b/drivers/net/ethernet/freescale/enetc/enetc.c
> > index e3aa117d323d5..7006bc0e33df2 100644
> > --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> > +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> > @@ -2548,6 +2548,10 @@ int enetc_configure_si(struct enetc_ndev_priv *p=
riv)
> >  		enetc_wr(hw, ENETC_SICAR0,
> >  			 ENETC_SICAR_RD_COHERENT |
> ENETC_SICAR_WR_COHERENT);
> >  		enetc_wr(hw, ENETC_SICAR1, ENETC_SICAR_MSI);
> > +	} else if (si->errata & ENETC_ERR_VF_CACHE_ATTR) {
> > +		/* ERR053454: restore SIBCAR and SICCAR after VSI FLR */
> > +		enetc_wr(hw, ENETC_SICAR0, si->cache_attr);
> > +		enetc_wr(hw, ENETC_SICAR2, si->cache_attr);
> >  	}
> >
> >  	/* enable SI */
>=20
> [Severity: Medium]
> Is restoring ENETC_SICAR0 and ENETC_SICAR2 in enetc_configure_si() too
> late after the FLR in enetc_pci_probe()?
>=20
> Right after enetc_pci_probe() returns in enetc_vf_probe(),
> enetc_vf_get_revision() -> enetc_vf_get_ip_minor_revision() issues a
> mailbox DMA from dma_alloc_coherent() memory while both registers still
> hold the post-FLR reset values, risking a silent fallback to ENETC_REV_4_=
1.

False, the PSI-VSI mailbox is controlled by the SIMCAR register (offset 0x4=
4),
that is SICAR1, which is not affected by this erratum. So, the cache attrib=
utes
for the mailbox are configured correctly at this stage and the mailbox is
functional (not affected by this erratum).

>=20
> In addition, si->ops->setup_cbdr() enables the CBDR before ENETC_SICAR2 i=
s
> restored.  Any probe error before enetc_configure_si() also frees si
> without restoring the registers, leaving ENETC_SICAR0 clobbered for later
> probes until a PF FLR.
>=20

I'm not aware of any issue if the CBDR is enabled before SICAR2 is restored=
,
since the CBDR is not used: there's no DMA until SICAR2 is restored.
In case the VF probing fails before that I don't see any issue either. The =
next
time the VF probes the same steps are followed, and SICAR registers will be
restored again for that VF.

>=20
> Restoring both registers right after pci_restore_state(pdev) in
> enetc_pci_probe() would avoid all three issues and drop the need for
> si->cache_attr and ENETC_ERR_VF_CACHE_ATTR.
>=20

Not necessary so far.

>=20
> > @@ -3717,12 +3721,18 @@ static void enetc_detect_errata(struct enetc_si=
 *si)
> >
> >  int enetc_pci_probe(struct pci_dev *pdev, const char *name, int sizeof=
_priv)
> >  {
> > +	bool is_enetc4_vf =3D false;
> >  	struct enetc_si *si, *p;
> >  	struct enetc_hw *hw;
> >  	size_t alloc_size;
> >  	int err, len;
> >
> > -	pcie_flr(pdev);
> > +	if (pdev->revision =3D=3D ENETC_REV4 && pdev->device =3D=3D NXP_ENETC=
_VF_DEV_ID)
> > +		is_enetc4_vf =3D true;
> > +
> > +	if (!is_enetc4_vf)
> > +		pcie_flr(pdev);
> > +
> >  	err =3D pci_enable_device_mem(pdev);
> >  	if (err)
> >  		return dev_err_probe(&pdev->dev, err, "device enable
> failed\n");
>=20
> [Severity: Medium]
> Skipping the initial pcie_flr() for ENETC v4 VFs means pci_set_master()
> now runs before the deferred FLR; can an un-reset VF issue stale DMA
> before or during pcie_flr()?
>=20
> If the VF enters probe with leftover active rings (for example after
> kexec/kdump or an unclean teardown), enabling PCI_COMMAND_MASTER
> before reset lets it initiate DMA before and during pcie_flr(), risking s=
tale
> memory accesses or FLR pending-transaction timeouts.
>=20
> Reading ENETC_SICAR0 only requires memory decoding from
> pci_enable_device_mem(), so pci_set_master() could be moved after the VF
> FLR, with Bus Master cleared before pcie_flr() as
> pci_dev_save_and_disable() does.
>=20

Seems more a theoretical case, I didn't encounter any DMA issue with curren=
t
approach. However, it's worth considering moving pci_set_master() until aft=
er
VF FLR for the erratum workaround as well.

>=20
> > @@ -3779,8 +3789,26 @@ int enetc_pci_probe(struct pci_dev *pdev, const
> char *name, int sizeof_priv)
> >
> >  	enetc_detect_errata(si);
> >
> > +	if (is_enetc4_vf) {
> > +		si->cache_attr =3D enetc_rd(hw, ENETC_SICAR0);
> > +		si->errata |=3D ENETC_ERR_VF_CACHE_ATTR;
> > +
> > +		/* The FLR clears the PCI config space, so save and restore
> > +		 * it around the reset, as the PCI core does.
> > +		 */
> > +		pci_save_state(pdev);
> > +		err =3D pcie_flr(pdev);
> > +		pci_restore_state(pdev);
> > +		if (err) {
> > +			dev_err(&pdev->dev, "VF FLR failed: %d\n", err);
> > +			goto err_flr;
> > +		}
> > +	}
>=20
> [Severity: Medium]
> Should the save/FLR/restore sequence be bracketed with
> pci_cfg_access_lock(pdev), and should pci_save_state() be checked for
> errors?
>=20
> pci_iov_add_virtfn() exposes the VF sysfs config file before probe runs,
> and userspace config accesses only synchronize on pci_cfg_access_lock(),
> not device_lock():
>=20
> CPU0 (probe)                      CPU1 (userspace / udev)
> enetc_pci_probe()
>   pci_save_state(pdev)
>   pcie_flr(pdev)
>     /* 100 ms FLR window */       pci_read_config()
>                                     pci_user_read_config_*()
>                                       /* block_cfg_access =3D=3D 0 */
>                                       <-- reads discarded/reset config
>   pci_restore_state(pdev)
>=20
> Concurrent sysfs config reads or writes during the FLR window can return
> invalid data, trigger AER errors, or be lost across restore.  Ignoring
> pci_save_state()'s return value can also proceed with FLR after an -ENOME=
M
> capability save failure, as netc_switch_reset() avoids.
>=20

Seems pci_save_state() may complicate things, though the return value is
checked in very few places - other ethernet drivers mostly don't check it
either. For the VF, pci_save_state() does few operations and should be
fast anyway...

> [Severity: Medium]
> Does putting the ERR053454 workaround only in enetc_pci_probe() miss
> PCI-core-initiated VF FLRs?
>=20
> When VFIO resets the VF in vfio_pci_core_enable() before guest probe (or
> userspace writes to /sys/bus/pci/devices/<vf>/reset),
> __pci_reset_function_locked() falls through to pcie_reset_flr() without
> saving ENETC_SICAR0, clobbering SIBCAR and SICCAR.
>=20
> When enetc_vf later probes, enetc_pci_probe() reads and writes back the
> clobbered reset value, leaving the VF broken until a PF FLR.  Adding a
> reset quirk to pci_dev_reset_methods[] in drivers/pci/quirks.c (like
> reset_hinic_vf_dev()) would cover both PCI-core and probe-time resets.
>=20

I need to investigate this method of resetting the ENETC VF based on a PCI
quirk.

Thanks.

