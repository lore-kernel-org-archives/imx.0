Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324186;
	b=LS1+rQ58nB5aeAnRDmZftgptjqcyA2kWKws4dJUeaKc4xwdYq5tUYtMjdpc13QRP2ImQ
	 wo+MT6C/oX6f/6KtZCZnW/5871DPUKf1jaJbNDf0KrMllrekGzqKXwv3ibIrqUIvuEuAm
	 yTNNhPXnGg19NNIheD9BB58svvpZoBDQ7z9eFma6pucBGMOwnhwrBCCmgWtWgewstQw4P
	 Lb+ukcqVLMXICDVNv84bn8ewgn6/2dgqa1nBElk0440rBeEqJBWlWIxOA3jfRa6l4xH3S
	 Twt5LMRlc8AHZawzcuORhDkypZ0cRSQEi/Ip+7fySwyfgQUHyIuWvCkBgU6WCpaRrFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324186;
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
	bh=Xb8bo7ew9Ek+9kyLM5RKzLElTyEnHS46wf7qqEVJCWk=;
	b=YiIWMdg5nzu20WyODd7Y2UrdHi02yn7G9n1Y1qg2bqCLGuwJ65tlzFRgFTsJgZxdHLsG
	 A7jKeVW83d76UpTBJY0b/tx2ae+LTvhjW5PKLEVhAlhn1wmkRJOBc/BVJNjsLfYiGCPmV
	 NwwWVu5/pveD779dYIRkdZYyDco6s9tjyoRKgKd6+60Oob1BBDsUXngqDEIPvEBWsBwgj
	 WByylqijuhLeyPdYipbLqAmBHpvLc3B0zJDv/jWegfdcWr3E8s0HsOiZTu0xp55QfKxCd
	 EGTu01f+Ul6tYJFSwNzgLTFR3CXU5xEUrlWmHyeU3UYL3iBAgvtYfXb+LEijMHGJKdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=oXyYKkzD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.7
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011007.outbound.protection.outlook.com [40.107.130.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC6D606A329;
	Tue, 15 Dec 2026 08:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC6D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=oXyYKkzD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KpGmkF3R2HRnFmloVo0QPxoU/DPXuEFOkyseGG00WnC/9frK78hrPKvHJetLtyWZ7Rc7vDwEYSG4X6p4buw2nWPTEVWEl/9bbY2iF3f/T1h9kbSoVc9DdgzCayitw1yGvRFGuZqGTr6NRCCSdGVX9MPMp6MtwQhDfggLA5lSdYccZw4pcpfQkXtc2dGWm+JqD5hgs/cXRMeoGhk7JwIZmWQv6DQWlIWa0dozU0MxpzvTu4gUsgvU/Jjxor1Lf/EThn4pzZblnQOcgZPOOo2ildLU+Wed23A88D378z3ex830E/xTMdJS/4A10fEoQuqGrT56p8Ilfz9CDJa2Lqd4Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xb8bo7ew9Ek+9kyLM5RKzLElTyEnHS46wf7qqEVJCWk=;
 b=ZFvKlZGWdCRn0mGv259DculyKyPIJ7kg7x7vGN9Q9ZzDMGzNzzIqyfWA/1RwirISJOLn59Qrqp0FYeayT1UTSOPCu1BIR3FE6QnE+I20RBa4IOEJs9R2yGEyHtfJmamqN+G6EVdmb9S/Z4ErJg/fPPtAi869kApexIRKGOa0d8gCehMHxaWNyo0MhQ2ZDbPlMsRyT078fQKF2JS1e508Am0AWY5M0PdxQrg+Cm2CerCZ9f8jMamD13nu5E9A/nE6Tofw8+zSkUTb/2rmpOUlpd3xR0JoP5a4daTXZLqhrXAEyI9D8lAduTBU2Tc3I8Df7knchsLCCtWoJjzm4hjBYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xb8bo7ew9Ek+9kyLM5RKzLElTyEnHS46wf7qqEVJCWk=;
 b=oXyYKkzDI6xSV38OwjuGSJMJo/0ofzyA+v3Id8JsYgWevPsIzzoSKu7N4XmFuTJLpgPlo1XiemUsc94lHGJwzYSpK5cyCVMrhHPVE0553EgWWOIGKorPVdoFORwSp9DrXvmFl3yqM5hpWWfdfBf+MM3jxIqQtpZ6kt5RMXYcA4vlM0+83yNlX64lo9Z/nCCydwnW3zw6acVzIgjhV4mM5fsroxagJg5D7V2dCYRAJ0uBap7H5e2hAYp7HxMB4bT4hdsQLnJJIBK7NQ/2d/YB68IY33V2fjYlDpSA5ah5UvotFHaCezdTquL/Rs+B8iEa9FTSxolzrMhLHL2N7yUEVw==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by DB8PR04MB7131.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 08:43:01 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 08:43:01 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "robh@kernel.org"
	<robh@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"Frank.Li@kernel.org" <Frank.Li@kernel.org>
Subject: RE: [PATCH] arm64: dts: imx8mq-evk: Describe the PCIe M.2 Key E
 connector
Thread-Topic: [PATCH] arm64: dts: imx8mq-evk: Describe the PCIe M.2 Key E
 connector
Thread-Index: AQHdjFzYWyziY6cSpUiEpPBRHCI9GbddpRKAgAAecEA=
Date: Tue, 15 Dec 2026 08:43:01 +0000
Message-ID:
 <AMBPR04MB48475281DE6A8D536B21852C09925F2@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261215-8mq-m2-v1-1-8f6f434dd884@nxp.com>
 <sashiko-outbox-270070@kernel.org>
In-Reply-To: <sashiko-outbox-270070@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|DB8PR04MB7131:EE_
x-ms-publictraffictype: Email
client-request-id: fc5d0765-5b8b-4d3b-be83-8541ba455a7d
request-id: 82f640c1-2fd3-4439-55ca-08df5a876da7
x-ms-office365-filtering-correlation-id: 82f640c1-2fd3-4439-55ca-08df5a876da7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|19092799006|376014|18002099003|22082099003|38070700021|10067099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|6133799003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info:
 26dQgTDBNdU5BPWDplT8IFkW5VbIivBpx078gyr2yBzdAL0IoPmzcSa2UcF4aO3VxoVxnXlPJxU6TZmiOouGqMXOqXGSHX6WwaOAC9D/1af2hG2yfAOQFvKyM73yqWOgoi1hAYhaiGeqxf3N4M3N/uWKVI+NHMtA5bPoc5yjYcfW+OFe3olSuv3hYdbTe0c4f2ccRhhAiLgQSvQrcZ7m4E4pA+/x4lyPXuuA27P7btbk5NuFWPo1HihiY09gIfqELAHLrPvQ0tEfoC1u0xj1Gbe9//EN8tPgpFSwub4b7+DHdsegUKTTlb6EqUpP4RXo2N/lTa7c0YyVsJcoocVdRFP+n2CR9a10NcH5GU2MHKbcg5YybNCfbQLVVVcwxFe6DbRyRhQ5Dex7koVH705+Q7XDBZMZ1TsdqnV7xpRCe6Ikwlf7mfAmlKyzseODSPleo/aknehB4o4OqVmz0JTAFpX1DkgJLH675mSP8zhzgzvVwGC579SCULDsMg88HjrTbzkneVq0HkdZrwhC4QfgXDwqivkVSFWw2emFH7+Y1GeAuVI/5qD/4duSqeXMhMepO1WYN+Sv4tNwCuFl/g7Y/WL3bOpgJbXMtjSMNDXdkZ5DJxEHuWtO5Kx+0fMvnL8AzY6ohcN5l1e7W/btr2hbgFj2nMP6UDVpV52TUe4Ycyworps+v38a8slyqMfgcB+irqNQ+JWOHAa7NoMfp2tlu9IY9qs1ieZ4aPIKfu3KPfg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?dV5LApLSw28XMJIUIwueziKqmgnHNTFTQruZhKjxXM9gm1o7D00kcVl8++xY?=
 =?us-ascii?Q?3U5OVEvwahH1Ajj0x4tJe9AU+p4cyw/WMUKyE2eRk6ThVNvDas9rAuWHEbkM?=
 =?us-ascii?Q?A8PwLRDLHG/9K39uMO0DYrUDgEeRrgz0eKUnWTjjTU/NyZjAxqLVmlpwxwmZ?=
 =?us-ascii?Q?fqHLidVj3yuAKzG+eg5TAnGQdWXUfkW84srnQly661IHuMJqR4t7Qk5Pi1jU?=
 =?us-ascii?Q?+iQDu1ihjajitdQ9gXjn9kVnvmMJ6IvG7ApeNAbFFgErJz4Fx3qmlx31nuQB?=
 =?us-ascii?Q?fDb5PgY8c3iYdmfGMGMNcwo2dws1HC6/JhBb3ofARhk108oBWDhscCrq8wtY?=
 =?us-ascii?Q?LhKh7a7Lu68kk6S23CJm+Uy+oEmzkC18n7aHWETVWxn2mxKB/GsvQmpko3uw?=
 =?us-ascii?Q?8yxySiXtFwSRDwBuy/e6PlBgg5nUZfcC+9alpAC7zFCmoo7YpGo9XgVaFoUo?=
 =?us-ascii?Q?m3qHXDJlJmFNA6dENYUt4bpW1MUkv/Z2DL2jRNBoHBwY574gJ3WFsNSRgrNj?=
 =?us-ascii?Q?icQlH9ahj3xdfaQgJnwJjGmWYW+FwqRhfCk6heBXv8UjYzVAfkzg+XPnussi?=
 =?us-ascii?Q?v8nvW1U/ZYWUAnM+SVHMC9Liw7F7rrw23aWmd6qs+eX/uxf1XZe2Q/fQnoL0?=
 =?us-ascii?Q?kzg5wLzWU5TgQGjFrGC/jesxjHWvfL22M/uCs6WHIor2J8ZcDiRMCeownPyh?=
 =?us-ascii?Q?kUuqtVgS8ojqlbWDpUTQB083PhimponC3u1BDV0wVOuILDF4QLcYlfsQQZ6A?=
 =?us-ascii?Q?bGD85alQZ51p7FmvSnegAu3SC9xgjVjXqs1gySXqP8UjrrsP3YDRlLuLV945?=
 =?us-ascii?Q?GK2XNjXCgAz4RY4WGh1BLaiDdxA40H04i5PNFTuwf+rcA2cXDPqhegO/H0RT?=
 =?us-ascii?Q?4+dM67oJkGvCkkbhQG62JPpwWoqE7YYly+mlTH5Edptyw6qyx5RPQR7byvnY?=
 =?us-ascii?Q?eeDOMjYWyRWjHGTa3auCiDudyegBpkCkddh1G+u4oCr3rsqJ+sfqgC6VrFqx?=
 =?us-ascii?Q?B5jx0B0CeJso+8ZLrkHk0VGGoZ6ccZf4/+ZuTPLSzchwG/G8Lq32L/K019Uh?=
 =?us-ascii?Q?XTAIRp2CM8DJx9TF/UrhzVfe9+ErYHaMMhS+l6URlPjkEmWcokkWDsdunaPf?=
 =?us-ascii?Q?Sr76v7D7R8HI1K8Jkf4+qNhjprca2A5e3Ef2q0YmqA6Myi3ZVDWZgSk4U9j0?=
 =?us-ascii?Q?7vAtLWhhB27IfFrcesXIxqa0GpkBDsaFyytO2xULCKp7d/gW7cVF6Nzgyr7v?=
 =?us-ascii?Q?Ek5Yq2kSVNwkTCVLNNzFLSn/r7QQPw1k/VFaklAW6xKA8jjmDsDoJHnUj7iT?=
 =?us-ascii?Q?YUmxyY5DkRU+NLw8vmtgV0VsvbkFmEDIB8ONXtYOGuF/p748sMS8pV/8MSNG?=
 =?us-ascii?Q?TR9t6krQNBHRuk/YgQpQvH1PUUAdjaAba6kOlvf4WJGkmJO/2ko2iMKCmkJF?=
 =?us-ascii?Q?BGTfkTTkFoev5fxLTIh7aDjQIIzj0SxTpLIPdjksnq1shIFtBvoB7eYpEhAt?=
 =?us-ascii?Q?Gawy1xrMjSnVScw6c/gwZSPOvKEVpm+L+kf5/8I4sHbk+6GnRkZ2TQ4CwSeL?=
 =?us-ascii?Q?Ecrcvwq3IZp2fQuW6J1I18Kav0NnnJyN415d9/4Nj1SYDYkCeUrrzAr1+i2C?=
 =?us-ascii?Q?qGoNesGpQo8koFet/q1t7LOFzQea9PYZ8qwLrKQEKpp2XVczXfRezO7X5/YL?=
 =?us-ascii?Q?HWMRdbscSGmzZUJSBd1ZXpiD9xbcthdX06oOL2WA41WFuY7V?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 82f640c1-2fd3-4439-55ca-08df5a876da7
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 08:43:01.6459
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 85Z3RtBUtbg6vs1WEGjrpWfEVRA4G6oumtc41MTR2LG/1XTBgRaVtOayB8CDbvxnNxitrGQOC8XdqcXAOsS50w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7131

> Subject: Re: [PATCH] arm64: dts: imx8mq-evk: Describe the PCIe M.2 Key E
> connector
>=20
> Thank you for your contribution! Sashiko AI review found 2 potential issu=
es to
> consider:
> - [Medium] arm64: dts: imx8mq-evk: DT ABI break removing pcie1 supplies
>   and bt node
> - [Medium] arm64: dts: imx8mq-evk: pcie1 defers forever without
>   POWER_SEQUENCING_PCIE_M2
> --
>=20
> commit 4356138807856053386847098e66297faf67c87b
> Author: Sherry Sun <sherry.sun@nxp.com>
>=20
> arm64: dts: imx8mq-evk: Describe the PCIe M.2 Key E connector
>=20
> This commit adds a pcie-m2-e-connector node for the i.MX8MQ-EVK M.2 Key
> E slot, moves the reg_pcie1 supply to it, and links it via OF graph ports=
 to
> pcie1_port0 and uart3 while removing the static bluetooth node.
>=20
> > diff --git a/arch/arm64/boot/dts/freescale/imx8mq-evk.dts
> > b/arch/arm64/boot/dts/freescale/imx8mq-evk.dts
> > index fc0303e444338..2c09f12cb6127 100644
> > --- a/arch/arm64/boot/dts/freescale/imx8mq-evk.dts
> > +++ b/arch/arm64/boot/dts/freescale/imx8mq-evk.dts
>=20
> [ ... ]
>=20
> > @@ -439,9 +469,6 @@ &pcie1 {
> >  		 <&pcie0_refclk>,
> >  		 <&clk IMX8MQ_CLK_PCIE2_PHY>,
> >  		 <&clk IMX8MQ_CLK_PCIE2_AUX>;
> > -	/* This property is deprecated, use power supply from the Root Port
> node. */
> > -	vpcie-supply =3D <&reg_pcie1>;
> > -	vpcie3v3aux-supply =3D <&reg_pcie1>;
> >  	vph-supply =3D <&vgen5_reg>;
> >  	supports-clkreq;
> >  	status =3D "okay";
>=20
> [Severity: Medium]
> Does removing vpcie-supply and vpcie3v3aux-supply here break PCIe1 M.2
> power on older kernels booted with this DTB?
>=20
> reg_pcie1 is a GPIO-controlled fixed regulator without regulator-boot-on =
or
> regulator-always-on, and U-Boot does not enable PCIe on i.MX8MQ-EVK.
> Older kernels lacking pcie-m2-e-connector support will never power on
> MPCIE_3V3, contradicting the commit message claim of no side effects.
>=20
> Commit 919519e84ea2 ("arm64: dts: imx8mq-evk: Add power supply
> properties to Root Port node") kept these supplies on &pcie1 for
> compatibility; retaining vpcie-supply would preserve it since regulator
> enable/disable is reference-counted.
>=20
> Dropping the static bluetooth (nxp,88w8987-bt) node under &uart3 is also
> undisclosed in the commit message and breaks UART3 Bluetooth on older
> kernels and on cards whose PCIe ID is not in pwrseq_m2_pci_ids.

Yes, older kernels won't follow the connector graph and will no longer cont=
rol
the slot through the host's vpcie-supply. However, that is the new-DTB/old-=
kernel
combination. The DT ABI guarantee is that newer kernels continue to work wi=
th
older DTBs; seems it does not require older kernels to support newer DTBs.

The updated DTB requires a kernel with M.2 connector sequencing support,
and older kernels can continue using the existing DTB.

>=20
> > @@ -459,8 +486,12 @@ &pcie1_ep {
> >
> >  &pcie1_port0 {
> >  	reset-gpios =3D <&gpio5 12 GPIO_ACTIVE_LOW>;
> > -	vpcie3v3-supply =3D <&reg_pcie1>;
> > -	vpcie3v3aux-supply =3D <&reg_pcie1>;
> > +
> > +	port {
> > +		pcie1_port0_ep: endpoint {
> > +			remote-endpoint =3D <&m2_e_pcie_ep>;
> > +		};
> > +	};
> >  };
>=20
> [Severity: Medium]
> Can replacing the direct supplies on &pcie1_port0 with an OF graph port
> cause pcie1 to defer probe forever when
> CONFIG_POWER_SEQUENCING_PCIE_M2 is not enabled?
>=20
> With a port node present, slot_pwrctrl_probe() calls devm_pwrseq_get(dev,
> "pcie") and returns -EPROBE_DEFER until a pwrseq provider binds, so
> pci_pwrctrl_power_on_devices() in imx_pcie_host_init() defers indefinitel=
y.
>=20
> Neither CONFIG_PCI_IMX6_HOST nor CONFIG_PCI_PWRCTRL_GENERIC
> selects or implies CONFIG_POWER_SEQUENCING_PCIE_M2, and it has no
> default in Kconfig, so existing configs upgraded with olddefconfig lose p=
cie1.

Yes, the pci slot driver requires a matching power sequencer and defers pro=
be
if none is available. But POWER_SEQUENCING_PCIE_M2=3Dm is currently enabled
in the arm64 defconfig.
We cannot guarantee all DTB changes work for the olddefconfig. New config
along with new kernel should be used for this new DTB.

Best Regards
Sherry
