Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796700630;
	b=b8mjXPpXysgfI9LuMMGzaeEC9yJmtB/8fBMqVMaBnPjzy/XCI2ae7OX0rb0+O8X5Mezq
	 WGMJIaxjH1tdzhUekidtHc6MshtbWL7DGz5uOJPK4gmRPvYr1ejVhVE7M6bccTJzD0aLn
	 Ca3mgVyBKDTST2xtaAHvSZoP/U5OQ5zNGDn8ofuSl+Sl6vAlGokMpYsrafHPtQ8bNWtA0
	 wQxFPVerMyciKvlXvWFUMgNT2vOMH2BQ6qq+L3hEY8RBFopjo0v2RUmd9yE5IUDy8mc4V
	 cyKipOhYi6mXvabmjGccfiUa1H2C0nkOkGR6t83zvEBamjBjtW+GAkMWS1IBrM+byAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700630;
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
	bh=NRcujFWZRFO98Ldd2QniLRAyYMQ85axNPZGTgQEz064=;
	b=2+FycdQhvDIFtRUsJPkETTBsQwzTocQCoRtemLZzrJTP3gv4YSZzzQI4/ztKwanXOBPV
	 xwswfELucpO8OfELm43ePleXWCalrR3ugJFPpehTpMDMoW5KYTuWiSYBzNVLF+NKXByN+
	 dZl/czQc/bC0/L9grD28CzOtxj9zJWSlJhLHCLne4vxSc0mjsm09/GNAv99Z3K0rjcJZz
	 KmJvS/+VgPuhBOi0IJTPnk6BYy0yGa1lY3/6lfEkGHQV72WySEQdG1ovjMYbj2XYfLDSl
	 WxlLvExXghcY6p6ppuzG0gkP3OY7mWvaWNrzA8H2qOBLasqL3VnTYLyW0L4c/p1jZtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ppu3pDEh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.49
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013049.outbound.protection.outlook.com [40.107.162.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32B8606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 03:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D32B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ppu3pDEh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O03x9DT+d/fOiyn6+wMKmkW63Sruu95fdYS7ADk4wxyWOuBZuR2L8WmfJajI4CQSgQZ87IYobk6za+D1Tsss3Ldyn+jLEcfglDte4D4Oz4outCX9rAMRLuuw53dedFrmvrRd9ORQ6rKZDMB757vpdqxrgnpEYrMkeUiNsWOj2kmEQhLnJ48Hdw2oSpjZVng8DWKlgf/ywJObD6Q6224Q0YJkDGt7o7MuJaYAXEq2RgvFS0o+OH9WwpsZey6iI8U1djrF9UD8HlghFUwNhWlK4zudbsuVXzFzZi3rgFY/3n4+MGoNRKOVdbeBZcF8UuNkBFhSy+QTcAu0F10BIdP+UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NRcujFWZRFO98Ldd2QniLRAyYMQ85axNPZGTgQEz064=;
 b=XLLcWD9eJlbbYn8vRTH4jPBb09dZQpgfLli8w7Q3XQpci6WzmqIOeJ7ddkJJko30RvJ68bp2724hc9pMvQRw8mTma//W+VgLeNWp75dh+/Inw1Q+nX7WC+PVYHVvWW7P/+WnnGFLM5zoHu38OML2LuREJ0YGyTqfgGPEWZVeZKBLY/FSRV4h0HsI2Fi9ce+8nw73HaVidl2Wi26pQ9K/be8gE0WReKdMOWuzJh86vhlbNZwRaq1mK/2DJ+DTlG7xD9hvnbGFQW0JyCrcQpSHr7JgYGUxV3qOvtdNBiNROt+nZ49HvT9/xTIb3p6GyD+DwwIeLYzVVmkt6au7eS1o3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NRcujFWZRFO98Ldd2QniLRAyYMQ85axNPZGTgQEz064=;
 b=Ppu3pDEhlgFwVMQ8CQZ9C5y1URyFgq3Z265D7jaSqv7P3vNjabuONoRP8O9cAxAOWE0+4dLKQoVCnoGoAK2egEkD9rlEu9MMKFVfnVpTDL9FBf7UYRxwv/c4UzSnN76spS+eqSt8xNEfes/D0lo5j7FCqk8lSJzUXYS9yr+V+fv/VmduZ6SLIeYK9XJ6C924D2jmPDa1kCZ9N5CsA1s3TpTUYUlKTlqrW+UiiUDr0oMClDkjXZ8+k5+zFpaL/3J2uwUnjyUzdQkrRUuP2AeAuMmTmnmeBvGEk3QhweSdMTURQqNQHLy626/tgFJ4m0Tolav0iq0ys66vm7kb7WhOFg==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by PAXPR04MB8621.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 03:30:26 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:30:26 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Yaohan Li <shunsheng1218@gmail.com>
CC: Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard
 Cochran <richardcochran@gmail.com>, "imx@lists.linux.dev"
	<imx@lists.linux.dev>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
Subject: RE: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Topic: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Thread-Index: AQHdhkED4IWTSVtABUaF0vAO11bu/LdSdPDw
Date: Tue, 8 Dec 2026 03:30:25 +0000
Message-ID:
 <AS4PR04MB9338FAA812F9E34DE6F4266588562@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
 <20261207114906.2893788-3-shunsheng1218@gmail.com>
In-Reply-To: <20261207114906.2893788-3-shunsheng1218@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|PAXPR04MB8621:EE_
x-ms-publictraffictype: Email
client-request-id: fe93ea65-a01f-4c34-979e-d9ae6613d85f
request-id: 0306fab8-ab7c-4d8a-d71d-08df54db9987
x-ms-office365-filtering-correlation-id: 0306fab8-ab7c-4d8a-d71d-08df54db9987
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|7416014|376014|11063799006|4143699003|3023799007|22082099003|18002099003|56012099006|261026121527099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 8DTm/cdzsp+4mK2nRWUzBoP1HPCgCbyOYYyjydEREqC8eGy6N3zEG2ECx5a7/V/x/aHNNXRdawrI/9lNAGHWeqmlm8hMQGf0nBafbpIMJ6tHGajvcWxY/bIKc6NlprPHigiC74YDmOCZiu7/FOk6eONQ63X5caAqYmeyoQRrq8ggNyQj4MJXu8CljIAEvrCzGsRlHWdM4rrfriYtxWaEj1Gt1ahdnz5F41z0rxcPREDgD5MgUvtY15MCu87NMEZhmCz1K0wx+ayRGdN/tL6PphSic4t3g4Glat8N84PFbCVQvH6GHO47s2v9oCsTwFGXywOB/Bs5HM8y4NDnSOhPPgWYAz7QRSWhILjg4071bafj+ZvC/3oRPJWNlDJ7TjBfgBR50z6aV6xtXKAo+hLIjEYlfuxYjs/EtdF19ZQtUbRaS3UYf/aaE+Z7OSnjLT8cGQ4eRlXFluqdutow+OaLzAOZLXjdcld+/26LVcUm6YutFFQMh6carF5dfn7SHgFs3aPMam9ZL2phKfVEj5c9brmYRjIp+9YEiY9cwUSe+Q93EeHC3W8+xA8zRfc+ZPEcQGLU1naZKD/y4g32GaMnHfcqUjXqiBzIAAExtLvK78QDR8RqhPkXW5onWh9y4r88XiKjQicAGysQ7T2T7NzpYYORzOLl79qL6YV68OCnN72//M30qhwaxDNzTFzfj0R4kd+nVORv3/6Kgi7o5y+q/QWkgroUcgmekAy16o58wXI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(7416014)(376014)(11063799006)(4143699003)(3023799007)(22082099003)(18002099003)(56012099006)(261026121527099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?LheRZppsHqwVCJXPAr2rwW2Xx4a3GqWakbWxv+KBFDjiS16isgBMURO9U290?=
 =?us-ascii?Q?UE/3NDzbypPyfU3LHiR6/ml+RcsHOHD6IFtXoHZ3ipul7aFghtQ+bpq0DkW8?=
 =?us-ascii?Q?PBhwNJqUBmzXkZAmXThzoyRqUiLvlDh0PptZDvHFW71bBQTXz8CgCrzaEnxO?=
 =?us-ascii?Q?/loyrdVeFG7HGn3CFcypJ2VsMQqH6w869Z5O7uvp4FR9X2k5FOXlv/0stoNx?=
 =?us-ascii?Q?IVS9WQWrcM9qEKzzZD/t/W2odC9K3iUVitg0dYbrI7UOL7GXSyRMIwVNLReX?=
 =?us-ascii?Q?kS4wUt0qJLibfiy4IMsfRZ4Yi9u3/DsSVQakIKBUOlhq7eKXfraqXGJhkWiT?=
 =?us-ascii?Q?AxQOxUQNfZJ6y+Rn/+BAKJMk9O857ZeEeQ1oyVF47PFblmxA70XgAJxL68nL?=
 =?us-ascii?Q?Z0xnckoY4ka9TCjb/vLOiZCMj4LeQPiEMFNXECcNwNwgD4SNmZOtzyRnVW2M?=
 =?us-ascii?Q?jhnudo8ZbNOzFxwyp6zZknw1C9R+MCCG4bZn6dMuzXdIQbqFRMfogVQsXWjJ?=
 =?us-ascii?Q?NvFPdcr5zsLlMRVVfjNQV1gvLu4lcN+qqbmYZ+9Ot+M5xxCt6XjAE9LhCmUQ?=
 =?us-ascii?Q?FFPPtCjSCz67t4QV54pj8PV6qS3JVkESIJuowfiPw6Zv6yACFs4shec20YUy?=
 =?us-ascii?Q?Mis8IfCHVbV/rsk3xthB7TG1aSYYvrimK6Mt1RScapOjAVjhD4j3L+Sh5poB?=
 =?us-ascii?Q?tY+vJR5W9A4O+hT3PEjxI5a+43X9z77oHnvRQiaCYorsu2sOoDv5URVU0/aG?=
 =?us-ascii?Q?ZH1Ox0AFOz9BJMum4TbcFGXO4gJizS4v8uIkRyJ1Ph6C3/CruIKqqm7tlhgP?=
 =?us-ascii?Q?QLdVfohjhpgmreRMKZ+GRdg+SNEF8wirfnF8sthiYo/Fdz3b5OICosYEnc6k?=
 =?us-ascii?Q?rNrKhZq7q60Xo4V5i8iQFUd0lAf39b2C0/O95sKs+gf5kO6cCw8zdBSY7KD0?=
 =?us-ascii?Q?fUMgR4CER/AvjR8JEY7Dlw9MDzHLVDjSjhvbYXEOdK8E+tSWRatm8ywe4wjn?=
 =?us-ascii?Q?GBU1xDTby0Ky7NY5JyuH9ZaALYVKzqyeJ92PuTl3F1i6BfgoxYtbWmLX2Uun?=
 =?us-ascii?Q?/mk6UzOpCScycoKRGyNlvZEf1rMMeMO1u9nt1XvlSoU8JTEHqgHOIxy4l0BL?=
 =?us-ascii?Q?psBhNl4EX3SU0aMXja2QAzNvfZ8A6ziNUWov41mCGPQYGzb07bcpAn4P5Elf?=
 =?us-ascii?Q?379i7DncKP4cpcMAe/9ZNhNUZ2810ZWdf7C8DNZIVtAb5PudDjjP+9QkbHOw?=
 =?us-ascii?Q?vyc9Nfalc1mijS0wYSxwFCWC1PR5F49No3FAhQujxNkvazl98IQ6ynEyt+7W?=
 =?us-ascii?Q?u+VcL2qOemhl/3MYLV/rgrSYiPDN2Ny63MKo8k0extegvcrc6PuCkuOeQdIP?=
 =?us-ascii?Q?RjWo1TJIOgjbeRQviQM28zoByfRh7zWI9Ib/pGPeWwRLp0WqPfZYGluez3W9?=
 =?us-ascii?Q?rXQ/Wct9ov3FHuSYoZCmCBpyRY4CUss2MzYCOaCBYIiYtFA50GR7fwMcJMKZ?=
 =?us-ascii?Q?W2ic/ZPnvbFUQGWAxa1ADV3wXT3893fCiFm1/JyUmKg2ElBgLXA/prGzkSLG?=
 =?us-ascii?Q?OvIldnPdpO+eg2OrUtUE/vgOl2myio1Ku6H6fgiHe5jFaEAOwohtMa4QuiOg?=
 =?us-ascii?Q?WZu7Bh7moNaexwc0XZq6STwlZIL0WIPYvdoECZkPI0QXIZKz3XqODHRIkTih?=
 =?us-ascii?Q?qEkJmFnMFFI2xIwCH7sYkX8MeB/s7g2IZNPvN+5N6/jpSdC8?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 0306fab8-ab7c-4d8a-d71d-08df54db9987
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 03:30:25.9835
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Vl/HC0JQ8F1MBeFApu8HsMzBg4sox9V3GFdHapmPqWiobiEvn+GJBWZMWMqzAJaZEZ+zC8+HDfhI5otW6pOlwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8621

> @@ -499,9 +514,28 @@ static int fec_ptp_pps_disable(struct
> fec_enet_private *fep, uint channel)
>  {
>  	unsigned long flags;
>=20
> +	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	if (!fep->ptp_clk_on) {
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return -EOPNOTSUPP;
> +	}
> +	if (fep->pps_enable) {
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return -EBUSY;
> +	}
> +	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +
>  	hrtimer_cancel(&fep->perout_timer);
>=20
>  	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	if (!fep->ptp_clk_on) {
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return -EOPNOTSUPP;
> +	}
> +	if (fep->pps_enable) {
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return -EBUSY;
> +	}

There are two identical code blocks in this function, and I think the first=
=20
one is unnecessary.

In addition, fec_ptp_pps_disable() should always return 0. It just no
needs to touch the FEC_TCSR reg when the ptp_clock is off. Because
fec_restart() always do a MAC reset.

>  	fep->perout_enable =3D false;
>  	writel(0, fep->hwp + FEC_TCSR(channel));
>  	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> @@ -615,7 +649,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
>  				return fec_ptp_pps_perout(fep);
>  			}
>  		} else {
> -			fec_ptp_pps_disable(fep, fep->pps_channel);
> +			return fec_ptp_pps_disable(fep, fep->pps_channel);
>  		}
>=20
>  		return 0;
> @@ -687,9 +721,17 @@ static irqreturn_t fec_pps_interrupt(int irq, void
> *dev_id)
>  {
>  	struct net_device *ndev =3D dev_id;
>  	struct fec_enet_private *fep =3D netdev_priv(ndev);
> -	u32 val;
>  	u8 channel =3D fep->pps_channel;
>  	struct ptp_clock_event event;
> +	unsigned long flags;
> +	bool pps_enable;
> +	u32 val;
> +
> +	spin_lock_irqsave(&fep->tmreg_lock, flags);

No need to use spin_lock_irqsave() in hard IRQ handler. You can directly
use spin_lock() here.

> +	if (!fep->ptp_clk_on) {
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return IRQ_NONE;
> +	}
>=20
>  	val =3D readl(fep->hwp + FEC_TCSR(channel));
>  	if (val & FEC_T_TF_MASK) {
> @@ -704,14 +746,17 @@ static irqreturn_t fec_pps_interrupt(int irq, void
> *dev_id)
>  		/* Update the counter; */
>  		fep->next_counter =3D (fep->next_counter + fep-
> >reload_period) &
>  				fep->cc.mask;
> +		pps_enable =3D fep->pps_enable;
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
>=20
> -		if (fep->pps_enable) {
> +		if (pps_enable) {
>  			event.type =3D PTP_CLOCK_PPS;
>  			ptp_clock_event(fep->ptp_clock, &event);
>  		}
>=20
>  		return IRQ_HANDLED;

The lock is not freed here.

>  	}
> +	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
>=20
>  	return IRQ_NONE;
>  }
> --
> 2.34.1

