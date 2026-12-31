Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798696071;
	b=Nbks95N1fYlwVK+tjEUfHSRLI6DrOJD3KbgtlkgPSGGxMPpsPnfojZJauI4Jb9d+i/pI
	 7Oo0GRLYpw3gIhCYpSt5Xb/JVrbsrZPcPT8JgcDcmTcmWWqsncnFI3jJUMILPQejIwHha
	 bqMEOFt951oJw1cmvT8iAHDLMrVeh/rTJ1MrL1CNkVkDFoawkN/6W05sM9ELCZQGfCJzU
	 /W+7hH3PVgjGa5sU6IU3zxPMUhIJtxGnY1prta1NHFR9aYbRV/aKls8xvYFINyoTzFBNN
	 lBo7tLXqA0l7ETZxqYt/YaplYQkFll/OG36KLUQykykrfYbfewnFpE7Tmtt07dSzjwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696071;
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
	bh=a8UIgmdh0jITNWcUL8X6Vd1OvlCIiEjwgzTwTZ0zRQY=;
	b=0fDcxGeDHgR4L87Cncj2Q9ntmSwcmLg0xplEkfnxu6G6/vQYcT023nG9hizeRmDYRmKD
	 oYEUMO5ETlSNImNZXxIH7nkhHlidP+HfKTTce51nWDEuCD+VXwoAKOUzVu6uPVF5Q/5oJ
	 lPH5t7fhqdDh3b+zqIRcQ8XJOoi2uF2KOYg0XqBQfZ+KwLarhbF+jjhEICWtDMjPPUQtC
	 VQXsA++Z2Y1Bh6DTg/1GQdyK4AFl8HhxdStYg+tc6RvlC4B1mN3DWS+lArlIFX2yv3oMD
	 /3Q059sGDScW+YyUu0wWmOWlOLivDSIRQHEtJWeRgvocHjlLGdIK2ubeGyHyZcYSmJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=HuYc0JU4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.24
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011024.outbound.protection.outlook.com [52.101.65.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E356606A683
	for <imx@lists.linux.dev>; Thu, 31 Dec 2026 05:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E356606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=HuYc0JU4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IHaB6EP1xAu1PUXTnU9wp9h5kE9aQek45XfM6OVIoP/PmFnkuaocXH20/q+DpibwdCDdizDAMgIp728Vd+u25SxgdMCYhWQvgUlcShwoz+W6PJcw/O4jTMxp8Q0w7QGjKq8DPFGqjI0IkmM2emhvRJxGILNWGoaBuVX6axMi8b7JWDELaZMv3+phWffrvsJkr8h4JaGcpf24BE/vrVxonsihE2LRnnB8ZgxeeiYcWPcOCTdwYeKwpECYTzHC2h+p8sE+50La0y4GaKxVoDs/ObcHNpCTzyCoxaEJj1t68OUGByMlqQYKrkoEXCtC+ZvxcJBu7rnMxvftH53Bz+aKeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a8UIgmdh0jITNWcUL8X6Vd1OvlCIiEjwgzTwTZ0zRQY=;
 b=rvuPv1lBuDsODDbnQuEoEK5Il0pDVyg76NCyJ42ZFLk77fjx/effMwApaexb8YezBedEuUin5kjsv3YsrmpnKCGF1JdgH6ZChkd0f1hR9SMPcQ7WK37LhptBTJyr7pUx3Zf7XLbjlL3aWENKJYzv2FlRp18qeO6MDQPxzudszyw+l0PfFt8ja+7LfF4bhPyoUGQJVsKnZilXxf8OrLKmpR2ffMxkc9f2TOJ9aSyqJs/mDEZYTHWtEfhxnloCbz1+SJ2ZpN3G7JAefzC15Cxbg4tCnERHseeUkwuW1xqqie1ICW4wUFMif4ovApkiDOSqV+K+0v1ytphQJDbPDq44lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a8UIgmdh0jITNWcUL8X6Vd1OvlCIiEjwgzTwTZ0zRQY=;
 b=HuYc0JU4bAraYNwVZbGvmJ8ySdk0zmTjbGnxjUyEAgYEDxCCEo2HKzMdoScsOVRGDVuyqopzU7rlbx0Jtg1jf6TxbAgq9wkyuMOVokaMiFW1dpaHkZqBZCZaWjqwUM0ZiTy/ccdBKjw+wzzFokIB/4xTIJSCpIF7+tpPrfGSKjMj9tpIz65L0Dx9ZH4XQfOO/0pUs1XOaD+GSIEqiRLszQXX8zCLAf008YNgiGvdiQgUMCON2IY5Nf+hpYUrNs0mGzEnQfLVQ7ajlQMWRXPTL3OVxD3mAB6TfUowFxLg2N3DvAyLoPLfT6aDKEC/V1N6G5mn+lph1Gt434q8vcR3Gw==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by PA4PR04MB7549.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 05:47:42 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%5]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 05:47:41 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Marek Vasut <marex@nabladev.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "David S. Miller"
	<davem@davemloft.net>, Andrew Lunn <andrew@lunn.ch>, Clark Wang
	<xiaoning.wang@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, Conor
 Dooley <conor+dt@kernel.org>, Eric Dumazet <edumazet@kernel.org>, Frank Li
	<frank.li@nxp.com>, Jakub Kicinski <kuba@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
	<robh@kernel.org>, "UNGLinuxDriver@microchip.com"
	<UNGLinuxDriver@microchip.com>, Vladimir Oltean <olteanv@gmail.com>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linuxppc-dev@lists.ozlabs.org"
	<linuxppc-dev@lists.ozlabs.org>
