Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636367;
	b=yOtJoD+YxBaseZlbk/TcStZOk+PVLe0ZwDg6x51G84T54M5ddp4pW2LZ0vN+rO+7heJN
	 GgDxl385D4M6sh+oJHjzUWwuK6iKdAnzBDM4yycW9T8PjeHTHk7HLuxXrUZmmCEOgv/AL
	 zeDLSYZh39UOppLfUch5EQkO57xLgb3fftEZAGX1jv1HNs/ke3PvtQ39/K/fhkXb2/eKS
	 3znhA0BTHe6nNoDeweDVlS1eO6nIl2WpyMX7jy9VOSRSftNle+KMrRd65y5gLGsjrx6r6
	 PKer6WRl4Y/AXat17prP163/OMRaHSwF32TwcJUHHezHLdBJN3u0fjOkpBIcRJW3I4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=y7b0ahf73YeoNFlr7IS7iBCZXFWB9QgCR83J7L9K6D4=;
	b=4mR8mV/ZRGI3t9c+RJ204Wjym9WIPMtapoP01WlDtT3h2ROfD+brx8ehJ21NiGUT4Y2S
	 /Bvnyenmp98OgKom+9h7Ga32+otgf4Ci0amw9aGVaFyq1Usq7+5nOVPnHn8/q4n5bZALW
	 jEPQo5VhPHjf2QI9kRuUpeN4oFSQL31Lyf9Os8oCAbbDjvSjy4ldwEV9jTHGhnXgkyFus
	 PwqrvZ6KDvSFqNXK5Ht2K/e0dHV+MKB+ly40cfTmkEeRNMz2PWn/tq+oRVcmDQgciiKtB
	 61Q5nchXMpU9NrfSBUJIDNSZDuB/AtLNjUwHs+0Iz1OVR4TtJY4BEjzVwPushk3RlhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUwbeSP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89965606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 09:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUwbeSP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235CE1F00936;
	Mon,  7 Dec 2026 09:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636367;
	bh=y7b0ahf73YeoNFlr7IS7iBCZXFWB9QgCR83J7L9K6D4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fUwbeSP2IR/kQ9aLlayrXj85Y2ncYC+1VEZnO1ofKOZWrOS5lp8BMab8tSRw+hwWD
	 YQrKEek4nnViJ0lCgbAD8G2UhzRiyPRRNWw2zetu30rqIVeQTlDfHwM3jTB96nOEtm
	 JY+ot+OQ5sP4sPO31ZPhEJN2OG1QL3Vcl+xqF+CF7UUZZDo85DMIGuPDfhSDJoWpWW
	 45+t0M7GBVLxq7gtbM3NG9FLRo7iET54rhZqNjxeBnf5TZ2srd3lJfuSLxe4zb5GZ0
	 jAjV6pikn7bfBxhPleN5j/k5lA2AXfX6fq8qyCJwXA1PHGcM4xTxB7c68t20x7wpbe
	 na031ptIY2/uw==
Message-ID: <sashiko-outbox-253713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] i3c: master: svc: fix clock balance when runtime PM is
 enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junyi Zhao" <junyi.zhao@amlogic.com>
Cc: linux-i3c@lists.infradead.org, imx@lists.linux.dev, Frank.Li@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207-i3c-bug-fix-v1-1-01a303d92417@amlogic.com>
References: <20261207-i3c-bug-fix-v1-1-01a303d92417@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:39:26 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] i3c: svc: clocks disabled in svc_i3c_master_remove() before
  IRQ is freed
--

commit 8b30b5826576683dc5729e559d61b33eb3624338
Author: Junyi Zhao <junyi.zhao@amlogic.com>

i3c: master: svc: fix clock balance when runtime PM is enabled

This commit checks the runtime PM status in svc_i3c_master_remove() and
disables and unprepares the controller clocks if the device is not
suspended.

> diff --git a/drivers/i3c/master/svc-i3c-master.c b/drivers/i3c/master/svc=
-i3c-master.c
> index 365969fbbd926..5994e5a43015f 100644
> --- a/drivers/i3c/master/svc-i3c-master.c
> +++ b/drivers/i3c/master/svc-i3c-master.c
> @@ -2167,6 +2167,13 @@ static void svc_i3c_master_remove(struct platform_=
device *pdev)
>  	i3c_master_unregister(&master->base);
>
>  	pm_runtime_disable(&pdev->dev);
> +	/*
> +	 * Runtime suspend may never have run before remove (e.g. CONFIG_PM
> +	 * disabled or runtime PM forbidden via sysfs), so balance the
> +	 * clk_bulk_prepare_enable() from probe here.
> +	 */
> +	if (!pm_runtime_status_suspended(&pdev->dev))
> +		clk_bulk_disable_unprepare(master->num_clks, master->clks);
>  }

[Severity: Medium]
Can clk_bulk_disable_unprepare() gate the controller clocks while
svc_i3c_master_irq_handler() is still active?

svc_i3c_master_probe() registers the IRQ with devm_request_irq(), so
free_irq() and its synchronize_irq() barrier do not run until
devres_release_all() executes after svc_i3c_master_remove() returns.

Because svc_i3c_master_bus_cleanup() resumes runtime PM with an
autosuspend delay and does not disable or synchronize master->irq, the
device is normally still active here when the clocks are gated.

CPU0                                CPU1
svc_i3c_master_remove()
  i3c_master_unregister()
    svc_i3c_master_bus_cleanup()
  pm_runtime_disable()
  clk_bulk_disable_unprepare()
                                    svc_i3c_master_irq_handler()
                                      readl(master->regs + SVC_I3C_MSTATUS)
                                      <-- MMIO access with clocks gated
devres_release_all()
  free_irq()

Accessing clock-gated registers in svc_i3c_master_irq_handler() can hang
the peripheral bus or trigger an external abort (SError).  Freeing
master->irq before disabling the clocks, or tearing down the clocks via
a devm action registered before devm_request_irq(), would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-i3c-bug-fi=
x-v1-1-01a303d92417@amlogic.com?part=3D1
