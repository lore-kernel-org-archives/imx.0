Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620755;
	b=Ys3ehP/wXaIjt9XGva+BHQjOIjUYQTuGSV4pfldRdKYn768CppFxqMcSo5c3SeDzE02/
	 rbZH1TUwLjGKNk4CZ2dgBuAFvXE7L4kDfc9q+ViiSAW8oRUcFmfxxfz/p0m9jdvFZ+36S
	 Hwv+Jrn1yjHbHoqNbdW5rsdSr6mx1bb7zAFrrMsnqBVjQIqST9fFu4WNOrYut0uDVHYr2
	 AqtWnF7bQ14isQj6FgZAwlYZIwD6T0BUHKwcaLMwPIEmx/rTKi2+IhUpqDJhpA0RsGNF+
	 P6SGckAUX65PkEe0BPOhtfIGNF1vRdUbHn9U7LBHUnlXnTrb3CEaMEUD8MIpJ/2IJ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kd64ZtESMrwUpWawU4OZAuhZgo+BonjqG+ohjh9I7Cs=;
	b=EqvrG5dR9suf6SnnJd8kV8lHU3A//pReYKTdb1poOKM5nyO0T0/H3yS/dRnNKg/ELOvJ
	 sY8euQ0g+go40WS48XAN1/tDBAX6iOsBSYXMDC17IkbOhmzU3MiT66JYdFw/8bzQrLFio
	 a0o6L85hQbGW9plslWGxv2cXxk0XLKF4kyvzgv03Hd7+GcmYdzj/o0fK8YlG1UrkfruZG
	 /JzLMR1kVS11p+IU1LtI5pdm2ibEwK3PQ0P7Hbzs9ajfvTNZhxhnHW0SXBIuHyB8saQyn
	 O77Vt3E+NK35n3LVtL6DE1YN55oj1x1BG4FWtSQrwJKA+ihhUkYoXj3xE8eQ+2TKUbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtMpOvPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F84606A335
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 08:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtMpOvPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A24E71F000D9;
	Wed, 30 Dec 2026 08:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620755;
	bh=Kd64ZtESMrwUpWawU4OZAuhZgo+BonjqG+ohjh9I7Cs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AtMpOvPBISZUxvSnPrBbimyL8fI/IH5j4gIbB9KSbIYyM2uYIBL7U0lXZQ+4hJtCj
	 aR36Aquo3YLR/LVwpP8fzEOZg24kicvdL/7WRZbfQVRcuMSaKaRSInnSilQV7qrxWu
	 Zh/OPl2UwWP5CsGxDf5dBsjfdJzdaLe0MiaDQTBEq/1A/ULFv4nKlyXw8AxFnvlLuU
	 dlpLi/Jl1/AYFItY0RKzg/0mU5uRD7GxkfW3dd0nRCJoIN0RW6IwvOiqUoWwEil39O
	 UaXSbxSZ2vIV9+vlLDWIbm44vZ6nyM60LZ65mlOfB8xxpjBIWYb7S1V9NfsLcTwJOq
	 9DLCocNT0VNQw==
Message-ID: <sashiko-outbox-292522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mtd: rawnand: gpmi: use actual clock rate on
 i.MX8QXP
Reply-To: sashiko-reviews@lists.linux.dev
To: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>, "Han Xu" <han.xu@nxp.com>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>
Cc: imx@lists.linux.dev, linux-mtd@lists.infradead.org, Frank.Li@kernel.org
In-Reply-To: <20261230-gpmi-nand-clk-rate-v3-1-800b7d130ea0@yinhe.ht>
References: <20261230-gpmi-nand-clk-rate-v3-1-800b7d130ea0@yinhe.ht>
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
Date: Wed, 30 Dec 2026 08:52:34 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] mtd: rawnand: gpmi: rate rejection breaks mode 0 and ONFI
  fallback
- [Medium] mtd: rawnand: gpmi: live clock mutation and incomplete
  rollback disturb DLL
- [Medium] mtd: rawnand: gpmi: missing post-set rate check and
  NULL-parent refresh
- [Medium] mtd: rawnand: gpmi: runtime suspend races with
  compute_timings clk_set_rate
- [Medium] mtd: rawnand: gpmi: redundant synchronous SCU RPCs hurt OOB
  write latency
- [Low] mtd: rawnand: gpmi: brittle clk_get_parent() cache-refresh
  workaround
