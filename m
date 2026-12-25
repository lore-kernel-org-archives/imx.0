Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183126;
	b=NT/KPehdVUNwBTnPv+0lGjquGmqkFGfLTW35U0VV0Ove8o9C4nRc2DfdcT6eaQMJ6175
	 n2DRpLGEM2NvXSgH6HdRjVaQzM1oLdvWSDYhWXan/5jQibUdIC5X7xmp7EvH5EehvlZEL
	 MQlBxuxIADL/HUd4FlsdL1u/2/vqQhbU8U4z3k6z3ysoal1c697TciTzG7HEK4jRQ5Q0F
	 HYPiJzXcBsxbeAFdQoqDK76pYxGyFWCsmxp+8zAYW1H7ivn2wkFMPjCbHsObIUFu0TPU4
	 aRHdPfaq/RQwPQVybWcIKQzRf5uYmC3WRbMpW1TsSDF6ufFzUr/sceScvL6Qif09eZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=DpLrSO1TjytR8T7glPGJh4Tkqa59VIbR9sNfDYQr+XM=;
	b=UP5V6Xto0691MoRtHPpHD9zn6nioGvMPhvOWonboggVq2oZn4d4zVNUKqtOMUhucUS+c
	 0peAPqkjOVH5FyXBvBfGzKsn9ZgOKYz/W5cyDAbcKrrQuwgPsIl+p97rdxpBVSoZy1p3b
	 ItvSF+oH7Xnh7m8J0BRt5r87xb56lf0mfzqxg4KFzlk1yL2NMYi55KbJFrtFsx1oS9O+J
	 T7IkTsNIEOtdD7Y/Hd0A3wD12JNolrdrBTqovCT4KeFTiLHKwqcKEUO0QvmXTMXVpEgj9
	 8gnj1tKdnX6dLoR1QSY2jKs3vc2JPmkJFFtef0Bb1jnRdYENiB4jAo14iRetVTC51Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ya4aqfK5;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79380606A33E
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 07:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79380606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ya4aqfK5
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38adaf3b69aso3558608eec.0
        for <imx@lists.linux.dev>; Thu, 24 Dec 2026 23:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183124; x=1798787924; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DpLrSO1TjytR8T7glPGJh4Tkqa59VIbR9sNfDYQr+XM=;
        b=Ya4aqfK5RHPI7lMD81aAfmBnRNFwH1i8g78K3F5i8lCi9kaCfP6Xzj5PLsUhkhixdW
         8QLw6s/mQcIiysaphOY1A5gl2Zr/zfyrptSBz7obj/wJZrNdBwWt2Y8wTqWmkwQ4PQGO
         nryxijOIQnjnVAd5/kJFPW7BzQmIIqUIalpORXkrp5i08zSoADIIpP+ligW0nTynvrOU
         0RNN6OT9JE2Po4XTu1wUIWRoBR9it8ffOIhpUCLVko9bExaFGyt4VaK0nhkPLQrys9nD
         v6hQsJ8zzUj3W79M6JiIJrzj75WRs6V9fT3AS0OeKVhbKJRHArcn7HLCCearyRboNK/7
         yaXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183124; x=1798787924;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DpLrSO1TjytR8T7glPGJh4Tkqa59VIbR9sNfDYQr+XM=;
        b=JAjfJNxNCmwTG4pW6YHGaz/B7b4w6yQIExbFpiXZRafJEUgU3l5oyymVNqA4a/Y+R9
         VJpCcFNucgDcTH9CE4JkI3nQhWE7j+ryvbNwTrrUqinBIoLrPsD5p9X73h7N2/gxJr1y
         iocCkfC51IHy8jwPi/LBbAZST5Kwd1W6sguUFYdQwPckqE24bU8L2n81DY04wAX3DlZq
         ZOynWg8O3lP9M6KLh5gBQn0S9M7SAUzub1jafex7kYQfPXixdhgu5N9xqyMTGxYKiA9F
         sIxIsI8ClQlVtdHTVPPuvf/piNuYEwJyZRug7Z9yO6LzfarJlXgP2prb3KjWzhJuS96p
         8qXw==
X-Forwarded-Encrypted: i=1; AL+hErEhov7bkD0FsvuHxJEFP8DFKyMxfvwrwnuo5vhshJHrNc/g7AfDswDdQV+FOTBJUxvIN68=@lists.linux.dev
X-Gm-Message-State: AB4q+uFzmjfWi6eAY0GR9u2RGRaXI+c2i+QXPkyDvmJ3IAhpjPipPaU+
	IamyCh+zjyE30BBCVHRJPZOrbQ3kMkdqnphbo5IdSXWFkmvSX1YOUaFg
