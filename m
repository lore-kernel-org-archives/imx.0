Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518565;
	b=HO9ldFs2YA/684kx4FTaRVKEvX4w5m3sJP6tmAhTU1d+X+i/tyUROnrJoZlL765Un5C1
	 R+dWHff4cvNbsMCHvaeP/gUr66TV02W4eFEGjfvIq3HQn5cBEVoUjzNp/SCveK6aCUgDD
	 OVXh4LINjsn/YGsA+Y5Qs4DfPa4eeSMQsDIZfO84nKHZyLKEqj3oxSDUNm1q+Bv6JlzwD
	 9L+NIhvoCi/jS6hvmdplWTlZnmRvcac9nEfYp/kQv4GAJsqn+YrB1Y7faFeT0rFKf/DI6
	 R9rqgu7wt7839Sl80GoKu3T5J2PKXlJw3k5VLWeqWHpuaMOKjaRDqRmWwyE3r1TPzVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iRTmR7/CeEuuSx9Sqi5SBsymDcg90tY/XPJeKTXgyt4=;
	b=pwILC4KrNF4b4+v3jYNZck5gvY+enA7LnOZVpWBb8JPL2vQev+iyAqH7CnsEzcgtNueB
	 iKzagTGPqnfbapuTYBf12Pgeep9qH6GGuxvjcbBSsUOi8hPkHIs93T+6354qFkeLIgXju
	 kh/fj0wgqhMQRo4hs67g+fp5ENrdc76/Z7b4xwJtK679vKElZpfEXEcJQrNnqZnAXtYZZ
	 qoEhQYOyS7MDwQ6iU/DoTEAurFIKszyAKjkK2uT4iudDxeB89x+llmdPM3B7+K7XBQvzr
	 fETTIsZflK712XKDnl4ChN2CrwR4xWlUvyXii0JhC0oPBLvbPTwhRjHJrA2QknDrSHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtfmfKG+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0B1606A31D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtfmfKG+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 306ED1F00936;
	Thu, 17 Dec 2026 14:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518565;
	bh=iRTmR7/CeEuuSx9Sqi5SBsymDcg90tY/XPJeKTXgyt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MtfmfKG+ot6dxMNzHVGd6bv565+7F1GUav9eJhbBUty5ZPxKDD57oTcOdXA9XTUSp
	 aLVQH0LxkDkiLd+MfjwoNLoWyiaAL/GvUcTKjaIJmk9m2wPXkTAMvQzIZZrQjAYPGT
	 DfHVoG3jjdQkXcTRWCKRZQVgYV+bo51i80HVRudccTH1hkx8hZChE758Dwn/axnaAP
	 leHFDZqLUmUDidgLLGbZ6bsBhq80bWj1ewAESpPXmcvPuFfZ043/4RUGrhLx0zMBrS
	 O8twdmHKNFTczLuDZOGNDnLYwtcBanOvrVd+bvAPIka46S5eSCTiD1zld/qG0jrcfx
	 fJVPL8Mj+FZvA==
Message-ID: <sashiko-outbox-275503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pmdomain: imx8mp-blk-ctrl: Put regmap in cache-only
 mode while powered off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261217142839.2591554-1-stefan.ghetu@nxp.com>
References: <20261217142839.2591554-1-stefan.ghetu@nxp.com>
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
Date: Thu, 17 Dec 2026 14:42:44 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] pmdomain: imx8mp-blk-ctrl: REGCACHE_NONE bypasses cache_only
  on regmap writes
- [Medium] pmdomain: imx8mp-blk-ctrl: async pm_runtime_put() breaks HSIO
  probe rollback
- [Medium] pmdomain: imx8mp-blk-ctrl: GENPD_NOTIFY_PRE_OFF race while
  regmap cache-only
- [Medium] pmdomain: imx8mp-blk-ctrl: debugfs exposed before regmap
  enters cache-only
- [Medium] pmdomain: imx8mp-blk-ctrl: probe rollback leaves regmap
  non-cache-only on off
- [Medium] pmdomain: imx8mp-blk-ctrl: remove() leaves regmap
  non-cache-only before detach
--

commit 2e457e89b111008732a803ce7cf106a8c93b8f40
Author: Daniel Baluta <daniel.baluta@nxp.com>

pmdomain: imx8mp-blk-ctrl: Put regmap in cache-only mode while powered off

This commit wraps the per-SoC bus power domain notifier in imx8mp-blk-ctrl
to keep the regmap in cache-only mode while the bus domain is off, and
registers the notifier and syncs the initial cache-only state before
calling of_genpd_add_provider_onecell().

