Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978621;
	b=o6o6EM4P2gZ/u53jFx8xmPbskgz2lP1gnefcwSHH3XFjlLVqBBUDcBLzFCKnWANHPbk+
	 rpY9eM6Gqd4upoUfUVtu/csOMk6px+TzgYH+xz/ol8cns426oZn3cJGD681ltPwZZ0N8+
	 OTpfAlHUSyDb9CQNrENIvkJUbDeztxZGNKN0+VtgAj6/gpqYm9hUK5caqqasHAhLyXDnZ
	 b0IA9jLJwieEsNRVktii9mJtM1VjcQCrjJxVPe5LdzLesbvTUFRSCM8FCZ4jfNSTmbohT
	 41ikKac0WngkQn3pvIN2vHIR4sX8NlkhTG4puTVOt6HrKHjM4UCEyWYqLxMzb8cVrXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fQJA/Nj6IkSziDfjaP8IdYQNINTC0BspEeqRWOOAWkc=;
	b=uKwSeIjZScHGD2TTP9p5WIelTPpsAWzmoFhsSWqNlrvI9J5Zry4rs6j7XNi2Bt6gPFAY
	 WN+9AkeF8GIGBICDyRrliGz/Og3OX7LIoMY3khyK2PjtQP7xZZNqwJSXaQNtTOLkRCF8H
	 FLk/fzcoMz34OFRNDi8mNzyDAjtbH8sUJDWu2ifgV76eJJDt0VEyVHotk7OadF0QFaxLM
	 WqH1PhHKOGau+U6egEQQSjhV6YCs7qcFkJKVKzx7hpnwDPny1NFScb8B2Yom4cVqnvxOi
	 8ccSfTt7BzYhp1JrEO0ZKy4+U1p4MgGMPwthTqFDP4DR9KyeA5wceiYR7FOKvOH9Qzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMpsBy1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB20606A32D;
	Fri, 11 Dec 2026 08:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMpsBy1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5881F1F0092B;
	Fri, 11 Dec 2026 08:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978620;
	bh=fQJA/Nj6IkSziDfjaP8IdYQNINTC0BspEeqRWOOAWkc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AMpsBy1zV767Dgu8JY2Q6us6W2K2wruLiPddltPNDGQ4DZJDfenvha2ODVYgb3PJj
	 9U7oXZW0rWx4fLsY0U5DshKAbMdRr6LUhgaiGRaVxy63DAWjaPGgwBsYjh0YSnyxnt
	 9UHwzv7GLTxRHtsn6ionbTrBJzHTwnbC3flmhUrEzqmvbhktE0VUR0fGp4gBUE+/K+
	 uIJYfCFxW9/akAJgRVMxqx9MTVp5Z4EjgnfDWe09AvqV4eXFJ51ohvqdtRfQTfXNTw
	 4D050LAa7ukZauUkQjwhPRuT5s12KpOipU9dsaeaVdzN5Xbe8Gr8rwQKJCG5CjuR6q
	 irVmEzDcB6R9Q==
Message-ID: <sashiko-outbox-262898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of
 platform devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: imx@lists.linux.dev, linux-amlogic@lists.infradead.org, linux-sunxi@lists.linux.dev, Frank.Li@kernel.org, neil.armstrong@linaro.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net>
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net>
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
Date: Fri, 11 Dec 2026 08:43:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: stmmac: stmmac_pltfr_shutdown() breaks PHY Wake-on-LAN
  on power-off
- [Medium] net: stmmac: stmmac_pltfr_shutdown() leaves
  priv->service_task uncanceled
- [Low] net: stmmac: TOCTOU race checking device_may_wakeup() outside
  rtnl_lock()
--

commit ab91aa2f3b205275fc1c6c7901c299f26b07f4c2
Author: Alexey Charkov <alchark@flipper.net>

net: stmmac: Stop the DMA on shutdown of platform devices

This commit adds a stmmac_pltfr_shutdown() helper to detach and close runni=
ng
stmmac platform devices on shutdown while skipping power-off when Wake-on-L=
AN
is armed, and wires it into all stmmac platform glue drivers.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c b/driv=
ers/net/ethernet/stmicro/stmmac/stmmac_platform.c
> index fc5c62b775886..a7ccd67ae00e2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c

[ ... ]

