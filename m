Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696815;
	b=Rx/AEeYttzu1s49sIHm2YBd51SDS1qxQGcLK+exl6RBe/QwULDsn6+MrIGS6WuEo2laV
	 0hNyYwBdZS9SLP9NFeLl8AhhsBH80reo53NCMzqJS9XBtJKA4SdbHlAetkju2+PRm53ck
	 59MWoUwwelOvJyqvMlU5jy0m+uFOSKcKlkoSpW5R30coynFKwlDctZqaKod4q8gM/wQUj
	 xj8wCjB/eY85aW1RRPfrW7Z820KD7+NfInGTV5DKksUuPO5ivv3TBvabSdV8e7pK6NyYK
	 FWemjhz1ZFizJl5u3WvPHShLbPedp+n5a38/p+NQP/yHOcjTZQXygfkvHlU+Np2Z8Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696815;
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
	bh=Sae4IZgz4ZVrRsTG3P84BxfNGJywg9AugWkyNvdrKXg=;
	b=rJlWLx+ZT6UftQpRgD7yc5j0G7zxxA2tgBhiu7IKe4ZQGODPZ0O86HX3Rqn7kizCHNf+
	 dW2lanVo0cmaJbhte+N8iRCsn6fOmEkwyGEWPz2aKWXBtTYA7wHvlyuUwfYkX6THzNlDA
	 9D3rmjT/I3SGsP40oNc1FfQZCKkxCu7GmrsXVHAj02EMNK0QxhxGlhti65mOxB+whQ1zt
	 2aeKiEMz40/K+UL79QB6t2ivIejAVNeQ2ucNn8S6MDycxwssSVSlgd2x5H43/6+WguCH8
	 OJgWUucvirr2h48TzKAs2aBtZucRWsUJBb7P0BOiAvnddR+JPu0KjGMBF/zihpq4qYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=le5Y3+WT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.33
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013033.outbound.protection.outlook.com [40.107.162.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C645606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 02:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C645606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=le5Y3+WT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LE/Bgm7I0OJwS46HH0F36H5TOwI+LL82QpqL6ORUJ75wwAZ7oAvQ/4etp5iWgqYWaxII3ZBVlsk19+CdE3i8axf2ylvbpyYOluI32gDxTG1q5mr78MfiyaZAU1C9ZSRjoQ+/5qkEOtAMlwI58mgXI9+QCxotXSeIA5wnZU5XQqM1Ld9Mm1KoL9i6cPWX9gQG7sSpbRNEBmMFhsGdh7CvXIGqzCwro71swBLcvpLtezkprmnjRWH1L0kQiNzTbpUmrWbXwEZ/DDINzXi/QwpqfeewxGWC2aR/UcwYuYddz2ieVcs3hwmgZUNhJ9DFhNpoPzpneOFelGNWROot123jyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sae4IZgz4ZVrRsTG3P84BxfNGJywg9AugWkyNvdrKXg=;
 b=VNRY/3zaRDT3ilhQjUdUyjLiIaPb1Qgqwud9X5Bd2VA9sTo1l9HIVeg7Csqv7Jv75ajSEM59J25WXWLFQfvznLWA8lGl5zi72nY7w5SCoXam+EOnaveXrE6WG2XSx03eS58eMN9ngjut2vfNMzlHUU4CfSj750Yw1QtCoj1k4KsiCryzZHea5TvLkC6p/rPWTHRDI691gYiWd57kLjd9OIolavbnJQiyFU86uLksrXoqhOzdY/Oa834IIhuFiWrdVpqB/EvgNUy1YrzZlkLW/AKnuY/epafnNLtAFOTIx4eUYHZAu/5j/8WrqtYUdqb0FdUBv72T+1BByJY8K3U2TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sae4IZgz4ZVrRsTG3P84BxfNGJywg9AugWkyNvdrKXg=;
 b=le5Y3+WTqCdhO4GMTLVi9hhJAB/cwCixk1Y2W4HGhHe0uXWPOvkK+/zCxunyi3shCc4lEevCiiNgkLkV2NKVWHcIpPwqfYjjz4bPEp3aSG7kv/ZJ1shPgT6O9SB3f27vSZRukL9+vyUod172quKNx0GiMGpHzOFpuhSUBeVh8d378tgl2bsHjyPauGLkHIa09hqHCFoXiDd5xQ4ngaBAMu5rsXIsclELuG5xDdxF5YjoVcE2MuJuuT/jEDM1jC5yTfO+iqJvyg15Yvvu1liuVGz0GyayHeKEfOZO3J2C4jMLmoCn6i8IdwEmsadFzyirv0O9Xq1+9AClrXfM+bwrhg==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by DU2PR04MB8613.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 02:26:51 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 02:26:51 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Yaohan Li <shunsheng1218@gmail.com>
CC: Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard
 Cochran <richardcochran@gmail.com>, "imx@lists.linux.dev"
	<imx@lists.linux.dev>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
Subject: RE: [PATCH net v2 0/3] net: fec: ptp: guard disabled PTP clock with
 tmreg_lock and preserve reload_period
Thread-Topic: [PATCH net v2 0/3] net: fec: ptp: guard disabled PTP clock with
 tmreg_lock and preserve reload_period
Thread-Index: AQHdhkD99K8H6wR7mE6yRUG4hmrwK7dSaQrA
Date: Tue, 8 Dec 2026 02:26:51 +0000
Message-ID:
 <AS4PR04MB93382205EAF1D4E20C6470AD88562@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
In-Reply-To: <20261207114906.2893788-1-shunsheng1218@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|DU2PR04MB8613:EE_
x-ms-publictraffictype: Email
client-request-id: 9b089619-d95c-4a2b-8664-fc670c683c66
request-id: e4ee05a3-e095-427a-3f06-08df54d2b7cb
x-ms-office365-filtering-correlation-id: e4ee05a3-e095-427a-3f06-08df54d2b7cb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|376014|1800799024|7416014|23010399003|366016|11063799006|22082099003|18002099003|10067099003|56012099006|261028144727099003|261009223027099003|261026121527099003|261026140227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 f7BkBMB3LrMdV2bw+5QN/peNvFpm93mucgXzkIWXq6yOWe1EcAK10DALoVRhRtCVNWOKDX2G0FKL14wD5uJ4AHSawla0Wfz/g9TvoGNdPU78DyrI1FP+UjMQH4Lskt5JDygK/bgPa8r2qer2Ravlqgii9SDFbG9H44A2nmClOigA5SlG3jHf4fuVrsA19B/JJeSYyOoSmYrGjfR1TsPtQJ8EuIr+dGPr5rv0bfGSUlYRhj0huIwrXOHy8cIr1T8l9KFgYkUSETzgBB9Phl5gdlrMTF0EaCz19ZnX0VfTaBJ7Zt+S2qT/j6dDjB5Uhwy+by0+FE5dUBz/9fp2WdZqnzKT5pLiYyN1O9Wvq7FHLCF/RBuSqmHAmIDbNUQ8yY+F9dVUfxAIQjn1ERrWkxlKFfieKGcJIYZg61AoVKjgAf/1OEKC8KW/aE1XGhzHn6Oh43ZdSGBF/BfqYbz1DSx+br8udSWicoBu1BVhpSwptFZypmJ95bVfT/tBRQrBvkWON5fO2nmIqlA8X+XQiddvNcWKzZOsVRbFvC7p63mbhQP4OKepx71zBI6hZ0XhARkHRt425GHxwB6iUhVSH1/HJvTHjFW+4ouBcIiEoZtpz9b4NbBHUY4U45ObRksGDOtgjEEUG96KWeuUKBcDqqE3pDsqfEiaQdVVjutpQT1osZn5v3To8S6G0OxiPnsHB3Uq
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(7416014)(23010399003)(366016)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261026121527099003)(261026140227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?NKd1tsYdRDgW8osg7HAs0TtKegCFIQSwQ6F9AHBrrM3+LpN6Q/I34daNpz9T?=
 =?us-ascii?Q?bWBJgNqiX8zDprp4nQC2fxP/06j+z02/oiivkr163Mg7RTfQY5YDpvw1kIAE?=
 =?us-ascii?Q?m9vps6cj2jd+3Bk1zkGE0Zn6lu257ZZDL4r6NDSd5iK8/T2SFphNoUvfNera?=
 =?us-ascii?Q?EJ3fS5drBNvX9DlezkkncX4PFbjOYnX4+sH6Xpy0DwilJMgDIbggnMcmdJ2B?=
 =?us-ascii?Q?qRtrXNDjwKSeiWsxSK/CWs3rDsdmUHzB2ARgvCqgVXoFj3DP6W7NoyOnYfA4?=
 =?us-ascii?Q?jBggcq2GHQAVK1oZwzfg3IDUKEtsSNZkgAyHeoJN8V97NIVtrLLEwZMMJrWa?=
 =?us-ascii?Q?9yBgnaPACVl49gUm4G0gkF6dgGe0pUFp75EU0ViltiLlsrE7fkQCPjKkfvQb?=
 =?us-ascii?Q?AOmQRkOEiqhPmz635Y/AcSIBeHkogDneizsITC+TukvnKB9hbHBFibVOsvV5?=
 =?us-ascii?Q?vI842s9vmquEze7kXBLzKrFBnEcmSjC3rPLE0+6Km5EFi24+M/YuHQTS9BII?=
 =?us-ascii?Q?cVVKqtjzW8qmIaKu0RxXGqPzLBp9QxSrtjZB2Vzex2Pz/u2tCZTHlvwSCrjf?=
 =?us-ascii?Q?dEpz9tkYl4k/VHvaAT7N4H1tNCCBuugo+18aXsIc19ezkBOo5bvxvCTfxosK?=
 =?us-ascii?Q?4MRSWHt9l2+IiJM4dpcagt5giSbQsqow1A1PbeseTNoWjm3HK/BF0ffhPKfA?=
 =?us-ascii?Q?qONRCvViqbEifV5Ou2gYG4hU0cJ+Zemz5yV/9uacqy58WO45uxqL0HZo4jS3?=
 =?us-ascii?Q?Y8+Acg7P4ijTw1Sc3NoU2LqGXPnCFbpLStOOm5WAHFUqmmX1GuldJ2r26YdV?=
 =?us-ascii?Q?VE1gtVbIrx18Z/5W8BUC/1k6XbO39Ed1r4wumdSHtbVm+vm+8S/Y+AhrJlk4?=
 =?us-ascii?Q?/JIT7DlwP8Wr/8FL9rcKI8IxDC0TToy6C8vdHE/Eea54TkdESNr9PWo/ma3F?=
 =?us-ascii?Q?7l4DKeQTH9d7iq0YAUMeqWNwSPYxahEuQiGUhpkgQ9zhdEg8oFXVJYBR+hBx?=
 =?us-ascii?Q?5U/Bk6njLU1ipctTaIs0sYcldjNKXqJ29jsWgotUrbxMT2C3zMC+L8huJr+X?=
 =?us-ascii?Q?FTLo3UAtzUGINsTmpYhhn0S7zAY055Mf0a4o9ykgVLhAOCXzDIRLHY8CR/1i?=
 =?us-ascii?Q?5GOhsCZrqzt8ptjmDUG7EW177OlU6a/FlzWDzPx/BX8Y+eAjFkAGSYXsbW/X?=
 =?us-ascii?Q?U3jQqyPiQLLFSzTrMj8+tLzVaBiAtvPl1a1VDpNi8UPz+XTRKaNOnzJmCFBS?=
 =?us-ascii?Q?ZiNhXmYSAZ5GJOCnSY6NObBEAtpxO+RaBM9kcGaGMm6acI4Tqv3XN9LhVcUt?=
 =?us-ascii?Q?HCtMWkQezzSEp+qnMdFJKtHdJj20a5LMaZSrC9DX2KoBcd+Oq3Ter1gFxdQZ?=
 =?us-ascii?Q?hOuv1SYnatKI1fAjw+cNKv1dmMUQeqVu5UnzxkbesuFhaVXF7QCXAz+QRUyf?=
 =?us-ascii?Q?mgx+Z7vcBniXqr0QG/eT4FWwGiUyEHNMNfXd4EDusfr2IvkOViQ/ud9YU980?=
 =?us-ascii?Q?z17Qah3/JEFtVp8uZuuavz74/goJLqyiNTMItW0xpJcebT1pWMf6WipQ8JBf?=
 =?us-ascii?Q?E6zWS1dT1xSqbVDKynxuNRqwM02K6nh36v0xXc7zT5Av0VSSqxyAewtEqk/M?=
 =?us-ascii?Q?nbqaT1VAuKhOQoTTB3A/BbzQOJXsjrSbeElyvefwg1PM74l+o9yXZZNKFNm8?=
 =?us-ascii?Q?8i+vWBdBCUC5jQM6GLViD0+OanS0yiEA/TMIh7qBQr9JBEL8?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e4ee05a3-e095-427a-3f06-08df54d2b7cb
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 02:26:51.2897
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qisJAfpxlTRuPHsC4rF7wNtZ1WYBBJd282Wsx/+kUXRVB2nwmR3JmurxMQ/JgahEmIFgzYDK4YSZgWgc6BGU+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8613

> This series fixes missing fep->ptp_clk_on guards in the FEC PTP driver
> and preserves an active PEROUT reload_period when a competing PPS
> request is rejected.

Please do not repost a new version within 24 hours. See
https://elixir.bootlin.com/linux/v7.4-rc2/source/Documentation/process/main=
tainer-netdev.rst#L487
