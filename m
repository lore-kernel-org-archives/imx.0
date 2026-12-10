Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891947;
	b=IGdv0IpwPJYhC0KP6UXT6QZJbTcO+1iylez8uEQxO5w6O55TUrfB0hXY5zBF3UmGGcgQ
	 GD8cqS044+6o5Sv8cok9rqtIIpy7AdWMxEb6sVsOk1Fw15shMbyGqm+031Y3kZz85bQZC
	 RvrK1mszMj5p1eqW4CAmGsNu7/zl+ZuZpNNXwtreXIobBsgXft/DxGJ0AyWS7V3gEq675
	 BYAhBSVNVQq3AQeC/zn460TXnf7MForZgcdfynY5EPOpS+J1afModt3Pg//c3Xw7fQ65G
	 dMP3DvN4+k+TPelcu2USswklYSUtcFkbMhaEt7PggSFyp9lOV8qjm5J1hiTRKXSlqiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891947;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+TT25T6+lD6WsN7JfvcRWffKlPt4l0TPH1vaf50Jo00=;
	b=2Cdgu+NdV144RjplEPaSFwalAZDFxopE40hYmqJ+sEKMgMgd38rCKQnpSV8VUwdZQQBf
	 ifwqqUm1cfPPtcTPZbuThy4QFt3zKoFs76cZH68qKJ6HeIUrx0mGsj9SMd2OiBydgh6nP
	 fkiEyYcsORm31EEFBy+yxUq3scl25I76aHKjfM26lica7Y+Je9rCtt6TIPmjRMwkmE0NN
	 0K6gmSyIeMftwEjif7Az5LL/OOV8NbmRKHF24JcvQsN3PNe31qHhQz6ZDJowi+SmguQNl
	 ZTFaq9J0E+ZJPJiF/2KUNY1hWVox8/JtUZOzl2BCRJkg0t9XMn/I09sIy4okwRovYWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=2yswVkHn;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF92606A31A;
	Thu, 10 Dec 2026 08:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=2yswVkHn
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xbZg8-00000004Ybs-1b0n;
	Thu, 10 Dec 2026 09:39:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=+TT25T6+lD6WsN7JfvcRWffKlPt4l0TPH1vaf50Jo00=; t=1796891944; x=1798101544; 
	b=2yswVkHnHfBeOKSO+S9oqUH1W9ZH039HbeqzriAIITxYoLl/y0pL8sWgxbcRTNt6loTdC14UYdu
	miWkZ91iqT0Qlj0cATnQlzyhNDJEbtXPyjBDVrRCmoJ/PXMnS5x1Od1Psp/AlYkcnXHuO74FA8kUk
	Z4TowKFQx+gcZ1Dm0eQafovzbZXlNitqggg+gMeVtQWYzkElBEaU902c88wV3D/VHrcGUckckA9Hk
	wVpuJfI7I+FT9XuM6VAXUnkqzuOtuZftqLYOY7Ef1eOYFdHAxJAe1WfN4LCotb3E/5Jr+ZDQgtqmY
	aydtm+JT4CA7Z4YzGOvIwDc4lRxH/XHVJXfA==;
Date: Thu, 10 Dec 2026 09:38:46 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, imx@lists.linux.dev,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org
Subject: Re: [PATCH v3 2/5] ARM: imx: enable STOP-ON mode in idle if wakeup
 requirements permit
Message-ID: <20261210093846.6227ff4e@kemnade.info>
In-Reply-To: <sashiko-outbox-259703@kernel.org>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
	<20261209-imx6-idlestop-v3-2-802ae284208c@kemnade.info>
	<sashiko-outbox-259703@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 09 Dec 2026 21:16:32 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ARM: imx: undisclosed CPUIDLE_FLAG_OFF and i.MX6SLL limit for
>   STOP ON
> - [Medium] ARM: imx: imx6sx_enter_wait() returns -EBUSY without WFI
>   fallback
> --
> 
> commit fbdefef46009e03369356dd0f8012adbee864487
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> ARM: imx: enable STOP-ON mode in idle if wakeup requirements permit
> 
> This commit adds a STOP ON cpuidle state to imx6sx_cpuidle_driver for
> i.MX6SLL that enters STOP_POWER_ON when no PLL-dependent peripheral
> clocks are active, and falls back to shallower enabled states otherwise.
> 
> > diff --git a/arch/arm/mach-imx/cpuidle-imx6sx.c b/arch/arm/mach-imx/cpuidle-imx6sx.c
> > index 83c5cbd3748e1..ce09452c2ca56 100644
> > --- a/arch/arm/mach-imx/cpuidle-imx6sx.c
> > +++ b/arch/arm/mach-imx/cpuidle-imx6sx.c
> > @@ -33,13 +33,38 @@ static int imx6sx_idle_finish(unsigned long val)
> >  static __cpuidle int imx6sx_enter_wait(struct cpuidle_device *dev,
> >  				       struct cpuidle_driver *drv, int index)
> >  {
> > -	imx6_set_lpm(WAIT_UNCLOCKED);
> > +	int ret;
> > +
> > +	if (index == 3) {
> > +		if (imx6sll_check_pll_are_used()) {
> > +			for (index--; index >= 0; index--)
> > +				if (!dev->states_usage[index].disable) {
> > +					if (!(drv->states[index].flags & CPUIDLE_FLAG_RCU_IDLE))
> > +						ct_cpuidle_enter();
> > +
> > +					ret = drv->states[index].enter(dev, drv, index);
> > +
> > +					if (!(drv->states[index].flags & CPUIDLE_FLAG_RCU_IDLE))
> > +						ct_cpuidle_exit();
> > +
> > +					return ret;
> > +			}
> > +
> > +			return -EBUSY;
> > +		}  
> 
> [Severity: Medium]
> Can returning -EBUSY here cause do_idle() to busy-spin at 100% CPU?
> 
> If states 0 through 2 are disabled via sysfs while state 3 is enabled and
> a PLL-backed clock is active, the governor keeps selecting state 3.
> cpuidle_enter_state() records the rejection without idling,
> cpuidle_reflect() ignores negative returns, and do_idle() loops without WFI.
> 
> Falling back to drv->safe_state_index (state 0) instead of returning -EBUSY
> would avoid the busy-wait.
> 
If state 0 is disabled, why should a fallback to that be ok? I think it is the
intended behaviour to do some busy-waiting then.

Regards,
Andreas