Link: https://lore.kernel.org/all/20220620134758.1286480-1-aisheng.dong@nxp=
.com/

> diff --git a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c b/drivers/pmdomain/im=
x/imx8mp-blk-ctrl.c
> index e967ae7eda309..e8be48a6c6df1 100644
> --- a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
> +++ b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c

[ ... ]

> @@ -608,6 +609,29 @@ static int imx8mp_blk_ctrl_gpc_notifier(struct notif=
ier_block *nb,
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
> +	if (action =3D=3D GENPD_NOTIFY_ON)
> +		regcache_cache_only(bc->regmap, false);
> +
> +	ret =3D bc->power_notifier_fn(nb, action, data);
> +
> +	if (action =3D=3D GENPD_NOTIFY_PRE_OFF && ret !=3D NOTIFY_BAD)
> +		regcache_cache_only(bc->regmap, true);
> +
> +	return ret;
> +}

[Severity: Medium]
Does regcache_cache_only(bc->regmap, true) actually block regmap writes
when regmap_config leaves cache_type unset (REGCACHE_NONE)?

When cache_type is REGCACHE_NONE, regcache_init() sets map->cache_bypass
to true.  Unlike _regmap_read(), _regmap_write() only checks
map->cache_only when !map->cache_bypass:

drivers/base/regmap/regmap.c:_regmap_write() {
	...
	if (!map->cache_bypass && !map->defer_caching) {
		ret =3D regcache_write(map, reg, val);
		if (ret !=3D 0)
			return ret;
		if (map->cache_only) {
			map->cache_dirty =3D true;
			return 0;
		}
	}

	ret =3D map->reg_write(context, reg, val);
	...
}

Any stray regmap_write() (or raw/noinc regmap access) while the bus domain
is off will therefore bypass cache_only and access powered-off MMIO
hardware, which can hang the SoC instead of returning -EBUSY.

> @@ -641,6 +665,9 @@ static int imx8mp_blk_ctrl_probe(struct platform_devi=
ce *pdev)
>  		return dev_err_probe(dev, PTR_ERR(bc->regmap),
>  				     "failed to init regmap\n");
> =20
> +	/* The bus domain state is unknown here, assume it is off */
> +	regcache_cache_only(bc->regmap, true);

[Severity: Medium]
Can a debugfs reader access powered-off registers before
regcache_cache_only(bc->regmap, true) runs?

devm_regmap_init_mmio() publishes the debugfs registers file synchronously
via regmap_debugfs_init() while cache_only is still false:

CPU0                              CPU1
imx8mp_blk_ctrl_probe()
  devm_regmap_init_mmio()
    regmap_debugfs_init()
                                  regmap_map_read_file()
                                    regmap_read()  <-- MMIO while off
  regcache_cache_only(..., true)

During module load or deferred probe after userspace is running, a
concurrent read of the debugfs registers file in this window hits
powered-off MMIO hardware and can hang the SoC.

[ ... ]

> @@ -768,17 +796,35 @@ static int imx8mp_blk_ctrl_probe(struct platform_de=
vice *pdev)
>  		bc->onecell_data.domains[i] =3D &domain->genpd;
>  	}
> =20
> -	ret =3D of_genpd_add_provider_onecell(dev->of_node, &bc->onecell_data);
> +	/*
> +	 * Register the bus notifier before the domains become reachable by
> +	 * consumers, so that the regmap cache-only state always tracks the
> +	 * bus domain state when a blk-ctrl domain is powered on.
> +	 */
> +	bc->power_nb.notifier_call =3D imx8mp_blk_ctrl_bus_notifier;
> +	ret =3D dev_pm_genpd_add_notifier(bc->bus_power_dev, &bc->power_nb);
>  	if (ret) {
> -		dev_err_probe(dev, ret, "failed to add power domain provider\n");
> +		dev_err_probe(dev, ret, "failed to add power notifier\n");
>  		goto cleanup_pds;
>  	}
> =20
> -	bc->power_nb.notifier_call =3D bc_data->power_notifier_fn;
> -	ret =3D dev_pm_genpd_add_notifier(bc->bus_power_dev, &bc->power_nb);
> +	/*
> +	 * The bus domain may already be on, in which case no GENPD_NOTIFY_ON
> +	 * is delivered. Resume it once to bring the regmap out of cache-only
> +	 * mode in that case.
> +	 */
> +	ret =3D pm_runtime_resume_and_get(bc->bus_power_dev);
> +	if (ret < 0) {
> +		dev_err_probe(dev, ret, "failed to power up bus domain\n");
> +		goto cleanup_bus_notifier;
> +	}

