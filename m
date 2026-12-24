Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088288;
	b=pcygDdfflDq+c3mE4qI03V8vmWWT524Ed43ghWDokCZk5fYC5axhfUkDeL3Op/05gyR2
	 ZI9lCtU4pk/xHSHfpwtOsEeV/hZ0JOjm5md9StLrUwxj7eIYf9zHrLzUMVfLu6GJLlRuT
	 RLv6txmywQCFwyiKJZe2VNSUCbpjt1X2qMt3OysvqfKw7nmxfxcQgvUK9qbDu0kQ+VZTy
	 MTfH/7nAU+KKVJKziR5IaN8/xTsM8/pRqfdy7iSArzznFq+K6pezF06BJ8lZWTU85HzFq
	 wGaDSKueT4qfYHHTFc/THNU9SSZzlSVEckfzL1G0R1CqOuSixFRaOp4LDqoDP7gWGCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088288;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dD0yqZkucb45UQWvcv48sSea+KEFRHmMQpIYdhtj04U=;
	b=UNVewdZBI2Ad5fGCSmiy4rDSQ18FYnXvymms8lzk4c+lU2qZ9xFRab+dX9wNhqXLGKC6
	 YsmgB4WWrDO0kmZo0Yvn0KrOgQIJYvXI3M8RLhUexeSPZp2f8Nxjc4SC6q1Q6DxE0uwdg
	 qKFXCxmDq15h3//LLQ5rye/WAOyjIePjtMW2boMfvEai7mFBTphCij92674k67lUNz4JR
	 a4oOgIOQGRjFFSQZXXnAWcsLr6sRRJ3yP2PmuJcZSM6nPlZlH68gufz4Ki9uqj5qsmybo
	 dL4rS9hh13I8+MziR1kBS9eeYSFjGqlJFUuDuDx4nyRdg7yAo+npqkg4Y24iUHCtm4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlXVVjCW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8C5606A31A;
	Thu, 24 Dec 2026 04:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlXVVjCW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B09D91F000D9;
	Thu, 24 Dec 2026 04:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798088288;
	bh=dD0yqZkucb45UQWvcv48sSea+KEFRHmMQpIYdhtj04U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mlXVVjCW3wWYqFwqN2GsdTIE+EP1eaA6mvhW1akwUs12NkngGDYdiWU6HGjY1uRwL
	 jaQp376yiuC2S71812U0HcaLiGfFH7+E0wPFEXh+hi/oxx2bA03+sVNV0uM21z4IVp
	 pcYjeD3ALZX/sJViRoGvsq2wFGkeCcKtWP7/t6tkI0/WH9xoPMMHMKj0V1IZxQ8Fkn
	 gfgcg9czpeGkDSHxRPJYJxop85qFuKS3L3m4ZBGgCyb+6cixwH96c6Fr2GO9lJ8SZQ
	 /R7vZW+baSbDe0qH4c2xcQF5IIHM6OCnGDl8VgDxPcXCzlZD1nH7JXntj59HNqFqhS
	 YfpC5GCtbII3Q==
Subject:
 Re: [PATCH net v5 1/3] net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
From: netdev-bot+sashiko@kernel.org
To: shunsheng1218@gmail.com
Cc: wei.fang@nxp.com, frank.li@nxp.com, shenwei.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 04:58:07 +0000
Message-ID: <179808828725.179043.13653388280271497029@kernel.org>
In-Reply-To: <20261222015624.1526804-2-shunsheng1218@gmail.com>
References: <20261222015624.1526804-2-shunsheng1218@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] net: fec: ptp: dev_err() called under tmreg_lock in
  fec_ptp_enable()

--

> diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
> --- a/drivers/net/ethernet/freescale/fec_ptp.c
> +++ b/drivers/net/ethernet/freescale/fec_ptp.c
> @@ -566,13 +561,12 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
>  			start_time.tv_nsec = rq->perout.start.nsec;
>  			perout_stime = timespec64_to_ns(&start_time);
>  
> -			mutex_lock(&fep->ptp_clk_mutex);
> +			spin_lock_irqsave(&fep->tmreg_lock, flags);
>  			if (!fep->ptp_clk_on) {
>  				dev_err(&fep->pdev->dev, "Error: PTP clock is closed!\n");
> -				mutex_unlock(&fep->ptp_clk_mutex);
> -				return -EOPNOTSUPP;
> +				ret = -EOPNOTSUPP;
> +				goto unlock;
>  			}
> -			spin_lock_irqsave(&fep->tmreg_lock, flags);
>  
>  			if (fep->pps_enable) {
>  				dev_err(&fep->pdev->dev, "PPS is running");

[Severity: Low]
This isn't a correctness bug, but does the !fep->ptp_clk_on error path
in fec_ptp_enable() need to call dev_err() with fep->tmreg_lock held?

Before this change the "PTP clock is closed!" message was printed under
fep->ptp_clk_mutex only, with local interrupts enabled. Now it is
printed inside the spin_lock_irqsave(&fep->tmreg_lock, flags) section.
On a system with a slow synchronous serial console, that can keep
interrupts off on the local CPU for several milliseconds. Anyone else
wanting tmreg_lock, such as fec_ptp_gettime(), fec_ptp_settime(),
fec_time_keep() or fec_enet_clk_enable(), has to wait for it as well.

The message is not ratelimited, and it is emitted each time a perout
request is made while the PTP clock is off. That needs write access to
the PTP device or its sysfs period file, so the impact is limited to a
privileged error path.

Could this branch drop tmreg_lock first, then call dev_err() and return
-EOPNOTSUPP directly instead of using goto unlock? fec_ptp_enable_pps()
already does it that way for its "PEROUT is running" case.

The "PPS is running", "PEROUT has been enabled" and start time checks
further down already printed under tmreg_lock before this patch, so
those could be left for a separate cleanup.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222015624.1526804-1-shunsheng1218%40gmail.com
