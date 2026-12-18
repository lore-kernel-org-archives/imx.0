Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585290;
	b=FzUFrFDG42UXJhUEVqTaG0mPl9DhBzGGJfyyzH+UKjjXrcQ/PLxYm06Hfa88whGHnHAg
	 sBXwEqSHiFcHVUOCBryR4Ho4ZcR+KC3OW7z7R1DgVdQYKGHzsDLDBdOVEbQ7ANBx2L/rD
	 Aoi3BFJPJ3F6g9m2MTObpJpWFCDB/qxXeiTxMCjageqTbJEN7G5hh7rWyzmgW8s3YW7b+
	 FXGEnUjDOXSrb7dQM4z7eHZ0FZ6ZWF7eMOY/ZrO0fMYhp0+CXWsTxf1GhnkMtu0oEZH5q
	 D45t7A/FumxBZb7eV3taurf4BVR1g1w2HPO9WFAqgg6ZRX0Njc5QVLKdHBa4Mr3OK0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585290;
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
	bh=0h0ydQPZLFxHH7HwcOAUfCW9oaI8sQLyPSAoR46LWcI=;
	b=uLYndak7iGppaWdW8HRpRFE/0a+3VTzmCnpA6GzrxDFgFkXT6Zyz8hzq6ZtMwZgIK7nh
	 dWHS/FrAKgEqet9m6r0mWoEppYGIQdfCXMZrZcTOuf+UkwHsjW45nkEiQfUjrGcSaRR/f
	 bUo4440So21kyg00LsOQxnmgnd7UiEZpBhHPhUYydqnfcM+cdW1uZoG5AC1fInXwXryWC
	 /XdN0XQDmq0xIeT3WwQJI01EkskmqfmhOQfgqJucvFvRhZSRloriKPpIarAUmNZD5LqAT
	 r7LAxtYMKozUomu/a0H6o1E48CpeNHt+bnLMlCjG4RK2WgMOYyeI6ANNHBmslc4GE5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=E7l5NNVz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.7
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012007.outbound.protection.outlook.com [52.101.66.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797C4606A332
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 09:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 797C4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=E7l5NNVz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wdQ0wWlZ65ZdL0RoInWqG61A7qs1l1rN8A6aOj8qZVlnyGZbA7hF4DMJ0kSmegAeq4vbxUMq1NCY4/M42AC34/TD4e59VZG41EXQoMBBgDKgijmNybi4Y43xbpADDJ3fWuLUSybifAfK77ED03G7Iwc16DXocE+crQoXmKs098eIt/lGikQWSbCJ3/ILdfq4IVaEq+ONeHKkM0LA3cVEUI4IAJ5S6Ju4JE/PvUNMnvBBOmLvJ/5UWm1aPqnJJBmGvJPZ+dg51EU07Oi30STwPtr1aGGm58tJlW46XU8z2I09YkLgBI736dAscnmyg3CFZ10DJuYTnLoCcvh5WJ9Bsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0h0ydQPZLFxHH7HwcOAUfCW9oaI8sQLyPSAoR46LWcI=;
 b=T9WEwPsDBO2BBNrTKueAEitdV0s8UW5HxrzYaWHO82z1Eb6taBe7YWfJuek4GYk9M88/4+N2BONJ+TynCEiMIe1SFDUNCoLpvpiIlIACieQnXzJpxz5gJhC3ZWFqZU/wpCWKoxrHe7sfNTMH6E8VTZukaopAsOTbDqWycVfWgdvAbG6JP3TQEB/WG7RN2isSWaZ+HjaFwYI0dizM/jnGBFQlYi2kV9+05JTa6qjYuxvvI18D5vDdEG5XzKXZ/u57703ZCS2Ky4arGXa4940D+SyAuFYTbakcOZboVu0o23s65N167TSESXO3dRXlbVeL4sjNMEvQT6Le1yM1duTRLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0h0ydQPZLFxHH7HwcOAUfCW9oaI8sQLyPSAoR46LWcI=;
 b=E7l5NNVzi+fXAH9krwJ1sbgGmlNXwbc59BOUb44daGnd01QEhedL7XD7/nTjO0yV6XvZBos8PXt/V5lEcAp9umd1Hk5raNa/5LoJG3xFW3LWDtfX9ZHfmE+O1mDSshSK4NDkgh+a4fT1RvYOYV7rokHN0uvy8JFh5ixSNjcGHPy7G7dVMFaec8/BvTPz0Y5gc+vrK2AjiFstqPN84RnYgbCE59g8EiG1QdPC7eG14seo62zHmeGvgPsGjz/mUpJToFzFKFo3dojDCKr0Ggps9ODqWI732ZIqrZdueJ8NlGYreMO8H8f4pOgrzbU9LMp7Q0dUOxcnZ5cHcHArvVPCCg==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by AMZPR04MB341710.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 09:14:46 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 09:14:46 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Yaohan Li <shunsheng1218@gmail.com>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li
	<frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran
	<richardcochran@gmail.com>
Subject: RE: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Topic: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Index: AQHdjFFFKlGt7PbA/0q2mGR9VSH4z7dienbQ
Date: Fri, 18 Dec 2026 09:14:46 +0000
Message-ID:
 <AS4PR04MB9338C478CB31467ECF2BA42D885C2@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
 <20261215050030.1809001-3-shunsheng1218@gmail.com>
In-Reply-To: <20261215050030.1809001-3-shunsheng1218@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|AMZPR04MB341710:EE_
x-ms-publictraffictype: Email
client-request-id: c50fdd5e-d10a-43d5-bfa4-42d78bc1296b
request-id: 356e1cf6-9f15-4192-eb3f-08df5ce75c3e
x-ms-office365-filtering-correlation-id: 356e1cf6-9f15-4192-eb3f-08df5ce75c3e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|366016|23010399003|376014|7416014|1800799024|56012099006|4143699003|11063799006|261009220027099003|261009223327099003|261009223027099003|261009221227099003|261009221727099003|3023799007|38070700021|22082099003|18002099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 MQzCl6Rd8DU9/hjiY5T8ZNn0na+VFcjFo3DKFOevyZWgK1k89yU9PpxmHRrSaTJnlJEb1skDNEBfJY59EwF8tnfmPFEKuoiCKiWGmUOlP5rMKl6pEwwGVmnXnHbxB5lIYdkLqp540gMGntefS6GFIAfa0bxzhYvWr+wLzDd3cUwHqbZwDYUutfLXDD+Sr4SdbsvVwvZC4txELq285D0Dg06eNpVn5UIELt73gUv0XICAVUs7h7V3hba05BCs3jqPMRkhuxmX6yMwhIX1by7QydKmGb4Y9vubv7PbNOyE5QsHJF9hUEB2os323/l0K11hWuVI5tGfJJI0bZGcul/4Ov+nOk/Ztu9c5Wjm0rcnwbG7HNssp2oGXZG42HHLkkwlSzrpBQsaDX/aKYhN2ds0xBThsRRyY0PrR+JscXoQvBoOhm8Sx6uFz1bptlERJCVqz1qCEDGBSb7PCILmBPJQ6R3hQlHbWYgiddeXNlK7lX99Qu0JVGeoDSGKXgxH7rl4klETU1OjRARRGWudun0JsodaVuDgH3dvx+RAmzAPqQUEOMw+dAtiGN3nN4rPMKK2UH9sd1GwrG80LKvd3anJiUmtH8jMl5xfWJBvBbC0/BFWhRKUJTGXWdNxmk7PERaoFMqohuJVHJJvDEn6wCyligrJB7INqWHVVf5wGDOhA+NpVnz0m4QDPsorIHhAMnpBJgfETbaUPDYVtCzW5ZjxxDnbZzvkrvTcVzF84I7amM0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(376014)(7416014)(1800799024)(56012099006)(4143699003)(11063799006)(261009220027099003)(261009223327099003)(261009223027099003)(261009221227099003)(261009221727099003)(3023799007)(38070700021)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?5NKdxyvsUiPidyLmblkF0Awf93SKuxSg1zxDLbHbTo1VPk4aXD5XVgNxxfmW?=
 =?us-ascii?Q?DRTQGrWaKYMNeBA5iy40keGy+GOmxAgJtCfZeYO9wsmBa/6cgIZuZkRbGo+m?=
 =?us-ascii?Q?r8pwTJc2vY52KJlIdx+9DSHThMdVx0BjJT6iisqd0OvTb9bcbypSIcFG+nwZ?=
 =?us-ascii?Q?RtScnTInSPmimle4VZQ4m21lW8AEw8Okt51CBbW5L8Z82Yj5zEWmcc/YvN8J?=
 =?us-ascii?Q?MxgnJyn6eNci69l4B+uj8Uu14v6dZn/lQeIDJJ2IpueZSIeveu0pzsxhsw1L?=
 =?us-ascii?Q?1tY8MqKFpB+r8JP3b2hpqekBiigphSg0OPpcNFYI+YLWHQTKowrhnOOUK6oW?=
 =?us-ascii?Q?WS2Psl3gI9ziis/kiEe4n5hndkWzM2myxlVS5BXWo8yM1wD5nYzC9lYIiv14?=
 =?us-ascii?Q?IoUiM0uLt2aJPBapt9IvG9JTMB9bf5JIcYBBB5wauXC9K6nyGWWayIFvAh/j?=
 =?us-ascii?Q?bo0fUFqBReYmwdG96VFJtp89g4H2g2wfF7XkZZX7K+1FaSnw/r95neT3XLZg?=
 =?us-ascii?Q?EFCSLxeWMzfU1nM7GFv7sX3xoBW3l3VrWkIxDojT4eVCyYQqFiom6ZUXp85t?=
 =?us-ascii?Q?YpL6pqeqroRdJJV+tRi9VvfqUlfWRzwpviAO+efHvK51RKy8ier9BXNsPpHX?=
 =?us-ascii?Q?RCoiQ8DhbzzyKg4CE5qbgxjAGx/k65tsFAc9f7QCbT9Sfs2sUaoOTghcaols?=
 =?us-ascii?Q?gUCSXF/XP/X4AHcU/KKokpx4nRvBkqxgCzu6MurUbM9RhexABJl5X82Fy4JI?=
 =?us-ascii?Q?9rOqWfOzqGHFAmkZOGmu2F/ndzop5HwZ5x/0oUMprQAxW976iWG/N6px/htH?=
 =?us-ascii?Q?q04EL48ww1AiCcC2L2bHPxkNHbFyaYtCTwKShv8W/6gD4lTiS32om3ZAxJ/H?=
 =?us-ascii?Q?oe5G+VBHzgcR0rvF0eyl9xaJ4YU58md7o09S8QzEEWkXrwmFnHy1map4x60v?=
 =?us-ascii?Q?ka7wLSO875K7ixVP5L+p5n5FFdtLrbkpNX34pcyDEXNPZGxS/bR6iRtGLvpZ?=
 =?us-ascii?Q?N+Y3929G6FDECJFi+pk6tK2R1lKgyWh02GKtu7ZCd70ZtySijPkEJ+GX+BiV?=
 =?us-ascii?Q?b+/HKcKTHdJHm86T4IpmFwY6+wJMwP11MeWthMaUr0J9C9AKzLvO3LgSlAwD?=
 =?us-ascii?Q?2GODMMhvsFw8HZ1w+Jwd5zf2s5QvMry/UTAxYaskPmVujmdQwbCHiz1lMbCw?=
 =?us-ascii?Q?HmnH2cpNtt6AquOYwTci5gRRmwNHfWLtdRAiFWNlTF8O+Rhxkmk0et1pDE1T?=
 =?us-ascii?Q?mmqemv9TZCI8GlLw50y79oDZpmjB0Oz2Ej4Bmhnk2+fZtNAVT50LrgHR7VXW?=
 =?us-ascii?Q?tqD7u1XeOFeCJ5e27JDDW/cbOlhN1H0GZQNU5v5K3hczOP7WR39B+5vRzZm4?=
 =?us-ascii?Q?10Xu9fo+ms9/Js9VM1C/T11Q9ikC36syyvpAbP+/K6yTGN9xlSbAEiOQyxd5?=
 =?us-ascii?Q?l3OCwKKcztPQtWqwjILpagI6Y+MnSRFVfGsxWPB0YHkXBCfKzwBz943sZ/B/?=
 =?us-ascii?Q?oIJKQOAzFTy54xYO8453B6C2DwtTstpYlSmeWj3EYlFryGYbOgCwIjXRQnHp?=
 =?us-ascii?Q?u3yQfFGwt0bg62J2gIyjPsfe31S7R6zbcDem7r9C/z2wnf0amE+xdSgPRIn4?=
 =?us-ascii?Q?acp8JPk1Oh4G5QkwsNazMf3/s97A2h1pMWbG5OS1D7Br5qvRbMTk2l9Mp5AW?=
 =?us-ascii?Q?JIfpmGJI5NjfifVwMuFBI3R61JKBNjwFVLLu4UP2J+A+ipgQ?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 356e1cf6-9f15-4192-eb3f-08df5ce75c3e
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 09:14:46.4187
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ecLJZRM20mQVe4Gs89rk4wD4A8XRvQ+tp40qxKirPDIJ+wYEpqUrFXBJ4F4B9hAIHDEcH86G6t+2wgP7XkHs5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMZPR04MB341710

> +static void fec_ptp_disarm_tcsr(struct fec_enet_private *fep, uint chann=
el)
> +{
> +	u32 val;
> +
> +	do {
> +		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(channel));
> +		val =3D readl(fep->hwp + FEC_TCSR(channel));
> +	} while (val & (FEC_T_TF_MASK | FEC_T_TIE_MASK |
> FEC_T_TMODE_MASK));

Only need to check FEC_T_TMODE_MASK to ensure the Timer channel is
disabled. Writing to the FEC_T_TIE bit should take effect immediately.
For this reg, only TMODE needs a few cycles to be updated.

> +}
> +
>  /**
>   * fec_ptp_enable_pps
>   * @fep: the fec_enet_private structure handle
> @@ -128,6 +138,15 @@ static int fec_ptp_enable_pps(struct
> fec_enet_private *fep, uint enable)
>=20
>  	spin_lock_irqsave(&fep->tmreg_lock, flags);
>=20
> +	if (!fep->ptp_clk_on || (enable && !fep->ptp_present)) {
> +		if (!enable) {
> +			fep->pps_enable =3D 0;
> +			fep->ptp_saved_state.pps_enable =3D 0;
> +		}
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return enable ? -EOPNOTSUPP : 0;
> +	}
> +
>  	if (fep->perout_enable) {
>  		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
>  		dev_err(&fep->pdev->dev, "PEROUT is running");
> @@ -235,6 +254,12 @@ static int fec_ptp_pps_perout(struct
> fec_enet_private *fep)
>=20
>  	spin_lock_irqsave(&fep->tmreg_lock, flags);
>=20
> +	if (!fep->ptp_clk_on || !fep->perout_enable) {

Is this correct? Should it be "fep-> pps_enable "?

> +		fep->perout_enable =3D false;
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return -EOPNOTSUPP;
> +	}
> +
>  	/* Update time counter */
>  	timecounter_read(&fep->tc);
>=20
> @@ -396,6 +421,10 @@ static int fec_ptp_adjfine(struct ptp_clock_info *pt=
p,
> long scaled_ppm)
>  		corr_ns =3D fep->ptp_inc + corr_inc;
>=20
>  	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	if (!fep->ptp_clk_on) {
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return -EINVAL;
> +	}
>=20
>  	tmp =3D readl(fep->hwp + FEC_ATIME_INC) & FEC_T_INC_MASK;
>  	tmp |=3D corr_ns << FEC_T_INC_CORR_OFFSET;
> @@ -502,8 +531,11 @@ static int fec_ptp_pps_disable(struct
> fec_enet_private *fep, uint channel)
>  	hrtimer_cancel(&fep->perout_timer);
>=20
>  	spin_lock_irqsave(&fep->tmreg_lock, flags);
> -	fep->perout_enable =3D false;
> -	writel(0, fep->hwp + FEC_TCSR(channel));
> +	if (fep->perout_enable) {
> +		fep->perout_enable =3D false;
> +		if (fep->ptp_clk_on)
> +			writel(0, fep->hwp + FEC_TCSR(channel));
> +	}
>  	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
>=20
>  	return 0;
> @@ -562,7 +594,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
>  			perout_stime =3D timespec64_to_ns(&start_time);
>=20
>  			spin_lock_irqsave(&fep->tmreg_lock, flags);
> -			if (!fep->ptp_clk_on) {
> +			if (!fep->ptp_clk_on || !fep->ptp_present) {
>  				dev_err(&fep->pdev->dev, "Error: PTP clock is
> closed!\n");
>  				ret =3D -EOPNOTSUPP;
>  				goto unlock;
> @@ -596,12 +628,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp=
,
>  			fep->perout_stime =3D perout_stime;
>  			fep->perout_enable =3D true;
>=20
> -unlock:
> -			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> -
> -			if (ret)
> -				return ret;
> -
>  			/* Because the timer counter of FEC only has 31-bits,
> correspondingly,
>  			 * the time comparison register FEC_TCCR also only
> low 31 bits can be
>  			 * set. If the start time of pps signal exceeds current
> time more than
> @@ -611,9 +637,16 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp=
,
>  			if (delta > FEC_PTP_MAX_NSEC_COUNTER) {
>  				timeout =3D ns_to_ktime(delta -
> NSEC_PER_SEC);
>  				hrtimer_start(&fep->perout_timer, timeout,
> HRTIMER_MODE_REL);
> -			} else {
> -				return fec_ptp_pps_perout(fep);
>  			}
> +
> +unlock:
> +			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +
> +			if (ret)
> +				return ret;
> +
> +			if (delta <=3D FEC_PTP_MAX_NSEC_COUNTER)
> +				return fec_ptp_pps_perout(fep);
>  		} else {
>  			fec_ptp_pps_disable(fep, fep->pps_channel);
>  		}
> @@ -687,9 +720,15 @@ static irqreturn_t fec_pps_interrupt(int irq, void
> *dev_id)
>  {
>  	struct net_device *ndev =3D dev_id;
>  	struct fec_enet_private *fep =3D netdev_priv(ndev);
> -	u32 val;
>  	u8 channel =3D fep->pps_channel;
>  	struct ptp_clock_event event;
> +	irqreturn_t ret =3D IRQ_NONE;
> +	bool pps_enable =3D false;
> +	u32 val;
> +
> +	spin_lock(&fep->tmreg_lock);
> +	if (!fep->ptp_clk_on)
> +		goto unlock;
>=20
>  	val =3D readl(fep->hwp + FEC_TCSR(channel));
>  	if (val & FEC_T_TF_MASK) {
> @@ -704,16 +743,19 @@ static irqreturn_t fec_pps_interrupt(int irq, void
> *dev_id)
>  		/* Update the counter; */
>  		fep->next_counter =3D (fep->next_counter + fep-
> >reload_period) &
>  				fep->cc.mask;
> +		pps_enable =3D fep->pps_enable;
> +		ret =3D IRQ_HANDLED;
> +	}
>=20
> -		if (fep->pps_enable) {
> -			event.type =3D PTP_CLOCK_PPS;
> -			ptp_clock_event(fep->ptp_clock, &event);
> -		}
> +unlock:
> +	spin_unlock(&fep->tmreg_lock);
>=20
> -		return IRQ_HANDLED;
> +	if (pps_enable) {
> +		event.type =3D PTP_CLOCK_PPS;
> +		ptp_clock_event(fep->ptp_clock, &event);
>  	}
>=20
> -	return IRQ_NONE;
> +	return ret;
>  }
>=20
>  /**
> @@ -733,6 +775,7 @@ int fec_ptp_init(struct platform_device *pdev, int
> irq_idx)
>  	struct net_device *ndev =3D platform_get_drvdata(pdev);
>  	struct fec_enet_private *fep =3D netdev_priv(ndev);
>  	struct device_node *np =3D fep->pdev->dev.of_node;
> +	unsigned long flags;
>  	int irq;
>  	int ret;
>=20
> @@ -784,10 +827,17 @@ int fec_ptp_init(struct platform_device *pdev, int
> irq_idx)
>  			return ret;
>  	}
>=20
> +	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	fep->ptp_present =3D true;
> +	spin_unlock_irqrestore(&fep->tmreg_lock, flags);

fec_ptp_init() is only called in fec_probe(), at this point, there are
no concurrency issues. Using spin_lock is pointless here.

In addition, I do not understand why introduce a new flag ptp_present
here. It seems to be unnecessary. This flag is only set to false when
ptp_clock_register() fails or when the driver is removed.

> +
>  	fep->ptp_clock =3D ptp_clock_register(&fep->ptp_caps, &pdev->dev);
>  	if (IS_ERR(fep->ptp_clock)) {
>  		ret =3D PTR_ERR(fep->ptp_clock);
>  		fep->ptp_clock =3D NULL;
> +		spin_lock_irqsave(&fep->tmreg_lock, flags);
> +		fep->ptp_present =3D false;
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
>  		dev_err(&pdev->dev, "ptp_clock_register failed\n");
>  		return ret;
>  	}
> @@ -847,16 +897,50 @@ void fec_ptp_restore_state(struct fec_enet_private
> *fep)
>  	}
>  }
>=20
> +void fec_ptp_clock_off(struct fec_enet_private *fep)
> +{
> +	bool cancel_timer =3D false;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	if (fep->ptp_clk_on && fep->ptp_present) {
> +		/* Disarm compare output and clear pending TF before gating
> +		 * clk_ptp.  Keep pps_enable intact for reopen/resume, while
> +		 * clearing perout_enable below.
> +		 */
> +		fec_ptp_disarm_tcsr(fep, fep->pps_channel);
> +		cancel_timer =3D true;
> +	}
> +	fep->perout_enable =3D false;
> +	fep->ptp_clk_on =3D false;
> +	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +
> +	if (cancel_timer)
> +		hrtimer_cancel(&fep->perout_timer);
> +}
> +
>  void fec_ptp_stop(struct platform_device *pdev)
>  {
>  	struct net_device *ndev =3D platform_get_drvdata(pdev);
>  	struct fec_enet_private *fep =3D netdev_priv(ndev);
> +	unsigned long flags;
>=20
> +	cancel_delayed_work_sync(&fep->time_keep);
> +	fec_ptp_pps_disable(fep, fep->pps_channel);
>  	if (fep->pps_enable)
>  		fec_ptp_enable_pps(fep, 0);
>=20
> -	cancel_delayed_work_sync(&fep->time_keep);
> -	hrtimer_cancel(&fep->perout_timer);
>  	if (fep->ptp_clock)
>  		ptp_clock_unregister(fep->ptp_clock);

From below
> +
> +	hrtimer_cancel(&fep->perout_timer);
> +
> +	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	fep->ptp_present =3D false;
> +	fep->perout_enable =3D false;
> +	fep->pps_enable =3D 0;
> +	fep->ptp_saved_state.pps_enable =3D 0;
> +	if (fep->ptp_clk_on)
> +		fec_ptp_disarm_tcsr(fep, fep->pps_channel);
> +	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
>  }

to here, I think this code block could be removed.

> --
> 2.34.1
>=20

