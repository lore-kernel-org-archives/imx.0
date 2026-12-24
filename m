Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142991;
	b=0KuWExzEG+bUqqa5Fvua14jfz5sPiQgtsLewzKkSNxgYy+ErIqgZPVZyD+PUHI4/Q8ip
	 lHOyRtHYIZPwHR/+WEfWN4dVgsnm99Gmh+8p+1rMfKn856NAwUwaDjODvAdG4MBlcUlt0
	 jtBLE9tymC6Oi3TbECc8bFvDPjeLTqXUDX2bbMS/Fz7H0C/FR4p0/6hPU2Ka7M2y1sRMh
	 nsup+tswZaiYsFTg6JrLg8tY3/fQxLqvzv61uLL0lVXIM8aDIHKT1OpBHD8ZxyNOnGVTO
	 BMxGVDv/QVx3jxo2UF0NUnwjBVU1GOi7MstiIunpE+urgTRiOrfBC7/1gO029h5Ck3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PnY4ae5GaUlyFqb/klMKRh3Nlli+qtqmnA8X19vzbMI=;
	b=QOQI4r4n4AnuOUY0Vyo3efjm9JlGtXmkFhGbuHWcW158If3HjlqssOxicC2JEXsaG6Tv
	 nc8n06Ft+EratF3fYx0AVzxEMZY6vk1pmNwNabJKybwOdLSsJkYF9XrdJyZ9K06cVzKeQ
	 FY/xlffvK3oYkCIrXtP83SNTyvG/irZqnoZwojH5zb072cFMkhIneo/aI1j4xgze1Wjp0
	 pxFhMcqXP0FiTxy8I4fdKkDB7I7FIM9SqAj3Zt/Hb5M2+ePE6o3rgKlObkfSsqi/+qXyJ
	 Q/NJGxm0ajIb28v6+/rpTY3tBzsOlxjw5UL407RqmIaLcA2xPozHPMbcoUgj43//twA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5lav19d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9800606A320
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 20:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5lav19d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6B81F000D9;
	Thu, 24 Dec 2026 20:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798142991;
	bh=PnY4ae5GaUlyFqb/klMKRh3Nlli+qtqmnA8X19vzbMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b5lav19djwD2b/5kos1ioj18+54iSIlmodILxvpYwIJxwS/pe/EdkxUPd9l6yYwKr
	 0kmMySh9imPMQ77TGSalqEk/WT0w98/7Z3HkRRxMP4cXH5jLyNkn2pLQRggV4oZsR0
	 k0ZsBSDZ9xGaOdGzgbzuw/pCOckNFEdxbPFnC0ZJd2Nft9j+utEhTIs5u0jy3Wp38C
	 iprg/fe3snNw/g5cLJVqlFAIl043IpPGlKiSO8z5qkHv/JKrwn3NxbaVRwEDSU3e2o
	 pUOAYFEFh/tykdp0xT82FVVf8HhrNwF4G0V5f7rD0vr52vagz8rx26OU0e79v+5gWq
	 CwmDfs92nj4Og==
Message-ID: <sashiko-outbox-287665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] pmdomain: imx8m-blk-ctrl: Put regmap in
 cache-only mode while powered off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261224195008.2517673-3-stefan.ghetu@nxp.com>
References: <20261224195008.2517673-1-stefan.ghetu@nxp.com>
 <20261224195008.2517673-3-stefan.ghetu@nxp.com>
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
Date: Thu, 24 Dec 2026 20:09:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: imx8m-blk-ctrl: cache-only race during bus notifier
  removal
- [Medium] pmdomain: imx8m-blk-ctrl: GENPD_NOTIFY_PRE_OFF skipped while
  regmap is NULL
--

commit 5f11fc8ecee5ec22870948979fa6a448c5a97bb9
Author: Stefan Ghetu <stefan.ghetu@nxp.com>

pmdomain: imx8m-blk-ctrl: Put regmap in cache-only mode while powered off

This commit puts the blk-ctrl regmap into cache-only mode while the bus
power domain is off, and defers regmap creation until after the bus domain
is resumed in probe. It also suspends the bus domain before removing the
notifier on driver removal and probe error paths.

Link: https://lore.kernel.org/all/20220620134758.1286480-1-aisheng.dong@nxp=
.com/

> diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx=
/imx8m-blk-ctrl.c
> index 4f961dd74c09b..5eaebed2b0340 100644
> --- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> +++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c

[ ... ]

