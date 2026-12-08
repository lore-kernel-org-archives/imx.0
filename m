Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713392;
	b=FFm2wtJ4xpsF9UPpdkoUYG4LQ9TPHJbR1JGLVpVgqWWeq7wNRxE2z2sBuAaQBp4WcPbD
	 AdzKvlT5ntaCv6BjbxqN4XdJxWZajsXJmzST+LMfeqolPVHHCYFnnAXPfhygK2zwsuojJ
	 Ha4bMwjeq5dm1FAE4rshosLc8dIWbdRdrN6sMMhNgQJLcC9rUWh4c9WeFEKqsgTHVnOrX
	 QirL/IVAECg4qQ2cMvh1HWjFl4sECAz+KSwZ1XBl2Rq2T1D09iuSr5OAYuEBQHuekE/cp
	 F7xQfPh9CWIT8vrkJd6LcfWT6z1veOVNwSeZTQXSfglgZNZS6EtpkPTXY1nbjsKmBBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713392;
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
	bh=jYVdthnrFtGmzQUomWFZJIbYd4JvkP43zL5IXvBwAso=;
	b=v63sILilrmz0j2qwKYbJGQZWUoeK08tUtFaPQj9Fnp7+3aIjdcQNEC5/OaE5hzWdwIuu
	 w1BfivYPqUL3xPsbbziYb/lwkNwV59NQZ0tg5de4050QmM71+BYqWGoMOiY/OgUrIqPLO
	 Ok6ZVZOclXy7cdc5+GHrLVod6ElnXRNXiKvH5qXGSf5/EYV0clXxBBlE4saC7LYyDpo44
	 4RtiO7SZ8xqbukUdppTjfDzQe5lju30r63vuU3mgG5QmPPIeLqgBLWZsrl1gZRdYK8ZLj
	 W7Bh8IMq4Nu9fIv+Nr0F/0GlN0eqU21XGNtwWlMTDEDdbiY77vP8jkz2KEMBX5MSzDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hG0MPUyP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.19
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011019.outbound.protection.outlook.com [40.107.130.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECBC606A335
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 07:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EECBC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hG0MPUyP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SSk9ck5MHz4sxT9R0DdEqLJFxZy+LsVyzxYxQ6IrgqqZJGtFI0/zl1kVwSHl2twy51ytyaO7JYn4PLLu/o//F6WOfLeInIAb00WtVe1R9xqmdIYMe6SHkIqI9e0d/p/h9Z1XAEJ3YqiGTylGG+d9suLevMKz9lKOW4Shr07WKAOq1yAO9Bg7Qohj8AQUuxJFtVqbeC/KjuK0cob5wVMroSxqFFituS8kAcYnifmSLXL+ozOYlAr+24tqqfmSCagVKmF+Mt4DQx86Qfn+EuCGejsg0xKSl1eNjwnzdMj/3mMZ2477Bm2F3pGNcJ0lDNRO35zn82Cf9s9zGW4+1UrSNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jYVdthnrFtGmzQUomWFZJIbYd4JvkP43zL5IXvBwAso=;
 b=KLJJeEl2Ji/BuX2gHSJ1nmmqEGy2G3uTRDowBHnoV8bW+43wFe/5au7HnXaihh4bjHqXpu9JL7ucsRDTPqUyuELKq0lGUTbAxyJUfbFXer4fU8LFCALC/wEQwiZIHMG0apUbnMiEcUIJX8QozkYr92stf1VrzMiGZfKecsVvbNaKsgxQNAnDaIdGXVZV4biLXHS4NZQqNMUoFBH9agcAmAmrJkLrVuKNZKpBHPK1fZx0e1IoKAjmNCMXeKHP+A2dwTawhH0GzWIhd5pq2xgrUet3s5qr0PsGKJYH17SEzVPcwecfL9f1+8oacjdGWZRL/ROo60vH8UXjUet8GkIApQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jYVdthnrFtGmzQUomWFZJIbYd4JvkP43zL5IXvBwAso=;
 b=hG0MPUyPSaAat9h0t6GXWeoKll6Jg37w67kMSEMP3NMh7v3OsTvAKdQYO5gE8AnzIoJIB2SlmiOdoSEXEXGbmWyeZx+C206/BvyKxRYtPjKqY4JbpUzM5qHCpsjxWwIIkhlwwYZCeQK0TG5x3+zKnpBY+IoJkSIt58V7CqsJJLYYcSJfHhWd8740u7hz2k6wabkdMVlE1eVxZrAmJXgHjg1s0K0y3Zk3WESQ00VzPmkygsPhTVNapIatZvpdL5bRC2b0OL0uUo1TWVm5352yIyy98UPwgJxNdQulYDqhg5/TsxtOWJGkMn+N+dOEDip6A+E0R2aMkADsZx/Zi8WFBA==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by PA1PR04MB10628.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 07:03:01 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:03:01 +0000
From: Wei Fang <wei.fang@nxp.com>
To: "Clark Wang (OSS)" <xiaoning.wang@oss.nxp.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "Daniel Baluta
 (OSS)" <daniel.baluta@oss.nxp.com>, "frieder.schrempf@kontron.de"
	<frieder.schrempf@kontron.de>, Rob Herring <robh@kernel.org>
CC: Claudiu Manoil <claudiu.manoil@nxp.com>, Vladimir Oltean
	<vladimir.oltean@nxp.com>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Richard Cochran <richardcochran@gmail.com>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Clark Wang <xiaoning.wang@nxp.com>
Subject: RE: [PATCH net-next V3 5/7] net: enetc: look up VF ptp-timer from its
 PF device node
Thread-Topic: [PATCH net-next V3 5/7] net: enetc: look up VF ptp-timer from
 its PF device node
Thread-Index: AQHdhi1SB3q0HiJzlkKKpML9/4yO/LdSt8Ug
Date: Tue, 8 Dec 2026 07:03:01 +0000
Message-ID:
 <AS4PR04MB93385833C6032C4F961608A688562@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
 <20261207092735.3028324-6-xiaoning.wang@oss.nxp.com>
In-Reply-To: <20261207092735.3028324-6-xiaoning.wang@oss.nxp.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|PA1PR04MB10628:EE_
x-ms-publictraffictype: Email
client-request-id: aa2579cf-badd-41d6-aec7-2b18ea80241a
request-id: 948cfaad-aefc-417e-07ae-08df54f94c36
x-ms-office365-filtering-correlation-id: 948cfaad-aefc-417e-07ae-08df54f94c36
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|376014|7416014|22082099003|38070700021|10067099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|18002099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 tTglAF76TADBp+W1GMieTK7gRIhtmdMMqYzbFK1xfqPg67VG/Eu1TWsxf8PTlcyi4GL+Vo46C905GvzaF3x2HKqHbePOGPu29ES9c6EjuD71uOnzAaB+jag1YYrfe1Lf+vfMrNJ6d43lu4QSFKpVFnVqHUSCKLg7fVhffv3bkumx6NtVbtC1+bR5O26veCa7HfgLdBtcmEK1SQs9d9Xb7z05hTIUT4qZRKbwlF2YDzS8v4B+xScxdofFN+/WmKRt8JHXj5zt2rdlkZ9Atxr0ZZBYPa3u+5frEwp6v3K7AqP/kr2pQwsgtjT3wBb4XpQyFx5Jqb07RpSAGOHO9mUeCA9bHzERrv2QtLkach81Wm1nsy2VLm9MpFTLy6ycPgxywe1PivtUnFLQvIwEDBZ/Bs7VGvTf2j5zAmEcINgzInNyA890XXAOm0Fs8JPqKmEwvl2b4Kkmu2xH64Bvx1aIVxsVNcg/1vEiXhIPisRbdkn9TvlU10xe2yBs48DqZIQDgivJikaOCQ7dD/41Z4Mx5L0seEeJHRfpiLec1pbOmLGgUkYxf46SwnMz28l760MX18BfIoDmjEM5HirJAZPdDF469s+/Cl29xMYGBftLRr+eOIEip3lzJ1eP0m2p3AqJ+DlYbhmj7x3roBVIUKZyZKKV4OtxZ06qpOSrDx7KwAsFvYu2vC/bam3aK04DJDL+ibg/tG9CEB6428yN4hRmxie5i9rMpAx0GsmUGUo4aRs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(7416014)(22082099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?BASYnKr027/ih7kZOnpBgJtTC3XG/EvOpzZk7S9hPXnMZdbzSDxBodew4qIW?=
 =?us-ascii?Q?Fo/PrrrzbYkfWAE8ydqVW3ceOnbKtSsZXnzTFaKMrOYFmPujW6bDzbwWmPOE?=
 =?us-ascii?Q?n0oeDngbZ18NIMuT8W939l6ivQ9z1QTOPG8wOSCzq6h1Pls4p2F6V9Cc86JN?=
 =?us-ascii?Q?eixsndOIIzDAIJPmlJrPy4IPaRRz7ANJjXtR98pd0M4jZ2dYMYxo0N6O51Jy?=
 =?us-ascii?Q?0Io5A0MCV4oLXIBzdqnJ2b4FuXx4g5y8ffK5b0q/5Fru1tlTVsVrH9+chQSH?=
 =?us-ascii?Q?tzJDt/RrO0ddwx11Cv5eCubEIklOfR5R/c6saWF5ZZfwHxZ8qptgNKvuHfQS?=
 =?us-ascii?Q?EIIzVIEFFTm7fQfVHIJ1p0VvHEGCzcI08pkGKuYR6kkAGfTrhb/efGdcGREW?=
 =?us-ascii?Q?fNY2+GlM02xoKIM+m5GpoR95JnmUbpR+pyGVMPXMS4yW4YtCzQziMRX35T2m?=
 =?us-ascii?Q?eyBBcCcP43GfAB0clQ2xV0XjM7fgqUjCUHhgBNwV0xOPHEq1dg0DIrSk9ZP6?=
 =?us-ascii?Q?5oed8JkcRrQxPZdWqLZGauhwvoTvC4IbiKdhOCR40PbRZ7BRa7hbTkNvZuR2?=
 =?us-ascii?Q?r0EcOgblp+3raoEJCHLr+stNDk6x83NRE9wSOTUsQZbxHPoi5YTZX2gaV++X?=
 =?us-ascii?Q?x0Vg/4LEEk5IXkbuaY4DE3gQI/B2U310dp0Zgl8/f5K8JmwCzfMzGgSQABG+?=
 =?us-ascii?Q?H/U43BYX0q6jn9Lkxr18NNt8QQfVHrZVzlg9xGCVb5Mc7wuHVrFJVmbIB8Xf?=
 =?us-ascii?Q?hc886YvjPlcjqUV0GrNkkPy8AoZZbYZX40VeZd1giEV5jJwd0HkSPLZuWm7Z?=
 =?us-ascii?Q?kt/2AZwcWNRGueNLDheMAFXgZ/DbYN2H5jW0kV+4e3QbQkcUVmHagZaDYWgA?=
 =?us-ascii?Q?pykTKTUc5dSrv/xfZbCmDhgHSODWurXGj6IwCAyreUAXW2NCuyE0KuGJmzKD?=
 =?us-ascii?Q?hV/ADV06j6yFVBLwtMUlynGHhd+hajWxYVXhO0BFsqAAz9DpSqte8bm/StIg?=
 =?us-ascii?Q?uk7l5BBlwE9tRU4HXVDX5N85dLIiqKMot3kaWddg1UUpdnKQeHkI0TEPCt3/?=
 =?us-ascii?Q?JuHje4tS82fByJzPeoeQGmwDj/6DBVKn2F+tcRaWz32jM1WeaGGYDPb9ptMW?=
 =?us-ascii?Q?AXiKJrjXZJYU3CNlcYB7zb6bD42WruuVMXDCNXJAIYTFtMGqFYXWeW7KxdLi?=
 =?us-ascii?Q?D25NjUDOSnDoq6N60YOylfyFEAXrkC/tshWG0NUbZYDkIImwTQ3gppY0Z7Wu?=
 =?us-ascii?Q?2gYhPSX3rUG+Mxrj9gj5BdmrfhZr0yiAMLF5gSFXdrPVvDVJmbECmwB8IIat?=
 =?us-ascii?Q?wEQqCIJ/Ic4adAXk/TIOlFlcgtEtc9enOVGeHQqXY4DbqjJuDz2Bk/oCf+h/?=
 =?us-ascii?Q?OQQ9qeAn7SCXgK94CCa9j+dH5esy0lB0hbVNVgbdathZeiycqR9DMByHbjLS?=
 =?us-ascii?Q?SCZWacJQjBSQdsnivy6YLEaOBA08Va4hWd4S2EOd23GYsSVY2FKvEfk7Qkur?=
 =?us-ascii?Q?A8ECrPMYITXkIVRcd5RMG2c5x4CS3TWle6qet/FhDRnHwSY08eBWEgxQo7lv?=
 =?us-ascii?Q?cHhNwU8RnS+C5msDIrO0hwd9X9dOZmy2nlas0DG32+q6c60rm7LUt9Jf//UH?=
 =?us-ascii?Q?/87GXXdhj4I7AJVVm8BQXtCP5wlFSDU55mTUwJDPMTnM+7WiBUh6RlWnMyt2?=
 =?us-ascii?Q?hgiAY4niT6DeAHms2c8EK/1U+YDt8N5CckkcUqn6it6XcqIr?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 948cfaad-aefc-417e-07ae-08df54f94c36
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:03:01.1889
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Xph3aBA0ddkrNuWe/8SfSpo+p97gojVvCzdVWgZdQUwE2VsWNVffJTLQ/hokzGtQ6rCXPT7nuNKGVMIJq2ALAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10628

> ENETC VFs do not have their own DT nodes, so enetc_get_phc_index()
> currently skips the 'ptp-timer' phandle lookup for VFs and always falls
> back to enetc_get_phc_index_by_pdev(), which only searches the VF's own
> PCI domain and bus.
>=20
> On platforms where a PF with VFs uses a shared PTP timer on a different
> PCI domain/bus via the 'ptp-timer' property (such as ENETC 1 on i.MX952),
> this causes the VF to fail to find the PHC and fall back to software TX
> timestamping.
>=20
> Use pci_physfn() to obtain the PF's device_node so VFs inherit the
> 'ptp-timer' phandle configured on their PF before falling back to the
> PCI bus lookup.
>=20
> Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
> ---
>  drivers/net/ethernet/freescale/enetc/enetc_ethtool.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> index 7965dfd06f5f..dd0654683b09 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> @@ -1168,7 +1168,8 @@ static int enetc_get_phc_index_by_pdev(struct
> enetc_si *si)
>=20
>  static int enetc_get_phc_index(struct enetc_si *si)
>  {
> -	struct device_node *np =3D si->pdev->dev.of_node;
> +	struct pci_dev *pdev =3D pci_physfn(si->pdev);
> +	struct device_node *np =3D pdev->dev.of_node;
>  	struct device_node *timer_np;
>  	int phc_index;
>=20
> --
> 2.43.0

Reviewed-by: Wei Fang <wei.fang@nxp.com>