> @@ -913,6 +914,28 @@ void stmmac_pltfr_remove(struct platform_device *pde=
v)
>  }
>  EXPORT_SYMBOL_GPL(stmmac_pltfr_remove);
> =20
> +/**
> + * stmmac_pltfr_shutdown
> + * @pdev: pointer to the platform device
> + * Description: Closes a running interface, so that the DMA stops before
> + * kexec hands its buffers to the next kernel. Leaves an interface armed=
 for
> + * Wake-on-LAN alone on power-off.
> + */
> +void stmmac_pltfr_shutdown(struct platform_device *pdev)
> +{
> +	struct net_device *ndev =3D platform_get_drvdata(pdev);
> +
> +	if (system_state =3D=3D SYSTEM_POWER_OFF && device_may_wakeup(&pdev->de=
v))
> +		return;

[Severity: Medium]
Does checking only device_may_wakeup(&pdev->dev) break PHY-handled
Wake-on-LAN on power-off?

In stmmac, device_set_wakeup_enable(priv->device, !!wolopts) is only called
from stmmac_mac_wol_set() for MAC-handled modes.  When a wakeup-capable PHY
handles Wake-on-LAN, phylink_ethtool_set_wol() strips the PHY-handled modes
before calling the MAC (and platforms with STMMAC_FLAG_USE_PHY_WOL never
even mark priv->device wakeup-capable), so wakeup is enabled on the PHY
device and tracked in ndev->ethtool->wol_enabled while
device_may_wakeup(&pdev->dev) stays false.

On SYSTEM_POWER_OFF, stmmac_pltfr_shutdown() then falls through to
dev_close(ndev) -> stmmac_release() -> phylink_disconnect_phy() ->
phy_detach_internal(), which asserts the PHY reset and disarms PHY
Wake-on-LAN.  Checking ndev->ethtool->wol_enabled (or phy_may_wakeup() on
ndev->phydev) alongside device_may_wakeup(&pdev->dev) would cover both MAC
and PHY Wake-on-LAN.

Once PHY Wake-on-LAN is preserved here, sun8i_dwmac_shutdown() will also
need to avoid calling sun8i_dwmac_exit() when stmmac_pltfr_shutdown() leaves
the interface up, so it does not disable gmac->regulator or unpower the
internal PHY.

> +
> +	rtnl_lock();

[Severity: Low]
Can checking device_may_wakeup(&pdev->dev) before rtnl_lock() race with a
concurrent ethtool Wake-on-LAN update during power-off?

kernel_shutdown_prepare(SYSTEM_POWER_OFF) calls device_shutdown() without
freezing userspace, so ethtool can arm Wake-on-LAN under rtnl_lock() while
shutdown is running:

CPU0 (shutdown)                   CPU1 (ethtool)
stmmac_pltfr_shutdown()
  device_may_wakeup() -> false
                                  rtnl_lock()
                                  ethnl_ops_begin() -> present
                                  stmmac_mac_wol_set()
                                    device_set_wakeup_enable(..., true)
                                  rtnl_unlock()
  rtnl_lock()
  netif_device_detach(ndev)
  dev_close(ndev)                 <-- resets PHY despite WoL armed
  rtnl_unlock()

Moving the SYSTEM_POWER_OFF wakeup check inside rtnl_lock() before
netif_device_detach(ndev) serializes it with ethnl_ops_begin() and
dev_ethtool_locked(), which check netif_device_present() under rtnl_lock().

> +	netif_device_detach(ndev);
> +	if (netif_running(ndev))
> +		dev_close(ndev);
> +	rtnl_unlock();
> +}

[Severity: Medium]
Can an uncanceled priv->service_task run after stmmac_pltfr_shutdown()
returns and runtime-resume the device?

If stmmac_global_err() queued priv->service_task while the interface was up
and userspace then closed the interface so pm_runtime_put() suspended
pdev->dev to RPM_SUSPENDED, device_shutdown() calls pm_runtime_get_noresume=
()
without disabling runtime PM.  Because stmmac_pltfr_shutdown() neither clea=
rs
STMMAC_RESET_REQUESTED nor cancels priv->service_task, stmmac_reset_subtask=
()
can still execute after shutdown:

CPU0 (shutdown)             kworker (priv->wq)
stmmac_pltfr_shutdown()
  rtnl_lock()
  netif_device_detach(ndev)
  rtnl_unlock()
                            stmmac_reset_subtask()
                              rtnl_lock()
                              dev_open(priv->dev, NULL)
                                __dev_open()
                                  pm_runtime_resume(dev->dev.parent)
                                    stmmac_runtime_resume()
                                      <-- re-enables clocks after shutdown

Before returning -ENODEV for the detached netdev, __dev_open() calls
pm_runtime_resume(dev->dev.parent), which invokes stmmac_runtime_resume() ->
stmmac_bus_clks_config(priv, true) on glue drivers using stmmac_pltfr_pm_ops
and re-enables stmmac_clk, pclk, and platform clks_config() while parent and
supplier devices are shutting down.

Clearing STMMAC_RESET_REQUESTED under rtnl_lock() and calling
cancel_work_sync(&priv->service_task) after rtnl_unlock() would prevent
reset work from running after shutdown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-rk-dwmac-s=
hutdown-v2-1-712cef3a9764@flipper.net?part=3D1
