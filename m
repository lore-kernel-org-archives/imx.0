Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903562;
	b=kSNMKGJuJ+9FEqIK4zs+YQdF/sZ962zmnqfr8lYFMMpYCxGblMQaJLlnO+Ul3aNLiMml
	 k2JDigGZhWzoLky8f1i2Pn53IWYRF5TRB5AS+T7CKuPim+lDrQcrQiLInRev901Hlsr4c
	 OcDUyZHog/AylUBDgit0nB+AMVfZgIpe7dh5GG1D0fExvN2EECJ5o9v/ivY4ojlNfiKyi
	 cTDfSxU/ekCSMBYbIHmipnRTaESQGYZrp+7BtjWMcmOqC+clDbN4mmAW0CfnvwEG4OfTp
	 3JsbPkr79oNg6nTkDy0F4c6ndZDXVx86TyGGemrcN+Wko/5EXgrWfOgxxkH96FfLQPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903562;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ndXtJ4Cz0xg43D51pK95KRjr24tHrcpOeZgwKhsclqA=;
	b=jZiwmAwwueR6syZuaBwGcU59pDsTQgwDYhr+ZypW+nBeqmLCSoMFhzXPN9TA/LGCI8mB
	 P8RsE/8ZhzOefPlftYRHRNcQ6APiVk+6zj4tq47JQtGy/5W2V3sDGCuWneBhVStG+T6mI
	 BNXXls2JGB4TuCVqTHR8xaJH9Kx2hrvLHWEeIImyTxPJTtXm8yLZj52x8EKAXjmR+lj1+
	 oA2N9YfnQ8N9eXfRyKBEEvDdQhoVNS1xXXgc4fCGFX543MizcmLqWEqydr851lWG8A6Yv
	 aXLCfHRsWO+pgCu9crnm5xMtLA5sLoGrZJbKW1NU23FzWdZALS5fV354IEAGi8tnX5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qmfo05XR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14B9606A31D;
	Thu, 10 Dec 2026 11:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qmfo05XR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D21271F0092B;
	Thu, 10 Dec 2026 11:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903561;
	bh=ndXtJ4Cz0xg43D51pK95KRjr24tHrcpOeZgwKhsclqA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Qmfo05XRQ6AxJ9M2KA6PnMzBM4XcsnneU9SGqFqdWI/Psey3cxkgpvkKGFkaW/oN7
	 xMdYwzLwCR5mmKm6j8JhLxkDUqpyEvQEUza8GaaYv+J5e0MotIUq9VnsacmmJ0K6rV
	 I/jC3ArAEOmN/YYnUXYjmScFw6Gi34JaQsfYNjthrmjR/bAaSHUOEoOk4RG27fzqNa
	 IhSjjdGq5p8N6Z5+pG2UId+llhkL7tq31+6svM0aP4Lzatwc+CYZBqyGKkpWTMwkmZ
	 e8VnjFyTstCus00HKQ4PptBWdZhDvakYsQN0eFf0HY3MDarPefzurE4Geh8jw2N1ra
	 kD7Pltfv4ilBQ==
Subject: Re: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
From: netdev-bot+sashiko@kernel.org
To: shunsheng1218@gmail.com
Cc: wei.fang@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, frank.li@nxp.com,
 shenwei.wang@nxp.com, richardcochran@gmail.com, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 11:52:40 +0000
Message-ID: <179690356036.3148.13891591782729937713@kernel.org>
In-Reply-To: <20261207114906.2893788-3-shunsheng1218@gmail.com>
References: <20261207114906.2893788-3-shunsheng1218@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch has Cc: stable@vger.kernel.org and five Fixes:
  tags.
- [Medium] fec_ptp_pps_disable() now returns before
  hrtimer_cancel(&fep->perout_timer): it returns -EOPNOTSUPP when…
- [Medium] When !fep->ptp_clk_on, fec_pps_interrupt() now returns
  IRQ_NONE immediately (lines 730-734) and never acknowledges…
- [Low] Besides the clock-gating guards named in the subject, the patch
  makes an unrelated functional change: fec_ptp_pps_disable() now…

Pre-existing issues:
- [Medium] At this commit, fec_ptp_enable() sets fep->reload_period =
  PPS_OUPUT_RELOAD_PERIOD (line 565) for every PTP_CLK_REQ_PPS request,…
- [Medium] This problem wasn't introduced by this patch, but: PEROUT
  programming in fec_ptp_pps_perout() only re-checks ptp_clk_on under…

--

net: fec: ptp: guard PTP register accesses when PTP clock is disabled

