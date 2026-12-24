Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143064;
	b=SHREBBN7dahX0tp85VANKGl3gSQau9she0AVLLup3zuZz8l9pOnTiaK8CenXdtPzjKK0
	 uVmWXjzCcs6E9CZRBEroHejJcOjGTUfz+VJHOqCRtcvyaP5q/Z25G7A2dfJs3Xm+QWHH3
	 hqrNm6Oq72lu8rnOsipSnEReYPjlK9k0e6+JFUwEL3AONCz5iBMSWTMKgsyPwp3wCV4VK
	 6Xavp1TvGuJkEsB35XRJ8K/SaHl5F/oFtBev+77Bo1vDVI9SzVOzgjh03QO5RjEQtGPHY
	 +70cAvm33DWjPXaOgTGTmHaYtqXMccDMczwBlYXa3TvkBKobEi5FV18zd6KYoOVANAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rpl3sqfX5+g5v3H1Z4wHv0cbqD4CnyYraQoHev1HDjw=;
	b=DsmcIAM7PqlgYQFgCHwqth4YdF1hmBpAf301se8x+1HIJZyGoLn6KRg+Ri28DBJ0s5RC
	 vheiB4u3dn8AYcS33Dl8+7/42UPIBqiRTimcUA5MBTdTXiq/KBBGBb+baufGRDgW09DDv
	 TkEFugJ7+5k/OaIfVgIM3dEvv2wPHMS1b5AfMDlFgSYYumOPFmL/GyIzm8LWtyO16hc9j
	 8HUuaDKPz1E/kYZJIcYImd23wh8Te3Q/YS0cr/i1Cm6GRH17ym/c2aWiqEakQHzoARq+2
	 YmwGqBQYQNpXvejEmrb4D2+KPsefWPhJ9uEexITDPGma84yVeeMyBf2wx3Mh2pWHJ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvKm58Eo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323E3606A31A
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 20:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvKm58Eo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97DD51F000D9;
	Thu, 24 Dec 2026 20:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798143063;
	bh=Rpl3sqfX5+g5v3H1Z4wHv0cbqD4CnyYraQoHev1HDjw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hvKm58EoKT4NjIx2JOvVCwEHvpW1z5xl9m8o5thAZtTvOXX1mmF/M3VOO4wPGiwOa
	 GiMsZ3Cv9duVuoY3kDjm2duh74/k1E0/zeAu/QzwptyYcB91turXJIkW6XmoAGPsBG
	 f5r3gb0f76065JTdOwrJjiUR3m13nB5jdraMO3CXhBYE4nnxRa84G30zDgfZshBpev
	 rx6VCGq33SNgG8Zx+jRjSzxkaifvX/HIedH1mR+wwGyIZGzR5RrYShpW3l3fg8tom8
	 vvgICX834A+g6OZP+1Nu75oKwIrmbaZi3d6gvxPhc75JEynpsb9rNG0p0h/xFRATGL
	 9e4MctrKR561w==
Message-ID: <sashiko-outbox-287668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] pmdomain: imx8mp-blk-ctrl: Put regmap in
 cache-only mode while powered off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261224195008.2517673-2-stefan.ghetu@nxp.com>
References: <20261224195008.2517673-1-stefan.ghetu@nxp.com>
 <20261224195008.2517673-2-stefan.ghetu@nxp.com>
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
Date: Thu, 24 Dec 2026 20:11:03 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] pmdomain: imx8mp-blk-ctrl: probe unwind removes bus notifier
  before child PDs
- [Medium] pmdomain: imx8mp-blk-ctrl: remove suspends bus while hsio_pll
  is registered
- [Medium] pmdomain: imx8mp-blk-ctrl: remove queues async bus power-off
  past notifier
- [Medium] pmdomain: imx8mp-blk-ctrl: bus notifier skips PRE_OFF
  handshake if regmap NULL
- [Medium] pmdomain: imx8mp-blk-ctrl: remove_bus_notifier() races with
  active notifier
--

commit 5b78ef37b1845cb3bf08e7fe984fb0c53e176177
Author: Daniel Baluta <daniel.baluta@nxp.com>

pmdomain: imx8mp-blk-ctrl: Put regmap in cache-only mode while powered off

This commit keeps the imx8mp-blk-ctrl regmap in cache-only mode while the b=
us
power domain is off, delaying regmap creation until the bus domain is resum=
ed
and tearing down the bus notifier on remove and probe error paths.

Link: https://lore.kernel.org/all/20220620134758.1286480-1-aisheng.dong@nxp=
.com/

> diff --git a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c b/drivers/pmdomain/im=
x/imx8mp-blk-ctrl.c
> index e967ae7eda309..a4b655364dfaa 100644
> --- a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
> +++ b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c

[ ... ]