Subject: RE: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional
 MDIO clock
Thread-Topic: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional
 MDIO clock
Thread-Index: AQHdmG4TrjB1wFBZckyU9ExRlmFzRLd2YS5ggAAirQCAAB83YA==
Date: Thu, 31 Dec 2026 05:47:41 +0000
Message-ID:
 <AS4PR04MB9338E0F167D516D069F25781882FA@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261230145707.213850-1-marex@nabladev.com>
 <AS4PR04MB93384A0C5F99B7495CD6A80B882FA@AS4PR04MB9338.eurprd04.prod.outlook.com>
 <f1bc7217-3cef-4f9f-9c42-1f0cb90fdf97@nabladev.com>
In-Reply-To: <f1bc7217-3cef-4f9f-9c42-1f0cb90fdf97@nabladev.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|PA4PR04MB7549:EE_
x-ms-publictraffictype: Email
client-request-id: 8311fcee-cac0-4de4-b1aa-2238a431a309
request-id: aac9d03d-1817-4afb-3dd0-08df670195f6
x-ms-office365-filtering-correlation-id: aac9d03d-1817-4afb-3dd0-08df670195f6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|23010399003|19092799006|261223233116899003|366016|1800799024|11063799006|56012099006|4143699003|38070700021|22082099003|18002099003|261026121527099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info:
 vB5u6g115xbkfoCx/YKvPjhaG7h8OO+SVCkaxHiyek4OKXA9Q3qTq8/W9nap2dQj58CmDbQHJho8qWc410jeN1G1cqbACJyFIxqdPDVxigM2GL8+IYmOCWAFXzj3Xky2Ompg8OJnzB5AuKQ+2FL+t4iCVCveDAXY9KQLv1CEHIiccuUtjj6HhG9tKMG98qmJ4c7+HcH2pc3DvzOA7Ba2m1FeMhJxm+EIS4BHSwgSZv9VKkVmxq61mMANiVpfo0hjpzQit37aLi068irIQr+Ma1dR87cU696KKwzf6/wSLNnIxPDwiijGlSCunYWdvSGzkyBVOdrHa9PTZN4lvL+NeZ03KC6Syfpzv7YT9dSXpoihTxgivhfhkidcn046GDWqmNUcc3SvfUz2U/Zd7cbDaJ11iWiTNbha5Y6UvTkROf8aJ+j/luipNdA/mm6neaXu23P6+ilkS7JgyRDT3FHzeY6sEKueDVSkA0WYMyHVP3+MwPDMbk6U4JVjbo4m1NZO6s+sKzbg8OjqyRgZd9wzRADOesGm2LsNUOoTnQg6uukx+pfWsrGCyTsbUDS112KsD+Ivb/ENB6AovsGl/Q1fO+2xG/zm+k5OSOOIe4ywZxHAd33UZEi8eMM3yCeEha3tCpMrbwNYSdkNquzGfQKjG8SUIN30fDvkNzedIHrfoSOLCwJsT9Z3yhmKnllgThdVU8R11A35XF0dmivQCGMEqzzGAwLWlLPiRN5QTZw26aI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(19092799006)(261223233116899003)(366016)(1800799024)(11063799006)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?OaYwAc5d0R/7N9I33gydehpQz3jl1EpkEBrr5FxxGksk1eaaNKo79n65Lwlq?=
 =?us-ascii?Q?PobGLqqb1VlKu6+V9+Od5yikSZebnw4KJoNoxtnViqaZCCmtaxQan36gEEmp?=
 =?us-ascii?Q?r/DPzKUhNCLvbxLC6DCxoPzE/eXCewBwnL9Of8LxwZ1vI9C8vBVJ8g0j9C//?=
 =?us-ascii?Q?CyPlPyV6Q6XAD6L7aikzRrhXlfJohwzOzZ4DJsQWj3v97ABDfKxYJ0/Hk3oF?=
 =?us-ascii?Q?Pqb1JSLCYvGyKRpw5NWAcHm0nd/XxWSyDF+jONdaZPiPsYoMOUL0t00ElPj5?=
 =?us-ascii?Q?+vVbGL0pEnPjX7YE3dBwfdlKMXrQa/DkWnUs6dK12ei4kP3OyzUtaTZKa/It?=
 =?us-ascii?Q?t2IJc+2GYH+hbDm+xA8coNEsiBXVehN8WjPYc1LvJ1eAxFYNyjnG6puKi5hg?=
 =?us-ascii?Q?5QrbtucDqC/uitTL7cF4UdHAfOaUa9hapc9Xp3VIqVSjDG1OVg6E/CfxsBGu?=
 =?us-ascii?Q?+5AHul41lb6nvaR1nrrLDpE6YTKFlU2V3mYeRuuVAv1rbgGi+YLqfyHfbeOf?=
 =?us-ascii?Q?LpmBWmtFyk5gJfwjHAV8CJ4HGv14XSE6VtXc4cbE7uzO/UpWKjgl7lreJ4FZ?=
 =?us-ascii?Q?XjTTmU6/KEvF9HUwcXdG8tytlRO3uYQGc5o8SKa4chqUgaHrKlKY87KGOt2z?=
 =?us-ascii?Q?ZgTNMV/UKijOHzDSRKx0Xl1Cm51V0MPWOf+9iAvxOriv5rRAJAW/ft2BSGiw?=
 =?us-ascii?Q?vwvBOwLlMtH/EH/Fn2BaOKamJUl0pHfsO5adndB/7eviNQMvOvnOlX1dqvaV?=
 =?us-ascii?Q?GJ8DBj8HK+gq9HVp2fmmU4jTOrEpTCVemVsyX7s5WLg5YSOOfpVKdhTk9ZhY?=
 =?us-ascii?Q?EZsQXqNMtXxvhwRLyy42foJCJecuuFX3cesIdvVsfddiidwjZUa7T6AQVjFe?=
 =?us-ascii?Q?4sO1wuAtf4rMVG3MlwTo4CG6dw6Rr/xQrCJcYDHUy+hvIDWOu+x6wA9j6iS3?=
 =?us-ascii?Q?uBSfnjMzxYGJaAtp/Zi8gNx3hFmaFZBXtcPeFWz304QKK5qtnB2EPBGHbhqb?=
 =?us-ascii?Q?V2nT8vgfCkqYOaHoAfZjXzbRKHJnqg6iAzIl9+91s3eW/2y5ChE7HPP5oF+/?=
 =?us-ascii?Q?CL7FWaFO/s4JFlsibSXXXfMeOtwim/UcNRbTeJv8cZVx4PG7K1iM+Vuvj6Zi?=
 =?us-ascii?Q?OsdDq5uW0lb37R7bsNkPRMMIztQNmxfAjag45fNMlgYSOuy802pwuTyr1c7W?=
 =?us-ascii?Q?cMC9lFwJ9m5nBrnnaVKXMx/5zL8xOpZMX7+Yih5RjwhjzW7jkg9E4kTOEgyB?=
 =?us-ascii?Q?3nYd1NinJ6TtURp0xUF4DJTu1gPAxN+QsGyPezLjr7vxHfNund90lpLuKhYu?=
 =?us-ascii?Q?JITXTC+Q/LR6rUDXWMNk0HC+ocPz//+bEQPKgevn4mEyv9cvqmDu7acKbVuf?=
 =?us-ascii?Q?7N5B67BzqKCEN1yn2WGxiIV1SJ+sZWejuCpwCBJbYXKdySlEj+MztkHUvwya?=
 =?us-ascii?Q?QGBEnNDdRXS+aN1KC2Kn5UH6gvhUQjIC2AU+9VJaG6+nDcZA4Sg5+lX8cnA4?=
 =?us-ascii?Q?/NhcRI6gUC/HFgf7SuWZyL2tcmeCNe7ebcMdSNHPDPRb+09UOHbI2/JwS7aO?=
 =?us-ascii?Q?rhI6yZYW8xh8HlbSgWbmhDXihOklrYXpTVoIBOqyJIhkUKPs6DpxBFsyZs3x?=
 =?us-ascii?Q?Ynbl1EBZwry900M1nFHZYaxzCfos4q2QmOy4ZAqpgvB9X0ROp8oF4WSekIyM?=
 =?us-ascii?Q?FQobXMmc9bNPcx2uleJA3tls0Zuuxaf9BexpUUKWvAYpaTjX?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: aac9d03d-1817-4afb-3dd0-08df670195f6
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 05:47:41.7718
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: M7SfbOJ81BFwEJ0D98g35Rp7Ke1s+Sw1T2cu87xm9DFDixMyyepJrqLz4qy9SPwIUpXQKYLVAzWrGG2oF4vF+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7549

> On 12/31/26 2:59 AM, Wei Fang wrote:
> >> +  clocks:
> >> +    items:
> >> +      - description: MDIO reference clock.
> >> +
> >> +  clock-names:
> >> +    items:
> >> +      - const: ref
> >
> > We already have a 'ref' clock name in ethernet-port node. So, the
> > name is a duplicate. See below
> >           clocks:
> >              items:
> >                - description: MAC transmit/receive reference clock.
> >
> >            clock-names:
> >              items:
> >                - const: ref
> >
> > I would like to designate this clock as the NETC system clock-which,
> > in fact, is what it actually is-rather than as an MDIO reference clock,
> > given that it serves other purposes as well.
> >
> > I already have some local patches that adds this support; however,
> > since I have other patches currently under review, I haven't been able
> > to send them for review yet. If you would like to implement this suppor=
t
> > yourself, you are welcome to refer to my patches.
> Would it be possible to do what Andrew suggested -- add the clock into
> mdio.yaml itself ?

Yes, that is a good idea which is a generic solution, and other drivers can
reuse it.


