Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520767;
	b=NRWjACDiHWlIMKF5lulXiibNMxCu/5viRC4+PobU73bzbNPv7TPssmsTswpxFbq65C5s
	 yHJlW2PU91DN7KFHrUrPhkaqbWRizkmFZLBOGUls2fbIlasog1dMlR2gst0Qy13aceJ+3
	 YIlmEL4Y2YgNKu7/Nz5MWA3Qf6xEEHpejnWcHcMWyxo9eYU8kTPXRnWnqw/ncVoHjjNAH
	 W8xcWqTyId1dPPoQiXQOdMWO6AObIaY8Tam446oCmUqUoqYD0ZP6fVk4iNERPaPNdoHxS
	 oH392qzc1yA7J12R+XpUyhWMzDQyCfLtc0b3UXyQ//ABQbGFkktqS7bQo40QUAQn5YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6GclxwbZg7uoAAlRAoKbS8iAuZJMdYIthYUAT4jvX0s=;
	b=xCjd1+UsL/rPrB6AEs2/xkgN9XxaKnp4IpZjh0VQn0963fdQOfYRegBzpADlbKp+Avgb
	 NlQZb/jbb7uIRaSjuMDgPNm3ltAWq5AAjioJHNfb77sITQhH98Xe2jwF3NHFpK9EQPRS6
	 +F1loYaNai+OaUFi68uBtMV8FTsVaOHGWa/Bsw+Z3WGNuZTRBCp5fr2diSZiKSShQmblv
	 8wTaQkLXkPDpXJGL5dPpVtV/RruYot8N1LTqxb6Kdf467NcGuUr1Rll40OhuKJRrdz4Zg
	 E8JAVj2DBKNMNPK3FsMp85hlQ3drY0Vc7G4/CjVpCjwW5WmEYXAekW4CSxtSIYNehqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTO54y8f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C32606A334
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 15:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTO54y8f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E511F000DB;
	Thu, 17 Dec 2026 15:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520767;
	bh=6GclxwbZg7uoAAlRAoKbS8iAuZJMdYIthYUAT4jvX0s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iTO54y8fivioiF8OM+S+yi/CF9Mii0rr8XSR/EjIeUWhd596Ug77KtPx87KOLsAtw
	 uyRp14NsbQ/J78g/G/V0pC4R/Jc0Qqm874E+YwKSVNs0ovG4i/wMAfCEXP49H0JRNQ
	 pEaP8tlFKmighVQgwj2KjhiICyG+s5/g1/uGkNP0C027ebCVIlQbDGKLWff1JDRb50
	 DaGqDydaeu8Vc5ArsZMrj1hao1HR3n8a0S3T61WlSa1c8AFn1nAwP8g41f/iFNePYJ
	 b5dRIggem2nsYUPsYl9sVAVn0sm6RS0NsCkeKlhPvLWmf85HFMCtyQY8gO+aXK04ZK
	 Fb3nkW36uQV8Q==
Message-ID: <sashiko-outbox-275548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] pmdomain: imx8mp-blk-ctrl: Put regmap in
 cache-only mode while powered off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261217145754.2601603-2-stefan.ghetu@nxp.com>
References: <20261217145754.2601603-1-stefan.ghetu@nxp.com>
 <20261217145754.2601603-2-stefan.ghetu@nxp.com>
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
Date: Thu, 17 Dec 2026 15:19:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: imx8mp-blk-ctrl: remove() drops bus notifier before
  sync suspend
- [Medium] pmdomain: imx8mp-blk-ctrl: teardown race before
  regcache_cache_only(true)
--

commit 7b41dd94bd0d3a5b329b51fd703c758753fe6fd9
Author: Daniel Baluta <daniel.baluta@nxp.com>

pmdomain: imx8mp-blk-ctrl: Put regmap in cache-only mode while powered off

This commit keeps the imx8mp-blk-ctrl regmap in cache-only mode while the
bus power domain is off by tracking its state in a bus genpd notifier
wrapper.  It also keeps the bus domain resumed during probe and restores
cache-only mode on probe failure and removal.

Link: https://lore.kernel.org/all/20220620134758.1286480-1-aisheng.dong@nxp=
.com/

> diff --git a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c b/drivers/pmdomain/im=
x/imx8mp-blk-ctrl.c
> index e967ae7eda309..15bb3737865fa 100644
> --- a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
> +++ b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c

[ ... ]

> @@ -789,10 +835,18 @@ static int imx8mp_blk_ctrl_probe(struct platform_de=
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
> +	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
> +	regcache_cache_only(bc->regmap, true);
>  cleanup_pds:

[Severity: Medium]
Can a concurrent regmap debugfs read still hit unpowered hardware between
dev_pm_genpd_remove_notifier() and regcache_cache_only(bc->regmap, true)?

Because bc->regmap is managed via devm_regmap_init_mmio(), its debugfs
registers file stays live until devres_release_all() runs after probe
failure or remove returns.

At cleanup_bus_pm, pm_runtime_put_sync() does not guarantee the bus genpd
powered off (for example if genpd->stay_on is set), leaving cache_only
false across dev_pm_genpd_remove_notifier().  The same window exists in
imx8mp_blk_ctrl_remove() after detaching child domains sharing the bus genp=
d.

CPU0 (teardown)                   CPU1 (pm_wq)              CPU2 (debugfs)
dev_pm_genpd_remove_notifier()
                                  genpd_power_off_work_fn()
                                    genpd_power_off()
                                      (no notifier runs)
                                                            regmap_read()
                                                              MMIO read
                                                              <-- SoC hang
regcache_cache_only(regmap, true)

Simply swapping the two lines would not close this, because a concurrent
GENPD_NOTIFY_ON before dev_pm_genpd_remove_notifier() can clear cache_only
again.

[ ... ]

> @@ -824,6 +878,7 @@ static void imx8mp_blk_ctrl_remove(struct platform_de=
vice *pdev)
>  	}
> =20
>  	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
> +	regcache_cache_only(bc->regmap, true);
> =20
>  	device_link_remove(&pdev->dev, bc->bus_power_dev);
>  	dev_pm_domain_detach(bc->bus_power_dev, true);

[Severity: Medium]
Does imx8mp_blk_ctrl_remove() leave a pending async runtime suspend on
bc->bus_power_dev to power off the bus domain without its notifier?

imx8mp_blk_ctrl_probe() now resumes bc->bus_power_dev and releases it with
async pm_runtime_put().  If remove runs before that work completes,
dev_pm_genpd_remove_notifier() unregisters bc->power_nb before
dev_pm_domain_detach() -> genpd_dev_pm_detach() runs.

genpd_dev_pm_detach() calls pm_runtime_disable(), cancelling the queued
async suspend via __pm_runtime_barrier(), then queues
genpd_queue_power_off_work() with no notifier registered.  For HSIO
blk-ctrl, the ADB400 power-down handshake in imx_pgc_power_down() times out.

Synchronously suspending bc->bus_power_dev before removing the notifier
would match the probe error path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217145754.2601=
603-1-stefan.ghetu@nxp.com?part=3D1
