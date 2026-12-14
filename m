Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230429;
	b=3xORKJvofpfbSyB0+6+9Pk5Lgkhr65uVTmLiA7x9QHS+/pKtaWaGb3OamD9BY9qhDs9v
	 C7TbUu4ttB1rvaY7/JD2D2n3t8TgCyFlbPrmqcsKitwA8Lrxrut0PB3Tpv5RzdZrFp5yq
	 MtDA27O0mpMiTPvOFDZJWGvIjFcV1o2otf8zJegrPyd5xKJanhgmDPhWiIWCBdb6pTQE5
	 prnDV7QgB0goSCfEbrodPpt1ayzyzKeU7p88QW+C6JxrkMV51dU9M0ISrq0ryt148cvzk
	 w6povKwAZ2gYwrAYuUJ2O90xaQjS6bc6UZaN6rly1QUjyAIV1Qf5/fVr/0Hp7IVSfFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230429;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=08z2hT5KskQu38INZFHXxLx35TU089hzFpePxqDLYK0=;
	b=RtljUjlM7z2rJFtSyyU5qDMB0ALyJt/XxrYTByxei7nXdwJW90nvXt3f8qbpD72J2Nh4
	 10Slet5XjrRpW8cmJDVDOkMXksSrgtmn0AC588VJYNfU6++MvNWz3ffb3akhQ5UAoNvBm
	 YyUpIGbZKkTiEXGoWx0xEx8KyU9i/WUesmdn6Ysqpl0UPjKiDh/HMfpWfck/dbhGwqY6Y
	 F38uvvTzIZKzZs1M4XQpP/YSFCGkm4ZrMrI+ZRndUETxFUxNFfLD3bVH38NPTvwvF0npl
	 IMP2CIYzxqdqvKMX4xQMMxxqhrazVS4cC1EoyNZtuqJd+tn0QvaR3uJcyc+N6tHiRiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOEQNMl5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAD3606A32F;
	Mon, 14 Dec 2026 06:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOEQNMl5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F1A31F00936;
	Mon, 14 Dec 2026 06:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230429;
	bh=08z2hT5KskQu38INZFHXxLx35TU089hzFpePxqDLYK0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TOEQNMl5bgwnBk8Wkkp8LgBLZLtgo5bo3BElHzALQSEfWINewm8BGSvXZbSqQ6JnL
	 LWdelyfRSnf+WplqQpfbezFKEDiXl2x3OdMeLk0peNwNz3x6ONlEncMNXsPqf3plh4
	 S8K1mldcdr1FMW0KVfm+JJWa2kVKeb5s0EzdxnLQ9XTPVQ+eX/3nmCaOXa6OPVU+FF
	 yKhflVyxIA3UoR3Duo1PVL1qE8vq0JbIkyJ+1l7uvhKZo04G3hkkz4mdrYGO25SIuZ
	 mpcfzFl1JyzOCGmCHQPcJhqg9JgmeFRXTam5J/KtKCbSeId2bx7ACGZn9jGnVi0NOp
	 hDiX2F0Pr8gWA==
Subject: Re: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
From: netdev-bot+sashiko@kernel.org
To: shunsheng1218@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, wei.fang@nxp.com, frank.li@nxp.com,
 shenwei.wang@nxp.com, richardcochran@gmail.com, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 06:40:27 +0000
Message-ID: <179723042794.3136.11401010496797351553@kernel.org>
In-Reply-To: <20261210060936.3482778-3-shunsheng1218@gmail.com>
References: <20261210060936.3482778-3-shunsheng1218@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 (2) · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] If the driver is unbound while the interface is up and PEROUT is
  active, the new FEC_TCSR disarm never runs, because the patch's own…
- [Medium] fec_ptp_clock_off() treats one `writel(FEC_T_TF_MASK,
  FEC_TCSR(pps_channel))` plus one discarded `readl()` as a completed…
- [Medium] net: fec: fec_ptp_clock_off() accesses FEC_TCSR after stop
  mode in suspend
- [Low] This commit carries 'Cc: stable@vger.kernel.org' and five Fixes:
  tags.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the PHC
  teardown in fec_ptp_stop() is not synchronized with lockless readers…
- [High] This problem wasn't introduced by this patch, but
  fep->perout_timer can outlive fep on driver removal.

--

net: fec: ptp: guard PTP register accesses when PTP clock is disabled

