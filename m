Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076421;
	b=5fi5BK7K3LdvcKvwDnt1lwqCwnf72u/jU1A1MnsJx/JYznutZFjG4DuDVBdkDaywF5WT
	 g32d62dRMAUO/ELKDr70qN2ARzLgxDz8/LL1T1vm+c7GQ5jp1Pjrf2mXB8Nm/XZJVJw/W
	 YtD3j3UP8q3ZJim4pdYGCNYdgiaEPXMimhNS8LNHsY2lHZj0zhdDXXLpmEWxdrCWJLGFg
	 ST9P/biiaHlB+NNaCWaxwsaVKR/PyqWTeF5B1qr2VEVvkpo95FQEJAH1mBqEfMlQoL6Nl
	 fsmuh6UHY+Fe3PHv9pOAt04rfNb8jjnjMz3OKYTNq4gueKA6L3Lmc3zhP2Uk6ocL3cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076421;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FFj7aiSNfSkjCV/oH+x/ddd2edpis25h5EprKeRksCw=;
	b=tovsVmYLxTs0aDOP/fbA2tIJnqP6ijlzQgaO6cGV4NHeoVheMUkzdni3bHwwiOX7QxwU
	 4aCZI968BY2Xg9ryiqNjV3cV3Y2lFOLpillVbAXFAFAomDi0UKfnJMPYwYvIOm8BhaAhy
	 4D/8gVWwYyBvfB7La+CaF0eSLKQfdW30flFcCvA5KZJ2b4KUJsuVdVcuJ7M8IaGA+1dEV
	 dk7Yy9n6NkjlCmn1ADhObVYpmKLq2cL3llJ3IBiG3CM5LAjUoPNbezp3EVGr8O5A1iaG0
	 v7uj0m9+NOjA79u0xEQdJA7Z1KI6ErttOy55lVGi3mQhumsK/b6ES/JfwAuxcUhulxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHAeBJ+9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D4C606A31A;
	Thu, 24 Dec 2026 01:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHAeBJ+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 757421F000D9;
	Thu, 24 Dec 2026 01:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798076420;
	bh=FFj7aiSNfSkjCV/oH+x/ddd2edpis25h5EprKeRksCw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QHAeBJ+9wutrhFpRIQPgGpG44J1Yz29K9E89zjeLk0a0e53TgVG3kvQJX5gSP9WtP
	 2PU56hI6DaxLq7bdz3fuMyZ6Nv1qrmZ3/Z8htM3QiRLwoh5X/U8XEqJ7cxAehgriiO
	 oOH8/fmHeGJP+FIgJ6/xiYzK7MM3ftleXpEsCtgZn3YiYpxbl9oSDjQ/lCxV0QbGCt
	 zN/9/EkXSXwjD2y+r5Yc0LYkoYtY+SgK5xQN2xQJa8SsgB32qemyVcwc4S1QHG2A4o
	 uE+jM0Gy4gtIpa8ZmPrO6NXF7GxHtUSpdKk7izAGUX7qhuKrKrUEMF6doHPmHFU1gt
	 +DPEDl00l4v1A==
Message-ID: <sashiko-outbox-286727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/12] clocksource/drivers/timer-sp804: Release the
 clocks of unused timers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: imx@lists.linux.dev, linux-arm-msm@vger.kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261224013057.3518964-16-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
 <20261224013057.3518964-16-oss.patchbox@gmail.com>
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
Date: Thu, 24 Dec 2026 01:40:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clocksource/sp804: sp804_of_init() leaks sibling clk on
  clkevt init error
- [Low] clocksource/sp804: wrong Fixes tag 870e2928cf33 for
  integrator_cp_of_init()
--

commit 2e390dfc8dfd6d20daf3d7202fce374fe6570df8
Author: Yuho Choi <oss.patchbox@gmail.com>

> clocksource/drivers/timer-sp804: Release the clocks of unused timers
>
> Integrator/CP has three timers and the driver uses two. For the third one
> integrator_cp_of_init() unmaps the registers but keeps the reference to
> the clock. The same happens when a timer has no interrupt, here and in
> sp804_of_init(). A failed clock lookup leaves the registers mapped.
>
> Release both. When the clock cannot be enabled, sp804_get_clock_rate()
> has already put it, so leave these paths alone.

[Severity: Medium]
Does sp804_of_init() still leak the other clock when
sp804_clockevents_init() fails on a 3-clock DT node?

When of_clk_get_parent_count(np) =3D=3D 3, sp804_of_init() acquires distinct
clk1 and clk2 references.  If sp804_clockevents_init() fails inside
sp804_get_clock_rate(), only the clock passed to it is put, and jumping
to err: leaks the sibling clock:

drivers/clocksource/timer-sp804.c:sp804_of_init() {
	...
	if (irq_num =3D=3D 2) {

		ret =3D sp804_clockevents_init(timer2_base, irq, clk2, name);
		if (ret)
			goto err;
	...
	} else {

		ret =3D sp804_clockevents_init(timer1_base, irq, clk1, name);
		if (ret)
			goto err;
	...
}

In both branches, the sibling clock reference (clk1 when irq_num =3D=3D 2,
clk2 otherwise) is left leaked on failure.

> Fixes: 870e2928cf33 ("ARM: integrator-cp: convert use CLKSRC_OF for timer=
 init")
> Fixes: 7a0eca712118 ("ARM: timer-sp: convert to use CLKSRC_OF init")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

[Severity: Low]
Commit 870e2928cf33 ("ARM: integrator-cp: convert use CLKSRC_OF for timer
init") did not call of_clk_get() in integrator_cp_of_init(), so none of
the fixed leaks existed there.  Should this instead be:

  Fixes: 9cf313805984 ("ARM: SP804: make Integrator/CP timer pick clock fro=
m DT")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224013057.3518=
964-14-oss.patchbox@gmail.com?part=3D2