X-Gm-Gg: AZFdTZe74kSn6TXtNJE35rzcCdzraVX56+YxJMGmd7WOvLOs94susMmKDSFjmP2N7ZJ
	b0fbzGW5alcmZRtHIunpAa8eKKUa3QH4rASEqQO+uwOBMROKLHHUwV3gQokpjK0/TpXdsFGBxIL
	k0F2jo5ANtNj0FHPEp8pSU47e5y5CQfgSlB6njdTTOQ0bAbpyXcY+QZwRrpG1VEmA1goZFSybkX
	y8zfA7rydlBQpkBsoPQwGCi8YPn+ESRR4+T5nq014rE0Qnt7V9j/TlFAsS93aAz2dWtFyrQFCAy
	Yy3NPYbmgi7a7uDABoztduULi1dTqkST+HtcnSL4H9SGGyLXxrO67gq0v2XOIR8oCw6r1MPWesn
	3SniKlGhpSWNVLZ2k8E+ekAu1VHe/awLHXL/D8syrtByOtWQH/rwAi6UeYBVzCcihUbanfsNW6l
	YYHbBfRiyok/Z+sGjXVrBr52NdIFXuq0NJ3ZagJCh1WlxyUNEudAOvhlhG1GyWZdYdctK/kTKb3
	0pwFJlxvwgXSdPBPc6FOq2iEs96+hg4eUkPViqPyKhSC4peeYmqqy4k/Ui2w6CwKR6G/ZZxDg8B
	G7W83jEpWBWzwO4zgyXsIPG333diK1ojSYF1Yb1STbc6kgX7w0u8g7H6L8tTVO73d0287fH1njV
	W2vCHUR41qwE7hAj6kJvaxW48D5IKL3phsPNvbzp7M/myexJgeMrP1Vje7Ab6ZfqK+Q==
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr4423581eec.0.1798183124291;
        Thu, 24 Dec 2026 23:18:44 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm12438174eec.2.2026.12.24.23.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:18:43 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Wei Fang <wei.fang@nxp.com>, Frank Li <frank.li@nxp.com>,
 Shenwei Wang <shenwei.wang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v5 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Date: Fri, 25 Dec 2026 15:18:30 +0800
Message-ID: <179818311077.1313681.9363268275570778317@gmail.com>
In-Reply-To: <179808828851.179043.4255329153767639188@kernel.org>
References: <20261222015624.1526804-1-shunsheng1218@gmail.com>
 <20261222015624.1526804-3-shunsheng1218@gmail.com>
 <179808828851.179043.4255329153767639188@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi,

Thanks for the review.  Inline responses below, plus three hardware
confirmation questions for Wei before sending v6.

On Thu, Dec 24, 2026 at 04:58:08AM +0000, netdev-bot+sashiko@kernel.org wrote:
> > +static void fec_ptp_disarm_tcsr(struct fec_enet_private *fep, uint channel)
> > +{
> > +	u32 val;
> > +
> > +	/* TMODE updates are synchronized to the 1588 clock domain. */
> > +	do {
> > +		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(channel));
> > +		val = readl(fep->hwp + FEC_TCSR(channel));
> > +	} while (val & FEC_T_TMODE_MASK);
> > +}
>
> [Severity: Medium]
>
> Can this loop spin forever with interrupts disabled?
> [...]
> The WoL branch of fec_suspend() looks like the most exposed case:
>
> fec_suspend()
>     fec_stop()
>         fec_ptp_restore_state()       /* can re-arm PPS, TMODE != 0 */
>     fec_enet_stop_mode(fep, true)     /* asserts IPG_STOP */
>     fec_enet_clk_enable(ndev, false)
>         fec_ptp_clock_off()
>             fec_ptp_disarm_tcsr()     /* TCSR write + TMODE poll */
>
> Before this patch, nothing on this path touched ENET registers after
> stop mode was entered. If the 1588 synchronizer does not advance in
> that state, would the CPU hang here with local IRQs off and rtnl held?
> [...]
> The remove path has a similar window. fec_drv_remove() calls
> fec_ptp_stop() before unregister_netdev() and without rtnl. A
> concurrent fec_restart() from adjust_link could then rewrite
> ECNTRL/EN1588 outside tmreg_lock while this poll is running.
>
> Would a bounded poll, such as readl_poll_timeout_atomic() with a short
> timeout and a dev_warn() on expiry, be safer here? Alternatively, could
> the WoL suspend path disarm TCSR before fec_enet_stop_mode(fep, true)?

I do not want to add a speculative timeout-and-dev_warn() path: during
v3/v4 review Wei noted that TMODE synchronization normally settles in a
few 1588 cycles and advised against adding dead timeout code, and
continuing to gate clk_ptp with TCSR still armed would not be safe
without defined error handling.

On the fec_drv_remove() vs adjust_link path, the source-level audit
does not identify a direct software lock-order deadlock (fec_restart()
and fec_stop() restore FEC_ECR_EN1588 without acquiring tmreg_lock in
between and do not gate clk_ptp/clk_ipg/clk_ahb).  However,
fec_restart() and fec_stop() re-enable FEC_ATIME_CTRL
(FEC_T_CTRL_ENABLE) in fec_ptp_start_cyclecounter(), which acquires
tmreg_lock, so completion of the TMODE synchronization also depends on
hardware behavior during controller reconfiguration, which still needs
confirmation.

