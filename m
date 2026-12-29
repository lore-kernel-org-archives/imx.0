Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561506;
	b=HYG7BC+88P4gCCR55tv7CGxvgzyJTWok9JdH8ZDUW76Ilcwl79KGFCmSyFNB1YpzfJPE
	 wKgXF9qBvPpzeOO4EGrcK2MWAD+NZq4IxahJZ61XubhgkVJhMW08ECFU9IUfNLv8IH7jm
	 GoGih8yT8Py2OFXWqYYRKLU1YWYgfakuMlmMq41lC0NbQqU+HbZVB2Y8w3UvncHgjbYsI
	 n0+DG8rv2LPGv0miSJEwbkNWRmCiPhGmkcmhYd5Tb7siWBBiEuESh6XmxJDOrYEMhz+re
	 uxkSd9hmNhNpBzKGbOrJlhNkTktMx9yee1rM3DV/1cC9wTbpSQ0NzVHOJmUqcHB2w3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r1egaWCLj1hb/vhLCOJkWkczfsAsdUKA+lLhVQaAarA=;
	b=fq3t0w+ad6BH+usDN+MBxQN06ka2OJNJy9N4DYVlQ7svbcI6Wd0jCfJmHnOhyeyCCsWq
	 GjguUyurSLLMLkU+pcuemyBxXFyo6LGY4rO/bj0aQS1Pi95LUsmGEBwY0dzML7IDEytET
	 bJP6gXWRensn7l9mlywY+KKphw7/DZ4ch+2P9kI2++ZMAgmGpVUHKZgn9LsBmqdH5lqou
	 xlwugqllwDWOsuXcJ6GWxI7O4Pk8tnnibRCzbsbjhRlxDg/rbilLqT/rW5g2j+QygSDow
	 SW5VU4Pup9i3bPM2IrB4rAt41MUszPEZUjbBsgcPEx5OoCf7W5Bj2AneTkLogP697Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZ3BIS1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4220606A335
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 16:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZ3BIS1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC5361F000DA;
	Tue, 29 Dec 2026 16:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561505;
	bh=r1egaWCLj1hb/vhLCOJkWkczfsAsdUKA+lLhVQaAarA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UZ3BIS1+71G1UJWWELFAIuAuFrdvn6Tbxtah2U+PXjt7P/7hxqigpXoHe0LM1sPXy
	 4wecO+GkNyBrulyOvtu6GLAVL35XJByOhd5+pncWbc1cC/bpu/Yw1NSaliz4uciKDZ
	 WswVXIPDAVQUlnEIAMTk+s0533gkNYcJZLQrxFGm8eC2+7wRrey01UuwwILM6ZvS+O
	 53aLQfzqgmCK/9HQ5MMbICoCKcZaGUaI7YBW607/ENvaZO1JhpkZ/N7A1KsY875XwR
	 vXfljmX8bENbkq/vw2Q/PEVPAy1G+UNvXGGFKiI+eeG7GCMriNnPATBcJILwx0zMqs
	 Ty/GnV1fNDEXw==
Message-ID: <sashiko-outbox-291764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pmdomain: imx8m-blk-ctrl: detect boot-on domains on
 i.MX8MP MEDIA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261229161234.381463-1-dario.binacchi@amarulasolutions.com>
References: <20261229161234.381463-1-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=utf-8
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
Date: Tue, 29 Dec 2026 16:25:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pmdomain: imx8m-blk-ctrl: skip LCDIF/ISI hurry init on
  boot-on mediamix
--

commit fa6259ccf2b3494fb04583a6d307437bb38afbd7
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

pmdomain: imx8m-blk-ctrl: detect boot-on domains on i.MX8MP MEDIA

This commit enables boot-on domain detection for the i.MX8MP MEDIA
blk-ctrl so display domains left on by the bootloader are not reset,
and updates the comment on boot_state_readable accordingly.

> diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx=
/imx8m-blk-ctrl.c
> index 4f961dd74c09b..b51c733acb471 100644
> --- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> +++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c

[ ... ]

> @@ -1008,6 +1008,7 @@ static const struct imx8m_blk_ctrl_domain_data imx8=
mp_media_blk_ctl_domain_data[
> =20
>  static const struct imx8m_blk_ctrl_data imx8mp_media_blk_ctl_dev_data =
=3D {
>  	.max_reg =3D 0x138,
> +	.boot_state_readable =3D true,
>  	.power_notifier_fn =3D imx8mp_media_power_notifier,
>  	.domains =3D imx8mp_media_blk_ctl_domain_data,
>  	.num_domains =3D ARRAY_SIZE(imx8mp_media_blk_ctl_domain_data),

[Severity: Medium]
Does enabling boot_state_readable here skip the LCDIF_ARCACHE_CTRL and
ISI_CACHE_CTRL hurry-level setup in imx8mp_media_power_notifier()?

When U-Boot leaves a display domain on, imx_pgc_domain_probe() registers
pgc_mediamix as already on and imx8m_blk_ctrl_get_boot_on() keeps it on.
Because genpd_power_on() returns early for an already-on domain,
GENPD_NOTIFY_ON never fires until pgc_mediamix cycles off and back on.

Meanwhile, icc_bulk_set_bw() sets the LCDIF and ISI NoC interconnects to
base priority 2 with ext_control =3D 1, relying on those registers for
panic hurry level 7.  Without it, LCDIF and ISI lose priority escalation
under memory contention, risking display FIFO underflows and ISI artifacts.

Programming those hurry registers during probe when pgc_mediamix is
already on would avoid relying solely on GENPD_NOTIFY_ON.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229161234.3814=
63-1-dario.binacchi@amarulasolutions.com?part=3D1