This patch adds checks of fep->ptp_clk_on, taken under fep->tmreg_lock, to
fec_ptp_adjfine(), fec_ptp_enable_pps(), fec_ptp_pps_perout(),
fec_ptp_pps_disable() and fec_pps_interrupt(). The goal is to avoid PTP
register access while the PTP clock is gated. It also makes
fec_ptp_pps_disable() return -EBUSY while PPS is running, and
fec_ptp_enable() now propagates that return value.

Link: https://lore.kernel.org/all/AS4PR04MB9338FA575C86EB22B071D85588572@AS4PR04MB9338.eurprd04.prod.outlook.com/

> Cc: stable@vger.kernel.org

[Severity: Medium]
Will stable trees pick up the prerequisite patch "net: fec: ptp: replace
ptp_clk_mutex with tmreg_lock" along with this one?

The prerequisite has neither Cc: stable nor a Fixes: tag. The dependency is
only recorded in the note below the --- line, and git drops that note.

None of the hunks here touch code that the prerequisite changes. So this
patch applies and builds cleanly on a stable tree without it.

In such a tree, fec_enet_clk_enable() still gates clk_ptp under
ptp_clk_mutex, and only clears ptp_clk_on after that. The new checks in
fec_pps_interrupt() and in the hrtimer path of fec_ptp_pps_perout() are
taken under tmreg_lock, so they don't serialize with that writer. They can
still see ptp_clk_on == true after the PTP clock has been gated.

Could the prerequisite get Cc: stable as well, or could this patch's
Cc: stable line carry a "# depends on" annotation?

> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
> index 860f4b6955229..5b5a22804b2e2 100644
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c
> @@ -128,6 +128,11 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
>  
>  	spin_lock_irqsave(&fep->tmreg_lock, flags);
>  
> +	if (!fep->ptp_clk_on) {
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return -EOPNOTSUPP;
> +	}
> +
>  	if (fep->perout_enable) {
>  		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
>  		dev_err(&fep->pdev->dev, "PEROUT is running");

[Severity: Medium]
This is a pre-existing issue, and this patch adds another way for a PPS
request to be rejected. fec_ptp_enable() overwrites reload_period before it
calls this function, without holding tmreg_lock and before any of the
checks:

drivers/net/ethernet/freescale/fec_ptp.c:fec_ptp_enable() {
	if (rq->type == PTP_CLK_REQ_PPS) {
		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;

		ret = fec_ptp_enable_pps(fep, on);
    ...
}

Can a rejected PPS request still change the half-period of a running
PEROUT to 1s? That covers the perout_enable case and, now, the
!ptp_clk_on case. fec_pps_interrupt() uses fep->reload_period to compute
next_counter.

This looks like it is fixed later in the same series by "net: fec: ptp: do
not overwrite reload_period when PEROUT is active". That patch moves the
assignment into the enable branch of fec_ptp_enable_pps(), under tmreg_lock
and after the checks.

[ ... ]

> @@ -499,9 +514,28 @@ static int fec_ptp_pps_disable(struct fec_enet_private *fep, uint channel)
>  {
>  	unsigned long flags;
>  
> +	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	if (!fep->ptp_clk_on) {
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return -EOPNOTSUPP;
> +	}
> +	if (fep->pps_enable) {
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return -EBUSY;
> +	}
> +	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +
>  	hrtimer_cancel(&fep->perout_timer);

[Severity: Medium]
With these early returns, a PEROUT disable no longer cancels a pending
perout_timer. Could a PEROUT that the user disabled still start later?

fec_ptp_enable() (PEROUT on, start more than FEC_PTP_MAX_NSEC_COUNTER away)
    fep->perout_enable = true;
    hrtimer_start(&fep->perout_timer, timeout, HRTIMER_MODE_REL);

ifdown
fec_enet_close()->fec_enet_clk_enable(ndev, false)
    fep->ptp_clk_on = false;     /* perout_timer is left pending */

PEROUT disable request
fec_ptp_enable()->fec_ptp_pps_disable()
    !fep->ptp_clk_on -> return -EOPNOTSUPP, timer not cancelled

ifup
    fep->ptp_clk_on = true;

timer fires
fec_ptp_pps_perout_handler()->fec_ptp_pps_perout()
    passes the ptp_clk_on check, writes FEC_TCCR, FEC_ATIME_CTRL, FEC_TCSR

While the timer is still pending, the compare channel has not been armed
yet. The disable could therefore be completed in software with no MMIO.

Would it work to always call hrtimer_cancel(), and skip only the FEC_TCSR
write when the clock is off?

[Severity: Medium]
This isn't a bug introduced by this patch, but the -EBUSY return placed
before hrtimer_cancel() interacts with an existing race on the shared
channel.

fec_ptp_enable() sets perout_enable and then drops tmreg_lock before it
calls hrtimer_start() or fec_ptp_pps_perout(). The sysfs period_store() and
pps_enable_store() handlers call ops->enable() without ptp->pincfg_mux. They
can run concurrently with each other and with the ioctl path.

One possible interleaving:

thread A (sysfs PEROUT enable)
fec_ptp_enable()
    fep->perout_enable = true;
    spin_unlock_irqrestore(&fep->tmreg_lock, flags);

thread B (ioctl PEROUT disable)
fec_ptp_pps_disable()
    hrtimer_cancel() finds nothing pending
    fep->perout_enable = false;
    writel(0, fep->hwp + FEC_TCSR(channel));

thread C (PPS enable)
fec_ptp_enable_pps(fep, 1) succeeds

thread A
    hrtimer_start(&fep->perout_timer, timeout, HRTIMER_MODE_REL);

>From then on, every PEROUT disable returns -EBUSY before it reaches
hrtimer_cancel(). fec_ptp_pps_perout() only re-checks ptp_clk_on, not
perout_enable or pps_enable.

When the stray timer fires, can it switch the running PPS channel into
toggle mode?

The notes below the --- line already list pre-existing PEROUT enable/disable
races as out of scope. It's mentioned here because the new -EBUSY placement
removes the only way to cancel the stray timer while PPS is running.

[ ... ]

> @@ -615,7 +649,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
>  				return fec_ptp_pps_perout(fep);
>  			}
>  		} else {
> -			fec_ptp_pps_disable(fep, fep->pps_channel);
> +			return fec_ptp_pps_disable(fep, fep->pps_channel);
>  		}

[Severity: Low]
This isn't a bug, but two things are a separate fix for the shared-channel
issue from c0a1f3d7e128, and the subject line doesn't mention them:

  - fec_ptp_pps_disable() now returns -EBUSY while PPS is running.
  - fec_ptp_enable() now passes that error back to userspace.

A PEROUT disable request (ioctl with a zero period, or the sysfs period
file) that used to return 0 now returns -EBUSY whenever PPS is on.

Could this go in its own patch, so it can be picked for stable or reverted
separately from the clock-gating guards?

> @@ -687,9 +721,17 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
>  {
>  	struct net_device *ndev = dev_id;
>  	struct fec_enet_private *fep = netdev_priv(ndev);
> -	u32 val;
>  	u8 channel = fep->pps_channel;
>  	struct ptp_clock_event event;
> +	unsigned long flags;
> +	bool pps_enable;
> +	u32 val;
> +
> +	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	if (!fep->ptp_clk_on) {
> +		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +		return IRQ_NONE;
> +	}

[Severity: Medium]
If FEC_TCSR[TF] is latched while ptp_clk_on is false, nothing acknowledges
it. Can this become an interrupt storm on a level-triggered line?

On close and suspend, fec_stop() calls fec_ptp_restore_state(). That
re-arms PPS with TIE set just before the clocks are gated:

drivers/net/ethernet/freescale/fec_ptp.c:fec_ptp_restore_state() {
    ...
	if (fep->ptp_saved_state.pps_enable) {
		/* Re-enable PPS */
		fec_ptp_enable_pps(fep, 1);
	}
}

On multi-queue parts, an armed PEROUT channel also survives
fec_ctrl_reset().

fec_enet_clk_enable(ndev, false) then clears the flag before it stops the
clock. It doesn't mask TIE or call disable_irq()/synchronize_irq():

drivers/net/ethernet/freescale/fec_main.c:fec_enet_clk_enable() {
    ...
		if (fep->clk_ptp) {
			spin_lock_irqsave(&fep->tmreg_lock, flags);
			fep->ptp_clk_on = false;
			spin_unlock_irqrestore(&fep->tmreg_lock, flags);

			clk_disable_unprepare(fep->clk_ptp);
		}
    ...
}

Two cases leave TF set with no way for this handler to clear it:

  - a compare event fires in that window;
  - the handler runs late, after the flag is cleared. One example is a
    forced-threaded handler on PREEMPT_RT that blocks on tmreg_lock.

On i.MX8MQ the PPS interrupt is IRQ_TYPE_LEVEL_HIGH. fec_ptp_init()
requests it non-shared, with flags 0.

Would the spurious IRQ detector then report "nobody cared" and disable the
line? PPS and PEROUT would stay dead after the next ifup.

Before this patch, a handler running in that window would still have acked
TF. Would masking the channel interrupt, or disabling the IRQ, before
gating the clock avoid this?

>  
>  	val = readl(fep->hwp + FEC_TCSR(channel));
>  	if (val & FEC_T_TF_MASK) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207114906.2893788-1-shunsheng1218%40gmail.com