This patch adds fec_ptp_clock_off(). fec_enet_clk_enable() calls it
before gating clk_ptp, and it disarms FEC_TCSR and clears perout_enable
and ptp_clk_on. The patch also adds ptp_clk_on checks under tmreg_lock
to adjfine, enable_pps, pps_perout, pps_disable and the PPS interrupt
handler, starts perout_timer under tmreg_lock, and clears fep->ptp_clock
in fec_ptp_stop().

Link: https://lore.kernel.org/all/AS4PR04MB9338FA575C86EB22B071D85588572@AS4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/sashiko-outbox-256326@kernel.org/
Link: https://lore.kernel.org/all/AS4PR04MB93388C602C9956393B26A6BB88552@AS4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/179684288104.3148.2757972105626924328@kernel.org/

> diff --git a/drivers/net/ethernet/freescale/fec_main.c b/drivers/net/ethernet/freescale/fec_main.c
> index 804bad7fb1f12..65689545349fa 100644
> --- a/drivers/net/ethernet/freescale/fec_main.c
> +++ b/drivers/net/ethernet/freescale/fec_main.c
> @@ -2928,10 +2928,7 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
>  		fec_enet_phy_reset_after_clk_enable(ndev);
>  	} else {
>  		if (fep->clk_ptp) {
> -			spin_lock_irqsave(&fep->tmreg_lock, flags);
> -			fep->ptp_clk_on = false;
> -			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> -
> +			fec_ptp_clock_off(fep);
>  			clk_disable_unprepare(fep->clk_ptp);
>  		}

[Severity: Medium]
Does this add ENET register accesses after the MAC has been put into
stop mode on the WoL suspend path?

In fec_suspend() with FEC_WOL_FLAG_ENABLE set, fec_stop() sets
FEC_ECR_SLEEP. The clocks are then gated only after stop mode has
been requested:

        fec_enet_stop_mode(fep, true);
    }
    /* It's safe to disable clocks since interrupts are masked */
    fec_enet_clk_enable(ndev, false);

fec_enet_stop_mode() asserts IPG_STOP, either through the fsl,stop-mode
GPR bit or through IMX_SC_C_IPG_STOP on SCU parts.

Before this patch, fec_enet_clk_enable(ndev, false) did no MMIO, so
that ordering was harmless. Now fec_ptp_clock_off() writes and reads
back FEC_TCSR(fep->pps_channel) after IPG_STOP is asserted.

The rest of the driver keeps ENET MMIO outside stop mode. fec_resume()
calls fec_enet_stop_mode(fep, false) before its first readl() of
FEC_ECNTRL, even though the clocks are already back on by then.

What happens next depends on how the SoC treats a register access
while ENET is in stop mode. The write could be ignored and leave TCSR
armed across suspend, or the access could stall the bus. The patch
notes say fec_main.c wasn't run on i.MX hardware, so this WoL path
probably wasn't exercised.

Could fec_suspend() call fec_ptp_clock_off() before
fec_enet_stop_mode(fep, true)? The ptp_clk_on check would then make
the later call from fec_enet_clk_enable() skip the MMIO.

[Severity: Low]
This commit has Cc: stable@vger.kernel.org and five Fixes: tags. It
depends on the previous patch in the series, "net: fec: ptp: replace
ptp_clk_mutex with tmreg_lock", which has neither a Cc: stable nor a
Fixes: tag.

The lines this hunk removes:

    spin_lock_irqsave(&fep->tmreg_lock, flags);
    fep->ptp_clk_on = false;

only exist after that patch, so this hunk won't apply to stable trees
on its own.

The new ptp_clk_on checks in atomic context also rely on that patch.
These are in fec_pps_interrupt() and in fec_ptp_pps_perout() when called
from the perout_timer hrtimer. They only serialize against clock gating
once ptp_clk_on is protected by tmreg_lock. Stable trees still use
ptp_clk_mutex.

The dependency is only described in the stable backport note below the
--- line, and that note won't be part of the commit message.

Could the prerequisite be tagged for stable as well, or the dependency
be recorded in the commit message itself?

>  		clk_disable_unprepare(fep->clk_enet_out);
> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
> index 2e634d3effddb..9170df7b4cb83 100644
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c

[ ... ]