> @@ -608,11 +611,53 @@ static int imx8mp_blk_ctrl_gpc_notifier(struct noti=
fier_block *nb,
> =20
>  static struct lock_class_key blk_ctrl_genpd_lock_class;
> =20
> +/*
> + * The blk-ctrl registers are only accessible while the bus power domain=
 is
> + * on. Keep the regmap in cache-only mode while the bus domain is off, so
> + * that stray accesses fail with -EBUSY instead of hanging the SoC.
> + */
> +static int imx8mp_blk_ctrl_bus_notifier(struct notifier_block *nb,
> +					unsigned long action, void *data)
> +{
> +	struct imx8mp_blk_ctrl *bc =3D container_of(nb, struct imx8mp_blk_ctrl,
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
Should GENPD_NOTIFY_PRE_OFF return NOTIFY_OK when bc->regmap is NULL?

If devm_regmap_init_mmio() fails in imx8mp_blk_ctrl_probe(), cleanup_bus_pm
calls pm_runtime_put_sync(bc->bus_power_dev) while bc->regmap is still NULL.
Skipping bc->power_notifier_fn() omits the blk-ctrl ADB400 handshake, so
imx_pgc_power_down() times out waiting for hskack and fails to power off the
GPC domain.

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
> +static void imx8mp_blk_ctrl_remove_bus_notifier(struct imx8mp_blk_ctrl *=
bc)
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
Can regcache_cache_only(bc->regmap, true) here race with an in-flight bus
notifier callback?

dev_pm_genpd_remove_notifier() only acquires genpd_lock after cache-only
mode has already been forced on:

CPU0                                  CPU1
                                      imx8mp_blk_ctrl_bus_notifier()
                                        regcache_cache_only(..., false)
imx8mp_blk_ctrl_remove_bus_notifier()
  WRITE_ONCE(bc->removing, true)
  regcache_cache_only(..., true)
                                        bc->power_notifier_fn()
                                          regmap_set_bits()  <-- -EBUSY
  dev_pm_genpd_remove_notifier()

On HSIO GENPD_NOTIFY_PRE_OFF, the unchecked regmap_set_bits() fails to set
USB_CLOCK_MODULE_EN, so imx_pgc_power_down() times out on the ADB400
handshake and _genpd_power_off() emits GENPD_NOTIFY_ON instead of
GENPD_NOTIFY_OFF, leaking the usb_clk refcount.  Calling
regcache_cache_only(bc->regmap, true) after dev_pm_genpd_remove_notifier()
avoids racing with an active callback.

[ ... ]

> @@ -789,10 +854,17 @@ static int imx8mp_blk_ctrl_probe(struct platform_de=
vice *pdev)
> =20
>  	dev_set_drvdata(dev, bc);
> =20
> +	pm_runtime_put(bc->bus_power_dev);
> +
>  	return 0;
> =20
>  cleanup_provider:
>  	of_genpd_del_provider(dev->of_node);
> +cleanup_bus_pm:
> +	/* Sync, to power down the bus domain before its notifier is removed */
> +	pm_runtime_put_sync(bc->bus_power_dev);
> +cleanup_bus_notifier:
> +	imx8mp_blk_ctrl_remove_bus_notifier(bc);
>  cleanup_pds:
>  	for (i--; i >=3D 0; i--) {
>  		pm_genpd_remove(&bc->domains[i].genpd);

[Severity: Medium]
Is it safe to remove the bus notifier and force cache-only mode before
cleanup_pds removes the child power domains and detaches bc->bus_power_dev?

If bc_data->probe() fails after of_genpd_add_provider_onecell() publishes
the domains (or after imx8mp_hsio_blk_ctrl_probe() registers hsio_pll on
bc->bus_power_dev via devm_clk_hw_register()), concurrent child power-off
or hsio_pll clock queries hit cache-only mode and fail with -EBUSY.

In addition, detaching child domain->power_dev instances that share
pgc_hsiomix or pgc_hdmimix in cleanup_pds queues genpd_queue_power_off_work=
()
after the bus notifier is already gone, skipping the ADB400 handshake and
timing out in imx_pgc_power_down().

[ ... ]

> @@ -823,7 +895,9 @@ static void imx8mp_blk_ctrl_remove(struct platform_de=
vice *pdev)
>  		dev_pm_domain_detach(domain->power_dev, true);
>  	}

[Severity: Medium]
Can detaching domain->power_dev here defer powering off the shared bus GPC
domain until after the bus notifier is removed?

In imx8mp_blk_ctrl_power_off(), both pm_runtime_put(domain->power_dev) and
pm_runtime_put(bc->bus_power_dev) are asynchronous.  On HSIO and HDMI, child
domains share pgc_hsiomix or pgc_hdmimix with bc->bus_power_dev, so the
following sequence can occur if bc->bus_power_dev suspends first:

CPU0                                 pm_wq
imx8mp_blk_ctrl_remove()
  dev_pm_domain_detach(domain->power_dev, true)
    pm_runtime_disable()
    genpd_queue_power_off_work(pd)
  pm_runtime_suspend(bc->bus_power_dev)
  imx8mp_blk_ctrl_remove_bus_notifier()
                                     genpd_power_off_work_fn()
                                       imx_pgc_power_down()  <-- no notifier

Because bc->bus_power_dev is already RPM_SUSPENDED, pm_runtime_suspend()
returns 1 without flushing pd->power_off_work, so the shared GPC domain
powers off without the ADB400 handshake and times out.  Synchronously
suspending each domain->power_dev before detaching it avoids deferring the
power-off.

> =20
> -	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
> +	/* Power down with the notifier in place, a put may still be pending */
> +	pm_runtime_suspend(bc->bus_power_dev);
> +	imx8mp_blk_ctrl_remove_bus_notifier(bc);
> =20
>  	device_link_remove(&pdev->dev, bc->bus_power_dev);
>  	dev_pm_domain_detach(bc->bus_power_dev, true);

[Severity: Medium]
What happens here if hsio_pll is still registered on bc->bus_power_dev?

imx8mp_hsio_blk_ctrl_probe() registers hsio_pll with
devm_clk_hw_register(bc->bus_power_dev, hw), so it is not unregistered until
dev_pm_domain_detach(bc->bus_power_dev, true) runs below.  If hsio_pll holds
bc->bus_power_dev active or is concurrently resuming it, pm_runtime_suspend=
()
returns -EAGAIN silently and leaves pgc_hsiomix powered on while the bus
notifier is removed.

Any subsequent hsio_pll clock operation then fails with -EBUSY under forced
cache-only mode, and the later power-off of pgc_hsiomix skips the ADB400
handshake and times out in imx_pgc_power_down().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224195008.2517=
673-1-stefan.ghetu@nxp.com?part=3D1
