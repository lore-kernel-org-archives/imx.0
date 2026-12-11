Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969412;
	b=5gkSbWZ7swHYG5m1CMHOA8EhtanFswzfk2iplZzMCU35dn427yUTOT+SaXuyc2PWcRxL
	 dtapDFXh1PFFxqfb12KabMZTr5Lm4NJSpROko41D/HZRWEARYUrOlU74tClKFABywI5Oe
	 KaJw6QdJyzyzd2ctBZDTYm/Q7GYeH+xIifwhRH3dofyTXqGcKQg4og2bscBRQGycUNTgx
	 UQ36QV2vgBJ6klCyzOj6HbZPa/O01m7fgp+YO3phNVo5YFZ0DDEimyRlMc1anG1WRZmym
	 niHz10vO14Phltl343X7UkYtoz/s9g+MV7xlbYujQ9hyWbg7ksPVBjIuO3kUtJAVnRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1uKMwh5KFWTmgc7jmbPEh8S8U0Dz2eu5Z3CSwWaU0U4=;
	b=nZyanGyNr6mz0qIgfPX6bdfNBIIwelKrw6TORrvTgqTVjxoxlqerTZAWyU5jdBI3akzy
	 TKGOvhNHUktyz+TmjZplYqGB7Z1yMRYq09D375ah/JdzzY9zqSoMmGvmr/hzG5c4yujD0
	 8D12tMqsXIyid27qmwn1fvTpf4a3j0cIGPbH0y8bJ8S9RAuoe/LAdxYQrAQJnO0HZ+GEf
	 NehzLVk/CDdl7zYYxJYrfLXKn9LxdMLkzAGwv5IgOQhxgXgykN2u08ffMvJn8r6vvDdnv
	 o8OlQVmxq28HiDMT84FjSB0SABRt0pKmtzr7cmmuXrNvBBtFiuT3N8Wd7KOhX66V9ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6ouVjfU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784C6606A689
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 06:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6ouVjfU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F383E1F00A1B;
	Fri, 11 Dec 2026 06:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969412;
	bh=1uKMwh5KFWTmgc7jmbPEh8S8U0Dz2eu5Z3CSwWaU0U4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e6ouVjfUovdQ2F2GBMXreKFXwAoxp9Yeq+IVVcc9RtsJuiFPkGi6cegnXWqIAzWqK
	 YutFCDn5VoQ1rxLiw8ej8E+M4iPOLrd7ZNgPPtRaYiQmWVLLRMoqxKzPAPjKIQm0ay
	 jArTowTOTBjAF9NCml4X5B06dbne597g126JK2HMV1tKkPvCndOc8YGHrSoKOq8oq7
	 C+K7QvC2b0yWh7So59UdWb5eQSxhHf2lxMPMny1CT5cyje2nmJtdCVpBoR+uKP/DJX
	 dr/SRnJ7agwR+L4KEH3fF4NQ3zXgqDrZtTa44pDdOfNY3FJlEh4w3GR0Eo9CtBBRvz
	 LmlqpQI5IQDsA==
Message-ID: <sashiko-outbox-262634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaohan Li" <shunsheng1218@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261210060936.3482778-3-shunsheng1218@gmail.com>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com>
 <20261210060936.3482778-3-shunsheng1218@gmail.com>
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
Date: Fri, 11 Dec 2026 06:10:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net: fec: ptp: fec_ptp_clock_off() skips FEC_TCSR disarm on
  PEROUT remove
- [Medium] net: fec: fec_ptp_clock_off() accesses FEC_TCSR after stop
  mode in suspend
- [Medium] net: fec: fec_ptp_clock_off() does not poll FEC_TCSR clear
  before clock-off
--

commit f8090eb88ac6ecd8d9a61cc606f4b29e9e202f49
Author: Yaohan Li <shunsheng1218@gmail.com>

net: fec: ptp: guard PTP register accesses when PTP clock is disabled

This commit checks fep->ptp_clk_on under fep->tmreg_lock across the remaini=
ng
PTP register access paths and adds fec_ptp_clock_off() to disarm FEC_TCSR a=
nd
cancel perout_timer before gating clk_ptp.

Link: https://lore.kernel.org/all/AS4PR04MB9338FA575C86EB22B071D85588572@AS=
4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/sashiko-outbox-256326@kernel.org/
Link: https://lore.kernel.org/all/AS4PR04MB93388C602C9956393B26A6BB88552@AS=
4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/179684288104.3148.2757972105626924328@ker=
nel.org/

