Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520605;
	b=K49QEzHNRWv5e4063pIh6qlJ4cdFbGkU9afnNzWn0i/PBUjMcpAaXyXIsKNkKHWAcOtR
	 WT7rTLZbl14H/2AM/jKMP6TH3gvBQT/vnsf59XIE6Y5FhdmmrHkLqyaRg360RtSQ9iJlD
	 SjbXabO/wwH1u0sqksrarFvXCvsg1yPkLr62v8JTXMdqhOTJxcgdoHKW8SfXnpjVWsHhw
	 kSpR1g9bqthG93zTquafFdf5V6cd3KmU4/vfhyJTJz810pCc9Lq1FLEcnPoqpYJGTVqC6
	 kb1xHEnQZZXVrR8d5gdidhZVB2veVJvJbyjyhknZwolKKCzBX/5LavWnduHqrIXfeBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B3Em21IyEUIWTSf8ELDs+GDXBP/K+cmM8nBzajgZ7CY=;
	b=2ZNbgh8MKHxAV8teszl0QYZBGHUa8qNbL/s4YtVRnd6sd6nPFqGBCvA1tS+a12c7lxvR
	 +MGw4oV61HSahsV9ix6tvkjgcNfgk1H9qz8XuETvG9GnMz2J+YiaN+nck5ItC9RmPC/V1
	 2d7qM1dZVpsLjZX/hjbMMv7PeGzPQVJr4LEXjuISL4N1K8m5Pf9LPHlV1XBVSZ8SrNiuR
	 FPUZtEsMWn7PFp6QWaJNBVZFFTSpH75VsGdDzXv22TMZw+7p5lVHX28YwvbHN9siN4gpn
	 WO0oDDxsH9IiNto5K5GR9VyKnaav/nWEQKcSurkI9E7MWMqSmu/64w+xacn3LJOjvew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbn0QRRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CCF606A31D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 15:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbn0QRRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC98F1F000D9;
	Thu, 17 Dec 2026 15:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520605;
	bh=B3Em21IyEUIWTSf8ELDs+GDXBP/K+cmM8nBzajgZ7CY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mbn0QRRkESlhbc/FhQo/v2nsA300GQbzdzcVceYftW2a9VArHkgw5JRzKfqiWXexV
	 64uPJa+wr0JVrn3lg6Hdrp7M513iIQ+CfLTqDqZzMiZqSjVwDHwm+S2FxWLIYJ6DhS
	 42QmPXZSZ2BCd6gCLJcHz++WcVLBT4DV1gwVjABiz76k/HxTp6KnKtadmJzMsc9T7h
	 XbKWmTcjYbXULY8hsAkBL/JeCFYkRkVA7Mlurk0y4QDm4XmAVI0HBXXjdoF6IPg+9h
	 Txx3ULTPW2ESsiphXkEd1gNDTH1WBmS1bywFGB58ajpg37DrWTU6lQ++xmoUMnERCM
	 8a1UhXf588ltQ==
Message-ID: <sashiko-outbox-275536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] pmdomain: imx8m-blk-ctrl: Put regmap in
 cache-only mode while powered off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261217145754.2601603-3-stefan.ghetu@nxp.com>
References: <20261217145754.2601603-1-stefan.ghetu@nxp.com>
 <20261217145754.2601603-3-stefan.ghetu@nxp.com>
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
Date: Thu, 17 Dec 2026 15:16:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pmdomain: imx8m-blk-ctrl: remove() drops bus notifier before
  async put
- [Medium] pmdomain: imx8m-blk-ctrl: debugfs race after bus notifier
  removal
- [Medium] pmdomain: imx8m-blk-ctrl: debugfs race before cache-only in
  probe()
--

commit c31c4f491fe539cef43d3b6fed671df6a4d57fc5
Author: Stefan Ghetu <stefan.ghetu@nxp.com>

pmdomain: imx8m-blk-ctrl: Put regmap in cache-only mode while powered off

This commit keeps the blk-ctrl regmap in cache-only mode whenever the bus
power domain is off, toggling cache-only state from a wrapper around the bus
genpd notifier and resuming the bus domain for the duration of probe().

Link: https://lore.kernel.org/all/20220620134758.1286480-1-aisheng.dong@nxp=
.com/

> diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx=
/imx8m-blk-ctrl.c
> index 0b70797e758a7..25305cc1b65b8 100644
> --- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> +++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c

[ ... ]

> @@ -319,6 +344,9 @@ static int imx8m_blk_ctrl_probe(struct platform_devic=
e *pdev)
>  		return dev_err_probe(dev, PTR_ERR(bc->regmap),
>  				     "failed to init regmap\n");
> =20
> +	/* The bus domain state is unknown here, assume it is off */
> +	regcache_cache_only(bc->regmap, true);
> +
>  	bc->domains =3D devm_kzalloc_objs(dev, struct imx8m_blk_ctrl_domain,
>  					bc_data->num_domains);
>  	if (!bc->domains)

