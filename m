Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526979;
	b=U98i8CtPllBkOy2e6uJkjTzWSbeilWUPwPP3STVuXG45Xzhe5AHtjdf1yYdfBvBO/V46
	 6zKCg1BA8ol+/hxtBUFl8iPKtYdQzGK7cAaaRis+pmPcVYxA+U5SpdxMF87aOt5nU/soI
	 jDn+Gq9bW30rtA8DjiFAqIrq4ggg3InoayEFVwHIv6XCWvVZYrL27m8eJ+yqxJvdw5e7z
	 8FMFFKJ/pZ02p8kL+pDGWSAcION4mc1PLPVIYhWrDrDMyU48OUljKTDGZEHYQtfkVtrRo
	 J9CRSg69MSJ9vMZuaomkxvxvCw56RN0nv511VFIgQyGrvcnlMcBd/y6iSqvBFQjwP0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526979;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LiFYJk0zAiyOU0+l47Ej6qscnC+gzRlc96auBLqkCXE=;
	b=C7L6qMq6Ojzpv+Uy3UBlmhhtiMHvTcjgDHYH2Tmndys5hFgzn9aSqdQ+H4LwBUS9otpz
	 GmORrmzdh4VZU8Jpb8HUb8TVpMHaaRpITMxC53aNCku46GcG71nPg5Pfl100CQ/aLvCBU
	 fdGXbAMZ8dhpxeuyoMQt7pY7j3fhoX22JjIDFPwtGygbK9SQmxSKhAu2tZvtwNSceJvdP
	 2apT2BRsWMFofAeOJ7tEJxR9lFaau+zMfvuLbdAvU/KHX5JEciHPdt3mZbUZF0DnPLxHn
	 P3LJ33bDibFpr0VAQ2pSZsIfwottMFlPGgFRdfB7FA4PaPl35tMzxctnFJAsuTf6aMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/ytbGwg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76DF606A6A5;
	Thu, 17 Dec 2026 17:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/ytbGwg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 889791F000DB;
	Thu, 17 Dec 2026 17:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526979;
	bh=LiFYJk0zAiyOU0+l47Ej6qscnC+gzRlc96auBLqkCXE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=N/ytbGwgf1t/6ER4kAMbs1m9RBswipDawgEv0f3lWSyorPk2Qe+9s6zF/Md9gJOlm
	 27gWr2bbKCSjEolblxO5eWynvJzDPZFMwdk518sDNo7nNj/5nqkahTnHktCBZrH1TZ
	 heaZL/pgOy3pxO3N2ISN3YoBTQz4lWQ4ezkI2f4cuB9o5kDl3DxEPtnR+4oIdSb6JA
	 22I7tI8XXZ6e8PbFdtatumwNLJYHuPVbyWYESlR07/Sk1Jyj1oFwa2KiVhMUVQ1Bhr
	 qouo6Au/zqnmdxZG7zDezaR2xZ9q/Tk/bEZ2JWHNs7B83d4DuJhL7yGYEkW8HijfRj
	 qk2jIktYST2DA==
Subject: Re: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
From: netdev-bot+sashiko@kernel.org
To: shunsheng1218@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, wei.fang@nxp.com, frank.li@nxp.com,
 shenwei.wang@nxp.com, richardcochran@gmail.com, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 17:02:58 +0000
