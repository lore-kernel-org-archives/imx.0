Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088290;
	b=3/wmYatLrwpgEb1e5cfwcem/wp3Bp/6OoMmHiAPuGbRxNXglpzrseJIkENXAL5h77GWK
	 Y1BC+E4USNd9Bf9raLE43et0c/jYXeMJT3v0ptmivRI5GUetH7xCAKX4mrkJ6YAcbLzC0
	 KayfHpwTnX1YdyjJzKNvKWxDM6ukdKUVQJ3ok5EPPFaWrKN7yUyJySpI1iXOk85gGHQUq
	 iYzu3dXkWG2+LQi8VA3HQdqfkOUzpBX/z3sM5TJADC4NCdMwGRXePhWIuGjwtBHclnnmR
	 0s+p52dE0bkXlPB7ycxuaXc2bmU7TzgdKT2hgPPuN17oDnBfF8tuZXsSBho/FDtZ9QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088290;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=r8ZqxuXCovKI7uoXOCcnv31gdgMRteX+WKGyi5ZiEUM=;
	b=PJIqQkCodQz/Cc6OJ0omhlTO+Xr3bf0PUb2vneQ0N6ovWtCS+uOdrXI+ZmQD1lO11Xa5
	 4Fh4L3pbxSCZqLm+6siBZBxYupvVJw9lGNYagRz2czEEmuwgCQwVdUV1QjKztbX6pKb+m
	 9fCiLlG4rHaAy8n2kSQh8QGQL4U5xpi7bVRxm31pQPddxn1m89yF0j4zEAxEwTvE/BdCO
	 2WtfhlkzWlH3RbXHIwXhnsNbAz3mU8Etb9HAbSawbvTe3RpsU+dEAbttZlPMVMo2TOZTD
	 dFTUsrOI4n8Zapkv5KI4sdxUN8dlo1Gebjg+oG9ZWascp79FjvR5XMBYNLOqKCXuthQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVvJ8AOT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3194606A33A;
	Thu, 24 Dec 2026 04:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVvJ8AOT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDBD41F000D9;
	Thu, 24 Dec 2026 04:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798088289;
	bh=r8ZqxuXCovKI7uoXOCcnv31gdgMRteX+WKGyi5ZiEUM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LVvJ8AOTXkOvJgMUiWVEsmp3aXdYeIvcXp8oL6QveWfgazs+o66ZKS/voKQPorj3M
	 FVse3fFLJmyE7QKKCENyhM9xGvV4FEz4iF5gxzW+FhTWQkejaVgJdf+g3ExTiKN6TH
	 fEqqYCK3tiAKKcWMAzBKTZtoSvnqBmWF4PB0NwbfnPexCVRLifJf9ywlQQdlMnY7YP
	 RJYd67ZsZOIFN1IklVjajPmnsu77SlsO1dxObN9B+ZraPklou0t4GpK5+136hDnUfd
	 mR4bxY55Qh+aA6DnYEPhHBAUoouKHKDfADRQ7OS8po/NAhrw4X+qXEiyfWbjs8KZYc
	 9mvvVYEsuxJxg==
