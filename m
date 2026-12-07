Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671130;
	b=hJsuN2Nlgr8hQmrDl1TxkwuzoCh7fPhItxtlVPkxaU0bXv/70rs5JCt5/2mrCJnGtSgR
	 rPOPN11ji1uA9TURtqD8jznBjGLo89KdXTesv6TZeuMqc8nkgcGAMqxnXd4tSuKLczyXn
	 CxfekDT6qUs/2vDDVawnvuwEZqZsFZnIGj3Va11go3lLjfJyjy+w57nlzvy5V9VI88ZfI
	 Tip5BKfkUBbAB8n1WGT8OzWtiX9MREJNYomCwaXOvFCmSkFPeTtJUwORVUiK2Ukporls7
	 HZ52mFwwJl2CjbSXGO2jqe30kaJlgZrOla+0FMcLMFoEAXkTCzpul20s7HXOwYhynDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hFHjHpqemTY/SXo4UgTiOsTQMatf7p+75dWrYgvODnw=;
	b=vK1oHhwhGaYB92ohnPrDYRRofj3INBIgRjmOZ0slfM1n1yyGfUyyhzyYw5ghzL25nNJ4
	 fOUKKGjefELVZIUfNmXh1qdLxcXK6SLPDWrUQxhOK5XJhsFALwc7pT5BHBd4sF6NQTMad
	 NDDm2E+1Cyuuivdd6RKgrDfoE6QjVrpFKt/Tde5quFZFUaN+ZHY+70G36sLoIS1V22uPT
	 JIA2Pwt6gLPC9GkLonha8iwYQZxP3utDffUYUZibCkXtwo0NntP4FG+VDqClWruuUPxAC
	 gSoryvq9Eb8qHpO0POsXtsM5m3Zudks5Jx8Q+O2Zax3VGtC7rnaXCPTn/xLQ+IHgheg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYfAQqiu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5337606A335
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 19:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYfAQqiu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57B801F00A12;
	Mon,  7 Dec 2026 19:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671130;
	bh=hFHjHpqemTY/SXo4UgTiOsTQMatf7p+75dWrYgvODnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oYfAQqiuQjeBMm9qbIfuf/vWu+EXJHL15uWACuwO0Dul9ni04tzu2Qc6UBaW9L8Oe
	 ovzEVmfyuZSfWPUWfisGxY6p/YanxDtffb7sL/tszQ4XGIrDcDyHaw4X+aoOLNMig6
	 +VlsNybl7nhLHRG/t+WZkQKB1CBnQ1HmrDqWHdc4fvr7os4Bn6k2jCjmMhz09dscdX
	 rKh7PDCTakaldiBm8YArNaTmgD2C3efNujKo56EG0EL+jxnQwm16yh4NUWm4p1NMO9
	 bISK9yJao3FOoA890CFqFkU4EPnMjSmYoWdnjo1PLdXjBbvNw5R43bzfaKmFPBrERK
	 XeRxoOPBq5tOQ==
Message-ID: <sashiko-outbox-254860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>, imx@lists.linux.dev
Cc: Frank.Li@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:18:49 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] i2c: npcm7xx: I2C_FREQ_MAX_HZ reduced 10x to 100 kHz breaking
  400 kHz/1 MHz
- [Low] i2c: commit message omits HZ_PER_KHZ and undocumented driver
  cleanups
- [Low] i2c: jz4780: unconverted Hz-to-kHz division in
  jz4780_i2c_probe()
--

commit 640506aece517d01a58d6ba7f3f5eb166e91d267
Author: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

> i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in the drivers
>
> The drivers may use predefined constants where it is appropriate.
> Some of them are already using these under slightly different names.
> We will convert them later to use newly introduced defines.
>
> While at it, replace the kernel.h with units.h.
>
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

[Severity: Low]
Does the commit message accurately reflect the changes in this patch?

The subject omits HZ_PER_KHZ even though most of the conversions use it.
The note about converting drivers later to newly introduced defines also
looks stale, since these constants already exist in units.h and this patch
already replaces HZ_TO_MHZ in i2c-stm32f4.c.

The patch also includes a few unmentioned cleanups, notably changing the
probe log format in cdns_i2c_probe() from mmio %08lx to %pR, removing
DEFAULT_SCL_RATE in i2c-rk3x.c and AMD_ISP_I2C_INPUT_CLK in
i2c-designware-amdisp.c, and moving clk_get_rate() in sh_mobile_i2c_init().

[ ... ]

> diff --git a/drivers/i2c/busses/i2c-jz4780.c b/drivers/i2c/busses/i2c-jz4=
780.c
> index 695be3b214608..7afb808979192 100644
> --- a/drivers/i2c/busses/i2c-jz4780.c
> +++ b/drivers/i2c/busses/i2c-jz4780.c

[ ... ]

> @@ -806,7 +806,7 @@ static int jz4780_i2c_probe(struct platform_device *p=
dev)
>  		return ret;
>  	}
> =20
> -	i2c->speed =3D clk_freq / 1000;
> +	i2c->speed =3D clk_freq / HZ_PER_KHZ;
>  	if (i2c->speed =3D=3D 0) {
>  		ret =3D -EINVAL;
>  		dev_err(&pdev->dev, "clock-frequency minimum is 1000\n");

[Severity: Low]
Should the earlier clk_get_rate(i2c->clk) / 1000 conversion for
i2c->clk_rate_khz in jz4780_i2c_probe() also use HZ_PER_KHZ for
consistency?

[ ... ]

> diff --git a/drivers/i2c/busses/i2c-npcm7xx.c b/drivers/i2c/busses/i2c-np=
cm7xx.c
> index f667a873b81e0..160fe26b07136 100644
> --- a/drivers/i2c/busses/i2c-npcm7xx.c
> +++ b/drivers/i2c/busses/i2c-npcm7xx.c

[ ... ]

> @@ -260,8 +260,8 @@ static const int npcm_i2caddr[I2C_NUM_OWN_ADDR] =3D {
>  #define SCLFRQ_7_TO_8			GENMASK(8, 7)
> =20
>  /* supported clk settings. values in Hz. */
> -#define I2C_FREQ_MIN_HZ			10000
> -#define I2C_FREQ_MAX_HZ			I2C_MAX_FAST_MODE_PLUS_FREQ
> +#define I2C_FREQ_MIN_HZ			(10 * HZ_PER_KHZ)
> +#define I2C_FREQ_MAX_HZ			(100 * HZ_PER_KHZ)
> =20
>  struct smb_timing_t {
>  	u32 core_clk;

[Severity: High]
Does this reduce I2C_FREQ_MAX_HZ by a factor of 10?

I2C_MAX_FAST_MODE_PLUS_FREQ is 1000000 Hz (1 MHz), while 100 * HZ_PER_KHZ
is 100000 Hz (100 kHz).  During probe, npcm_i2c_init_module() rejects any
bus_freq_hz above I2C_FREQ_MAX_HZ with -EINVAL, which breaks NPCM7xx and
NPCM8xx buses configured for 400 kHz or 1 MHz modes.

I2C_FREQ_MAX_HZ should stay I2C_MAX_FAST_MODE_PLUS_FREQ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207174635.4006=
558-1-andriy.shevchenko@linux.intel.com?part=3D1