Message-ID: <179752697810.3147.10758551860168725975@kernel.org>
In-Reply-To: <20261215050030.1809001-3-shunsheng1218@gmail.com>
References: <20261215050030.1809001-3-shunsheng1218@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new fec_ptp_disarm_tcsr()
  (drivers/net/ethernet/freescale/fec_ptp.c:115-123) is a `do {…

--

net: fec: ptp: guard PTP register accesses when PTP clock is disabled

This patch adds fep->ptp_clk_on checks under tmreg_lock to five FEC PTP
paths that access registers. It also adds fec_ptp_clock_off(), which
fec_enet_clk_enable(ndev, false) calls before gating clk_ptp to disarm
FEC_TCSR and cancel perout_timer. A new fep->ptp_present flag tracks
whether local PTP state is initialized and eligible for cleanup.

Link: https://lore.kernel.org/all/AS4PR04MB9338FA575C86EB22B071D85588572@AS4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/sashiko-outbox-256326@kernel.org/
Link: https://lore.kernel.org/all/AS4PR04MB93388C602C9956393B26A6BB88552@AS4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/179684288104.3148.2757972105626924328@kernel.org/
Link: https://lore.kernel.org/all/179723042794.3136.11401010496797351553@kernel.org/
Link: https://lore.kernel.org/all/AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com/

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
>  		clk_disable_unprepare(fep->clk_enet_out);
> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
> index 2e634d3effddb..cadc4dc087939 100644
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c
> @@ -112,6 +112,16 @@ static u64 fec_ptp_read(struct cyclecounter *cc)
>  	return readl(fep->hwp + FEC_ATIME);
>  }
>  
> +static void fec_ptp_disarm_tcsr(struct fec_enet_private *fep, uint channel)
> +{
> +	u32 val;
> +
> +	do {
> +		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(channel));
> +		val = readl(fep->hwp + FEC_TCSR(channel));
> +	} while (val & (FEC_T_TF_MASK | FEC_T_TIE_MASK | FEC_T_TMODE_MASK));
> +}
> +

[ ... ]

> @@ -847,16 +897,50 @@ void fec_ptp_restore_state(struct fec_enet_private *fep)
>  	}
>  }
>  
> +void fec_ptp_clock_off(struct fec_enet_private *fep)
> +{
> +	bool cancel_timer = false;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&fep->tmreg_lock, flags);
> +	if (fep->ptp_clk_on && fep->ptp_present) {
> +		/* Disarm compare output and clear pending TF before gating
> +		 * clk_ptp.  Keep pps_enable intact for reopen/resume, while
> +		 * clearing perout_enable below.
> +		 */
> +		fec_ptp_disarm_tcsr(fep, fep->pps_channel);

[Severity: Medium]
Can this loop spin forever with interrupts disabled?
fec_ptp_disarm_tcsr() has no iteration limit or timeout.
fec_ptp_clock_off() runs it with tmreg_lock held through
spin_lock_irqsave().

fec_enet_clk_enable(ndev, false) now calls fec_ptp_clock_off() whenever
ptp_clk_on and ptp_present are set. This happens whether or not PPS or
PEROUT was ever armed. That includes the end of every successful
fec_probe(), every fec_enet_close(), the fec_enet_open() error unwind
and fec_suspend(). Before this patch, the clock-off path did no MMIO.
The commit message does not say that the disarm now runs on every
clock-off for all PTP-capable FECs.

WoL suspend looks like the riskiest path. In the allow_wol branch of
fec_ctrl_reset(), fec_stop() leaves the MAC in MAGICEN | SLEEP instead
of resetting it. It can also re-arm PPS through
fec_ptp_restore_state(). fec_suspend() then asserts the stop request
before turning the clocks off:

fec_suspend()
    fec_stop(ndev);
    ...
        fec_enet_stop_mode(fep, true);
    }
    fec_enet_clk_enable(ndev, false);
        fec_ptp_clock_off(fep);
            spin_lock_irqsave(&fep->tmreg_lock, flags);
            fec_ptp_disarm_tcsr(fep, fep->pps_channel);

Elsewhere, the driver keeps register access out of the stop-mode
window. fec_suspend() does its MMIO before calling
fec_enet_stop_mode(fep, true). fec_resume() calls
fec_enet_stop_mode(fep, false) before it touches FEC_ECNTRL.

What happens if the 1588 timer block does not handle the TCSR write
while the stop request is asserted? The same question applies if the
1588 timer clock is not running when the poll executes. In either
case, TIE and TMODE would keep reading back as set.

Would the CPU then spin with IRQs off and tmreg_lock held? The PPS
IRQ, the perout hrtimer, time_keep, gettime/settime and the hwtstamp
path would all stall waiting for tmreg_lock.

fec_ptp_stop() runs the same unbounded loop under spin_lock_irqsave()
on driver removal.

The notes after the --- line say the change was tested only in a
simulated QEMU MMIO harness, not on i.MX hardware. The patch is also
tagged for stable.

Could the poll be bounded, for example with readl_poll_timeout_atomic()
and a warning on timeout? Alternatively, could the disarm run only when
fep->pps_enable or fep->perout_enable is set? Another option is to do
it in fec_stop() before the sleep and stop-mode request.

> +		cancel_timer = true;
> +	}
> +	fep->perout_enable = false;
> +	fep->ptp_clk_on = false;
> +	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> +
> +	if (cancel_timer)
> +		hrtimer_cancel(&fep->perout_timer);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215050030.1809001-1-shunsheng1218%40gmail.com
