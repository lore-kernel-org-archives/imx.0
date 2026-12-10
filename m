Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899125;
	b=ZJp5i1czRE6eq6AcXU/qk+OXj7A38e4XZcvY7tttDFucOdtGig5tIkgHerouvPmrx65N
	 pV8U2VO+0Ah5Ber8hiVwcSIyUUNiYHN2UZO5t7Df/2WFuonzkTLtSMRXnRSwkEZBENOwK
	 2O9bQOCahxwRCZR+2VL6cujj2KCNLeYoNageaSvE8D+t9xzwReUlTtI7geka8CQc19XJ8
	 BBgc7HJpoRWeDzjEqVFrztYgFxXPqVer9XIxuoHc6PclRVIwCvCto0LhwFME4Qa/g1BJK
	 SATL1bHTWZnVP/PSROuTkO0dQGIiG77ro/79FBe9Fvamt9sbza53mjUqnfpnviZKnaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899125;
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
	bh=ueLqHbCIiJau5p3+SG+qTp7vHBl3e24O0VmEJ3JRqPE=;
	b=BsGCWSa4WCUkGh151y4wkdfID1CrMTkUs0a8XItG/wck/6AFrH3i1quh26RdEv+M/5Ki
	 ocXQ+NVOoF6FywsKaG85av7QvAo/uCL08cbMnHE/5uHxr6iXjRB0BGPiPlxefjWoXk4gt
	 Cil7qVT1ypbAjuXkMIU8oPQtZ0COtEDMCGmMXRQECXtoiemXQlEMBbY7BEmxVMXszzCF5
	 csdbRc+AQtyC4oMOAhuW4woAfErDE/XX28cQcJ3o61mVa8KXvLKMzGtoCMwQKyWvTIbX9
	 4KGK+s5OIvRNxsFYzWr3X8efOKRbbfpcgHCaNFrRfqhA1rUsUXF1QqdkzC34qc3BBTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=HOj9fAo2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.10
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013010.outbound.protection.outlook.com [40.107.162.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798C7606A681;
	Thu, 10 Dec 2026 10:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 798C7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=HOj9fAo2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gOC0ZpRbrp+1ktGAlUfsPJNtW5HBafE2Ef225wiamyvY4un4fIRw4oepvXO+d0v508qN9grEf6wMWgRG8slw2TUgtnKCmBzFk+UAokA8ZJi0PwLN9NOTB0DYz3vWGndl2wQ6ybWi64Dc35AqaE1mF8cUrnWcfQz3WRYvg6oVochTiFc/T/8PsqTCYuvr9oX0cX/GS48J847wIy4btKWKFfomMV0h3tTImMZlkMexaEnTmznEZHyvUdaI6qkgYtvUsZXYP0EiVErC7i44LBM/brgp9mqmXwpDKYw5F1RK6ROfa0vknYS3QuffC94DUsQvBwf7PdLhRQfi2mtMb2DbUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ueLqHbCIiJau5p3+SG+qTp7vHBl3e24O0VmEJ3JRqPE=;
 b=eLNvodFF9gX5p5xUUTohGZfPrr71ujkwaf/dyoGKHaSBIXHrEp9VRbWv+yKgyKMOJoN662FW7jQgrjtXG4VmZiEyhkBTuIXnbfSBhu3kT/sapzEqOXzxiaOMlI124tlcAGfZWe6wWhSitP1SgzKc7kI2LnB73k9260Kg5O7KAj+8CLgnGygOiUgImHRum28Rr9PgylZz+4WmlvPpeYPrlDHkd3CNAdyFL+1qeVq9J3683/7TgKk6oYvEjLhmVLCHylC3/dSR7ejA5+mTGqNAx25ZwDmhvkNxWWDbPXju+0T1a6s91T7lvp35fUU+euV6/GpfSc43i7HG5AoC5UoWqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ueLqHbCIiJau5p3+SG+qTp7vHBl3e24O0VmEJ3JRqPE=;
 b=HOj9fAo2StNiOl9KASWIKE68mFx/WrYKME9qnm2+13+AaVy7a68FGuSqTyfBH+y2f+9k/hMuFYs6cy84n0rRk8FEMcZ2+C9VFAMVqFVT56e69+3nMWsjwCjseQgNXxPMwb8XzDxO/JSKM/VOMKsci1S27dr5hXoOydOMHLkczcdjYvQTaYyqBubxy27K4VZd4dzU97HRICzCPnZ2NAOQd8bPFZjpTBP3Snwj66tbZ8oHgbX+r0uZpkHsrDbqhPIaktHc7nx61EvOJg3xBy/fspgJ69DR5kg9h4a+bW8N14ybziOAMTWbmHzGx6osbA2FYMbue5pXT+08kzkAdQmsCg==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by DB8PR04MB6779.eurprd04.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 10:38:39 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 10:38:39 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "robh@kernel.org"
	<robh@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"Frank.Li@kernel.org" <Frank.Li@kernel.org>
Subject: RE: [PATCH] arm64: dts: imx943-evk: Add Vaux supply to keep M.2 power
 enabled to avoid false wake-up
Thread-Topic: [PATCH] arm64: dts: imx943-evk: Add Vaux supply to keep M.2
 power enabled to avoid false wake-up
Thread-Index: AQHdg8VQSr0GaLS1B06igK+1EFM9IbdMibmAgAmLvdA=
Date: Thu, 10 Dec 2026 10:38:39 +0000
Message-ID:
 <AMBPR04MB484752A08F39943008BAB234ED92542@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261204-943-vpcie3v3aux-v1-1-022877cfc1b3@nxp.com>
 <sashiko-outbox-249387@kernel.org>
In-Reply-To: <sashiko-outbox-249387@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|DB8PR04MB6779:EE_
x-ms-publictraffictype: Email
client-request-id: 5f9da3df-9969-4626-8dca-3ff97ecea152
request-id: 5fdc38d1-47da-49fe-ae47-08df56a9c0e1
x-ms-office365-filtering-correlation-id: 5fdc38d1-47da-49fe-ae47-08df56a9c0e1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|19092799006|376014|366016|23010399003|4143699003|11063799006|18002099003|56012099006|6133799003|38070700021|22082099003|261026121527099003|261028144727099003|261022105027099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261026140227099003|261022075727099003;
x-microsoft-antispam-message-info:
 I272tmE7+w4dGXj4dHke6gS/cQdc84JWfo31R/n+JJh65YFG5qw1/MCcrHS7DCVecp453F1rjDrGUE7m9uKfcK1u4ZUyREH6yKica/HhMC6/x0LVAZrtQhs2fDx+clZYYgqThpDQeYS5TeW5KeIZ+O74tGhwthSVREzDTgpE9su14h3igzcHrtxPSv3FJTa1wRlYQ/dNPE5JjLOGQE4d2EAZumaC6goMqCf57Pr5XZfGz0l5hcrlOGd/LZemU1le1mix+Qa38LH72sE9ZeEHpgHd9f+9FixyPoSe0Jm/ijspIZE3laIJTJOJjAs1QZGrWJR6mEezXyp4YOqds5z3fyWCPKwYD/yboAERmm32FFerswJdYiMjEQG5eDeUYr4alKf9YlAQqdXw93O+pzgfcAeusCyo25npPoPN1IlNm909tgfHbbXpbvTCj6fpqdJWLo9kcxRriH8wEvDrDi7Cf9fOWw8XN26XiCgp2+MczcWfPTWS4ntEvPbWXpzO/oKO6OykheDGpao0jy/y+7xvVY9Swe2D1VJ/4AwgvPy243qlUyCV+rDnez3nj4xCoLEVkWV81bTbQfwXOGoBt2JHefeRaXE6mQJecKP+AXjAObvD7RpvSKEqe/hwj/2/mkj+Ziyg6B0bWczoANJ8aotFJQ45c923ZKb2Ipl6mbbHTreEaJy7g8LODUIswcjbKdueBIjCx2GE/X/+BddqtYvDWOwFCyjejnfQHl7TqrfdfnA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(366016)(23010399003)(4143699003)(11063799006)(18002099003)(56012099006)(6133799003)(38070700021)(22082099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026140227099003)(261022075727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?esL39a5ACRQ+5GFmr1nZcigNHCb234cVo4n5coNyhQte+H3ierBrulUXCEOy?=
 =?us-ascii?Q?9agmPfkV8sd3JiFnKsxmepsvA3mHgRZQ3m25hCZ+gpB4IzTFCudiVVhNn7U2?=
 =?us-ascii?Q?o2He4NmqSXASWiGa5FiiNGcVAw4mC2+88JcbTFnK0r/F9vLLcT4aEmUuKNZu?=
 =?us-ascii?Q?fyapZT9Dl3HlJhDh5xSm70a35mO0xmF0QvoYKIFSBnPx2x9xajHguMfJvu2e?=
 =?us-ascii?Q?Mba8zA97iFkPPg/IPRw48gBcP7Qb95EDOCjioonGuHdLWb8f8/TxbaWZTcsc?=
 =?us-ascii?Q?SADOfrMf9bDrszdg9EqBFJKpYC1JLWC7mbTzL+sz1MFE4ixkbWND8ygTMyYv?=
 =?us-ascii?Q?Fp+mvARrO2rV5n5RyZul3BNOUOLVsnUEWEYSDd0Vis+qSN9XNz9A719zJkO0?=
 =?us-ascii?Q?cGrOqS4gGC9GMhmBGvmwNUA911zyiPsPAVjUxtOvh2vY+9BaJePOkCx0f77B?=
 =?us-ascii?Q?A/YyJTSOqtMaSuBzsGFnqX5cqvrrRFPoLd04iLhUmE8ZWQaAO6sHqbRjGKKF?=
 =?us-ascii?Q?092hlhNOMXw5G8jpKfT77bwBzKpQGZFM5fm+G9UUFDxAFmMZjSZIQQNgIYIm?=
 =?us-ascii?Q?vy1Kqos/VWmSKvuFxmtEDG9svNdzA1OkVO6Xk/QHeKnhHRC7NIGJZhII/mo4?=
 =?us-ascii?Q?WbfJ3C7e1NWYiQ7ACqAM+d53x+ww3yekLR6uOBEcK54yFCJBgEBVGHD/0FGJ?=
 =?us-ascii?Q?zXc1C583wexuKWK+rklbMWmFkUtvsy0hgGFnPeF+OC2OLaeXfAGAmmS/X1D5?=
 =?us-ascii?Q?Hop5yuA8xvlhwSfAKIjMv07vcEpH6BCd6q9ef7eV0pez3vlYOxoqV+GRIwa7?=
 =?us-ascii?Q?r07JLWx5k6yRT1RCiVE4fEiNZqGFSEMhsMglPBMDU9iYhNaXhtF5687npHb2?=
 =?us-ascii?Q?HBVwLC9WCVn0dCVeCus9ijqEQC2YGmXGvcea0xxX7SoKC8xPM3FLDiH7YKME?=
 =?us-ascii?Q?86IUkKZrxbw/zRERW1VkXDOUh9b4AQWu5fkMugbv4uaPaaS7UVvPrYX7xbP8?=
 =?us-ascii?Q?7Sa2BGhoaDc/DpUyL5e8ggct5g2F2yeP35Ma0Xbq1oETO82VvjLqjrc8Qkv5?=
 =?us-ascii?Q?0hPBnuoLgX3digOuQZM5RcqaMa7jq1Jeyjn82Trv66AHmJ1oL4J6w2ay2Yov?=
 =?us-ascii?Q?xFO2dABIbN2fJHSXS03yXshcb2xPdMnZhyeM1G1zjarpJ6221Qkk9iMt8bFI?=
 =?us-ascii?Q?OQqked2iNrYWvvMXMoXHpnFce4MtuBF7ix09XqySCGeQRBI7pcEZXwKC1OqH?=
 =?us-ascii?Q?hstxJZwTTiq6p8ZOf8gcLZAEhnV4BrnRaG6CCdcyhYFe3/q45mQYMMxvISgE?=
 =?us-ascii?Q?mJ0Ot6sZxLWdM12w1tms0rOpWrPMg3JMkTH389yFkmhCAB4Z0qpijzDLJ9h2?=
 =?us-ascii?Q?EVj84EQAOiS+ziUcbtvI713BSt0otlmZ4IjKCk/K1rfcvEmBQCsAnlGr3CiM?=
 =?us-ascii?Q?OPZuDo02JfTLQ5P6kYkj0qBOW5jqnKx2j2XNVeHOJGvEH8IE7hylpYvM+MFD?=
 =?us-ascii?Q?7SQIWj0zByf8eJlrQR5TPcS8NCAneMxgu5rfDZ4nXf66qoyEMfUnlSV8xzIk?=
 =?us-ascii?Q?giUQoVKTnUr6E8jEcGOik8629Bq7btSbtv43WMhUf4jW9uAOvdQt0MNCgA12?=
 =?us-ascii?Q?fH2S6Uo9rmwscwL/TtnTkjxL98ofDzN8EVssJ5/aGUqlux6AyVF5O46Nl0+D?=
 =?us-ascii?Q?w1rOpW5cEDv86Pgk6YRPPpNRFbCYIZ0/6cIkuHyjoAJ8UA8n?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fdc38d1-47da-49fe-ae47-08df56a9c0e1
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 10:38:39.5363
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qHbO7MvTc3WgkchyD0Bygkhm2/o3GdIl2YGsZ5ZFz66B1L8KsY6i9RFGDqLrAOO+cT4bKUdArrVd0lfihh7nBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6779

> Subject: Re: [PATCH] arm64: dts: imx943-evk: Add Vaux supply to keep M.2
> power enabled to avoid false wake-up
>=20
> Thank you for your contribution! Sashiko AI review found 3 potential issu=
es to
> consider:
> - [Medium] arm64: dts: imx943-evk: imx_pcie_host_init() glitches
>   reg_m2_pwr on defer
> - [Medium] arm64: dts: imx943-evk: imx_pcie_shutdown() leaves
> reg_m2_pwr
>   powered on
> - [Medium] arm64: dts: deprecated pcie0 vpcie3v3aux-supply duplicates
>   reg_m2_pwr
> --
>=20
> commit f275ca2547acea4eede10dde401de8e9c4d1539c
> Author: Sherry Sun <sherry.sun@nxp.com>
>=20
> arm64: dts: imx943-evk: Add Vaux supply to keep M.2 power enabled to
> avoid false wake-up
>=20
> This patch adds vpcie3v3aux-supply =3D <&reg_m2_pwr> to the &pcie0 node o=
n
> imx943-evk so the M.2 3.3V power rail stays enabled when the PCIe driver
> would otherwise power it off during suspend.
>=20
> > diff --git a/arch/arm64/boot/dts/freescale/imx943-evk.dts
> > b/arch/arm64/boot/dts/freescale/imx943-evk.dts
> > index d8fe04b64191a..2a445d21821e8 100644
> > --- a/arch/arm64/boot/dts/freescale/imx943-evk.dts
> > +++ b/arch/arm64/boot/dts/freescale/imx943-evk.dts
> > @@ -1428,6 +1428,16 @@ &pcie0 {
> >  	clock-names =3D "pcie", "pcie_bus", "pcie_phy", "pcie_aux",
> >  		      "ref", "extref";
> >  	supports-clkreq;
> > +	/*
> > +	 * If the i.MX943-EVK installs a PCIe M.2 device that doesn't support
> wakeup
> > +	 * or cannot generating PME from D3cold, the skip_pwrctrl_off flag in
> the
> > +	 * PCIe driver will be set to false, causing the M.2 power to be turn=
ed
> off.
> > +	 * This will generate falling edges on the BT_Wake and PCIE1_WAKE
> pins,
> > +	 * falsely triggering the wake-up signal and preventing the system
> from
> > +	 * entering sleep mode. Add this Vaux supply to keep the reg_m2_pwr
> enabled
> > +	 * to work around this issue.
> > +	 */
> > +	vpcie3v3aux-supply =3D <&reg_m2_pwr>;
>=20
> [Severity: Medium]
> Should this deprecated host-bridge vpcie3v3aux-supply property be added t=
o
> &pcie0 when m2_connector already owns reg_m2_pwr?
>=20
> The M.2 Key E connector node already claims reg_m2_pwr via vpcie3v3-
> supply for pwrseq-pcie-m2, and host-bridge vpcie3v3aux-supply is
> deprecated for new i.MX device trees.  Holding a second enable reference =
in
> pci-imx6 to work around Linux's skip_pwrctrl_off flag prevents
> pwrseq_pcie_m2_vregs_disable() from ever powering down the M.2 rail,
> even during suspend or with no card installed.
>=20
> Because &scmi_misc enables BRD_SM_CTRL_PCIE1_WAKE and
> BRD_SM_CTRL_BT_WAKE board-wide, tying this workaround to &pcie0 still
> fails to cover unbind, probe failure, or overlays that disable &pcie0.
>=20
> If the board cannot tolerate reg_m2_pwr turning off while those wake line=
s
> are armed, should that constraint live on reg_m2_pwr (for example with
> regulator-always-on) or be handled in the PCIe/pwrctrl/SCMI wake path?

The second reference is intentional: the i.MX943 System Manager controls th=
e
wake sources, and Linux cannot mask them before cutting M.2 power during
suspend. The host therefore needs to hold the shared power rail for its lif=
etime.
And don't worry about the unbind, probe failure or disable &pcie0 cases,
pci-imx6 driver suppress_bind_attrs is true, so doesn't support unbind; if =
the
host is disabled, it never takes that reference; if probe fails, devres rel=
eases it.

regulator-always-on is too broad for this requirement. It would turn the ra=
il on
when the regulator is registered, and keep it on even if PCIe probe fails. =
With a
host-owned reference here, a failed probe releases it through devres. The r=
ail
can then turn off if no other consumer needs it.

>=20
> [Severity: Medium]
> Can this glitch reg_m2_pwr on every probe deferral retry before w-disable=
1-
> gpios is asserted?
>=20
> In imx_pcie_host_init(), imx_pcie->vpcie_aux is enabled with a devres dis=
able
> action before pci_pwrctrl_power_on_devices() runs.  If
> pwrseq-pcie-m2 has not yet probed to assert w-disable1-gpios,
> pci_pwrctrl_power_on_device() returns -EPROBE_DEFER.
>=20
> Devres unwind then disables reg_m2_pwr right after its 5 ms startup delay=
,
> power-cycling the M.2 slot without w-disable1-gpios asserted and violatin=
g
> M.2 power-up sequencing on each deferral retry.

A deferred probe can briefly cycle reg_m2_pwr. On the i.MX943-EVK, however,
W_DISABLE1# is asserted low by default before the M.2 sequencer probes, and
pci-imx6 asserts PERST# before enabling the rail and leaves it asserted on =
deferral.
On a successful probe, the sequencer releases W_DISABLE1# only after power
has settled, and the host waits the required delay before releasing PERST#.

The defer retries therefore do not violate the card's power-up sequence.

>=20
> [Severity: Medium]
> Does this leave reg_m2_pwr powered on across system shutdown and warm
> reboot?
>=20
> imx_pcie_host_init() only schedules imx_pcie_vpcie_aux_disable() via
> devm_add_action_or_reset(), which does not run on shutdown.
> imx_pcie_shutdown() calls pci_pwrctrl_power_off_devices() to leave the sl=
ot
> clean for the bootloader, but never disables imx_pcie->vpcie_aux.
>=20
> With both pci-imx6 and pwrseq-pcie-m2 holding enable references,
> pwrseq_disable() only drops reg_m2_pwr's enable count from 2 to 1, leavin=
g
> the M.2 rail energized instead of power-cycling the card on reboot.
>=20

I confirmed on the i.MX943-EVK that the M.2 power does power-cycle during
warm reboot. The drop occurs during the next kernel boot:
reg_fixed_voltage_probe() requests the active-high enable GPIO as
GPIOD_OUT_LOW because the regulator has no regulator-boot-on property.
imx_pcie_host_init() then enables the rail again. So no issue here.

Best Regards
Sherry