> diff --git a/drivers/net/ethernet/freescale/fec_main.c b/drivers/net/ethe=
rnet/freescale/fec_main.c
> index 804bad7fb1f12..65689545349fa 100644
> --- a/drivers/net/ethernet/freescale/fec_main.c
> +++ b/drivers/net/ethernet/freescale/fec_main.c
> @@ -2928,10 +2928,7 @@ static int fec_enet_clk_enable(struct net_device *=
ndev, bool enable)
>  		fec_enet_phy_reset_after_clk_enable(ndev);
>  	} else {
>  		if (fep->clk_ptp) {
> -			spin_lock_irqsave(&fep->tmreg_lock, flags);
> -			fep->ptp_clk_on =3D false;
> -			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> -
> +			fec_ptp_clock_off(fep);
>  			clk_disable_unprepare(fep->clk_ptp);
>  		}
>  		clk_disable_unprepare(fep->clk_enet_out);

[Severity: Medium]
Is it safe for fec_enet_clk_enable() to perform FEC_TCSR MMIO when called
from fec_suspend() with Wake-on-LAN enabled?

In fec_suspend(), fec_stop() sets FEC_ECR_SLEEP and
fec_enet_stop_mode(fep, true) asserts IPG_STOP before fec_enet_clk_enable()
runs; symmetrically, fec_resume() exits stop mode before touching ENET
registers.

Writing and reading FEC_TCSR inside fec_ptp_clock_off() after stop mode is
entered risks hanging the peripheral bus or failing to disarm the channel on
i.MX SoCs with stop-mode support.  Calling fec_ptp_clock_off() before
fec_enet_stop_mode(fep, true) in fec_suspend() would avoid this.

> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ether=
net/freescale/fec_ptp.c
> index 2e634d3effddb..9170df7b4cb83 100644
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c

[ ... ]

> @@ -847,6 +882,33 @@ void fec_ptp_restore_state(struct fec_enet_private *=
fep)
>  	}
>  }
> =20
> +void fec_ptp_clock_off(struct fec_enet_private *fep)
> +{
> +	bool cancel_timer =3D false;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	if (fep->ptp_clk_on && fep->ptp_clock) {
> +		/* Clear pending TF (W1C) and disable TIE/TMODE/TDRE before
> +		 * gating clk_ptp so a level-triggered PPS IRQ cannot remain
> +		 * asserted (e.g. on dual-FEC SoCs sharing clk_ptp) and
> +		 * FEC_TCSR does not stay armed across soft resets.  Preserve
> +		 * fep->pps_enable so fec_ptp_restore_state() re-enables PPS
> +		 * on reopen/resume, while clearing fep->perout_enable since
> +		 * PEROUT is not restored across close/reopen.
> +		 */
> +		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
> +		readl(fep->hwp + FEC_TCSR(fep->pps_channel));
> +		cancel_timer =3D true;
> +	}

[Severity: Medium]
Is a single writel() and discarded readl() of FEC_TCSR enough to ensure TF,
TIE, and TMODE have cleared before setting fep->ptp_clk_on =3D false and ga=
ting
clk_ptp?

Both fec_ptp_enable_pps() and fec_pps_interrupt() poll FEC_TCSR because
updates synchronize across the IPG and 1588 clock domains and do not always
take effect on the first readback.  If a compare event is pending or races
with fec_ptp_clock_off(), TF or TMODE can remain set after fep->ptp_clk_on
becomes false, leaving a level-triggered PPS IRQ asserted while
fec_pps_interrupt() returns IRQ_NONE.

Bounded polling (for example with readl_poll_timeout_atomic(), re-writing
FEC_T_TF_MASK while TF stays set) until TF, TIE, and TMODE read back 0 would
ensure the channel is actually disarmed before gating clk_ptp.

> +	fep->perout_enable =3D false;
> +	fep->ptp_clk_on =3D false;
> +	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +
> +	if (cancel_timer)
> +		hrtimer_cancel(&fep->perout_timer);
> +}
> +
>  void fec_ptp_stop(struct platform_device *pdev)
>  {
>  	struct net_device *ndev =3D platform_get_drvdata(pdev);
> @@ -857,6 +919,8 @@ void fec_ptp_stop(struct platform_device *pdev)
> =20
>  	cancel_delayed_work_sync(&fep->time_keep);
>  	hrtimer_cancel(&fep->perout_timer);
> -	if (fep->ptp_clock)
> +	if (fep->ptp_clock) {
>  		ptp_clock_unregister(fep->ptp_clock);
> +		fep->ptp_clock =3D NULL;
> +	}
>  }

[Severity: High]
Does clearing fep->ptp_clock here cause fec_ptp_clock_off() to skip disarmi=
ng
FEC_TCSR during device removal when PEROUT is active?

In fec_drv_remove(), fec_ptp_stop() runs before unregister_netdev().  When
PEROUT is enabled, fec_ptp_stop() does not disarm it and
ptp_clock_unregister() does not disable PEROUT either (its PPS disable
callback fails with -EBUSY).

When unregister_netdev() then calls fec_enet_close() ->
fec_enet_clk_enable(ndev, false) -> fec_ptp_clock_off(), the fep->ptp_clock
check fails, so FEC_TCSR stays armed and perout_timer is not cancelled while
fep->ptp_clk_on is cleared.

Because fec_pps_interrupt() is registered via devm_request_irq() and freed
only after free_netdev(ndev), the armed channel can keep asserting the
level-triggered PPS IRQ (with fec_pps_interrupt() returning IRQ_NONE) and c=
an
trigger a use-after-free of ndev after free_netdev() runs.

Calling fec_ptp_pps_disable() in fec_ptp_stop() would disarm PEROUT before
clearing fep->ptp_clock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210060936.3482=
778-1-shunsheng1218@gmail.com?part=3D2