- [Low] mtd: rawnand: gpmi: redundant parent clk_get_rate() and false
  LPCG rationale
--

commit 52d91fd31aa00105ee94cf9fbdac8cc6a9f55957
Author: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>

mtd: rawnand: gpmi: use actual clock rate on i.MX8QXP

On i.MX8QXP, this patch sets the GPMI clock inside gpmi_nfc_compute_timings=
()
and reads back the parent SCU clock rate to derive timing registers instead
of using clk_round_rate().  It also refreshes the parent clock rate before
setting the clock in gpmi_nfc_apply_timings().

> diff --git a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c b/drivers/mtd/nan=
d/raw/gpmi-nand/gpmi-nand.c
> index 0608020a0e0cf..0f03acdce85b0 100644
> --- a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
> +++ b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
> @@ -879,30 +879,49 @@ static int gpmi_nfc_compute_timings(struct gpmi_nan=
d_data *this,
[ ... ]
> +	if (GPMI_IS_MX8QXP(this)) {
> +		parent =3D clk_get_parent(r->clock[0]);
> +		old_rate =3D clk_get_rate(parent ? parent : r->clock[0]);
> +		ret =3D clk_set_rate(r->clock[0], rate);

[Severity: Medium]
Can calling clk_set_rate() in gpmi_nfc_compute_timings() race with
gpmi_runtime_suspend()?

gpmi_setup_interface() does not hold a runtime PM reference.  During
nand_do_write_oob() -> nand_reset() -> nand_reset_interface(), the 500 ms
autosuspend timer can fire concurrently with the rate drop to 22 MHz:

CPU0                              CPU1
nand_reset_interface()
  gpmi_nfc_compute_timings()
    clk_set_rate(r->clock[0], 22M)
      clk_change_rate()           /* holds prepare_lock */
        clk_scu_set_rate(22M)     /* HW clock now < 24 MHz */
        clk_scu_recalc_rate()     /* sleeps in SCU RPC */
                                  gpmi_runtime_suspend()
                                    gpmi_disable_clk()
                                      clk_disable()  /* enable_lock only */
                                        clk_lpcg_scu_disable()
                                          clk_hw_get_rate()  <-- stale rate
                                          lpcg_e10858_writel()

Because clk_disable() does not take prepare_lock, clk_lpcg_scu_disable()
reads the stale 80 or 100 MHz rate before clk_change_rate() updates the
child LPCG clock.  lpcg_e10858_writel() then skips the 4-cycle ndelay()
required by i.MX8 erratum e10858 when gating clocks below 24 MHz.

> +		if (ret) {
> +			dev_err(this->dev, "cannot set clock rate to %lu Hz: %d\n",
> +				rate, ret);
> +			return ret;
> +		}
> +		clk_rate =3D clk_get_rate(parent ? parent : r->clock[0]);

[Severity: Low]
Is this second clk_get_rate() on the parent clock needed?

The earlier clk_get_rate(parent) already refreshed the LPCG child rate.
When clk_set_rate() changes the frequency, clk_change_rate() calls
clk_scu_recalc_rate() on the SCU parent and propagates that rate to the
LPCG child (which has CLK_SET_RATE_PARENT and no recalc_rate op).

Calling clk_get_rate(parent) again adds a redundant SCU IPC round-trip and
couples gpmi-nand to a single-hop LPCG-over-SCU topology, when
clk_get_rate(r->clock[0]) already holds the actual SCU frequency.  The
commit message's explanation that reading the parent after clk_set_rate()
avoids a cached LPCG rate is also inaccurate for the same reason.

> +	} else {
> +		clk_rate =3D clk_round_rate(r->clock[0], rate);
> +	}
> +
> +	if (clk_rate <=3D min_rate ||
> +	    (GPMI_IS_MX8QXP(this) && clk_rate > rate)) {

[Severity: High]
Will rejecting clk_rate > rate break mandatory ONFI Mode 0 and EDO mode
fallback on i.MX8QXP?

For non-EDO modes 0-3 (rate =3D 22000000), gpmi_nfc_compute_timings() deriv=
es
all timing cycles from the actual hw->clk_rate via TO_CYCLES(), so a
slightly higher SCU-rounded frequency does not overclock the NAND bus.  If
the SCU rounds 22 MHz upward (for example to 24 MHz), rejecting it fails
nand_reset_interface() and nand_scan() with no slower mode to fall back to.

For EDO modes 4 and 5, gpmi_setup_interface() returns 0 early when
chipnr < 0 (NAND_DATA_IFACE_CHECK_ONLY), so nand_choose_best_sdr_timings()
cannot fall back to a slower mode.  When gpmi_nfc_compute_timings() later
returns -ENOTSUPP inside nand_setup_interface(), the NAND chip has already
been switched via SET FEATURES and probe aborts without resetting the chip.

> +		if (old_rate)
> +			clk_set_rate(r->clock[0], old_rate);
> +		dev_err(this->dev, "clock setting: expected %lu, got %lu\n",
> +			rate, clk_rate);
>  		return -ENOTSUPP;
>  	}

[Severity: Medium]
Does mutating the live clock here and rolling back on error leave the GPMI
DLL disturbed?

During a runtime reset such as nand_do_write_oob() -> nand_reset() while
active in EDO mode, clk_set_rate() steps the live clock away while
HW_GPMI_TIMING0/1 and HW_GPMI_CTRL1 still hold the prior mode.  On
rejection, gpmi_setup_interface() returns early without setting
must_apply_timings =3D true, so gpmi_nfc_apply_timings() never runs to
disable/re-enable the DLL and wait 64 clock cycles for it to settle.

In addition, clk_scu_recalc_rate() returns 0 on SCU IPC failure, in which
case if (old_rate) skips rollback completely instead of falling back to
hw->clk_rate, and any error from the rollback clk_set_rate() is ignored.

[ ... ]

> @@ -966,6 +986,12 @@ static int gpmi_nfc_apply_timings(struct gpmi_nand_d=
ata *this)
>  	if (GPMI_IS_MX6Q(this) || GPMI_IS_MX6SX(this))
>  		clk_disable_unprepare(r->clock[0]);
> =20
> +	if (GPMI_IS_MX8QXP(this)) {
> +		parent =3D clk_get_parent(r->clock[0]);
> +		if (parent)
> +			clk_get_rate(parent);
> +	}

[Severity: Low]
Should the stale LPCG rate cache be fixed in drivers/clk/imx/clk-lpcg-scu.c
rather than worked around in gpmi-nand?

Discarding the return value of clk_get_rate(parent) relies on the internal
CCF side effect that clk_core_get_rate_recalc() updates child clock caches
via __clk_recalc_rates().  Embedding i.MX8QXP clock-tree topology in a
consumer driver is brittle if the hierarchy changes and leaves other
i.MX8QXP LPCG consumers affected by the missing CLK_GET_RATE_NOCACHE flag.

[Severity: Medium]
Is the extra SCU IPC overhead on every timing transition acceptable for OOB
writes?

Each rate-changing transition now issues 5 synchronous SCU mailbox RPCs
instead of 2 (and 3 instead of 0 when unchanged), including the redundant
clk_get_rate(parent) after clk_set_rate() and this unconditional refresh in
gpmi_nfc_apply_timings().  Because nand_do_write_oob() calls nand_reset(),
each OOB write executes 10 synchronous SCU RPCs instead of 4 while holding
CCF's global prepare_lock and SCU's global sc_ipc->lock across sleeps.

>  	ret =3D clk_set_rate(r->clock[0], hw->clk_rate);
>  	if (ret) {
>  		dev_err(this->dev, "cannot set clock rate to %lu Hz: %d\n", hw->clk_ra=
te, ret);

[Severity: Medium]
Can gpmi_nfc_apply_timings() program timing registers that do not match the
actual SCU clock rate?

CCF's clk_change_rate() discards the return value of clk_scu_set_rate(), so
SCU IPC failures return 0 from clk_set_rate().  After resume or reset,
re-requesting an integer-truncated hw->clk_rate (for example 66666666 Hz
from 200 MHz / 3) can also cause a floor-dividing SCU to step down to the
next divider without gpmi_nfc_apply_timings() noticing.

Also, unlike gpmi_nfc_compute_timings(), the refresh block above skips
clk_get_rate(r->clock[0]) when parent is NULL.  If a DT wires the
CLK_GET_RATE_NOCACHE SCU clock directly, clk_core_set_rate_nolock()
compares against the stale cached rate and can bail out early.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-gpmi-nand-=
clk-rate-v3-1-800b7d130ea0@yinhe.ht?part=3D1
