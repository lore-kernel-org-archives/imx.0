Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586652;
	b=Of4wKm+hPQWkFvuaF6/1Nbjhfzf0tLoYMZFNSJaeBnXmufT7IgYgowdUvNRKpdIejvo8
	 M1u5ByXvQia2/c1S2iESSBKE++2X++cEAVsM9M6Ym3yB3I4CzY1JWJTrLCGglPiGSElML
	 Tj9EzJxffJEmtYC/heQXgWCLrVUR6EDfIQUtye9g3fw41ZMglsOI4ievnpUxUAKLnq6bZ
	 rgeI7jusTE/IZdS/tOWtIkMKrdMqq2rK24Cmk7NYMG9fakujPSoih7OfKttstgeWoOERy
	 v7HktBzyq+i71XQZBeuxpEo9tD1kUA+VY3BFboLziB7dKpWuI31M8mz40Pi5MqjDnWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586652;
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
	bh=2M30MUxvU/kQH4TCUsMGNxWzS2kKl8cLmWvRQ93HSVo=;
	b=HMd4gGT1gXE5Vq6ewCyZfCJ/yGAqvuD6dngONrLSZJSyHSkQgjzjrQ4jVuLYtid92WfY
	 WysR/dqlpKQG0aKg1sqZaUDNUcPJ/98nJqju8ts4S4XIm7WzFsmrzvZn1VCmJ6YLDiVGm
	 wz2CN+SZ+riQHEXCux0Dn1SR/1pumomsgu/+/0tnN85BGaCESO7Ie3zZx4fa2hYvDBCV8
	 VAtVI2TZU+Jctj7veQjLxVYLAtc87JTKbIKYelgkkAYOFFq9c8N7jM4ACgBJdN8SSFs0D
	 g2tWD8YHxz86Ok+bR1Jz54Nchnx6z1Bph3XqBf594q87T5Jhlfi/vAya7NYHkrb4+ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=i+zKsWdo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.35
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010035.outbound.protection.outlook.com [52.101.69.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13155606A331;
	Fri, 18 Dec 2026 09:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13155606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=i+zKsWdo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K9OcjCxusRMsr18iRv/FWT25DDBOA+j9VSEwhyuy+pUq5o0k7Ubm4h8PGTXXLRHY0IaZ1PF05A2nlI9piGH6kYaLj2iO1/vsOk1T3omeVzS4mVCrTyVz8tllPXRjtKKotH05rmlzk16OLzXkL2Ymw6l2L9cbehk8hoZxNAuLIWqaBCU0aOjGTn3fEROhKAB2uHX1MeYOZTattvsRUSEDv3U/SKJuhqQjOp8qq9fsprj49sXlYBENitoJAjpCKYoWPuNi/JGnb0PtOwszk4mOAvGvCIKW3EhJnkWZGtXbt5RIX/OyGeiGyKpFr9WWEj1T7ScDAU8YTPxVBPKD5et1Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2M30MUxvU/kQH4TCUsMGNxWzS2kKl8cLmWvRQ93HSVo=;
 b=iHxX75LHIfcm0fBuNUwtI1nLPddZTqDEXCgJQ70r0uB/pQIMuhGyn08SyGEWJpwNqs7RYehHhE94hirf59wJ02NYdFvfvlIn9W8EISgZr7pUx+vR24JBSCwDnRb1scjgeq468326TTdXsTmDrv75Jxpx6DbVz6Ls/r0wx+oLwoVYmI/RxD15Qz4JRxra21n5kZZZaaWk7kpSpbe3cB0TDmfVY8buk6B3Mwj43Ee3DMebPYBvE/GnZ7mhVt14xsGtRYlyn4jUEvpNC0WPJnIRzi/puUjDBHZLvgImUQXChbGHOF6rHHIxKrlwege9rQkntVZUI4Ti4BRWCAtGBkQvcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2M30MUxvU/kQH4TCUsMGNxWzS2kKl8cLmWvRQ93HSVo=;
 b=i+zKsWdoDcMJ2esd4xOt7zF8IbNnouXzI8v/pdhVtHKqZ/N0i5kp41jlFxBvJcAJkO1NOoL46YOQwWT+6hzUZ0C94zpNNB2z5Vjd+oSjsXIhnesb9v/mtXQFIJycTEnCzsTsdeGbQ5QTUMZvcIaaViD+eIvnpXv67uU02QY2wGK6xvGCIPMP5U7CBGDF4p/Exwc3ib03VppaQtAqtHQwJrNZ/HcDReY1IC8XBTIb3QXjRbvl1wvcoDHFMNXwEnnD5gs5DeRQG3fztta14TJ5s4+BmZ7vdasT0FooDtuEnKqxXtigwF8CjEEIapN6xAuzeqxBChk2LJEvhpIrL+W6HA==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by WA4PR04MB538556.eurprd04.prod.outlook.com with
 HTTP via P2P; Fri, 18 Dec 2026 09:37:28 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%6]) with mapi id 15.21.0709.005; Fri, 18 Dec 2026
 09:37:28 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "robh@kernel.org"
	<robh@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"Frank.Li@kernel.org" <Frank.Li@kernel.org>
