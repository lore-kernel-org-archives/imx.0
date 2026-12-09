Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842882;
	b=c5b0hz01TMwCcoclfdgaAy6CBo0c7l4c01E61d/bLBwCAl0k44ZYQl104841WgkJQLjq
	 v0DWbPCosKsYxWZt9kOJEM9aPK3NqZsDFDxNrca95OIbwT5fUHB0TE5AqkvleEg2//Gbb
	 JJ9FDn5RwMTCyQxMjD+XANVH4H1Rm4vhfB4ghPWxgzAONG2mZW4hbReIxkMtj3eZKsC86
	 B9zw0x4RoFqaE8jtBZsqOzziQaZSgVat3iH2w1t80rkMR9cBUnzA1MEJdKlJSQtWP6t33
	 GvUrljSoeHNtQZjfSIvAlCGHOe1sL+ESGppsX3flwNW26dMyv9r5+F8g0s50BbLAllA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842882;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ciaeTjCuYak6MFWASjXaiA6t/kjSVc+fF+DlUIVwPLA=;
	b=z16rIL2wY09K7J9PQocyOl604Z/HTDCBM+DaBme18kQtxKVoAsqKBEIO5NSTSeHDUxP3
	 791lVppIBzdsMAHsSGfY6BS1IWbQWu71Og0vjdFRuzi0P538N+dm3eEyv/+j7r5Td7TYZ
	 OIEjBoKZzLHPVTBfI9Dj+Oc+mMxf9Yi/XgVNgAEVOeliwBuNfjoEnNZ6zCjJWTT/p4XCG
	 879lTB2zFDOUu5L9vlXm51NW9g680JeE9hUzPfXQUcUoe5vr5uWURQRj4Nk3aDku5710y
	 X019AaZo+y/iFe8oFnW70OdcPeUnHJEPjFbF5sMW0Z1qWu2dN5fPs/MwfJhZL+y08aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lF4z2BJM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D87606A32E;
	Wed,  9 Dec 2026 19:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lF4z2BJM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81FEC1F0092B;
	Wed,  9 Dec 2026 19:01:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842882;
	bh=ciaeTjCuYak6MFWASjXaiA6t/kjSVc+fF+DlUIVwPLA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lF4z2BJMjsIherfzCs4Q30skJzkDU+pyr6KEai0NSSmqiDxYuIxR87V2Vi8bsXnJW
	 GdPDpYEvFRYHi5EDD4gDeKAKEdo7zETms8j55UvRDmMsODhL22M0LX2Gtfi1y17U6/
	 0rLoa/ovJRvbps1I7Nx3GUSEKW3CsvMW0JcOPMN164yiUP4rAIWBsVQ6vUO2lLpTwk
	 XRzZScUqB8Jk3POKuiMqHCvt+Xth9G+7TyaxV9vmcR65i87windcyme+3b4GC84aUH
	 /MeVdrXBIsULQgYDV1OwRtpItSXx+jRiFIvruPb5FxUL7c07qwMa1VKFyfuOJ6xovZ
	 2zrnfumXkEk1Q==
Subject: Re: [PATCH net 1/2] net: fec: ptp: guard PPS enable and adjfine when
 PTP clock is disabled
From: netdev-bot+sashiko@kernel.org
To: shunsheng1218@gmail.com
Cc: wei.fang@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, frank.li@nxp.com,
 shenwei.wang@nxp.com, richardcochran@gmail.com, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 19:01:21 +0000
Message-ID: <179684288104.3148.2757972105626924328@kernel.org>
In-Reply-To: <20261207070110.2593457-2-shunsheng1218@gmail.com>
References: <20261207070110.2593457-2-shunsheng1218@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix leaves the fec_ptp_enable() PTP_CLK_REQ_PEROUT disable
  path unguarded.
- [High] The fep->perout_timer hrtimer can access PTP registers after the
  interface is closed and the clocks are gated.
- [Medium] The new PPS guard in fec_ptp_enable() returns -EOPNOTSUPP
  whenever !fep->ptp_clk_on, for disable requests (on == 0) as well as…

--

net: fec: ptp: guard PPS enable and adjfine when PTP clock is disabled

This patch takes fep->ptp_clk_mutex and checks fep->ptp_clk_on in
fec_ptp_adjfine() and in the PTP_CLK_REQ_PPS branch of fec_ptp_enable().
The goal is to avoid PTP register access while the interface is down and
the PTP/IPG clocks are gated. The commit message says this matches the
guarding in fec_ptp_gettime(), fec_ptp_settime() and PTP_CLK_REQ_PEROUT.

> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
> index 0574a1a187020..22a24c67c5607 100644
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c

[ ... ]

