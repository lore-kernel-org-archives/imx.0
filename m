Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797404076;
	b=Dk0JB6b3ZOEogIV1nvm1ojxWFhC8/wJXQIyqN+29590q2dIEFrW9/i8HY6q2FoZdaBrM
	 j02WApMcHqDIvwusXjx43wLGGsrXN2DB2jUoIud5HG5oDknsdBhHl8iK6U6stRtZhhl0i
	 OfwPJ66j018wYLgoCWlm6zl0mJdpGOBEF5l7D7gzcFgcYitaruF6QBfxyziJ0e+bYp8hc
	 MiIHB1nb9HJAIKa8geyC2zNm0AUhA9ZsXgkCDdmjAQxxQ4+6OfJXbk0d2NIM5r9Bl1LdS
	 Jb7+IIgs9smphiBkpGztqOCmUxF7DVEdpw6LikKiflXmVB0l8QRRQBOHeGN0A8Gu9dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404076;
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
	bh=dc7tTvfSoUD1kBCPQbeHurVilsBJbj2ic8ZaOIG6NsU=;
	b=T4FKPaUTF8oHQlLzB/1TL2JjQ60fQ4vGCrIreCjHXqyp8BwVdUXkOTTkML8NRiOxnzYF
	 ewDU+M4PQlLQ7iu6naO1nhSF/QjEi5pk+zyaQn55b2c99ien63vzErsDfM0pvCS89tLiS
	 PUwnzZQZStFJGKxpX9C/PwwLM09UEhf9BqOjILh7AOZIf31mVkiUgt5e3xW0+JZnQD7xh
	 61ECYRzwF2pkkPJ7DkVwvUW+lvFLQxY+iQFgUSTCwG/U2XMh6P2k3oJ+kCONlaa+38R7f
	 M+HTP+yz6ha2GM79UPi6/KI5wOoXUOrlDHkiMa0ZtBMG0qWrmLLqpUagzJ8yDQ5oKfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=KGSUOVRZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.51
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013051.outbound.protection.outlook.com [40.107.159.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FC5606A322
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 06:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FC5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=KGSUOVRZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bmwLtEVI3+Vj/vasl/zHAs1QehtE2/DRQJgvYScv0JuKPP5HqTQY36kEh5CYLKOm9QIrBj66RPyIQy3H9Ubxb6QgOsF/XOREn+COHnxY2HM/fWS6dg4qKKRnfpKlnZLJIPlGkLWFGBpWfxfzSsKySyOmE6ScuLGVyEVB6Ao42xnyanSHf27o8GqjTBMbyEcpiM84l4pqPx/tnoEZlbGjwdf5nPdJrxVglzSaauCAj7oZB3X6jcBSvK9SA/ZdGENojoDO2xz2ljJTB02zKpbL7Qzh/K8r48Pbc4CjXs9DQP2wF9r2nrvUz5U+Ecch1SxOhBEbJbmAT2LDos0qdsAHVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dc7tTvfSoUD1kBCPQbeHurVilsBJbj2ic8ZaOIG6NsU=;
 b=oHudbFO3ziBvv7k7d/z29A4QQe1zWRi6AebSNar1hhADvidv+bU85nrf1Ji5G42rOhUeAe5z5S3Y0Tnx6fqZhU+vnreLTupWra2U4HXUgZFbtUaoHLsBQ45d6w0IxaV73q30aapWQJ1YpKHF0gTJqtQMdYn+Ez75H9LBsRXNdcu/jXw5cJ3NatORzNRqG4m20XWmUBuNL0GCevBm0Ne5RK/biJNYDt15NCaaqIfD/vGHO+OxInAcJwC/s5IJUghvYqgBDYillF7edlhlxp/8QJli60hrH8Qgl1LYY7PekXrHVIQVfn0ACHVHF4jIPfsNcS9G+Gx9nen9qWHHwVaPLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dc7tTvfSoUD1kBCPQbeHurVilsBJbj2ic8ZaOIG6NsU=;
 b=KGSUOVRZpEfm8TiD/k15EctW72FJTZIEHHckGTqf/3ZN8rqRcgQD3D2nyEGfRQ1GhXExV81lQiJauz/HweGtZNRNkWq7brdZOB4FtBkEy+nPJBCG2vzS4cCVsW6qqwsPUM0p9bIHHTzR7lcvmPDc0sKf+YNNqpCvcE2OhIGSaHTe4UKdWhXF1RToNRVyKtit8XWy8sV6lXVN7SrJBFF9CN9dv9desXty1TT4keberC5b49wIGpe1KA5hwMAbC9twkKR84+4R2Ln5ataBQt+EeoJp7raBh9UwN6CgSSso6b5d1a2Kt4XYwFfLDLVjCG2F4SjwDsN7Q0HnkVLFbOHSDw==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by PA4PR04MB9221.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 06:54:32 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 06:54:31 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Yaohan Li <shunsheng1218@gmail.com>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li
	<frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran
	<richardcochran@gmail.com>
Subject: RE: [PATCH net v4 3/3] net: fec: ptp: do not overwrite reload_period
 when PEROUT is active
Thread-Topic: [PATCH net v4 3/3] net: fec: ptp: do not overwrite reload_period
 when PEROUT is active
Thread-Index: AQHdjFFI5V2UTl/hukWVwHV2k/RaWLdfO9jw
Date: Wed, 16 Dec 2026 06:54:31 +0000
Message-ID:
 <AS4PR04MB9338EA104934FB0C3472D5F7885E2@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
 <20261215050030.1809001-4-shunsheng1218@gmail.com>
In-Reply-To: <20261215050030.1809001-4-shunsheng1218@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|PA4PR04MB9221:EE_
x-ms-publictraffictype: Email
client-request-id: 0093be8f-2220-4c98-9bf7-8a2c40d1fbf4
request-id: 32052bc6-c419-4dd4-8e4e-08df5b416ff5
x-ms-office365-filtering-correlation-id: 32052bc6-c419-4dd4-8e4e-08df5b416ff5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|38070700021|261022105027099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|56012099006|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 utqtISwxQLwFIfsu5ODsj/5ixCA11k8AmnZDAuENR9fl1qUWKxX3/leU+JtRhioy+lp3xplrQkXAV/OlAzYC9MHMSBMeOycUTlUdDDi/5XDP12XfIBwFXyCyHtBTiXLeUuNnMaWMTaF76n+50AyUi5poCbPmFyaS9xjOwJC5NWTVue6e2aHpM1fv7HxVjIySh3xzKrsozMnJ34t5y5kBM8F1vIPoKDRRroEi2RPxa5JEuhTIanWTMMpDM5k2lySgg8RV7hZzcIPpPDF0cqx+KvH3V+XCkXu1RS4VgP65aroABqQTleI1zsCUXCVKxASICuUZH321Vcpm3wo/82S1p2mUPwmR7JwQOVtwS+O0sjNNGpA/PN/YwFfoe5/CGoYzrPG6bfLyi3rWnGJrVLim6mHW8dcSv6y7pBMLIRrbtTXs3CkKl77j5LpuAIgkYAaFh683C6EWceLaVmy9GCHCS3wC4FvXZauZQt/Hj2orm1tJDigD70EHDi5FNViZ13GZAIPy5ZCGwVZRIGldJy0zrsAjUfTzXm4fjT11EzKs9TdPoKs8POhTjd/W9fWjZ3ckatcwweEEcE+Devi2LevxXCocKmsbfUilQUAw0T/xuYJLFCncaIfNBCn/SwxU9HAKODTMulTCu4Nor+DchwY8nAEDSyhARJxyMGcAc9wks0P1F5/ybFuy0iVHAzJ0iUu6NCIdKHsDDO7zanuaFyayE1a/rJD2ULcHIH3m8IDLtpQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(38070700021)(261022105027099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?z2vTR9zKhMvZzuC/LKOnnKrvzRWq7pkqK06hhnt91hDOvLpMEn4dUFQodNHN?=
 =?us-ascii?Q?GcctPZSCRfzeOBuuziro8+7uQmQRMVEGsdL2C3Wam+PgU/Vn5Bt1ci3+dQ2O?=
 =?us-ascii?Q?oYApn1BK4MZl+HnLWqXGE/xsqFxfjIhgfh913qMS5xXNr5LKhT62iwOmUcLW?=
 =?us-ascii?Q?4XslbarHz53dyEpQLJWsf03KbTi36holMgg8Q7bSpeuwPD6zSkqZvs7i6Vlt?=
 =?us-ascii?Q?idkSw841YxTuynL3N7VXEG7hKVhxaVdoYXuILsuf/qcLB0hiAXqlHyxL1B9m?=
 =?us-ascii?Q?fNKTC938ZVzu1011mhCEOHo4SzJNjcJPeh3WnNActhvJ6ie+q5aTBvQNGonP?=
 =?us-ascii?Q?7I0LLYZoQN9Soi+Lh4Lt+GeM1aO4lV8g2s7RGcXzIKJCqhvEXnPLhpMKvcP0?=
 =?us-ascii?Q?33jrOvVQG61LpfOyAnZMXYMiB8rNJgmNAcjKDb9h/n5Olq1DQs3Bjpdq+E5m?=
 =?us-ascii?Q?jXNsIwy7JFn2hIKL0zTc3f67qVZ5REZYplIpvof0/dWukbCEr/A5Sb1Dhdd9?=
 =?us-ascii?Q?xC3rEgRuEvFq2Sa/8+lfHymebFuVpAgK1kLxQljr57Dfb5nrMijMd1eJ29Yl?=
 =?us-ascii?Q?qvoW1sdLrE50/Yomsa/xoFYoWch0nWnUPh0JfkKPrdJABwqgH68856FmN97k?=
 =?us-ascii?Q?5IKixNBRUI32q5G0O7VnoHSFw4OPrRutsj3sqsjQxp5k6oBfBZCQ0vUkMGGw?=
 =?us-ascii?Q?RTQ89nmxvm0JUdin8KXyBQknseMq4YX7OgMCWuklM0OAuA2vok5L53RwKLNd?=
 =?us-ascii?Q?Q4FFCpKmiLUgpcwtZnwjhpry7edw82Ja1gXG/Kl8m4E0hdXLNtqBbVHDwDCH?=
 =?us-ascii?Q?rt5Mgns7LlOO9TUqLh4ZvgDWCwpkUjRErcEhi+ZvG/9C2q2be8jjlPB/0Qln?=
 =?us-ascii?Q?lDwaB2rFIBNgTgYgaskAdMf7gazOwnUYucOTFaq/Pv3kazrrUYWJvfupvgJc?=
 =?us-ascii?Q?9trZ8Jv85Wcg5sUEukeSDlnHgxuBNu6PRPPyWmMRF9hnVltcLYXo/zR6JcDT?=
 =?us-ascii?Q?XfEybdvlKlJ8I0jW5uaF0lPxOJgj7uvkrqb4af68g8zDpEcRJCgeDNDWoChP?=
 =?us-ascii?Q?oIqoTgiKce2WukMC2JDMHzYs379cFn00U9f0SsNZdItEi0vDEgSXGDprVtuH?=
 =?us-ascii?Q?yawaaUC1nkka2MSFOt+zUEIVoxADtqQYTieJHRiRfmoSw+2H0+vX5Nokqr7I?=
 =?us-ascii?Q?8ANcW6ZyxtOWyUA9tgWfgp5Va9S84633ALDQjhX+6VciJHEDbkySLtkeLbHR?=
 =?us-ascii?Q?52zbPwzAisoMh5VxE+WuNqOTWHP8URDcUc9Kccela3WOO9fn7YuyVFUix/IS?=
 =?us-ascii?Q?rNGElf0XYWLWSEpSb5imvq1Xb+Gv5GefkpvKuBMPtvdQS2xD3LAI22zOQWtz?=
 =?us-ascii?Q?YPgWSkkKLYTgWRn5CbQN12o9TsTk4hRwTD/LTTxrjQskDBU8VwJW7uFr6ftq?=
 =?us-ascii?Q?d9qQdDMQ6IQRtsUGMrGXymyk7YXdTg+dqCF4lg7IT7c2LNgzUHG43FLJcK9z?=
 =?us-ascii?Q?BNLUfqVtPlItZopOLgHpbqvDiovlpo20XnTFx23T8rB1bXGau9KyQwuyovNQ?=
 =?us-ascii?Q?X9tnvewU5s4Hz9L6d/IN0w1GVuM9NIWcjtIuiYNpcplZKGeBQDXMgr95I0fN?=
 =?us-ascii?Q?YsJTfz/zNOLqYDcIpbPi5pxxagRLY1dSueXnfaV+Q8fSD86eLjl7+gfxe6XT?=
 =?us-ascii?Q?/+qEvbNumJTMVl2O1DEWWxtAFQo736gksQwZit70lW0VIXZr?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 32052bc6-c419-4dd4-8e4e-08df5b416ff5
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 06:54:31.9152
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KtULEwMhxNVeoP9Vm1+6QLsUFkaWamJbVRzm2uBOw87Cl/z5VRCnoNAqjlUk693jCe+X2r8Zi6EEwqlpF7YT8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9221

> In fec_ptp_enable(), the PTP_CLK_REQ_PPS path sets fep->reload_period to
> PPS_OUPUT_RELOAD_PERIOD before taking fep->tmreg_lock and before
> fec_ptp_enable_pps() checks fep->ptp_clk_on and fep->perout_enable.
> Requesting PPS while PEROUT is active returns -EBUSY, but still corrupts =
the
> active PEROUT period used by fec_pps_interrupt().
>=20
> Move the fep->reload_period assignment into fec_ptp_enable_pps() under
> fep->tmreg_lock inside the enable branch after those checks.
>=20
> Found by source inspection with AI-assisted analysis.
>=20
> Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of
> PPS")
> Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT
> simultaneously")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
> ---
> v4:
> - No code changes from v3; update stable metadata.
>=20
> Testing: x86_64 and arm64 W=3D1 build-tested; verified in QEMU x86_64
> (KASAN + PROVE_LOCKING) with a simulated MMIO harness that requesting
> PPS while PEROUT is active returns -EBUSY without overwriting
> fep->reload_period; not tested on i.MX hardware.  Assisted by AI;
> reviewed by the author.
>  drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c
> b/drivers/net/ethernet/freescale/fec_ptp.c
> index cadc4dc087939..1ac719340a9f0 100644
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c
> @@ -159,6 +159,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private
> *fep, uint enable)
>  	}
>=20
>  	if (enable) {
> +		fep->reload_period =3D PPS_OUPUT_RELOAD_PERIOD;
> +
>  		/* clear capture or output compare interrupt status if have.
>  		 */
>  		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep-
> >pps_channel)); @@ -560,11 +562,7 @@ static int fec_ptp_enable(struct
> ptp_clock_info *ptp,
>  	int ret =3D 0;
>=20
>  	if (rq->type =3D=3D PTP_CLK_REQ_PPS) {
> -		fep->reload_period =3D PPS_OUPUT_RELOAD_PERIOD;
> -
> -		ret =3D fec_ptp_enable_pps(fep, on);
> -
> -		return ret;
> +		return fec_ptp_enable_pps(fep, on);
>  	} else if (rq->type =3D=3D PTP_CLK_REQ_PEROUT) {
>  		u32 reload_period;
>=20
> --
> 2.34.1

Reviewed-by: Wei Fang <wei.fang@nxp.com>


