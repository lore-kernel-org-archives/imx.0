Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778083;
	b=dbMI8zrABSMPyLGD6lgmkn4VPChK4ppm4Kc446UeDE4N54IB1XZhkZ93yg17Vnu27R+V
	 rFsotgh8XyuFOrpOaEtCug8zBhBotTaZQ5/H0WMr4Mb/OLq5c5slyQJH5QC8y0QEdhQPH
	 r5ukPi8RwCNQBwX5Qd8b0vR8OtpJsqzaHu11A3pvGwv7eItLcp9duYLalRqxpHTVNj1wo
	 d1OwRRgeBnz6tHNTV0rt9+LnLgFNp80SaTxiDTO4SSEYliJipTXhCbDnQ8H7BWGc+gmBl
	 wbELbpmQXV0ljgQMCVxCW1uHkXPECeHXyPW1eerJzjIoXG2IbbpW28vR7CaAsLwRW4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778083;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=34utybryD4SAWygxWLWyDY2SpPkv+NgvxhTggSIW47o=;
	b=C1fdELlk+ARx6sWTV1/f/pROIOM0hZ0ik4X63lB6Xy6csJuAMCOYZpFhTgIVrWoppjkf
	 PZunw+vloRgn2BbtA7eoeMRpvLaNnKcxh4ycXn8fT5+NmXm5L/KYCGYWIo8B1TIZwQxWn
	 XeWczGM53BBu0LLBu7YV+SL0yoAMmhe8Yes/O+Sbe0idt5H3On4DGh9NKQS3FcjYlLEHV
	 K/HgZR8+9Mylqk1Go3W0UdBpmvAjn3Tz9ITCubPAUyR6N8ti8viGLRIrTK2xLTxLaVHVn
	 /mLEfpCPLfAXDnYJNw9ZnKkpp1MYOWv4SiwhmA70ZXkON2i4VyE1adi+Su0c27vemzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXGTwF6j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6175B606A31A
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXGTwF6j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8B11F000D9;
	Sun, 20 Dec 2026 14:48:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778083;
	bh=34utybryD4SAWygxWLWyDY2SpPkv+NgvxhTggSIW47o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HXGTwF6jBK9rDKkLgGVxqg6lOKUa5rVWc8utI2HVLa5N7/ZSDRbNUFBWxpN8I8dJS
	 3Y0qJyHZ//NlsNKG+15T8islTJQM1A5Uj9Pel0I43q2a4vBHwHbGxc2mRTwjwmLv42
	 a4hPmINIltsJfywzVD2Y2nsxNNLqkJW95x7qUBzU93HdFypIW+XkiWLeNJ9zNXo7Zu
	 T++HbG8kamzHmjsh3/O87t+GmLQxC3Iy2rYagXbzKgJ2F3/GUZGI/l1UxdclpLv/zu
	 1KAmJN7sysKaayWH+QveHQ+o4+GRCbK2/v+pBPJqY8BuSVW9Jto88CgQC+Vm/09wpf
	 tgU39G/k24MSg==
Message-ID: <sashiko-outbox-280450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] ARM: imx: tzic: return -ENOMEM if of_iomap() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220143926.15706-7-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
 <20261220143926.15706-7-davemadmaxxx@gmail.com>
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
Date: Sun, 20 Dec 2026 14:48:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: imx: tzic: NULL dereference in tzic_enable_wake() when
  tzic_init_dt() fails
- [Low] ARM: imx: tzic: missing Fixes trailer for unchecked of_iomap()
  in tzic_init_dt()
--

commit ed9b22a559a9d25e4b24e8156332592df60bbb64
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> ARM: imx: tzic: return -ENOMEM if of_iomap() fails
>
> In tzic_init_dt(), if of_iomap() fails and returns NULL,
> WARN_ON(!tzic_base) only logs a warning and execution continues directly
> into imx_readl(tzic_base + TZIC_INTCNTL), causing a NULL pointer
> dereference.
>
> Return -ENOMEM if of_iomap() fails.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This fixes a NULL pointer dereference introduced with the unchecked
of_iomap() call in tzic_init_dt().  Should this include:

  Fixes: fffa051281f7 ("ARM: imx5: tzic_init_irq() can directly be .init_ir=
q hook")

> diff --git a/arch/arm/mach-imx/tzic.c b/arch/arm/mach-imx/tzic.c
> index 50a5668e65d22..36516c3dc967a 100644
> --- a/arch/arm/mach-imx/tzic.c
> +++ b/arch/arm/mach-imx/tzic.c
> @@ -152,7 +152,8 @@ static int __init tzic_init_dt(struct device_node *np=
, struct device_node *p)
>  	int i;
>
>  	tzic_base =3D of_iomap(np, 0);
> -	WARN_ON(!tzic_base);
> +	if (WARN_ON(!tzic_base))
> +		return -ENOMEM;
>
>  	/* put the TZIC into the reset value with
>  	 * all interrupts disabled

[Severity: Medium]
Does returning -ENOMEM here defer the NULL pointer dereference to
tzic_enable_wake()?

of_irq_init() treats a non-zero return as non-fatal and continues booting.
Later, imx5_pm_common_init() unconditionally installs imx5_pm_idle, so
entering idle calls imx5_cpu_do_idle() -> tzic_enable_wake(), which writes
to tzic_base + TZIC_DSMINT with tzic_base still NULL.

Checking for !tzic_base in tzic_enable_wake() and returning an error
would avoid that crash, since imx5_cpu_do_idle() already skips
cpu_do_idle() on failure.

In addition, skipping set_handle_irq() leaves handle_arch_irq NULL, so
any hardware IRQ delivered later will call a NULL function pointer in
generic_handle_arch_irq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220143926.1570=
6-1-davemadmaxxx@gmail.com?part=3D6