Subject: RE: [PATCH 3/3] arm64: dts: imx8qxp-mek: Describe the PCIe M.2 Key E
 connector
Thread-Topic: [PATCH 3/3] arm64: dts: imx8qxp-mek: Describe the PCIe M.2 Key E
 connector
Thread-Index: AQHdjsVXOzwHUzGOm0W0LwFiZXScLbdicHIAgAAVeRA=
Date: Fri, 18 Dec 2026 09:37:28 +0000
Message-ID:
 <AMBPR04MB4847520949C363C947675F773B925C2@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
 <20261218-imx8-m2-v1-3-f7607dc37f5c@nxp.com>
 <sashiko-outbox-276967@kernel.org>
In-Reply-To: <sashiko-outbox-276967@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|WA4PR04MB538556:EE_
x-ms-publictraffictype: Email
client-request-id: 1153981e-bde9-46b0-8763-340882c61dd1
request-id: d29ac3da-9c48-4ced-e094-08df5cea883c
x-ms-office365-filtering-correlation-id: d29ac3da-9c48-4ced-e094-08df5cea883c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|19092799006|1800799024|56012099006|4143699003|11063799006|5023799004|261009223027099003|6133799003|3023799007|38070700021|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 PQOwhFRG7Rq3rt3n75DS3VyBnVmT6XAbcl8WCEYyZ9KZoZiFHF5lXgkAYoFdtN+lcwBwWMd9qL0jnIA8V09P4CgUSIvmr+jHJSF/rp02FIXkhanmp7b9IBtrgi/m+CXDna+or2q56lggSbDmyyUrpVCsgEz/e33cTcA0zfkqaYZvktvDGY8hVh8OK1Xqn2pFnlhVtNomTt8IukTYgxGN97vNl4oVvHgis8Cm7K9vL4CzswoVaMzi0Baj/fgv1k//zfzCJdbsBWoTRPU8uSkjqVm0UPPwMfusQAyB+aADwhh7pkkHs/Gw7ydzXDVgv+5zSl0139NVz0DNNbqvzJthYA6Pfl6b8Oc3hrrd3f0VRE0YM3knc05HO30HrPM6NnDbk0ZMUCtJV1IlKiKkHxEtKkgsm0isOy0/cCr8I1tlunwq6EJ1q1G9uoXYo7x9Fxx8b7/vNdLvEvQ8I0oaOZ4GKcTHxTVEJ3Qn12ouZEJphmG9Edd3SmJ+WBBwKKKjTLhMGx3yfrHb7KYDoZhe4FQ1gy2IF3+gioh0PZBurcNsC1z2Te2mmxGEXlUiFOE/p9wWDpuc/KipQEzCSJAd5sQV2oCpdSCJ6yr85hknAt1ZLqySDQDV+48S/QeG/B0mmz6nqHCOGpCiXjZKQYDCZacY+ApnWFJaTF2/8L3AJyEDxI62EyXJyfCHPWJ/kPE/Epcn/DJ3QaKvap7ERFLfxfkczMnkHqyJYRzBihYSjnO8XLQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(19092799006)(1800799024)(56012099006)(4143699003)(11063799006)(5023799004)(261009223027099003)(6133799003)(3023799007)(38070700021)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?2keCLavnw1gG5F09VAseuc2m25YTSAyxNqTuRt/cHBz26h48IaFPWTNoZRQz?=
 =?us-ascii?Q?3EcSta8ivBFDlNWYCw/aDwPJRsAmXI6MmYjhi+wgR6LZYgg79YKh/F+cyKEj?=
 =?us-ascii?Q?uuuG5kzUSbVU8mV4bjl6XFvVDseM9Cg20W59bnBEdYz3PZKbq2Vv7IeULSPo?=
 =?us-ascii?Q?5elqvPI6tnMxn7BNTxAwdzd80qpqxWazTUtlny5ZLdIib61nPAjewhroSacJ?=
 =?us-ascii?Q?VDm0tM3yKqCEsBSpTpigfAvsY1VJWfS9+NhGZeVZ/oGQPIKZFHOqdeIX+SJJ?=
 =?us-ascii?Q?lrUcrqgHBIGVh8ZsXPuTID36Omxgds440s8nfBBOR9Oi5KLFaDJDrrvgp9ck?=
 =?us-ascii?Q?hbgAwEWbtatTrQeQORs4qvBU4xDPHGnsa8tHVfGEuvS0FPrxaLljHYXuWou+?=
 =?us-ascii?Q?mRJm8zZNYLzFmMCszEtsldxOCDa6Jdgw5uTsQzdyLeFIhcZObk3SZf/nKQdL?=
 =?us-ascii?Q?LRlEoPT44PzlrujxcYJ3rOIXoCE6Q3BiiFYHBqwiy29UaE844JqcFf+rzGW4?=
 =?us-ascii?Q?CU5TzpXH9esEPX12F3TGmAOMcSHkPvy3sZ/iCtvYxY+uXUKZQAuP1nHls/42?=
 =?us-ascii?Q?wdriXUm4md1JnEN5i8HIRG6LatR4txXZZIlQT4No7vT1hDzAWUdU6g2T4GIH?=
 =?us-ascii?Q?2CVdzvHUfnfQXJOmJb1+r0/4tsqZkwex3uhMe+/fJKBAlpe0sITpcE4ez7F+?=
 =?us-ascii?Q?XbBterB19MxEodjPo6Fyo4/2vUJgIdEbCELR3vjlgIEfSx3VOImN4fI8wMUi?=
 =?us-ascii?Q?jeDEoR9AmpNBv/+I9VeTeoDNEa2+t7RBtPeqGxQ9J3P7vEJh/ysVv0IMtFns?=
 =?us-ascii?Q?gOlF8ey/U301KGdpbe5/GUGyadsUH7Ixx744tO84Q/eMn5RgzfkkRXz5IM6j?=
 =?us-ascii?Q?Ttk7zHpNI6Ih9MVsjYck2yjnQ98caA5KgPmbQBUQGlcPB28EgAS5WzIDtlzE?=
 =?us-ascii?Q?ZCsKUuZSsAFPCZvJWvjYCdiZ012BnGzp5rgKjVr25verwFzmAHY+2pAucj0K?=
 =?us-ascii?Q?EgMcmZENgKHqLJO6A/vDncQA9p4zSmKwIplAkweEiDiOzn1Qul6tugwCzwfU?=
 =?us-ascii?Q?hwBqcopgGIbCBVUOtrq0AERnQdAp1mv0/G2oFEhTHTUAiNlqz/1MLDlR1n2w?=
 =?us-ascii?Q?H1vuHdlt4FQfslhAasHnyDK0AarJYssaBtSUlJaz+zzgbxxpOmPmDuJ3nXC8?=
 =?us-ascii?Q?svJYPG1dY5JusSatTXBCUzhx+GvaRcAA3NSSQd8lvLta88C03qlsPc9mXM5c?=
 =?us-ascii?Q?oYmcq/sB1+0tkUMJrQif3SfVkKmn8gIyERPx6x1uDm3y4t6E4dqdKu5nmPeh?=
 =?us-ascii?Q?/KEOuu4svBfkZ8GxRoAf9aay+rDo3llRwH5cC50Fd86FK/kC094suXN7sIup?=
 =?us-ascii?Q?32qYbjaEGzmrmvGHrfm8FZaqyMys6pR/k3R+fypMKaAtZeFFVD/cr0tVRL0g?=
 =?us-ascii?Q?7i0p6p0ULz96ASWY7K+NIMav4A4Eud81EAIvsBrrU44vmV8vp3UZ3PwjYc4h?=
 =?us-ascii?Q?A0uoaGYZzQZvjfKS1jtz8I/VXu6oEAzfeYzEnwd3oRKjJiqyGet+648xYmwP?=
 =?us-ascii?Q?v9EOEeZzvOScpPg4O2yvPTAoerXFKG2TAeKBUlCbvoVkHagKKCwFv13y46hW?=
 =?us-ascii?Q?mNvimZNxS56naHfbKWGqvi4ism1sx+pQrZ5xIqMNkltRAgrWftSJEZRInxJT?=
 =?us-ascii?Q?0A+R1RpcEYtuc8EgME5eFa2jF40FZgJepLZQEvXP+4WGVdHl?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d29ac3da-9c48-4ced-e094-08df5cea883c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 09:37:28.6976
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bkrkAf2WXZxr2Uf1wLOAazct4WTubJgBfm+vu/wWVjmpHe2rKPsplod1s9Z+0VErC0Y7INa2gMB5WEOSD4i1mA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB538556