Because my simulated QEMU harness cannot verify physical i.MX
cross-clock-domain behavior across these call sites, Wei, could you
please confirm three hardware details before I send v6?

1. In fec_suspend() with WoL enabled, fec_stop() sets FEC_ECR_SLEEP and
   fec_enet_stop_mode(fep, true) asserts IPG_STOP before
   fec_enet_clk_enable(ndev, false) runs.  While clk_ptp, clk_ipg, and
   clk_ahb are still enabled at that point, does the 1588 clock-domain
   synchronizer still complete a TMODE=0 write and read back 0?  Or
   should the WoL suspend path disarm FEC_TCSR before
   fec_enet_stop_mode(fep, true)?
2. On the fec_ptp_init() ptp_clock_register() error path (and
   fec_probe() failed_init before fec_restart() sets FEC_ECR_EN1588),
   does FEC_TCSR TMODE synchronization require FEC_ECR_EN1588 in
   FEC_ECNTRL, or only clk_ptp (and FEC_ATIME_CTRL enable)?
3. During a concurrent controller reset/reconfiguration
   (fec_ctrl_reset() -> fec_restart()/fec_stop() racing with
   fec_ptp_stop() in fec_drv_remove()), does FEC_TCSR TMODE
   synchronization depend on FEC_ATIME_CTRL (FEC_T_CTRL_ENABLE) being
   re-initialized by fec_ptp_start_cyclecounter() (which takes
   tmreg_lock), or does TMODE still clear to 0 while clk_ptp is on?

If all three hardware preconditions hold, I will keep the TMODE-only
helper and document the confirmed preconditions; otherwise I will
adjust the call-site ordering or serialization per your guidance before
sending v6.

> >  void fec_ptp_stop(struct platform_device *pdev)
> >  {
> >  	struct net_device *ndev = platform_get_drvdata(pdev);
> >  	struct fec_enet_private *fep = netdev_priv(ndev);
> >
> >  	cancel_delayed_work_sync(&fep->time_keep);
> > +	fec_ptp_stop_outputs(fep);
> >  	if (fep->ptp_clock)
> >  		ptp_clock_unregister(fep->ptp_clock);
> >  }
>
> [Severity: High]
>
> This is a pre-existing issue and was not introduced by this patch. The
> PTP teardown still seems to have use-after-free windows that the new
> lock-serialized stop path does not close.

This series addresses PTP channel state and clock-off register access.
The broader PHC, IRQ and netdev lifetime synchronization remains a
separate issue, as agreed in the previous review [1].

[1] https://lore.kernel.org/all/AS4PR04MB9338186FE9722C04EA90955088592@AS4PR04MB9338.eurprd04.prod.outlook.com/

> > +	spin_lock(&fep->tmreg_lock);
> > +	if (!fep->ptp_clk_on)
> > +		goto unlock;
> >
> >  	val = readl(fep->hwp + FEC_TCSR(channel));
>
> [Severity: Medium]
> Should this check also test fep->ptp_present?
> [...]
> Because fec_pps_interrupt() only looks at ptp_clk_on, which is still
> true for most of the fec_probe() unwind [...] a PPS interrupt arriving
> between disabling clk_ipg and fec_enet_clk_enable(ndev, false) reads
> FEC_TCSR with clk_ipg and clk_ahb already off.

Good catch -- this is legitimate.  In v6 I will check
`if (!fep->ptp_clk_on || !fep->ptp_present) goto unlock;` in
fec_pps_interrupt(), and initialize `fep->ptp_present = true` before
devm_request_irq() (resetting it to false if devm_request_irq() fails)
so there is no race between IRQ registration and ptp_present setup
without adding a spinlock in fec_ptp_init().

I will also include the two Low fixes in v6:
- Patch 2/3: check fep->ptp_clk_on under fep->tmreg_lock on the
  ppb == 0 early-return path in fec_ptp_adjfine() so
  ptp_clock_adjtime() does not overwrite ptp->dialed_frequency while
  the PTP clock is off (flagged on Dec 23 [2]).
- Patch 1/3: drop fep->tmreg_lock before calling dev_err() on the
  !fep->ptp_clk_on path in fec_ptp_enable() (flagged on Dec 24 [3]).

Because patches 1/3 and 2/3 change C code, I will drop Wei's
Reviewed-by from those two patches in v6 and retain it on unchanged
patch 3/3.  I will hold v6 until Wei confirms the three hardware
questions above.

[2] https://lore.kernel.org/all/sashiko-outbox-285246@kernel.org/
[3] https://lore.kernel.org/all/179808828725.179043.13653388280271497029@kernel.org/

Thanks,
Yaohan

pw-bot: cr
