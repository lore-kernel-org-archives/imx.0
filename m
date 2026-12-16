Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797404044;
	b=M4AKfDoUFK1FU20wW3Byz5eg3bTfA2j2r/DQ5LuUeJMUBRBrMvNfurFTYYfiX/zUtT/h
	 gzhp9OOtTAUph0x25NJh+fo4XbNlSilNb1zjCif+lZh0/kaFFAMsw49ll3kw/KEx79i6N
	 +miaSE0T83rxkOEKFrd9PYgcpbdE+PrnB46JxA+BWF6b3mGbLtYXMPrTlMyvK55xwZtA3
	 oWf6cBXzx0S/v2jqV3mukS+/ZU2xPLEDdZZ3vLAzxJ6lgrXSjRvcfqSzm7Gl4a/kQ5lTt
	 HfB1qqECT/66yPRChwsj1WwGc3NzN4cqH46qjKPd/8ITgGxwvfDStXnRf7UagDRYvtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404044;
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
	bh=ZuMvqMzT22MS2G8LPUhHGoJoRe23Nn9yVG03YM9WIxw=;
	b=lK7vIXAnNthK+YgZBJS3K430soIS3wRX2afgj3oiJ30eXDfl9MqPlWR+xZ2hSkkhEAJ2
	 IYaKmnJA/N4LUaVvsKJd9SRG8GShUwC86Zl8e6s8vGmzwLullUkU5ZAGNFdfJTA2fFD4m
	 wYm/CFK+qHWUyD2xw1UHCeQu2gE0LnHKopP9YYwXz8J/N6mqswlMk7IPniSb1rTIpN9R6
	 KQCzX/pKCobsAiAf2K+6lIBxwmnQ3Uoh9NPCQq7QeQhkEkPO5ZYOnDi6GxuvSdjWHdBWl
	 hLgbnai/gU2y4WfBKCnAhZ0y6Ss6P62UhS7G7Ieew+EavQZWGTYH9eeLOwnimWQd75g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=ATmu0lDG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.23
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013023.outbound.protection.outlook.com [52.101.83.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67C2606A321
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 06:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A67C2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=ATmu0lDG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A7/UIusG4WBHXQFiWM5Z8xQVlHxedtHVh/1f9sUThUDiGnf7Nw5G3lrDibfwbRZ50dehOZRJvYWoFNGqAstO9tPy8hO6pVDvZv0d+ak+jc7Nh7L2X6V2v4ZyUP3FkDeyFZMv5suzCmJDRXfRzbd7WhwITbVnezZvuufIR3vuLO5yMus+CyeK1OXA1QR/Omdtem48ywqDs/4ELbSeieeqlstN09uM50Rq6KrM+aaIuW1dC9jTznm0KoelxvTm1D2OP4Hl8/7jKr2epfkyLV3Nowm/t8tyFDT8Lex91jYw35jLpbdGM5k+QFvlvdPSSCVuXWdIZYFYZ9+nhPY6JCZ8Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZuMvqMzT22MS2G8LPUhHGoJoRe23Nn9yVG03YM9WIxw=;
 b=dgMDoKT8lyXlGi6qokW37W+8yfX3eMY8HGEv2z/nWtGmQ6duoLZ6QvZanRVKraCqrFnyQqiprhmBaRTUsoHl/hmFzFYPQXlVTbiXb67BqMUVc6VdHrzQDTTrA3xXBneMw13oqxAHeX+4veT0pnqZAIba5vlqoHiVF4QWfoslvJyxesI+usllua9OqKr1wQOHyKi28O74uK7lvBd77op1y3SMQZUu0Dmso3XyeQNbXv1XbnJ7rXt/B6VjwJl82wtjpd/peLAtA4ezS6yhT6xpCzSgDnlqSBvMjMO1soHdSgjKUZR89u3RyMFquz9sZCdjGoYsaAQ5Qms1MD5aQYqZQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZuMvqMzT22MS2G8LPUhHGoJoRe23Nn9yVG03YM9WIxw=;
 b=ATmu0lDGehcwQW0c4Xv7bT3iV9fyNxN9G8g0j76yKJs/rW3VIWvv0J8TGfGpvDoCGzAWR4j4YXiWV8UoITB3iOe4djiazWC0iNrcigdD1ItLXDH5PFaMH6wcUURYMO6kjB9U9PMdt1i5MDQvkdvyqsQ6VEhyBQ4LVildJeegmbiuV3pApp1IKLpfZMca+abtZ0skwqdhhNPMHRBrQQ1Omp9jttB56dep0HqHF/6aa7qoBVeZv3QWQ36HKr98QmjEBJn57i7ftAG/JfgEg9d5s/7Gv2jH9vIp1gf/JlDzN4FzxeiDHNz3urodqEK+DTS/FX4JKRlHsGnK9cb1sfZLAQ==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by AM5PR04MB197544.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 06:54:00 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 06:54:00 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Yaohan Li <shunsheng1218@gmail.com>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li
	<frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran
	<richardcochran@gmail.com>
Subject: RE: [PATCH net v4 1/3] net: fec: ptp: replace ptp_clk_mutex with
 tmreg_lock
Thread-Topic: [PATCH net v4 1/3] net: fec: ptp: replace ptp_clk_mutex with
 tmreg_lock
Thread-Index: AQHdjFE/mJ6A825Sh0Sfol/WLUQlKrdfO4qA
Date: Wed, 16 Dec 2026 06:54:00 +0000
Message-ID:
 <AS4PR04MB9338A53C88295E24F200CF4F885E2@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
 <20261215050030.1809001-2-shunsheng1218@gmail.com>
In-Reply-To: <20261215050030.1809001-2-shunsheng1218@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|AM5PR04MB197544:EE_
x-ms-publictraffictype: Email
client-request-id: 318f988c-0dbd-4609-8e88-62651438ea8d
request-id: 081c909f-89a3-4f16-904b-08df5b415d29
x-ms-office365-filtering-correlation-id: 081c909f-89a3-4f16-904b-08df5b415d29
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|23010399003|1800799024|366016|19092799006|376014|18002099003|22082099003|38070700021|10067099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 4IpyNL1caUemcOUJJAQ80Hxv6KnTsga14XXCkfEZPa1DoqQKy6PXyrr4J/H1R6t+pf5zH6qPFGkElE0b8f5F1fTR6+hs/FqAYlDD86Rcltf4jmkU48wuuY5YMkwPCc9JxOS5bSg6QnyWEO0FeExDnq/HcHxuwO8zPCR4lBeYvLnIA1sa2pmffCnEgLEh7LPk2BSZSGcnZDWWC715zKsashQiuSYjK+SVG6VWv8wvnHVnJwruJQWYo7RotS0lRRMAkjGdKhxElrshOkG6hmbyP8RBGufVbtYIE3Tp8E3w1dt/cL94MnaaiMmzMy6d9NLjteg3fpiqmNmPVScYg9ua1vkKSN/gWtKMeJN/DRRZT8zxwz8Mhao8SPeATzVTxU6rrJwWiuLTJgePo0RHPJgZvzK0aWcHRwBVcCilRNhRCarkD/mrXwxyH1tI5tfdqlRvdPJKjKTvv+w95FFlNUfmNZCB2HYE9EZyOyC0FGMKb2Hj4wqbo7o8cZoiGp3DDC5SZIqFPt5q6VBTfuTwts/uY5WMye3VtIhIQ/PQecPViPYd1l3WyamEvd2r83KizHVOceVrerfkulC3RXrh7g+iJP+IKJvhTg0d/0AoLRs/YpOlHh939T6AMc5ihjiLDDIIcf+tGXh+tgExNfwlAnRYPpC35p/6Ifjk7FRQU1CTMNWnm9w+Y/yVGzoYkrHNkJUQQ1C1KoZBCq6FwGT5Snepy5Y20vHl66wqNGv6Zl3wST0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(1800799024)(366016)(19092799006)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?RZM5qAv97KDskH/CTpHGtrjV//qEG4pJVIWlhBTIt9W2+UXXyA4EMk5WsoYm?=
 =?us-ascii?Q?CRvjgRlZWctHpkI3khjpTNVDw6LJuLq6mpHRb4U8aHFlPM/uzRSDluKpFHH9?=
 =?us-ascii?Q?RgIeZL1vBRwTQB/QXIWWzt6NrrDITjVw+qBdKWQboZ5P98CLqTOuYDZzfGTC?=
 =?us-ascii?Q?LgabHbXpFATOEAdL5JVLOYc6p30rUzZd9IVqz7/b69H+u4XlMjYhhRtNm609?=
 =?us-ascii?Q?A1cFoAq4OitShC15WPdq13DG7iSkd4XsFsS3v4zELvSOKBrkX/mQ/RWmpSwK?=
 =?us-ascii?Q?MduqYytRJdCMCdFKa4cmab4vS+CX8LwhaiXwT/IZjO0ADaYM36cnKx0e4NXY?=
 =?us-ascii?Q?XQT8iSbw13pyizjkIGHYG7iNJOPgxdk6g0+NIDY9qur1vY3TGgRnG25+lx76?=
 =?us-ascii?Q?aAum4G57M6C/s2I3zjX7SzfQ1I31O9d7rajHUc/zOvMXeiiHUnycfFbZLkW4?=
 =?us-ascii?Q?S9jeRdsrORnqo5KLUVD8GS080EqhoMKKrKO1fUwCfpyVjXp3aGgbvCKvC1aP?=
 =?us-ascii?Q?HWrkiOgRq8nv8ZykCeC2LOXMcTpCXRc4mdLIA1jTu2rb3PmFq+eFvUPwt6Ri?=
 =?us-ascii?Q?Ej8TBCkM/l7iBTP7SLotpmE0Tc42M1xi6Z1R27oj7Rrq5PrwcT5+bhPlHzJA?=
 =?us-ascii?Q?AWOZcYCRzk8WTx0dr645aXmAAMrLMkNjVYsH58ZKGXzf/jarW9+iSAR+3QBL?=
 =?us-ascii?Q?jzGc2FRaV4bpFN39XNotC4GCLsaP2eOPMc8Y0Kvf16EgLBXMKTnnN4dwz93h?=
 =?us-ascii?Q?yFBjN0TzoW+nrNiS1g+1GzPpjdi1/s+MYHgQQMtOjpRwICHmqQsaNPJ2gOBg?=
 =?us-ascii?Q?3cQa58q90xA0FUJ2bBRHfyItXFn9K+VvRxXBhBDnnXEnvWRhohjXxh2k7Pj8?=
 =?us-ascii?Q?TcJRNPxt/kUD975MxMicQuNtwy136yV2bUy1UPvYEQO+cC3vG7I0IoQsx1vW?=
 =?us-ascii?Q?t8C+UgNY9Lp42T9PCEq8TNqHPzk1E+sEezyVXAAX4BVYzFDM5YjGn+8oWm22?=
 =?us-ascii?Q?Eb9OK7LDBPUcp3dRTAB0+jABdl79xbaS4Xq7ycTVsBsG65/oSyj/taOxoD8V?=
 =?us-ascii?Q?OIKz0hdstb4ggK8kfl0757erUKR90t8Bec3gEGvJ1u9/NTkwmvvs1epj2mxC?=
 =?us-ascii?Q?rzhhJ/Bu9FsLzhygwGkCoczeFAaaIkxEfPP4Pwo5R0qjeYO/e/Xpz142Invh?=
 =?us-ascii?Q?nCvUORv1x+DhlcSWgKJ+0/wlhgOBZOh/i/YJ9cQxMU67QxOMwrAxvdxF+Zsf?=
 =?us-ascii?Q?qR2wguqKXe4ppTJEf2y5zGvdlGg7d8dVlT+qEkv+oLra0y2SQNKMdc7P9ct9?=
 =?us-ascii?Q?BG4ZeorQUUaK2lJlDbXG15DXW/wBHRx2dCuwhHpvnfv7GlDTzjs+UMghLdpG?=
 =?us-ascii?Q?eWuaDMYRFazUsgTqLOGixYZGNjaB898qzWj3cRDgOTQRzY5QiEXIwjDB25KN?=
 =?us-ascii?Q?UR5uB+0/YBJFrjQzzXOsK+i/JWIfVRwZKEuokQuv2iMliBINnxSxwFJUg6MD?=
 =?us-ascii?Q?GM0ujhH3YmezkOqZB33/FPCZ+AUw1n86EXr+ODAp4YKsvghxWUXLet9k7yon?=
 =?us-ascii?Q?HQA4/dLgwCu/Yal8AWKbtqRrIZ9X4Vg4nVD+7U0tWyl07kAJZfWcYG9Yxeff?=
 =?us-ascii?Q?JJiUKEPFOWq0bV8hCHXLXw8IyAEpxCL49OqjilvyySJptuPnkwUz+jAMtPHt?=
 =?us-ascii?Q?fxMVcOuafQRWJghMO02+TGG94SRWiCbyn+Auvp26O8ovo/D+?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 081c909f-89a3-4f16-904b-08df5b415d29
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 06:54:00.3642
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2EJuZ3A2M7jgO4ryLGYPsWHrgkA2VgzyaIwW3CCd6QfiL3wVCqJsMJE7g6jZ1korl/9emwZWj/LDcmuopi09Xg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM5PR04MB197544

> Remove fep->ptp_clk_mutex and protect fep->ptp_clk_on with
> fep->tmreg_lock instead, initializing fep->tmreg_lock in fec_probe()
> before fec_enet_clk_enable() runs.
>=20
> Keep clk_prepare_enable(fep->clk_ptp) and
> clk_disable_unprepare(fep->clk_ptp) outside fep->tmreg_lock so sleeping
> clock calls are never made in atomic context: set ptp_clk_on only after a=
ll
> clocks in fec_enet_clk_enable(ndev, true) succeed, and clear it before di=
sabling
> clk_ptp and the other clocks in fec_enet_clk_enable(ndev, false).  Clock
> enable/disable calls are already serialized by single-threaded fec_probe(=
) and
> the RTNL lock in open/close and suspend/resume.
>=20
> Tag this conversion for stable backporting as the prerequisite for the fo=
llowing
> atomic PTP clock-gating fix.
>=20
> Suggested-by: Wei Fang <wei.fang@nxp.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
> ---
> v4:
> - Add Cc: stable@vger.kernel.org so stable trees pick up this
>   prerequisite before patch 2/3 (no Fixes: tag).
>  drivers/net/ethernet/freescale/fec.h      |  1 -
>  drivers/net/ethernet/freescale/fec_main.c | 32 +++++++++----------
> drivers/net/ethernet/freescale/fec_ptp.c  | 38 ++++++++---------------
>  3 files changed, 28 insertions(+), 43 deletions(-)

Thanks.

Reviewed-by: Wei Fang <wei.fang@nxp.com>
