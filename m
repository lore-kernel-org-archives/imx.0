Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850627;
	b=kfNMaC/a6wQnSUnerw+K+SkNF+lW6FIyHAHGIQ8fFzDmEJxSmNwGLNZj4ePLDgdn1weH
	 eHrk1pnq+W2fThAU0o9SIC7DNAcyPWCzLMro4cysO9AZQeGMY939H8eRW/MMUshe7Jb1B
	 r58MjoYq0iZLV3ZkvgTTBFMd7G2Z7pG2A9EWf7H/7WZiKR6uNmHClObRHafpNwwfhBZSz
	 QEelp6qa7La2bS/kq4uvFRndJiyv82JhFWQAN8sHsSmsylUqyo1Frx64ikmEqK+PEHZC7
	 jChkMbp+Vdu1X+O+fPDOQdlTr6o6puhiQMhWPWiTn/T4viyiLxe4AAVFzP3XaNZ5YWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VhACjOcH6ZGIft/Y7f2XPiDxm8sOD/oEZBR5BCXH+Wo=;
	b=cd0aWja7zEFlBwbYgOE9TW0OIFZv4T5lcpMnf0cjlvcRhtTTvdOalSvKa6irCInIgYHj
	 H0EGejsuOQ77S6hDzY76VB50VDt+j7f9EEcFEOMGMV+wEI40oXwZtBWPlfw2Lp4aYAALJ
	 BRvWORh+Frz1qhr90FpTaS8TqaXYqK592w9zaiV/BWbs8K1HinIrd9AwwCNmPpHTYyGto
	 bOK//4f22fy8elxrWuV/wYXzP8HYmxd/SwA7WJzlvL78VAe6HXkAnxX9M6c4i+PVPiafm
	 TJ+4pGEtotqvbFVGk0pR5RgdK/Ip2I3CmezpklxpmnJYUAEItqPmCRQ3s0woXwhbM1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBG3FQHA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04AB606A31A;
	Wed,  9 Dec 2026 21:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBG3FQHA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 530A01F00936;
	Wed,  9 Dec 2026 21:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850626;
	bh=VhACjOcH6ZGIft/Y7f2XPiDxm8sOD/oEZBR5BCXH+Wo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oBG3FQHAnyn/SQlugU1hvjYFaIYYJ2IiOm6LxAuGPHLGST07XN6/se7lQxWZpvosK
	 Kvg3EvXZ8iVCB4STIUiTbnGvGz7xOYC38yMhUN7dNI4JLum2hpb5YU6DmAnlKECnKE
	 2ffk4kMC1kpTd7DOMDT4aQzh0M6O0Q2okCoIYAfzSJhjNROIjvbNkA+Xs/7mF6XaMI
	 tkJcwTZWmL84fg3zHBB/pI5yVXV2LzCUXkkkuIiHOD1E6EgFFJfO93K0Mlv394lCvs
	 oX62gxQnjih4NJ6mTFOnXx4PEscp+gQiEidviea/o366+PCrLzKY2xkbZQXEjwMkqH
	 Aii6yE+Y0EOjQ==
Message-ID: <sashiko-outbox-259697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] timer-imx-gpt: Allow 32K clock to be used as a
 clock source
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261209-imx6-idlestop-v3-4-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
 <20261209-imx6-idlestop-v3-4-802ae284208c@kemnade.info>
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
Date: Wed, 09 Dec 2026 21:10:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clocksource: timer-imx-gpt accepts 32k clock on unsupported
  GPT types
- [Low] clocksource: timer-imx-gpt registers 32k clock as ARM delay
  timer
--

commit 17a5063c54ca1ad30d6e786ad9291f1336541152
Author: Andreas Kemnade <andreas@kemnade.info>

timer-imx-gpt: Allow 32K clock to be used as a clock source

This commit adds support for using a 32 kHz clock as the clock source in
the i.MX GPT timer driver, adjusting clockevent min_delta for low clock
rates and configuring stop mode on i.MX6DL.

> diff --git a/drivers/clocksource/timer-imx-gpt.c b/drivers/clocksource/ti=
mer-imx-gpt.c
> index 9637bc3551eb3..c0629e87cba5b 100644
> --- a/drivers/clocksource/timer-imx-gpt.c
> +++ b/drivers/clocksource/timer-imx-gpt.c

[ ... ]

> @@ -288,8 +297,7 @@ static int __init mxc_clockevent_init(struct imx_time=
r *imxtm)
>  	if (ret)
>  		return ret;
> =20
> -	clockevents_config_and_register(ced, clk_get_rate(imxtm->clk_per),
> -					0xff, 0xfffffffe);
> +	clockevents_config_and_register(ced, rate, rate < 1000000 ? 3 : 0xff, 0=
xfffffffe);
> =20
>  	return 0;
>  }

[Severity: Low]
Should mxc_clocksource_init() also skip register_current_timer_delay() when
the clock rate is below 1 MHz?

On CONFIG_ARM, mxc_clocksource_init() unconditionally passes the 32768 Hz
clock rate to register_current_timer_delay().  In arch/arm/lib/delay.c,
register_current_timer_delay() rejects any timer with resolution above
1000 ns and logs a pr_err() on every boot.

[ ... ]

> @@ -457,6 +470,14 @@ static int __init mxc_timer_init_dt(struct device_no=
de *np,  enum imx_gpt_type t
>  	if (IS_ERR(imxtm->clk_per))
>  		imxtm->clk_per =3D of_clk_get_by_name(np, "per");
> =20
> +	if (!IS_ERR(imxtm->clk_per)) {
> +		imxtm->clksrc =3D GPT_SRC_PER;
> +	} else {
> +		imxtm->clk_per =3D of_clk_get_by_name(np, "32k");
> +		if (!IS_ERR(imxtm->clk_per))
> +			imxtm->clksrc =3D GPT_SRC_32K;
> +	}
> +
>  	imxtm->type =3D type;
> =20
>  	ret =3D _mxc_timer_init(imxtm);

[Severity: Medium]
Does this accept the 32k clock on GPT variants whose gpt_setup_tctl()
ignores GPT_SRC_32K?

mxc_timer_init_dt() falls back to the 32k clock for every imx_gpt_type,
matching the DT binding, but only imx6dl_gpt_setup_tctl() handles
GPT_SRC_32K.  imx31_gpt_setup_tctl() and imx1_gpt_setup_tctl() ignore
imxtm->clksrc and still select V2_TCTL_CLK_PER or MX1_2_TCTL_CLK_PCLK1.

On a non-GPT_TYPE_IMX6DL SoC configured with the 32k clock, timekeeping
registers at 32768 Hz while the hardware mux selects an unacquired
peripheral clock, stalling the timer if gated or running it far too fast.

Unsupported variants should reject GPT_SRC_32K, or imx31_gpt_setup_tctl()
should also program V2_TCTL_CLK_32K where supported.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-imx6-idles=
top-v3-0-802ae284208c@kemnade.info?part=3D4