> @@ -533,9 +540,15 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
>  	int ret = 0;
>  
>  	if (rq->type == PTP_CLK_REQ_PPS) {
> -		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
> +		mutex_lock(&fep->ptp_clk_mutex);
> +		if (!fep->ptp_clk_on) {
> +			mutex_unlock(&fep->ptp_clk_mutex);
> +			return -EOPNOTSUPP;
> +		}

[Severity: Medium]
This check rejects on == 0 as well as on == 1. If PPS is disabled while
the interface is down, can the next ifup turn it back on?

On close, fec_stop() runs fec_ptp_save_state() and then
fec_ptp_restore_state(). The restore turns PPS back on:

fec_ptp_restore_state() {
    ...
	/* Restart PPS if needed */
	if (fep->ptp_saved_state.pps_enable) {
		/* Re-enable PPS */
		fec_ptp_enable_pps(fep, 1);
	}
}

So fep->pps_enable is 1 when fec_enet_clk_enable(ndev, false) clears
ptp_clk_on. After that, a PTP_ENABLE_PPS(0) or a write of 0 to the sysfs
pps_enable file returns -EOPNOTSUPP, and fep->pps_enable stays 1.

On the next open, fec_restart()->fec_ptp_save_state() saves the stale
value:

	fep->ptp_saved_state.pps_enable = fep->pps_enable;

fec_ptp_restore_state() then calls fec_ptp_enable_pps(fep, 1) again. The
PPS output and the PTP_CLOCK_PPS events from fec_pps_interrupt() start
again even though the user asked to disable them.

Before this patch, the disable path did update fep->pps_enable, although
it also touched MMIO.

When the clock is off, could a disable request just clear
fep->pps_enable without touching any registers? The controller reset on
reopen clears the hardware anyway.

>  
> +		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
>  		ret = fec_ptp_enable_pps(fep, on);
> +		mutex_unlock(&fep->ptp_clk_mutex);
>  
>  		return ret;
>  	} else if (rq->type == PTP_CLK_REQ_PEROUT) {

[Severity: High]
The commit message says the new guards match PTP_CLK_REQ_PEROUT. Is the
PEROUT disable path guarded, though?

Only the on && reload_period sub-branch takes ptp_clk_mutex and checks
ptp_clk_on. The else branch goes straight to the hardware:

fec_ptp_enable() {
    ...
		} else {
			fec_ptp_pps_disable(fep, fep->pps_channel);
		}
    ...
}

fec_ptp_pps_disable() {
    ...
	spin_lock_irqsave(&fep->tmreg_lock, flags);
	fep->perout_enable = false;
	writel(0, fep->hwp + FEC_TCSR(channel));
    ...
}

ptp_perout_request() in drivers/ptp/ptp_chardev.c passes
on = perout->period.sec || perout->period.nsec. A PTP_PEROUT_REQUEST or
PTP_PEROUT_REQUEST2 with a zero period reaches this branch. So does a
period under 2 ns, because it gives reload_period == 0. The caller only
needs FMODE_WRITE on /dev/ptpN.

After ifdown, fec_enet_close()->fec_enet_clk_enable(ndev, false) gates
clk_ptp and clears ptp_clk_on. Runtime PM then gates clk_ipg and clk_ahb.

Wouldn't this still write FEC_TCSR on unclocked hardware? That is the
i.MX6SX/i.MX8MQ hang this patch is meant to fix.

[Severity: High]
Can fep->perout_timer also touch PTP registers after the clocks are
gated?

When the PEROUT start time is more than FEC_PTP_MAX_NSEC_COUNTER ahead,
fec_ptp_enable() drops ptp_clk_mutex at the unlock label and then arms
the timer:

			if (delta > FEC_PTP_MAX_NSEC_COUNTER) {
				timeout = ns_to_ktime(delta - NSEC_PER_SEC);
				hrtimer_start(&fep->perout_timer, timeout, HRTIMER_MODE_REL);
			} else {
				return fec_ptp_pps_perout(fep);
			}

The close path does not cancel perout_timer or clear perout_enable. The
timer is only cancelled in fec_ptp_pps_disable(), and in fec_ptp_stop()
on remove.

If the interface goes down before the timer expires, the timer callback
does this:

fec_ptp_pps_perout_handler()   (hrtimer, hardirq context)
  fec_ptp_pps_perout()
    timecounter_read()
      fec_ptp_read()   /* readl/writel FEC_ATIME_CTRL, readl FEC_ATIME */
    writel(compare_val, fep->hwp + FEC_TCCR(fep->pps_channel));
    ...

None of these calls check ptp_clk_on. Userspace picks the start time, so
the timer can easily expire after autosuspend has gated clk_ipg.

On the immediate path (delta <= FEC_PTP_MAX_NSEC_COUNTER),
fec_ptp_pps_perout() also runs after ptp_clk_mutex has been released. The
ptp_clk_on check therefore does not cover the register writes that
follow.

Should the PEROUT branch get the same guard, and should the timer be
cancelled on close, before the commit message presents it as the model
to match?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207070110.2593457-1-shunsheng1218%40gmail.com
