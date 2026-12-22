Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930127;
	b=xRG1tzcndaDxCBlUtM4dgP6lxpDHIbXFTI1/gFEB1kpnlTc0JdF+dkpb3tJH+R8/HiXU
	 HPh1Vn3fPu3YhxZ7TiPHEUrheHQWoWCmsOcmoU5uIA7f0FWOulHNA8eqNR275fvtLN4Vn
	 8zbF3pw0gY3BjqP7OC1AmgJhEr1d5HVrYd1fHoDLImbGZQhEQfxU6kMcQoFWyCplul5Lb
	 sVQGI1UY3O6IGWXUuKah28l43eB+IuKk4Tu5VRgugqXBrdKZB9SQKv5+TBeaKHGaJLe6H
	 iuBmn79LYo2TaKfqYETDZ2Tbv2adKOyLi3gGlsyuxjQNHW2HiwHTuN9IwlUWrFT1L/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930127;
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
	bh=bwz8uCktdy+LGVuq6VgMOBr+FHvFSClKqyJd6fnpDiQ=;
	b=js0d217PD9gmUD8JtXJHOx+/V4u8b7MGfraa8GGrFn70Fq5V7fYrwFn5Z5kYrAILz02X
	 5l0ufbZs443tXfrIrM6MRxG0Um9JxCq003nlU4SEKB87Ix+DlP2hNvbje6aHM7hV02m/W
	 b7eGpJAVpwpFCtiGMatXDJyq17kZZMs4qZjHK/jezyaLnZqe33LCl9gTS4ob3EXml8HgI
	 xF2iGvbz4PW2u/5r84lOrkag0TQpBSKDM4jc3qXPUxvz0bRXqLJuQxXXn2kEX5pbzdtZw
	 vNc+T+caJ/wfz69UMk1shjhJWmnFjXz6RowOltxyGu2AdlaCItVZZ5odPHfyOf5/4hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=DhKs2uMe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.10
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013010.outbound.protection.outlook.com [40.107.159.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E691A606A333
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 09:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E691A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=DhKs2uMe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nZUNqfn8fc/Ibn4AFQiTC8TrVKewZmzbRCOk/UxzHSNvFL2afSOnuXkvOOT1GEk7+xjYocXOyimkbj6Shpwe3z1qmmQYlzdrjzYtyYqBm6KwPYhzHTzAO4x5TwFYOkWhoPweXNRPIV/uHJIM+et2tkcbJ71YyZdsLgmmRLwBE50flvV0YmblF8/kJJxnwnjIwQ7XNFXhZF7BlPA8QurxNHr295nuYRWWKtBHwpuIKifjQ8LJRxf4GKnBkXBD3FJYf+1/EYKihV0cKhPqnvxFLyno5DbSKVhgcDTyo0DLA31/Fz2dYLez28EEPX6+CHgOv0Psj0uAaqbPv2q54XPdvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bwz8uCktdy+LGVuq6VgMOBr+FHvFSClKqyJd6fnpDiQ=;
 b=qayq8U0qh2ZKtthfDyDjOsB4QcpH9eclsempLk5NUhtDNviLOI/2W9uDjvr0yQheEEtLHwhZIDKrnsUDnHRMwpVRI2mMNjh+S+4oPdHBWBfDSoQ0xe6v0RkTYR4++673FIqRHHSD8lroBKVJ3Iucq7XQvz5HRDD7lQQBE+8tee314r626vv6oexNeGA1m7eBIvaBTyEZRdQM4Jyy4uTrPWMiDBMN6GYdRB6Ip1nAIIFJwa/5WlOV3QU+WgdA6QZM0L7mMetNGFhF/vsEEzXc5q9+xQRry/zpYIMJpPsgDMFANwMhlHY2jn8OSxGlgUwhU/670Pq/0Rpai0dIqyqj7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bwz8uCktdy+LGVuq6VgMOBr+FHvFSClKqyJd6fnpDiQ=;
 b=DhKs2uMeTevwOnAbL6nY9dBZd1BBVdBQGPEnaKiyo3adci3he5vqoYnFhv6QltOkEgcQXZtzQUnGAfwiSapA9Qhtiqw9XCuTfO2CNFehBOaFBDIDjlvIYtSJF3tritVtQRVCYDIH9Rrf5Evj5+n/BaVseT/0eZe4AhtUdwUQbM7eiMnJl6q3NPkF4boWYKoTOaHdmuSXWyb8ga+32h4X/SEcm0bRBrFHeP1AlKMAFEC6wO+dFWKsn7pMxWX3OXOIldmcjP3qx8DOenMMGL1dpkdjgeTc7Jnohk6TxjW8UPP7g+XD1qxwSlPJ0OIQ9fUT3Go9dTr4Hnk2d5ORujsh9A==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by GVXPR04MB10081.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 09:02:01 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:02:01 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: "Frank Li (OSS)" <frank.li@oss.nxp.com>, "Sherry Sun (OSS)"
	<sherry.sun@oss.nxp.com>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <frank.li@nxp.com>, Sascha Hauer
	<s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: RE: [PATCH 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E
 connector
Thread-Topic: [PATCH 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E
 connector
Thread-Index: AQHdjsVP1IjVZqmDDE+1mUMKEKTGLbdi8MqAgAXXlOA=
Date: Tue, 22 Dec 2026 09:02:01 +0000
Message-ID:
 <AMBPR04MB4847523B3C2AE8E6D44A126A0B9258A@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
 <20261218-imx8-m2-v1-1-f7607dc37f5c@nxp.com> <ayVVs_wfl1cjaf9m@SMW015318>
In-Reply-To: <ayVVs_wfl1cjaf9m@SMW015318>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|GVXPR04MB10081:EE_
x-ms-publictraffictype: Email
client-request-id: 30ce1145-1ac2-4434-b7b5-0e784160be77
request-id: a7641912-10d5-45b6-c224-08df600a3dd2
x-ms-office365-filtering-correlation-id: a7641912-10d5-45b6-c224-08df600a3dd2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|19092799006|1800799024|23010399003|38070700021|22082099003|18002099003|261009223027099003|10067099003|261021123027099003|261021135927099003|261021121427099003|261102123227099003|261026121527099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info:
 fJZah2e/zn6HBNALbW0zrBW8WMfTJUISux18vaRWJSJ7U6cEORPZFkzzddXHAyh887/wNOAeOIoIWW/wjzeSQ4sJLKEkcl5fSxvbK/ZR0H8tA3sT29UmDW8d84WeSdlPlApKjfiaVEnaM6CvNQimDn8YkgyEtQzdYFtOW1tOJQqKRWbfv9SG6SIAE/+USG6mwXj8c8Ee5zAlu5FFDyrkt7G6mhQMBgkXs+s30E8Z5PJFDCKs5jdagodNVcOwThJTlZLXxydrNODwwdNABCxWyrQXQRXtOYE31UhpKgB93bDfyq1v/PO9shsjmu+GchDD2+uAmk4/MUK1mOg+FFzmlwxuKiqUqJE+4q32QOKpr5sSHyuiVyYjEH4Gw5AuUi+TvLUWdBOekkL3GVNiOpMhhCqRQ5FDuiNZFJYbhJmsHM3FQx9vkEXGRT/+c03bksjvgaIM+JRu0m8IzxlHFnCpnqq+4yiMy4DRG23cWZjbF7710/YCJYO8sVYlSrlKpYxB/1C3gCYohA9BkQAgi9dAjbInsvIPkCzWKpENvDo+D3Y7VxZTRCCz2EZ40p8zV96YeApcyLw/ExCbW0Z4eOcuLHvvGKGMlUnASvrbt4wX5Gb75veX7c+tpWkiSOdFa8aGdy0sCl46uG6eZjANfT7AsD200V0EtP1KmtODz63DGdsMG1/AZ3QHd56TR4swEBEhBO2NeFK2Gg4IxecMm5V6iUA8tfObZqrQVyQ9c8FdEx8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(19092799006)(1800799024)(23010399003)(38070700021)(22082099003)(18002099003)(261009223027099003)(10067099003)(261021123027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?sWmKVkzpvitm40Rxfprg0XjVX7MzW2OfZzpLJClYBDx8u5fdo/TaKV9VSkI+?=
 =?us-ascii?Q?n8wU/6csDRmEV1kmiYWVhpmSDJDGkWJWREHayZh+1qu5r834S9F0zTHk3p6m?=
 =?us-ascii?Q?pKkK7onXGUaKl+r+WYjUckcESUBYkpwJZ0vt9xTESszkYQRyy9ifQ+U1nXN5?=
 =?us-ascii?Q?oGhvZEcCiwGgQ7tQiEtygvZvkNosOB/q4nro9xfsKj8TfZ+NEjJS2wg54Qep?=
 =?us-ascii?Q?5RMH3+mAfPaYBZVPYUU/7lkTrDwWKNbXisphLmQJ/hWXdXHGcy/LeudCMPrI?=
 =?us-ascii?Q?4JM1e63v+zaCjrKnFO6TG0rz63IC1IlTM89hJJAcWpsZb/R4jGILVKA4YL6l?=
 =?us-ascii?Q?Yi83YO3rdT8b4PoSO7pjFgBEkVm/4zl3iP+p/XKUBxhG/pLuU1b2e5oC1mkj?=
 =?us-ascii?Q?CkWEbzygCZpqpDZqrn4AjNE0FGkWf91NZoHq/jP5/rFNnJNLueGrpFUIaU4r?=
 =?us-ascii?Q?ROc6DCFu7HqAiQCLaKgUUbV/7j/woArQU/8W7JMkHvZMttGYeCbCJFbVuvrE?=
 =?us-ascii?Q?z1I/nKTWzS1S/fsD1fRmvRiTKOoBik2tM65WaBgutaTWm56D0RluHCDD0pQy?=
 =?us-ascii?Q?AVQgAsqro+/T1SKg3+WbMOkuaRIQ7zm+FXADJr2QCCdsEp/CX0kXgX37+UWr?=
 =?us-ascii?Q?3vQCibQJqQt/wWfxoDUHZv1qbeGY59JAkXcnJr/vV3KYKLY+lbWdBP1w+MgK?=
 =?us-ascii?Q?6snt4aHbbKiXFhPkLodYDPDu2eRokrA0Hmm4qpteKD813gmpnrbtyb1OiE9c?=
 =?us-ascii?Q?wIRIgSjCO0R3k1VL6K3pJfJCmvC1y1XTZ0pMtusR8lrgAW4nkqVurv11Zm7k?=
 =?us-ascii?Q?unXG1ZG5IyHmBPndCc1SaywVCzoPJcNg0DY9UZq3BP/ba5gfGc90kijVHnBU?=
 =?us-ascii?Q?7eJ2l5omhE8fVVADEvkTTtzYcuxif9oj/+p6wSdCnH4x9vESKdN5qc07Opfr?=
 =?us-ascii?Q?facYLACSr7EkWRBOfbacFpshp3mi1R/DkM60rf+nqg1AX3cSpeMe7zLaDnNl?=
 =?us-ascii?Q?VBIaKH1HfBMzUWgj/VjwOYOrd/8LVbeXAbCtDDDi7gqe0ApHfhhXnmY5mMm7?=
 =?us-ascii?Q?pXLH0Lq8cqH/ww4ZCvibzSu4aW7MgDBic9sE8L73YaJlrMI711LqHgrf3fEo?=
 =?us-ascii?Q?YZxTH0e7aVI2N3OJVw1/1Of0cXCqn1s95Q7KUWo77VvxvkI9iYx5hbW1cchv?=
 =?us-ascii?Q?TVnfneKl22kcXuu6EsUwshF477Ht13aQmgFybhfPa7ec4xb5PrtPvS+PYCJ8?=
 =?us-ascii?Q?hVjivZH/Hk9/yRtjwK4PSD+SuSnnlrCOdoRlN/0/yhEj3Qf7bkedxJJ+lKmc?=
 =?us-ascii?Q?HZPyQdGwTa9u80ShHIhMwPoWr1eTmtqXYrb/eRNfKjFHA98aPWXr5HAEVKYO?=
 =?us-ascii?Q?ikHntqFm/O1245fFtPzQaCon11BYkuXnPyEW6aTgNM3c6dPpdgOp/RPQazi+?=
 =?us-ascii?Q?Z/kLYxsM3ObYRfmeL3pxCz75j3MA9L52pE12d17yx/C5yxWOAKaSo8VpBhIt?=
 =?us-ascii?Q?WrUsHOpHZWOY6uq6RyOW5ZivpqHwvcKsba+GQ27+UEO8g2ZKt2d5lKcXDzwt?=
 =?us-ascii?Q?X6wXv3sJtDh2QRiXM8BVQ4Qd58PcJeD4jHshgeYq+8Q6qUz10MqWgCzYgI26?=
 =?us-ascii?Q?c/sgTZ7kmJKJ2X3ANezZbpJf38P1EnGFRKe+/NJvTlp3d/LB2tD71QXhgV4F?=
 =?us-ascii?Q?VcVmsPvV8r+eClZIwMtuTHd765O+BhIXOW3qko2hY3OiFQM0?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: a7641912-10d5-45b6-c224-08df600a3dd2
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 09:02:01.2194
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4roGYy8oSFOVh4N3RIjcmtnqRSldklB91NY61LyBa0v4QhYPSowubS3C7HFnFmIuBC4V4BXe9hMiI96hBtUkIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10081

> Subject: Re: [PATCH 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2 K=
ey E
> connector
>=20
> On Fri, Dec 18, 2026 at 03:59:03PM +0800, Sherry Sun (OSS) wrote:
> > From: Sherry Sun <sherry.sun@nxp.com>
> >
> > The i.MX8DXL-EVK has the PCIe M.2 Mechanical Key E connector to
> > connect wireless connectivity cards over PCIe and UART interfaces.
> > Hence, describe the connector node and link it with the PCIe b Root
> > Port and
> > LPUART1 nodes through graph port/endpoint.
> >
> > The M.2 Key E connector is powered by a 3.3V fixed regulator
> > (reg_audio_3v3), add a reg_3v3 label to avoid confusion.
> >
> > The Bootloader like U-Boot doesn't enable PCIe for the i.MX8DXL-EVK,
> > so
>=20
> Known other user (u-Boot) dosn't ...

Ok.
>=20
> > this change won't have any side effects.
> >
> > Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
> > ---
> >  arch/arm64/boot/dts/freescale/imx8dxl-evk.dts | 59
> > +++++++++++++++++++--------
> >  1 file changed, 42 insertions(+), 17 deletions(-)
> >
> > diff --git a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> > b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
> > index 71eff3efa6d3..d2dd83cd6000 100644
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
> > +
> > +		ports {
> > +			#address-cells =3D <1>;
> > +			#size-cells =3D <0>;
> > +
> > +			port@0 {
> > +				#address-cells =3D <1>;
> > +				#size-cells =3D <0>;
> > +				reg =3D <0>;
>=20
> Need empty line here, check others.

Will fix, thanks.

Best Regards
Sherry
