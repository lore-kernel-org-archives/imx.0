Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614998;
	b=5fTx/xejCS7pk/VxMDwZomoutfefJSngPoN0fCxvmzGxHq3aaRC+LZQ835d2lmc9nUxf
	 diDcKJETGn1uZdm58YeAJr2/EXD9GhciiEwEU4p0e7+KWtRtuuutUJSXg8SOXWwLhQHx+
	 c+ALQAmd9c7djpjoNM8rlMDIiImy9iNkFZZVbbJCP4PQ52ZCKPSHPPOWmxcfNGubTFb2E
	 RPD/KdyT8f5sjSYiOsBunRrF/h+inTKseIaPVUzumsLueDKJWJ8bGhoUvEdjwKXqY4JVx
	 pWy7KFLySxrKodkrG4UxaoMb73IlvoObvPUCnGoAdoahslIFuLZhqLDcJ1JoR1lSW+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eyMebNHYSqMtOFM8YgIAmTZkhJqYz6xxnjHRD03Keq8=;
	b=Fr0YBTJI66bQ+rEOdMDRcDZERCrtkIx6//z4yNDRLbXNE3RXJDkWKsYn7xYn+OEfIA4K
	 +d5pIshdiwLGnKcwwWdSLa6WE12ut9zqpzz600dMpcSOBHC+dxlOHJnVbzxX1EzcE8DGN
	 MWpiuOLa5Ce16BpiVr3OJSkdhMYUv7ILRmGZlEBnDwkNDx/Xu1cuBRp6WHj8cFLaX2aX7
	 P7VbfXfYsq8Ht45aVVH/Og/K2ZwlsAKVOKYU4M/0jyjxYlWSQwd1xfR5lxzcfk6B5+OV1
	 IMoE10r7bhwE7KC/DE2xAa381CBVnXaroPallfZ/JSfB8S41g777rAnfyyiaafspXtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hemnenbv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267CE606A31F
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 07:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hemnenbv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F7F1F000DA;
	Wed, 30 Dec 2026 07:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798614997;
	bh=eyMebNHYSqMtOFM8YgIAmTZkhJqYz6xxnjHRD03Keq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hemnenbvfbjSfXuHma0KAkQ9Gwod7IyiEnWtk7bqLnHaM/+ef6hJEQ2OkAYeBkl90
	 V2nK87IPPu4DvqF09hFiIZBDr9QXvx7fhEs+uvMCz6qxelFe0Ms3TjdbVeUd6yTC75
	 nd+nmonOmevQwO43991HVddXabjallCtCVWVMvisfPovyUcKS5Q2lQv2IXERJ6mMdw
	 sczKpM2iy6gzrLvLRCv0zn83bSizueRwiRjdyExhHj8fhkCaDenVwy9wnNDdJON2a+
	 tW7rt+yJogMjB/TRgd1IuK10XJ1WTbLoWGyNV5MVaA/J9gLAn9WpVMo3O4W5wigzg1
	 iryKuivfKraaA==
Message-ID: <sashiko-outbox-292415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: rawnand: gpmi: use actual clock rate on i.MX8QXP
Reply-To: sashiko-reviews@lists.linux.dev
To: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>, "Han Xu" <han.xu@nxp.com>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>
Cc: imx@lists.linux.dev, linux-mtd@lists.infradead.org, Frank.Li@kernel.org
In-Reply-To: <20261230-gpmi-nand-clk-rate-v1-1-dd2fa7205b2b@yinhe.ht>
References: <20261230-gpmi-nand-clk-rate-v1-1-dd2fa7205b2b@yinhe.ht>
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
Date: Wed, 30 Dec 2026 07:16:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mtd: rawnand: gpmi: live clock and hw->clk_rate mutated
  without rollback
- [Medium] mtd: rawnand: gpmi: cached LPCG rate breaks SCU clock update
  on i.MX8QXP
- [Low] mtd: rawnand: gpmi: missing Fixes: trailer for i.MX8QXP support
--

commit 71f625f499ccd6c4d6aaff51bf8de2b203ece73e
Author: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>

> mtd: rawnand: gpmi: use actual clock rate on i.MX8QXP
>
> The i.MX8QXP SCU clock driver's determine_rate() accepts the requested
> rate without querying the firmware, so clk_round_rate() returns whatever
> rate the GPMI driver asks for even if the SCU chooses a different
> frequency when clk_set_rate() is called later. gpmi_nfc_compute_timings()
> derives timing0 and timing1 from that reported rate, and
> gpmi_nfc_apply_timings() then programs the clock without checking what
> rate was actually set. If the SCU rounds the request to a different
> frequency, the GPMI timing registers no longer match the clock feeding
> the NAND bus.
>
> On i.MX8QXP, set the clock rate first and read it back with
> clk_get_rate() before calculating the timings, so they are based on the
> frequency the SCU actually provides. Other SoCs continue to use
> clk_round_rate(), and the minimum-rate check still applies to the
> resulting clock rate.
>
> Signed-off-by: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>