[Severity: Medium]
Can a concurrent regmap debugfs read hit the hardware before
regcache_cache_only(bc->regmap, true) runs?

devm_regmap_init_mmio() synchronously calls regmap_attach_dev() ->
regmap_debugfs_init(), which exposes the debugfs registers file with
cache_only still false before returning:

CPU0 (probe)                        CPU1 (debugfs)
devm_regmap_init_mmio()
  regmap_debugfs_init()
                                    regmap_read_debugfs()
                                      _regmap_read()  <-- MMIO while bus off
regcache_cache_only(..., true)

Because CONFIG_IMX8M_BLK_CTRL is tristate (and probe can also defer or
rebind after userspace starts), regmap_debugfs_root is already initialized.
A debugfs read in that window while the bus domain is off issues an MMIO
read and hangs the SoC.

[ ... ]

> @@ -497,11 +528,12 @@ static int imx8m_blk_ctrl_probe(struct platform_dev=
ice *pdev)
>  		dev_pm_domain_detach(bc->domains[i].power_dev, true);
>  	}
> =20
> -	if (bc_data->boot_state_readable)
> -		pm_runtime_put_sync(bc->bus_power_dev);
> +	/* Sync, to power down the bus domain before its notifier is removed */
> +	pm_runtime_put_sync(bc->bus_power_dev);
> =20
>  cleanup_notifier:
>  	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
> +	regcache_cache_only(bc->regmap, true);
>  cleanup_bus_link:
>  	device_link_remove(dev, bc->bus_power_dev);
>  cleanup_bus:

[Severity: Medium]
Can a debugfs read still reach the powered-off blk-ctrl between
dev_pm_genpd_remove_notifier() and regcache_cache_only(bc->regmap, true)?

Because bc->regmap is devm-managed, its debugfs registers file remains
readable until probe failure or imx8m_blk_ctrl_remove() returns.  If a
child power domain such as pgc_mipi under pgc_dispmix kept the bus genpd
active across pm_runtime_put_sync() and powers it off right after the
notifier is removed, cache_only stays false:

CPU0 (teardown)               CPU1 (bus genpd)     CPU2 (debugfs)
dev_pm_genpd_remove_notifier()
                              genpd_power_off()
                                                   regmap_read_debugfs()
                                                     _regmap_read()
                                                     <-- MMIO while bus off
regcache_cache_only(..., true)

The same window exists in imx8m_blk_ctrl_remove().  Simply swapping the two
calls is not enough on its own, since a concurrent GENPD_NOTIFY_ON before
dev_pm_genpd_remove_notifier() takes the genpd lock would clear cache_only
again.

[ ... ]

> @@ -527,6 +559,7 @@ static void imx8m_blk_ctrl_remove(struct platform_dev=
ice *pdev)
>  	}
> =20
>  	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
> +	regcache_cache_only(bc->regmap, true);
> =20
>  	device_link_remove(&pdev->dev, bc->bus_power_dev);
>  	dev_pm_domain_detach(bc->bus_power_dev, true);

[Severity: Medium]
Does imx8m_blk_ctrl_remove() unregister bc->power_nb before a pending
asynchronous pm_runtime_put(bc->bus_power_dev) has powered down the bus
domain?

imx8m_blk_ctrl_probe() now unconditionally queues an asynchronous
pm_runtime_put(bc->bus_power_dev) for all SoCs.  If that idle request has
not yet run on pm_wq when imx8m_blk_ctrl_remove() executes,
dev_pm_domain_detach() cancels the pending RPM_REQ_IDLE via
pm_runtime_disable() -> __pm_runtime_barrier() and then queues bus genpd
power-off without the notifier:

CPU0 (remove)                       kworker (pm_wq)
[RPM_REQ_IDLE queued by probe()]
dev_pm_genpd_remove_notifier()
dev_pm_domain_detach()
  genpd_dev_pm_detach()
    pm_runtime_disable()
      __pm_runtime_barrier()
        cancel_work_sync()
    genpd_queue_power_off_work()
                                    genpd_power_off_work_fn()
                                      imx_pgc_power_down()
                                        <-- hskack timeout (no PRE_OFF)

Without GENPD_NOTIFY_PRE_OFF running the per-SoC blk-ctrl handshake setup,
imx_pgc_power_down() times out polling hskack and fails bus power-down.
Flushing bc->bus_power_dev synchronously (e.g. pm_runtime_idle() or
pm_runtime_suspend()) before dev_pm_genpd_remove_notifier() would mirror
the probe error path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217145754.2601=
603-1-stefan.ghetu@nxp.com?part=3D2