> Subject: Re: [PATCH 3/3] arm64: dts: imx8qxp-mek: Describe the PCIe M.2 K=
ey
> E connector
>=20
> Thank you for your contribution! Sashiko AI review found 2 potential issu=
es to
> consider:
> - [Medium] arm64: dts: imx8qxp-mek: m2-connector breaks PCIe without
>   pwrseq-pcie-m2
> - [Medium] arm64: dts: imx8qxp-mek: w-disable1 toggles cache-only
>   pca9557_a in noirq PM
> --
>=20
> commit 26f6c9e96e6e6cca753912fea2171113005b7119
> Author: Sherry Sun <sherry.sun@nxp.com>
>=20
> arm64: dts: imx8qxp-mek: Describe the PCIe M.2 Key E connector
>=20
> This commit adds a pcie-m2-e-connector node to imx8qxp-mek.dts, links it =
to
> pcieb_port0 and lpuart1 via OF graph endpoints, and removes the reg_pcieb
> regulator, legacy PCIe supply properties, and static lpuart1 bluetooth no=
de.
>=20
> > diff --git a/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts
> > b/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts
> > index eb994f3e28729..f7f1a0e99d245 100644
> > --- a/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts
> > +++ b/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts
> > @@ -40,6 +40,37 @@ memory@80000000 {
> >  		reg =3D <0x00000000 0x80000000 0 0x40000000>;
> >  	};
> >
> > +	m2-connector {
> > +		compatible =3D "pcie-m2-e-connector";
> > +		vpcie3v3-supply =3D <&reg_3v3>;
> > +		w-disable1-gpios =3D <&pca9557_a 2 GPIO_ACTIVE_LOW>;
>=20
> [Severity: Medium]
> Can toggling pca9557_a pin 2 via w-disable1-gpios work during PCIe noirq
> suspend and resume?
>=20
> Previously, vpcie3v3aux-supply kept reg_pcieb enabled across suspend and
> resume, so pin 2 was never toggled in noirq callbacks.  Now
> imx_pcie_suspend_noirq() and imx_pcie_resume_noirq() toggle w-disable1-
> gpios via pci_pwrctrl_power_{off,on}_devices() and pwrseq-pcie-m2.
>=20
> pca9557_a uses gpio-pca953x, whose PM ops run in the regular
> dpm_suspend() and dpm_resume() phases.  pca953x_suspend() calls
> regcache_cache_only(chip->regmap, true) before dpm_suspend_noirq() runs,
> so _regmap_write() silently drops the I2C write when
> pwrseq_pci_m2_e_pcie_disable() asserts W_DISABLE1#.
>=20
> On resume, dpm_resume_noirq() runs pwrseq_pci_m2_e_pcie_enable() and
> dw_pcie_wait_for_link() before pca953x_resume() restores the expander in
> dpm_resume().  If pca9557_a resets or loses power across suspend, pin 2
> stays unconfigured during link training and dw_pcie_wait_for_link() can t=
ime
> out.

i.MX8QXP-MEK board installs the M.2 pcie9098 WiFi card by default, pcie9098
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
> > @@ -696,8 +718,10 @@ &lpuart1 {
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
> > @@ -732,9 +756,6 @@ &pcie0 {
> >  	pinctrl-names =3D "default";
> >  	/* This property is deprecated, use reset-gpios from the Root Port
> node. */
> >  	reset-gpios =3D <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
> > -	/* This property is deprecated, use power supply from the Root Port
> node. */
> > -	vpcie-supply =3D <&reg_pcieb>;
> > -	vpcie3v3aux-supply =3D <&reg_pcieb>;
> >  	supports-clkreq;
> >  	status =3D "okay";
> >  };
> > @@ -749,8 +770,12 @@ &pcie0_ep {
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
> Does replacing the direct PCIe supplies with an OF graph link to m2-conne=
ctor
> break PCIe whenever CONFIG_POWER_SEQUENCING_PCIE_M2 is not built or
> loaded?
>=20
> With a port node under pcieb_port0, slot_pwrctrl_probe() enters the
> of_graph_is_present() branch and calls devm_pwrseq_get(dev, "pcie").
> CONFIG_PCI_IMX6_HOST selects CONFIG_PCI_PWRCTRL_GENERIC without
> selecting or implying CONFIG_POWER_SEQUENCING_PCIE_M2 (which is =3Dm in
> arm64 defconfig while CONFIG_PCI_IMX6_HOST=3Dy).
>=20
> If pwrseq-pcie-m2 is absent or not yet loaded, pwrseq_get() returns -
> EPROBE_DEFER indefinitely, so pci_pwrctrl_power_on_device() keeps
> deferring imx_pcie_host_init() and pcie0 never probes, even for non-wirel=
ess
> cards.
>=20
> Deleting reg_pcieb, the legacy supplies on pcie0 previously kept by
> c4dad11102b3 ("arm64: dts: imx8dxl/qm/qxp: Add power supply properties
> to Root Port node"), and the static bluetooth node under lpuart1 also bre=
aks
> DTB backward compatibility with older kernels.
>=20
> Removing the static bluetooth node also stops UART Bluetooth from probing
> on current kernels for any M.2 card not listed in pwrseq_m2_pci_ids[].
> These regressions contradict the commit message claim that this change ha=
s
> no side effects.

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