[Severity: Low]
This looks like a bug fix for i.MX8QXP support.  Should this include:

  Fixes: cbbfb0b4f897 ("mtd: rawnand: gpmi: add iMX8QXP support.")

> diff --git a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c b/drivers/mtd/nan=
d/raw/gpmi-nand/gpmi-nand.c
> index 0608020a0e0cf..10ec4802b07ee 100644
> --- a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
> +++ b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c

[ ... ]

> @@ -899,9 +900,20 @@ static int gpmi_nfc_compute_timings(struct gpmi_nand=
_data *this,
>  		wrn_dly_sel =3D BV_GPMI_CTRL1_WRN_DLY_SEL_NO_DELAY;
>  	}
> =20
> -	clk_rate =3D clk_round_rate(r->clock[0], hw->clk_rate);
> +	if (GPMI_IS_MX8QXP(this)) {
> +		ret =3D clk_set_rate(r->clock[0], hw->clk_rate);
> +		if (ret) {
> +			dev_err(this->dev, "cannot set clock rate to %lu Hz: %d\n",
> +				hw->clk_rate, ret);
> +			return ret;
> +		}
> +		clk_rate =3D clk_get_rate(r->clock[0]);
> +	} else {
> +		clk_rate =3D clk_round_rate(r->clock[0], hw->clk_rate);
> +	}

[Severity: Medium]
Can caching the LPCG clock rate in hw->clk_rate stop
gpmi_nfc_apply_timings() from reprogramming the SCU after runtime suspend?

On i.MX8QXP, r->clock[0] (gpmi_io) is an LPCG child clock that does not set
CLK_GET_RATE_NOCACHE.  When IMX_SC_R_NAND runtime-suspends and SCFW powers
off the CONN subsystem, the hardware clock resets to its SCFW default, and
imx_clk_scu_pm_ops only restores rates on system sleep.

Because gpmi_nfc_compute_timings() stores the cached clk_get_rate() value in
hw->clk_rate, clk_set_rate() in gpmi_nfc_apply_timings() now sees a target
matching the cached LPCG rate and returns 0 early in
clk_core_set_rate_nolock() without sending an SCU RPC.

If gpmi_pm_resume() releases runtime PM and the controller idles past 500 ms
before the next gpmi_nfc_exec_op(), the timing registers are programmed for
hw->clk_rate while the NAND bus runs at the SCFW default, causing timing
mismatches and I/O failures.

The same early return also affects gpmi_nfc_compute_timings() itself if the
requested rate matches a stale cached rate after runtime suspend (such as
nand_do_write_oob() -> nand_reset() on a 22 MHz non-EDO chip), causing
clk_get_rate() to return the stale cached frequency instead of querying
hardware.

>  	if (clk_rate <=3D min_rate) {
> -		dev_err(this->dev, "clock setting: expected %ld, got %ld\n",
> +		dev_err(this->dev, "clock setting: expected %lu, got %lu\n",
>  			hw->clk_rate, clk_rate);
>  		return -ENOTSUPP;
>  	}

[Severity: Medium]
Does returning here leave the live r->clock[0] frequency and hw->clk_rate
out of sync with the GPMI timing registers?

gpmi_nfc_compute_timings() overwrites hw->clk_rate with the requested rate
and calls clk_set_rate(r->clock[0], ...) before validating clk_rate <=3D
min_rate.  If clk_set_rate() fails or clk_rate <=3D min_rate returns
-ENOTSUPP, gpmi_setup_interface() returns without setting must_apply_timing=
s.

On a live device (for example via nand_do_write_oob() -> nand_reset() ->
gpmi_setup_interface()), r->clock[0] stays at the rejected frequency while
the GPMI timing and DLL registers remain set for the previous mode, which
can break subsequent NAND I/O.

In addition, gpmi_pm_resume() checks if (this->hw.clk_rate) and sets
must_apply_timings, pairing the clobbered hw->clk_rate with stale timing
registers on the next apply.  Using a local target rate until validation
succeeds and restoring the previous clock rate on error would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-gpmi-nand-=
clk-rate-v1-1-dd2fa7205b2b@yinhe.ht?part=3D1