> @@ -198,6 +201,47 @@ static int imx8m_blk_ctrl_power_off(struct generic_p=
m_domain *genpd)
> =20
>  static struct lock_class_key blk_ctrl_genpd_lock_class;
> =20
> +/*
> + * The blk-ctrl registers are only accessible while the bus power domain=
 is
> + * on. Keep the regmap in cache-only mode while the bus domain is off, so
> + * that stray accesses fail with -EBUSY instead of hanging the SoC.
> + */
> +static int imx8m_blk_ctrl_bus_notifier(struct notifier_block *nb,
> +				       unsigned long action, void *data)
> +{
> +	struct imx8m_blk_ctrl *bc =3D container_of(nb, struct imx8m_blk_ctrl,
> +						 power_nb);
> +	int ret;
> +
> +	/* The regmap is created with the bus on, probe() catches up then */
> +	if (!bc->regmap) {
> +		if (action =3D=3D GENPD_NOTIFY_ON)
> +			bc->missed_on =3D true;
> +		return NOTIFY_OK;
> +	}

[Severity: Medium]
Can GENPD_NOTIFY_PRE_OFF skip bc->power_notifier_fn() here while bc->regmap
is still NULL?

imx8m_blk_ctrl_probe() now registers imx8m_blk_ctrl_bus_notifier before
devm_regmap_init_mmio() initializes bc->regmap. If devm_regmap_init_mmio()
fails after pm_runtime_resume_and_get(bc->bus_power_dev) powers up the bus
domain, cleanup_bus_pm calls pm_runtime_put_sync(bc->bus_power_dev) while
bc->regmap is still NULL.

Returning NOTIFY_OK early skips the blk-ctrl clock and reset setup needed
for the ADB400 handshake, causing imx_pgc_power_down() to time out with
-ETIMEDOUT.

> +
> +	if (action =3D=3D GENPD_NOTIFY_ON || action =3D=3D GENPD_NOTIFY_PRE_OFF)
> +		regcache_cache_only(bc->regmap, false);
> +
> +	ret =3D bc->power_notifier_fn(nb, action, data);
> +
> +	if ((action =3D=3D GENPD_NOTIFY_PRE_OFF && ret !=3D NOTIFY_BAD) ||
> +	    READ_ONCE(bc->removing))
> +		regcache_cache_only(bc->regmap, true);
> +
> +	return ret;
> +}
> +
> +static void imx8m_blk_ctrl_remove_bus_notifier(struct imx8m_blk_ctrl *bc)
> +{
> +	/* A concurrent GENPD_NOTIFY_ON must not leave cache-only mode for good=
 */
> +	WRITE_ONCE(bc->removing, true);
> +	if (bc->regmap)
> +		regcache_cache_only(bc->regmap, true);
> +
> +	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
> +}

[Severity: Medium]
Can regcache_cache_only(bc->regmap, true) here race with an in-flight
imx8m_blk_ctrl_bus_notifier()?

dev_pm_genpd_remove_notifier() only acquires genpd_lock after
regcache_cache_only() has already enabled cache-only mode. During
imx8m_blk_ctrl_remove() or probe unwind, dev_pm_domain_detach() queues
genpd_power_off_work_fn(), which can run imx8m_blk_ctrl_bus_notifier()
concurrently on another CPU:

CPU0                                CPU1
                                    _genpd_power_off()
                                      genpd_lock(genpd)
                                      imx8m_blk_ctrl_bus_notifier()
                                        regcache_cache_only(..., false)
                                        bc->power_notifier_fn()
imx8m_blk_ctrl_remove_bus_notifier()
  WRITE_ONCE(bc->removing, true)
  regcache_cache_only(..., true)
  dev_pm_genpd_remove_notifier()
    genpd_lock(genpd)  /* waits */
                                          regmap_set_bits() <-- -EBUSY

Because this regmap uses REGCACHE_NONE, the remaining regmap_set_bits() and
regmap_clear_bits() calls in bc->power_notifier_fn() fail with -EBUSY and
their return values are ignored. On GENPD_NOTIFY_PRE_OFF, skipping those
clock and reset writes causes imx_pgc_power_down() to time out waiting for
the ADB400 handshake (-ETIMEDOUT).

Serializing the cache-only transitions and bc->power_notifier_fn() against
imx8m_blk_ctrl_remove_bus_notifier() with a lock nested inside genpd_lock
would prevent flipping cache_only mid-callback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224195008.2517=
673-1-stefan.ghetu@nxp.com?part=3D2