> @@ -704,16 +736,19 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
>  		/* Update the counter; */
>  		fep->next_counter = (fep->next_counter + fep->reload_period) &
>  				fep->cc.mask;
> +		pps_enable = fep->pps_enable;
> +		ret = IRQ_HANDLED;
> +	}
>  
> -		if (fep->pps_enable) {
> -			event.type = PTP_CLOCK_PPS;
> -			ptp_clock_event(fep->ptp_clock, &event);
> -		}
> +unlock:
> +	spin_unlock(&fep->tmreg_lock);
>  
> -		return IRQ_HANDLED;
> +	if (pps_enable) {
> +		event.type = PTP_CLOCK_PPS;
> +		ptp_clock_event(fep->ptp_clock, &event);

[Severity: High]
This isn't a bug introduced by this patch, but is it safe to load
fep->ptp_clock here after tmreg_lock has been dropped?

fec_drv_remove() calls fec_ptp_stop() while the netdev is still
registered and the devm PPS IRQ is still requested. Devres only frees
that IRQ after remove() returns, which is also after free_netdev().

On PREEMPT_RT or with threadirqs, the threaded handler can be preempted
between spin_unlock() and the ptp_clock load. During that window,
fec_ptp_stop() can disable PPS, run ptp_clock_unregister() (whose final
put_device() frees the ptp_clock), and then store NULL:

    if (fep->ptp_clock) {
        ptp_clock_unregister(fep->ptp_clock);
        fep->ptp_clock = NULL;
    }

The handler would then pass either a freed pointer or NULL to
ptp_clock_event(), which dereferences ptp->pps_source.

adjust_link->fec_restart()->fec_ptp_restore_state() is not serialized
with remove either. It can re-enable PPS through
fec_ptp_enable_pps(fep, 1) after fec_ptp_stop() disabled it. Later PPS
interrupts would then see pps_enable == 1 with ptp_clock == NULL.

fec_enet_get_ts_info() has a similar unlocked check, reachable from
unprivileged ethtool tsinfo:

    if (fep->ptp_clock)
        info->phc_index = ptp_clock_index(fep->ptp_clock);

Remove doesn't hold rtnl around fec_ptp_stop(). The NULL store narrows
this window compared to before, but a load between the free and the
store is still a use-after-free.

The patch notes put PHC teardown synchronization out of scope. I'm
raising it because the new NULL store turns part of the existing
use-after-free window into a NULL dereference.

>  	}
>  
> -	return IRQ_NONE;
> +	return ret;
>  }

[ ... ]