[Severity: Medium]
Could GENPD_NOTIFY_PRE_OFF fire in the window between
dev_pm_genpd_add_notifier() and pm_runtime_resume_and_get() while
bc->regmap is still in cache-only mode?

dev_pm_domain_attach_by_name() already queued genpd_power_off_work on the
bus domain, so if the bus domain is already on it can power off before
pm_runtime_resume_and_get() pins it awake:

CPU0                              kworker
imx8mp_blk_ctrl_probe()
  dev_pm_genpd_add_notifier(...)
                                  genpd_power_off_work_fn()
                                    imx8mp_blk_ctrl_bus_notifier(PRE_OFF)
                                      imx8mp_hsio_power_notifier()
                                        regmap_set_bits(...)  <-- -EBUSY
  pm_runtime_resume_and_get(...)

Because imx8mp_blk_ctrl_bus_notifier() only clears cache_only on
GENPD_NOTIFY_ON, the unchecked regmap_set_bits() for USB_CLOCK_MODULE_EN
is silently dropped with -EBUSY, and imx_pgc_power_down() times out on the
ADB400 handshake.  Resuming bc->bus_power_dev before registering the
notifier (or clearing cache_only on GENPD_NOTIFY_PRE_OFF before invoking
bc->power_notifier_fn()) would close this window.

> +	regcache_cache_only(bc->regmap, false);
> +	pm_runtime_put(bc->bus_power_dev);
> +
> +	ret =3D of_genpd_add_provider_onecell(dev->of_node, &bc->onecell_data);
>  	if (ret) {
> -		dev_err_probe(dev, ret, "failed to add power notifier\n");
> -		goto cleanup_provider;
> +		dev_err_probe(dev, ret, "failed to add power domain provider\n");
> +		goto cleanup_bus_notifier;
>  	}

[Severity: Medium]
Should this be pm_runtime_put_sync() rather than asynchronous
pm_runtime_put()?

If of_genpd_add_provider_onecell() or bc_data->probe() fails before the
async idle work runs, cleanup_bus_notifier removes bc->power_nb while
pgc_hsiomix is still powered on.  dev_pm_domain_detach() then cancels the
pending idle via pm_runtime_disable() and queues genpd_power_off_work
without the HSIO notifier registered, so imx_pgc_power_down() times out on
the ADB400 power-down handshake.

Using pm_runtime_put_sync(), as imx8m_blk_ctrl_put_boot_on() does, ensures
the bus domain powers down while its notifier is still registered.

[ ... ]

> @@ -793,6 +839,8 @@ static int imx8mp_blk_ctrl_probe(struct platform_devi=
ce *pdev)
> =20
>  cleanup_provider:
>  	of_genpd_del_provider(dev->of_node);
> +cleanup_bus_notifier:
> +	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
>  cleanup_pds:
>  	for (i--; i >=3D 0; i--) {
>  		pm_genpd_remove(&bc->domains[i].genpd);

[Severity: Medium]
Is a regcache_cache_only(bc->regmap, true) call missing in
cleanup_bus_notifier?

If probe fails while the bus domain is still on, removing bc->power_nb
leaves cache_only false as dev_pm_domain_detach() queues bus domain
power-off, while bc->regmap and its debugfs registers file remain live
until devres_release_all() runs after probe returns:

CPU0                              CPU1
imx8mp_blk_ctrl_probe()
  dev_pm_genpd_remove_notifier()
  dev_pm_domain_detach()
    genpd_queue_power_off_work()  -> bus domain powers off
                                  regmap_map_read_file()
                                    regmap_read()  <-- MMIO while off
devres_release_all()
  regmap_debugfs_exit()

A concurrent debugfs read in that window accesses powered-off MMIO
hardware and can hang the SoC.

[Severity: Medium]
Does imx8mp_blk_ctrl_remove() have the same teardown gap when it calls
dev_pm_genpd_remove_notifier(bc->bus_power_dev)?

If the bus domain is powered on during driver removal, removing
bc->power_nb without calling regcache_cache_only(bc->regmap, true) lets
dev_pm_domain_detach() power off the bus domain while bc->regmap remains
out of cache-only mode until devres_release_all() tears down debugfs,
allowing a concurrent debugfs read to access powered-off MMIO hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217142839.2591=
554-1-stefan.ghetu@nxp.com?part=3D1
