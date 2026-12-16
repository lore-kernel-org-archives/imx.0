Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410535;
	b=voQR9I1GPeb8vgxOUKHrwpfhxVJt8Sv4J/rDwwu21LWnzhJnIWoZFgUTLMADUnzvsGEz
	 Nb0MrfArtE0i3dXO+sj8TZvO0NDiRTOTGtt6B7yIYQ2w/VsDvTFRYqONKvPYU04/FUduk
	 acbT3bmy0bS1aYyvCgWfe8Iypnq9+k/sO2II0pESHVApe86LcVye4cnW/sUN45biS5rmL
	 kk0o53vR0VWLg8e2EluxISsIfHEHmRuqVzIXf/X4m0vgmsGzR4Irl13sD+Vy1Lzofkusp
	 1Hy4ns8WAUxXMixCdphpsKyZaDC2K90ReLOFMbOGHmjl6/2ZeHQyhiUhmLFxluwGC5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410535;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=BQk8PLLVf9xnA+aaW6Ys6f16zY/1b8MHxgfJSsX6UE0=;
	b=n19999n6bwlAkFrHie/kVkF6UClkk4CggTJCjjx5g5XhZ/SptaxWFiwREol7vpNaJZOE
	 BER7aCLO3lnJ8Bc9zYCOJ0rPqIKGzh7k+FmGbFzpfeyjzYVM4J5KFCpnsveSbOSRdBpYK
	 V4Bz0BoBrF4LJ+/W+zNTo3iCJlaeAaKDmj3t03rz1gDnXKzq4oo+DarmoaDVRvvh+rldu
	 w5MAfoj72idzWX6fz62liXMas96O8pP+ChZog4fcawBJT6hKWbVce6qpnwHVOMI1Uhkqb
	 Xn1idFblxObsv7hgFjt4ENSpADMaKOM+l7R962OKzUPmnajnmPq5oqbJ2T3azBY8oxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=KYyTRR3p;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52D0606A31F;
	Wed, 16 Dec 2026 08:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D52D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=KYyTRR3p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=BQk8PLLVf9xnA+aaW6Ys6f16zY/1b8MHxgfJSsX6UE0=; b=KYyTRR3ptmDAEDYmcQ94hHKaLx
	arkXA5um4bpiwb2Ep0td0O0Aq9q3dlhmlixbBUKrbdCdsZcuW+FqhhVE0UlbARcyZE40lTsE/sp/b
	4sC2WatHn+LKQGFNT9n+6lWVYep+/9MaOpjrdo0G8CAdFu9D5A9zrt0Bb76sfP3MNZSKwijeJsXHh
	7pjCVfjUS2f6P7B3BCMYOgVQo2JKCYhQcMVMgYIUpTstfiZnO91j6TlMs45D9EhQw6dLOVLxmrhIv
	5YBqW39aDHE6YyLmKZtnQCFR8H9DPm0CaXPxtEr3UODeQ4edmOPlBPaMteO6H9F7ODYV0v9FMFQ6X
	Eb48oBgw==;
Received: from sslproxy04.your-server.de ([78.46.152.42])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xdkaN-000KhX-08;
	Wed, 16 Dec 2026 09:42:07 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy04.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xdkaM-000LKA-1t;
	Wed, 16 Dec 2026 09:42:06 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 linux-arm-kernel@lists.infradead.org
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Dong Aisheng <aisheng.dong@nxp.com>,
 Jacky Bai <ping.bai@nxp.com>, LnxRevLi@nxp.com, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Stefan Ghetu <stefan.ghetu@nxp.com>, Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: Re: [PATCH] soc: imx: Report i.MX6QP in the SoC device attributes
Date: Wed, 16 Dec 2026 09:42:04 +0100
Message-ID: <4491484.mvXUDI8C0e@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <20261215125033.2253286-1-stefan.ghetu@nxp.com>
References: <20261215125033.2253286-1-stefan.ghetu@nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Virus-Scanned: Clear (ClamAV 1.4.7/28213/Wed Dec 16 07:28:45 2026)

Hi,

Am Dienstag, 15. Dezember 2026, 13:50:33 Mitteleurop=C3=A4ische Normalzeit =
schrieb Stefan Ghetu:
> From: Jacky Bai <ping.bai@nxp.com>
>=20
> i.MX6QP identifies itself as i.MX6Q with a silicon revision of 2.0 or
> later. imx6q_init_machine() already handles this when printing the
> silicon revision at boot, but the SoC device registered by
> imx_soc_device_init() still reports "i.MX6Q" in
> /sys/devices/soc0/soc_id together with the raw i.MX6Q revision.
>=20
> Report "i.MX6QP" as soc_id on these parts and apply the same revision
> adjustment, so that the sysfs attributes match the boot message.
>=20
> This changes the soc_id and revision reported to userspace on i.MX6QP.
> No in-kernel soc_device_match() user matches on "i.MX6Q", so drivers
> are not affected.

That about the i.MX6DP?

Best regards
Alexander

>=20
> Signed-off-by: Jacky Bai <ping.bai@nxp.com>
> Signed-off-by: Dong Aisheng <aisheng.dong@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---
>  drivers/soc/imx/soc-imx.c | 16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/soc/imx/soc-imx.c b/drivers/soc/imx/soc-imx.c
> index 504ebce18793a..08763b11777ec 100644
> --- a/drivers/soc/imx/soc-imx.c
> +++ b/drivers/soc/imx/soc-imx.c
> @@ -31,6 +31,7 @@ static int __init imx_soc_device_init(void)
>  	struct device_node *root;
>  	struct regmap *ocotp =3D NULL;
>  	const char *soc_id;
> +	u32 soc_rev =3D imx_get_soc_revision();
>  	u64 soc_uid =3D 0;
>  	u32 val;
>  	int ret;
> @@ -96,7 +97,16 @@ static int __init imx_soc_device_init(void)
>  		break;
>  	case MXC_CPU_IMX6Q:
>  		ocotp_compat =3D "fsl,imx6q-ocotp";
> -		soc_id =3D "i.MX6Q";
> +		/*
> +		 * SoCs that identify as i.MX6Q >=3D rev 2.0 are really i.MX6QP,
> +		 * with i.MX6QP revision =3D i.MX6Q revision - (1, 0).
> +		 */
> +		if (soc_rev >=3D IMX_CHIP_REVISION_2_0) {
> +			soc_id =3D "i.MX6QP";
> +			soc_rev -=3D 0x10;
> +		} else {
> +			soc_id =3D "i.MX6Q";
> +		}
>  		break;
>  	case MXC_CPU_IMX6UL:
>  		ocotp_compat =3D "fsl,imx6ul-ocotp";
> @@ -179,8 +189,8 @@ static int __init imx_soc_device_init(void)
>  	}
> =20
>  	soc_dev_attr->revision =3D kasprintf(GFP_KERNEL, "%d.%d",
> -					   (imx_get_soc_revision() >> 4) & 0xf,
> -					   imx_get_soc_revision() & 0xf);
> +					   (soc_rev >> 4) & 0xf,
> +					   soc_rev & 0xf);
>  	if (!soc_dev_attr->revision) {
>  		ret =3D -ENOMEM;
>  		goto free_soc;
>=20
> base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
>=20


=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