> @@ -847,6 +882,33 @@ void fec_ptp_restore_state(struct fec_enet_private *fep)
>  	}
>  }
>  
> +void fec_ptp_clock_off(struct fec_enet_private *fep)
> +{
> +	bool cancel_timer = false;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	if (fep->ptp_clk_on && fep->ptp_clock) {

[Severity: High]
Can the FEC_TCSR disarm below be skipped on the driver remove path when
PEROUT is active?

fec_drv_remove() calls fec_ptp_stop() before unregister_netdev():

    if (fep->bufdesc_ex)
        fec_ptp_stop(pdev);
    unregister_netdev(ndev);

fec_ptp_stop() only disarms PPS:

    if (fep->pps_enable)
        fec_ptp_enable_pps(fep, 0);

With PEROUT active, pps_enable is 0, so FEC_TCSR(pps_channel) stays in
toggle mode with TIE set.

ptp_clock_unregister()->ptp_disable_all_events() only issues a PPS
disable, and that returns -EBUSY because perout_enable is set. Then
fec_ptp_stop() sets fep->ptp_clock = NULL.

Later, the close path runs:

  unregister_netdev()
    fec_enet_close()
      fec_enet_clk_enable(ndev, false)
        fec_ptp_clock_off()

fec_ptp_clock_off() sees ptp_clock == NULL. It skips the writel() and
the hrtimer_cancel(), but still clears perout_enable and ptp_clk_on.
On FEC_QUIRK_HAS_MULTI_QUEUES parts, fec_stop() doesn't reset FEC_TCSR
either.

>From then on, fec_pps_interrupt() returns IRQ_NONE without clearing TF,
because ptp_clk_on is false. The PPS IRQ stays requested until
fec_drv_remove() returns.

On dual-FEC SoCs sharing clk_ptp, the counter keeps running. The compare
already loaded in FEC_TCCR fires, TF latches with TIE=1, and the
level-triggered PPS line can keep firing while the handler returns
IRQ_NONE, until the spurious IRQ detector disables it. The PEROUT pin
also keeps toggling after unbind.

Isn't this the case the comment below says is prevented?

A later re-probe does disarm the channel, through
fec_probe()->fec_enet_clk_enable(ndev, false)->fec_ptp_clock_off(). So
the new perout_enable check in fec_ptp_pps_disable() has little
practical effect here.

Could fec_ptp_stop() disarm PEROUT and TCSR itself while the clocks are
still on? That would keep the probe unwind protection of the NULL store
without losing this disarm.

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

[Severity: Medium]
Is one write plus an unchecked readback enough to be sure the channel is
disarmed before clk_ptp is gated?

Elsewhere this driver polls TCSR until the update reads back. In
fec_ptp_enable_pps():

    do {
        val &= ~(FEC_T_TMODE_MASK);
        writel(val, fep->hwp + FEC_TCSR(fep->pps_channel));
        val = readl(fep->hwp + FEC_TCSR(fep->pps_channel));
    } while (val & FEC_T_TMODE_MASK);

and in fec_pps_interrupt():

    do {
        writel(val, fep->hwp + FEC_TCSR(channel));
    } while (readl(fep->hwp + FEC_TCSR(channel)) & FEC_T_TF_MASK);

Here the readl() value is discarded, and fec_enet_clk_enable() calls
clk_disable_unprepare(fep->clk_ptp) right afterwards.

If clk_ptp gates before the update reaches the 1588 clock domain, could
TF or TIE stay latched? fec_pps_interrupt() would then return IRQ_NONE
on a still-asserted level IRQ.

Would polling until TF and TMODE/TIE read back as 0, with a bounded
timeout, match the rest of the driver better?

> +		cancel_timer = true;
> +	}
> +	fep->perout_enable = false;
> +	fep->ptp_clk_on = false;
> +	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +
> +	if (cancel_timer)
> +		hrtimer_cancel(&fep->perout_timer);
> +}
> +
>  void fec_ptp_stop(struct platform_device *pdev)
>  {
>  	struct net_device *ndev = platform_get_drvdata(pdev);
> @@ -857,6 +919,8 @@ void fec_ptp_stop(struct platform_device *pdev)
>  
>  	cancel_delayed_work_sync(&fep->time_keep);
>  	hrtimer_cancel(&fep->perout_timer);
> -	if (fep->ptp_clock)
> +	if (fep->ptp_clock) {
>  		ptp_clock_unregister(fep->ptp_clock);
> +		fep->ptp_clock = NULL;
> +	}

[Severity: High]
This is a pre-existing issue, but can fep->perout_timer still be queued
when free_netdev() frees fep during driver removal?

fec_ptp_stop() cancels perout_timer before ptp_clock_unregister().
posix_clock_unregister() only blocks new ioctls: it calls
cdev_device_del() and then down_write(&clk->rwsem).

A PTP_PEROUT_REQUEST already inside posix_clock_ioctl()->ptp_ioctl() can
still reach fec_ptp_enable() after that cancel. With the interface up
and delta > FEC_PTP_MAX_NSEC_COUNTER, it calls:

    hrtimer_start(&fep->perout_timer, timeout, HRTIMER_MODE_REL);

ptp_disable_all_events() only issues a PPS disable, so it doesn't stop
PEROUT.

The new hrtimer_cancel() in fec_ptp_clock_off() could catch this, but
it is gated on fep->ptp_clock:

    if (fep->ptp_clk_on && fep->ptp_clock) {
        ...
        cancel_timer = true;
    }

By the time unregister_netdev()->fec_enet_close()->
fec_enet_clk_enable(ndev, false) runs, ptp_clock is already NULL.

fec_drv_remove() then calls free_netdev(ndev), which frees fep and the
embedded hrtimer while the timer is still queued. When the timer
expires, fec_ptp_pps_perout_handler() does container_of() on freed
memory, and fec_ptp_pps_perout() takes fep->tmreg_lock in freed memory.

The commit message says the timer is started under tmreg_lock "so
fec_ptp_clock_off() cannot miss a concurrent delayed PEROUT arming". On
the remove path it can still miss it.

Would moving the hrtimer_cancel() after ptp_clock_unregister() in
fec_ptp_stop(), or not gating the cancel in fec_ptp_clock_off() on
ptp_clock, close this window?

>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210060936.3482778-1-shunsheng1218%40gmail.com
