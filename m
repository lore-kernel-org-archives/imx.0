Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797932993;
	b=2XGH6NzzZCi3rWxnKq78rTLUMwMtrf9gTQY7Rj5ekgaZZ+beZlbjZcEi9MGOCT74OXFp
	 lXmMX4UkZhu9sonVOv0Wpwpa3kv3q3s2lcH+crUyz0eXsnJ7eAKACIqZPq0N+S5KJ3gk1
	 iCIAhNN/pkpFWVJ433Y2pv8h8ml7KdsReNmnbYIr/CRGVglTmwg71O0CP9T0rYlby18WR
	 x4BqSNCgq3xpyXdS1DYKSbicwQhjxlkI5jzPiQrimN5D434ISqsjVP05m+nnrj/jpDeEY
	 7XZkdm8uBHma7G1ET6rkBX8OS/it22hwjaoT7P06l4tqWvH02js35ep+24QzIi8grUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932993;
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
	bh=5QKB5Pv/hgrsEAilKvMQ+7e8q3vpf8AONysjQpmBmbU=;
	b=v6kpxAewJj65fMZ/XRIY0ibpLFXiShQ9F7gEzv8uhiW5qDN6cm7EaT8+yOqiQeMv/QH0
	 fzWk6HVz6QOa7W9yXfB0ZrqhxqaqEd6OmHeerTnGiWTxS5+wfwri5K08/vbT0EwGAo1D6
	 PQ9hB5wtixNG3MIiqazvlXKSbUsvgNfL464WoZexnBIkNeQU2P6nPE1ippI/k0FQEr+z6
	 krMMEAn7RA9CXsMp3tPkCWwh0sEmLtFpxOABFeDfgdqzzfRR6qqFGndrh+TV5bpYSihGD
	 1a9m1cpQ7KNPY8UrGA3ioNTJhUCfZzznU0h9w/pHnYjZLn8awUy5HdT4zwfiDaFKY4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b="DkeU/Yvf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.64
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013064.outbound.protection.outlook.com [52.101.83.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9208A606A333;
	Tue, 22 Dec 2026 09:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9208A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=DkeU/Yvf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=olIisQ97sv9mk60JYPw8Oo7vO8TMz79O5LJh+sMqp8XHmbKoeYsrXnPK8PA1WGnYQ1nfxP5aMjeJWYMxCYYnSkf1ujhRvwIDgrGcoQMS8puy+CoXM19QaLgYCdCmX+hkfwqTuynyxH2jT8Q4pZ691PaWNzVedkHtEVarQmE/mR8GapiQMe7xd0mFmRWfqS50DpoDRRuffd8YmiC15bc8q4nMvsT9bnEeNztmY0eEh6dcrKP8kGVZgswdJDGzTDmCS0Brz8qht63OBFVbmm0P6bqQkbmXQaNKAPOzji6yf1OqhwIr2xM0gheKHInYSKyH6zH9rZiASDowhrNqkOxIAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5QKB5Pv/hgrsEAilKvMQ+7e8q3vpf8AONysjQpmBmbU=;
 b=DwdnaY7DoXDEb9ScgZROFj1dIfaZx+NaHiYK2HSPOf39a9VRTGFOo09vpRhYmYVoqC5jsAgd30CC7qYQHK8N3EMl3EdjpFgBbaLKyu91qB0K6a7/a0mlifj+TVmldec6xmPK7q0z98ZNEuQOzt2x40ldYHG2Tl9vY9psX53euFzXdKvfdwNurRei+4B4vgrGQaRNO0fit+S9ViZuebsA/Nrn9K4nmyTic8QasuLoywJwfH31iCApi4pyxWdXIpTXofLW+Ck88r2kM1IvA2BwfsXaQoX2AkzLMAyENFDCmxqxk87gMClGePv5l97oRfteXz6WCA2KuTJ/3bzYTa71Pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5QKB5Pv/hgrsEAilKvMQ+7e8q3vpf8AONysjQpmBmbU=;
 b=DkeU/YvfjumNXmyiYOzmjZu6qXTPKvMy8Z9AxCQikeleV+t7vqxFtHohTLgy7omzetJS5IWZm/mGvyU4W0tQvdoLVEw1yW4qZH1FrB3Hlgbng/bereR07Gi0lecxih4ihJcHOGaOg3X4tZyQSkMFLLQoyxuzYYkIy0WKV9ndcqsSxaHpc8ACX/xtOEPUZQaN1nOl1jC43jhsN7qVDTvstgYj2estIZPd+L8S8FN+Be0M710ZJEPBb34R91Yc9BVDXG/VNbNy1PJXq3x7CZ+o4osNnXMRFp+VwWiuOu5+2kRUdCdvd3bBT2NUUFFcOI8JpuyAWW1Z5HUFZoNEOM6sCQ==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by GV4PR04MB11356.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 09:49:49 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:49:49 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "robh@kernel.org"
	<robh@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"Frank.Li@kernel.org" <Frank.Li@kernel.org>
Subject: RE: [PATCH v2 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key
 E connector
Thread-Topic: [PATCH v2 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2
 Key E connector
Thread-Index: AQHdkfSoww0k9oSpTEemVtMhUz3NMbdoyWqAgAAExSA=
Date: Tue, 22 Dec 2026 09:49:49 +0000
Message-ID:
 <AMBPR04MB484752716593CE6DC95FEDF5199258A@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261222-imx8-m2-v2-0-32493e4070a1@nxp.com>
 <20261222-imx8-m2-v2-1-32493e4070a1@nxp.com>
 <sashiko-outbox-284072@kernel.org>
In-Reply-To: <sashiko-outbox-284072@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|GV4PR04MB11356:EE_
x-ms-publictraffictype: Email
client-request-id: fa63d3fa-9cfb-42e6-8463-81c9771fcb96
request-id: 738921c6-ef43-4805-61ea-08df6010eb49
x-ms-office365-filtering-correlation-id: 738921c6-ef43-4805-61ea-08df6010eb49
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|19092799006|366016|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261026140227099003|261009220027099003|261009223027099003|261022105027099003|261022075727099003|261009223327099003|261009221227099003|261028144727099003|261102123227099003|261009221727099003|38070700021|6133799003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 B9JPQO1EWjRx1+KRFMj5sy6lecLKXK23VwS07snPcVG40VrbnQrBChZBO2dZxzH7Klm7w8jA5xldrE443gL8U+w+c9IL4v3vKY1HndtJ4um8N61saUBYlBEC0Xu10GGLT7CTw99sK4qVCoQqfiFgSyXIeJRFj1ePDyVnqpkEqaD9EIx0JHToimXZ4l0gYXps/9zewXKIlDfemoAMxkjEOaBvK+sMlp9nsoIFiAVoYEoz1kyplTTz0RT2myEbkg6MD5K5AvALuC/7xxarwCgVN+YlSHZ95vxLPBfhs0nVDkygn6PrCMMQ9Btu3nvwpqnY0+WY6fpdsmQVW+cgMD2IOnlueOBZpo4GaZt80puMOW1CdQTgRa2s0w1yqO4UQ7kiICOJIAHL6uMA7OibdroKH7ONuWbEaHHcp/qQXbUoVLsoSefb57voKA8kfHYueMbXXQ1C2nPKccfv4+ts5O7uuzAddcfgkFxfOGOnjPq5AwGwh5D51TfWc3KoyBL3Di5CErl2xpzIoD73FDvrpJUrzHz77OnpHe5ZPsCiPp5BACxeHQLwsemt2YvBMzbxNe/aU5Y4usNo0SD+29BKlTBA1/TR4w+mnMXl29IOgcltWbsBNx2Zpod3+YCKs6L5eCYVUkaiDVyjmb81s6lgtBcajVVtsrg29y8BMC7KGsNyr6QxPs2cQa2NAfcPjpBnsQbUsgDUl/FFDCVVx7MvOtwVlBCQu0Jce06Gny8lKjVjfnA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(19092799006)(366016)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009220027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261009223327099003)(261009221227099003)(261028144727099003)(261102123227099003)(261009221727099003)(38070700021)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?nULYtPDqsOtiSdL7Q0EknHAIIekHJ/zA3Gm4/HpsUNhjPHIsOZJIBZKMlfHB?=
 =?us-ascii?Q?xuQyXqFRMHhQbx7KBo02L/HPkSZuqQH7W6J1Lymm+XtessTdSzndgHcBcMjs?=
 =?us-ascii?Q?XsC2v9wdcoHeefS4nd0jgmDaeo1m2TdaXhadAI7yS/+8vPVnLHFHTezXb7ps?=
 =?us-ascii?Q?5zOPEANtMRZ3GcV9hhitb2oEWiCyKH+G+2bsGy2Y/7rZ6y+cJjBua+/92hW6?=
 =?us-ascii?Q?64pj/V/TqoW1E88qvSMEBsIzCzZajpLrfzUVbov6UaFqv2DfnivXs9f5QN4c?=
 =?us-ascii?Q?Z5JvuB50m4otVYy7gtTUyEOliG9WcdxWCqWf7qsSuhTe7WA4Vx5KBLXykp4K?=
 =?us-ascii?Q?Wvy0duEb041G0g3xj3wY5nf1K/hBQn86Y8O74NOFyt+V1yEoLRwijYVK594q?=
 =?us-ascii?Q?lydlg4M66wxtGXRo2ynHbCzRBWw4TFFy6p9AYxCyPPFR5HyUUglqg/T7fNQN?=
 =?us-ascii?Q?igFr6U5xjH+3I1PCS6n1AD0c0Gty3iAJyJL0fP0oowkcXy/AI84WqMWrJJtY?=
 =?us-ascii?Q?QBa/g0EIMxw9iK68U90lGolzBC1sa22wGPIvnEZgRn2dgEdxOPsuVHKhSKjW?=
 =?us-ascii?Q?SMkEpd+MJ1NNqQyLT4WZtSESmPOQqAnTVygtjFGT1mJEiX3vrsEhxUH4/sB7?=
 =?us-ascii?Q?Jx/evI+oxRNEdU81TK9mqKE9AAmYjjPsfeVMJJznrZb9rI+XaKZvldGT7eq5?=
 =?us-ascii?Q?QGLsp9Aay4K01u3+iV2DVXDBIxAdkhxWafw2/NWEIvcjXG6QCnu340H4gjmT?=
 =?us-ascii?Q?ZAzrukbxgJVTf0829li4pyfNLj1Xk1l9jWx+kjFMU+9aTV/U268RAoyIypkF?=
 =?us-ascii?Q?jlIbXgk8EQ4ldcO0MOgzfV0kpo8m7PUjPeoLycdR/vnncL2MyVoyJwDPuoSN?=
 =?us-ascii?Q?iZnFJ8UdtvAtGfao4hflQLJ/2LBbyRdGkwX+WvdeVCt2PdKdIvUqqTYCBLO8?=
 =?us-ascii?Q?OFC+NbJTzINe6a/s9lzRw0YILjXV+IENkVeJkkVBQblXwciNqmeZ2NwZ9nQP?=
 =?us-ascii?Q?jAxuM/8wAeOlQ9HiDKvpt01ZuonlCqY1nRNBoM2C+ip/KHtshHcLXq7Lgnej?=
 =?us-ascii?Q?NHBv4SQNP8R3N0eleA9U1xav4vQGinzNBwMcf3NcRaAhumoyXO7HIrlsS0b5?=
 =?us-ascii?Q?LK5nMjywM5UlI1EhzNycCr7lOwz/wLGyd5UXzmuGiMgSjHewDo5rNTi7bmCV?=
 =?us-ascii?Q?X0pp1OvhvN8FggvHgB5xNPK1xWnYhIjG1+XEUC0zqc5uz5D+jh8NA2Zwpsrq?=
 =?us-ascii?Q?XbX/9/xUjBWAfUI7FmWm0+oeSZCK+0QtDRby2FypD9WIn1iTjZDirRB67xrY?=
 =?us-ascii?Q?ppSpB8l2Z9DOwwOYrkRKeOPVLf5FCGXHLtf+ZnpkxOG4sxFr+uCfAQ78USdp?=
 =?us-ascii?Q?CQ4I/Z47MntfG8QC3cislRiu/r3R9HfeZ1UUlOKZqY4sE7h9J5Y2n83+IWkt?=
 =?us-ascii?Q?BMYGl/M9SA4haIsMBv0Tl6soMAr0ppY/FoXYbsPh6k8k6YAqb+zyIIl68D9c?=
 =?us-ascii?Q?E4ciMsjQ++JcCZQy9JaW0O/CYD7jN4HI67vWYROyGzmpS/6CHfQ9AQmk3wz6?=
 =?us-ascii?Q?QZ0xw2i6vRNPrO5QibFtP2SDZ458eEGsXYat9zGDuHclnObftNUtLPdNHROa?=
 =?us-ascii?Q?etUm7N0QiU0+jDnkNPpYjyfHouVcVplVjgF+hZfWPBLsHkrUekAVSmnvU4Es?=
 =?us-ascii?Q?DKao4t6PgZg8FcxRomz/a57AQgoLLkMLizDRk4RivWWh8eOu?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 738921c6-ef43-4805-61ea-08df6010eb49
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 09:49:49.2819
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aLcLqAfmVWoP9Z6JmTC6jYRkpH+yf7lilnIfMsSfB481BblvScxka/M6juGukOWoBGRaqBRj+6KVxatXKSz7Rg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB11356

> Subject: Re: [PATCH v2 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.=
2
> Key E connector
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential issu=
e to
> consider:
> - [Medium] arm64: dts: imx8dxl-evk: W_DISABLE1 toggled on cache-only
>   pca953x in noirq PM
> --
>=20
> commit 80baeba079e53758d518a225771340ac3b70dd92
> Author: Sherry Sun <sherry.sun@nxp.com>
>=20
> arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E connector
>=20
> This commit adds a pcie-m2-e-connector node for the M.2 Key E slot on
> i.MX8DXL-EVK, links it to pcieb_port0 and lpuart1 via graph endpoints, an=
d
> moves pca6416_1 pin 13 from the reg_pcieb fixed regulator to w-disable1-
> gpios.
>=20
> > diff --git a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> > b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> > index 71eff3efa6d32..b71988086a08b 100644
> > --- a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> > +++ b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> > @@ -42,6 +42,39 @@ memory@80000000 {
> >  		reg =3D <0x00000000 0x80000000 0 0x40000000>;
> >  	};
> >
> > +	m2-connector {
> > +		compatible =3D "pcie-m2-e-connector";
> > +		vpcie3v3-supply =3D <&reg_3v3>;
> > +		w-disable1-gpios =3D <&pca6416_1 13 GPIO_ACTIVE_LOW>;
>=20
> [Severity: Medium]
> Can toggling w-disable1-gpios on pca6416_1 reach the hardware during PCIe
> noirq suspend and resume?
>=20
> pca6416_1 uses gpio-pca953x, where pca953x_suspend() puts the regmap
> into cache-only mode in the normal suspend phase before
> imx_pcie_suspend_noirq() runs, and pca953x_resume() only exits cache-only
> mode after
> imx_pcie_resume_noirq() completes.
>=20
> When skip_pwrctrl_off is false (for example with wakeup disabled),
> imx_pcie_suspend_noirq() -> imx_pcie_host_exit() ->
> pci_pwrctrl_power_off_devices() -> pwrseq_pci_m2_e_pcie_disable() calls
> gpiod_set_value_cansleep() on w-disable1-gpios.
>=20
> _regmap_write() silently absorbs that write into the regcache and returns=
 0
> without an I2C transfer, leaving the M.2 radio enabled during suspend whi=
le
> reg_3v3 stays always-on.
>=20
> On resume, imx_pcie_resume_noirq() -> pwrseq_pci_m2_e_pcie_enable()
> likewise writes while cache-only.  If pca6416_1 loses power or resets dur=
ing
> suspend, the pin stays asserted through the 50 ms power-up delay and
> dw_pcie_wait_for_link(), so PCIe link training can fail.

This was already reported by Sashiko in V1.
That is a PM ordering concern instead of  a regression introduced by this p=
atch.

Best Regards
Sherry