Subject: Re: [PATCH net v5 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
From: netdev-bot+sashiko@kernel.org
To: shunsheng1218@gmail.com
Cc: wei.fang@nxp.com, frank.li@nxp.com, shenwei.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 04:58:08 +0000
Message-ID: <179808828851.179043.4255329153767639188@kernel.org>
In-Reply-To: <20261222015624.1526804-3-shunsheng1218@gmail.com>
References: <20261222015624.1526804-3-shunsheng1218@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] fec_ptp_disarm_tcsr()
  (drivers/net/ethernet/freescale/fec_ptp.c:115-124) polls in `do {…
- [Medium] net: fec: ptp: fec_pps_interrupt() omits ptp_present guard in
  probe unwind

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but PTP teardown
  has use-after-free windows that the new lock-serialized stop path does…

--

net: fec: ptp: guard PTP register accesses when PTP clock is disabled

This commit adds ptp_clk_on and ptp_present checks to the FEC PTP paths
that access registers. It adds fec_ptp_clock_off(), which disarms the PPS
compare channel before clk_ptp is gated, and fec_ptp_stop_outputs() for
the stop path and the registration failure path. It also starts
perout_timer under tmreg_lock and moves ptp_clock_event() outside
tmreg_lock in fec_pps_interrupt().

Link: https://lore.kernel.org/all/AS4PR04MB9338FA575C86EB22B071D85588572@AS4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/sashiko-outbox-256326@kernel.org/
Link: https://lore.kernel.org/all/AS4PR04MB93388C602C9956393B26A6BB88552@AS4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/179684288104.3148.2757972105626924328@kernel.org/
Link: https://lore.kernel.org/all/179723042794.3136.11401010496797351553@kernel.org/
Link: https://lore.kernel.org/all/AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/AS4PR04MB9338186FE9722C04EA90955088592@AS4PR04MB9338.eurprd04.prod.outlook.com/

> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
> index 2e634d3effddb..268715f764b0a 100644
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c
> @@ -112,6 +112,34 @@ static u64 fec_ptp_read(struct cyclecounter *cc)
>  	return readl(fep->hwp + FEC_ATIME);
>  }
>  
> +static void fec_ptp_disarm_tcsr(struct fec_enet_private *fep, uint channel)
> +{
> +	u32 val;
> +
> +	/* TMODE updates are synchronized to the 1588 clock domain. */
> +	do {
> +		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(channel));
> +		val = readl(fep->hwp + FEC_TCSR(channel));
> +	} while (val & FEC_T_TMODE_MASK);
> +}

[Severity: Medium]

Can this loop spin forever with interrupts disabled?

The loop has no timeout or retry limit, and every caller runs it under
spin_lock_irqsave(&fep->tmreg_lock). The comment says TMODE updates are
synchronized to the 1588 clock domain. That means the loop can only exit
if that domain makes progress.

Before this patch, a TMODE poll only ran when PPS was explicitly enabled.
Now it also runs from these paths:

- fec_ptp_clock_off(), on every fec_enet_clk_enable(ndev, false) where
  ptp_clk_on && ptp_present: end of probe, open error unwind, close and
  suspend. This happens whether or not PPS or PEROUT was ever used.
- fec_ptp_stop_outputs(), on remove, probe unwind and
  ptp_clock_register() failure.

The WoL branch of fec_suspend() looks like the most exposed case:

fec_suspend()
    fec_stop()
        fec_ptp_restore_state()       /* can re-arm PPS, TMODE != 0 */
    fec_enet_stop_mode(fep, true)     /* asserts IPG_STOP */
    fec_enet_clk_enable(ndev, false)
        fec_ptp_clock_off()
            fec_ptp_disarm_tcsr()     /* TCSR write + TMODE poll */

Before this patch, nothing on this path touched ENET registers after
stop mode was entered. If the 1588 synchronizer does not advance in
that state, would the CPU hang here with local IRQs off and rtnl held?

The commit message says the WoL stop-mode and FEC_TCSR behavior was
clarified on the list. It does not say whether TMODE reads back as zero
once IPG_STOP is asserted.

The remove path has a similar window. fec_drv_remove() calls
fec_ptp_stop() before unregister_netdev() and without rtnl. A
concurrent fec_restart() from adjust_link could then rewrite
ECNTRL/EN1588 outside tmreg_lock while this poll is running.

Would a bounded poll, such as readl_poll_timeout_atomic() with a short
timeout and a dev_warn() on expiry, be safer here? Alternatively, could
the WoL suspend path disarm TCSR before fec_enet_stop_mode(fep, true)?

> +
> +static void fec_ptp_stop_outputs(struct fec_enet_private *fep)
> +{
> +	unsigned long flags;
> +
> +	/* Block new PPS/PEROUT enables before draining the timer. */
> +	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	fep->ptp_present = false;
> +	fep->perout_enable = false;
> +	fep->pps_enable = 0;
> +	fep->ptp_saved_state.pps_enable = 0;
> +	if (fep->ptp_clk_on)
> +		fec_ptp_disarm_tcsr(fep, fep->pps_channel);
> +	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +
> +	hrtimer_cancel(&fep->perout_timer);
> +}

[ ... ]

> @@ -847,16 +912,35 @@ void fec_ptp_restore_state(struct fec_enet_private *fep)

[ ... ]

>  void fec_ptp_stop(struct platform_device *pdev)
>  {
>  	struct net_device *ndev = platform_get_drvdata(pdev);
>  	struct fec_enet_private *fep = netdev_priv(ndev);
>  
> -	if (fep->pps_enable)
> -		fec_ptp_enable_pps(fep, 0);
> -
>  	cancel_delayed_work_sync(&fep->time_keep);
> -	hrtimer_cancel(&fep->perout_timer);
> +	fec_ptp_stop_outputs(fep);
>  	if (fep->ptp_clock)
>  		ptp_clock_unregister(fep->ptp_clock);
>  }

[Severity: High]

This is a pre-existing issue and was not introduced by this patch. The
PTP teardown still seems to have use-after-free windows that the new
lock-serialized stop path does not close.

The commit message scopes this out ("Keep ptp_clock pointer handling
unchanged; broader PHC/IRQ object lifetime remains separate"). There
are three cases.

First, fec_pps_interrupt() now reads pps_enable under tmreg_lock and
delivers the event after dropping the lock:

unlock:
	spin_unlock(&fep->tmreg_lock);

	if (pps_enable) {
		event.type = PTP_CLOCK_PPS;
		ptp_clock_event(fep->ptp_clock, &event);
	}

When fec_ptp_stop_outputs() takes tmreg_lock, it does not wait for a
handler that has already read pps_enable. There is also no
synchronize_irq() before ptp_clock_unregister(), which calls
pps_unregister_source() and does the final put_device().

Could an in-flight PPS interrupt then call pps_event() on a freed
pps_source? If ptp_clock_event() stayed inside tmreg_lock,
fec_ptp_stop_outputs() would serialize against in-flight handlers for
this case.

Second, fec_ptp_stop() never clears fep->ptp_clock, and fec_drv_remove()
calls it before the netdev is unregistered:

fec_drv_remove()
    fec_ptp_stop(pdev);
    unregister_netdev(ndev);

Until the netdev is gone, could an unprivileged ETHTOOL_GET_TS_INFO
reach fec_enet_get_ts_info() and pass the check on the stale pointer?

	if (fep->ptp_clock)
		info->phc_index = ptp_clock_index(fep->ptp_clock);

Third, the PPS IRQ is requested with devm_request_irq(..., ndev).
fec_drv_remove() and the probe failure path both call free_netdev(ndev)
before devres releases that IRQ. Would a late PPS interrupt then take
tmreg_lock inside freed netdev memory?

Would it make sense to synchronize or free the PPS IRQ after
fec_ptp_stop_outputs() and before ptp_clock_unregister()? Clearing
fep->ptp_clock after unregistering, and unregistering the netdev before
stopping PTP (or otherwise ordering free_netdev() after the IRQ is
released), would cover the other two cases.

[ ... ]

> @@ -687,9 +739,15 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
>  {
>  	struct net_device *ndev = dev_id;
>  	struct fec_enet_private *fep = netdev_priv(ndev);
> -	u32 val;
>  	u8 channel = fep->pps_channel;
>  	struct ptp_clock_event event;
> +	irqreturn_t ret = IRQ_NONE;
> +	bool pps_enable = false;
> +	u32 val;
> +
> +	spin_lock(&fep->tmreg_lock);
> +	if (!fep->ptp_clk_on)
> +		goto unlock;
>  
>  	val = readl(fep->hwp + FEC_TCSR(channel));
>  	if (val & FEC_T_TF_MASK) {

[Severity: Medium]
Should this check also test fep->ptp_present?

The commit message says the flag "keeps probe unwind MMIO-free after
clk_ipg is disabled". That holds for fec_ptp_clock_off(), but
fec_pps_interrupt() only looks at ptp_clk_on, which is still true for
most of the fec_probe() unwind:

fec_probe()
    failed_init:
        fec_ptp_stop()
            fec_ptp_stop_outputs()        /* ptp_present = false */
    failed_regulator:
        clk_disable_unprepare(fep->clk_ahb)
    failed_clk_ahb:
        clk_disable_unprepare(fep->clk_ipg)
                                          /* PPS IRQ here */
    failed_clk_ipg:
        fec_enet_clk_enable(ndev, false)
            fec_ptp_clock_off()           /* ptp_clk_on = false */

A ptp_clock_register() failure ends up in the same state, since
fec_ptp_init() calls fec_ptp_stop_outputs() and fec_probe() then jumps
to failed_reset.

The PPS IRQ comes from devm_request_irq(), so the handler stays
registered until after fec_probe() returns, and nothing in the unwind
calls synchronize_irq(). If the handler runs in the window above, it
passes the ptp_clk_on check and does readl() on FEC_TCSR with clk_ipg
and clk_ahb already off. Isn't that the same bus hang on i.MX6SX and
i.MX8MQ that this patch is trying to prevent?

The window is narrow. FEC_TCSR has been disarmed by then, so it takes a
spurious interrupt or a delayed handler, for example with threadirqs or
PREEMPT_RT, on a probe failure path.

Would testing !fep->ptp_clk_on || !fep->ptp_present here be enough?
fec_ptp_stop_outputs() clears ptp_present under tmreg_lock, so any
handler that takes the lock afterwards would skip the register access.
Or would you rather have the unwind path clear ptp_clk_on, or free the
PPS IRQ, before clk_ahb and clk_ipg are disabled?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222015624.1526804-1-shunsheng1218%40gmail.com
