Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617061;
	b=5Sszn9uOjP54iKbU2x2bJOPtYWQuLWrAEleDbfxjDCtCdQFpAGrLWg9+Azhn5gLrnsz1
	 DruPtJgi8YQTKHU3z2Jk1p1XbHnmnM7d6rlhuSAZKEMS/AigrP3GgWKAF+ydlqWVEymLf
	 0B2AYAymGT8J4nMq9So4y9ylZtiyvWwoe5fkdc/QWOTNhvZkGUCB8MZ6FhXvCojZhD76t
	 IK8aNICyVUX+EvRojx5TcKYvwgDwVFkmlFXMjrRPCy77M9Wysdpr6Iw2YWzHHAcjYm/Lt
	 PHHIJN7+Z7bv5TkmWlKLGMT5npTSG61vqmm9wlIAlE293sTZ65JE40jrjIdIoVeUXQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H/TFEEoxR0H7LBe8IqJgC+wc6TJL0TeB3DUD5wsdPMo=;
	b=gbTnd0JntrZNPg5BhHvS3X0QAlMUvsl3Drdem25fbn9zddetTXaJ1tnVNpS6clQbPKFO
	 okrs7cO74HQ9N46+zSXhOfUWR8n1GndAtAY+TdBAkWt3G5Xbe1FmCeouz934bCmKN9AR0
	 u79xgxx5HOaHHSCZcD1lbvHIlP7auknYeK/PCyxyzWOYb8qkmsVl0IFxR5zOCPSwUV/2P
	 e94hOYhNhrVqhGhi5yX0FNUUhrCFEtSYfwRMiyyYZCUuGFar32RSP+0j6RauxXIK0L5dC
	 IBkl3s/SFVWLAnEQ0cOfgD6iOKdZ+O1QxlRM2ipDw4ARLVDynbHTnB8+JNUQcvbniMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qzbx71Jp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2499F606A31F
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 07:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qzbx71Jp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 574041F000D9;
	Wed, 30 Dec 2026 07:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617060;
	bh=H/TFEEoxR0H7LBe8IqJgC+wc6TJL0TeB3DUD5wsdPMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qzbx71Jpqvqu9kWWwez5zNimulldsjDqFsgIXF8Ly7OCItPHjnPaHHrMLrIa8kP8d
	 BrwFFBvHoZZNvuAqkhUGkfgUcPe8jYzjtG8ydbWx9b9kJ+LhrnJCnwUKwzFe7h3AhG
	 CwUjuou3gsB8cmCqKnNFTVYyTIP1KGGTD6OhWAzSoosBNu+lwl0kP5FHmGp9lLBtvK
	 fxUIFTXcqiq1ZZene+hpeWlcDjvTmeHLKS9q8N1x7kT2ukONxYl3Q8caTPY8y4ozO7
	 c3Ve/4Zn7G9sBs64B/hCkuYk5B1FdTbzYKsauYm20AqNtDcE8dqCtu1amhrZbc6b7x
	 sFM3V3gWERRxA==
Message-ID: <sashiko-outbox-292444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mtd: rawnand: gpmi: use actual clock rate on
 i.MX8QXP
Reply-To: sashiko-reviews@lists.linux.dev
To: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>, "Han Xu" <han.xu@nxp.com>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>
Cc: imx@lists.linux.dev, linux-mtd@lists.infradead.org, Frank.Li@kernel.org
In-Reply-To: <20261230-gpmi-nand-clk-rate-v2-1-f973e299b909@yinhe.ht>
References: <20261230-gpmi-nand-clk-rate-v2-1-f973e299b909@yinhe.ht>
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
Date: Wed, 30 Dec 2026 07:50:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mtd: rawnand: gpmi: missing upper clock bound allows NAND bus
  overclocking
- [Medium] mtd: rawnand: gpmi: cached rate skips SCU update in
  gpmi_nfc_apply_timings()
- [Low] mtd: rawnand: gpmi: redundant parent clk_get_rate() and false
  LPCG rationale
--

commit 80181eae82b6e317496168631e94eefa581d7d7d
Author: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>

mtd: rawnand: gpmi: use actual clock rate on i.MX8QXP

On i.MX8QXP, gpmi_nfc_compute_timings() sets the GPMI clock rate and reads
the resulting frequency from the parent SCU clock instead of using
clk_round_rate().  If the actual rate does not exceed the minimum required
for the timing mode, it restores the previous rate and returns an error.

> diff --git a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c b/drivers/mtd/nan=
d/raw/gpmi-nand/gpmi-nand.c
> index 0608020a0e0cf..28d6cbb8851c8 100644
> --- a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
> +++ b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
> @@ -879,30 +879,48 @@ static int gpmi_nfc_compute_timings(struct gpmi_nan=
d_data *this,

[ ... ]

> -	clk_rate =3D clk_round_rate(r->clock[0], hw->clk_rate);
> +	if (GPMI_IS_MX8QXP(this)) {
> +		parent =3D clk_get_parent(r->clock[0]);
> +		old_rate =3D clk_get_rate(parent ? parent : r->clock[0]);
> +		ret =3D clk_set_rate(r->clock[0], rate);
> +		if (ret) {
> +			dev_err(this->dev, "cannot set clock rate to %lu Hz: %d\n",
> +				rate, ret);
> +			return ret;
> +		}
> +		clk_rate =3D clk_get_rate(parent ? parent : r->clock[0]);

[Severity: Low]
Does gpmi_nfc_compute_timings() need to walk up to the parent via
clk_get_parent() and query it again after clk_set_rate()?

clk_lpcg_scu_ops defines no recalc_rate callback and registers with
CLK_SET_RATE_PARENT, so clk_change_rate() recalculates the SCU parent via
clk_scu_recalc_rate() and propagates the actual rate down to the LPCG child.

Querying the parent again issues a redundant SCU RPC and hardcodes a
single-hop LPCG-over-SCU topology in the NAND driver.  The commit message's
claim that the LPCG gate only caches the requested rate is also inaccurate;
clk_get_rate(r->clock[0]) already returns the actual SCU rate.

> +	} else {
> +		clk_rate =3D clk_round_rate(r->clock[0], rate);
> +	}
> +
>  	if (clk_rate <=3D min_rate) {
> -		dev_err(this->dev, "clock setting: expected %ld, got %ld\n",
> -			hw->clk_rate, clk_rate);
> +		if (old_rate)
> +			clk_set_rate(r->clock[0], old_rate);
> +		dev_err(this->dev, "clock setting: expected %lu, got %lu\n",
> +			rate, clk_rate);
>  		return -ENOTSUPP;
>  	}

[Severity: Medium]
Can this accept a clock rate higher than the requested rate and overclock
the NAND bus?

clk_change_rate() discards the return value of core->ops->set_rate(), so
clk_set_rate() still returns 0 if clk_scu_set_rate() fails over SCU RPC.
During ONFI mode 0 setup (rate 22 MHz, min_rate 0), that leaves clk_rate at
the 50 MHz default from assigned-clock-rates (or if SCU rounds upward above
rate), which passes the clk_rate <=3D min_rate check.

Because HW_GPMI_TIMING0 is derived only from tALS_min, tDS_min, and
tDH_min, running mode 0 at 50 MHz violates tRP_min, tREH_min, and tRC_min
(tRP =3D 40 ns, tREH =3D 20 ns, tRC =3D 60 ns), risking I/O errors or data
corruption.  Checking clk_rate > rate as well would catch this.

[Severity: Medium]
Does storing the post-set actual rate in hw->clk_rate cause
gpmi_nfc_apply_timings() to skip SCU reprogramming after runtime PM?

The LPCG child r->clock[0] omits CLK_GET_RATE_NOCACHE and imx_clk_scu_pm_ops
does not restore rates on runtime PM.  After gpmi_pm_resume() defers timing
restoration and the controller autosuspends, IMX_SC_R_NAND enters
IMX_SC_PM_PW_MODE_LP and SCFW can reset the SCU clock to its default.

When the next gpmi_nfc_exec_op() calls gpmi_nfc_apply_timings() ->
clk_set_rate(r->clock[0], hw->clk_rate), clk_core_set_rate_nolock() sees
hw->clk_rate match the stale cached LPCG rate and returns 0 early.  That
leaves the GPMI timing registers set for hw->clk_rate on the default clock.

Separately, mutating the live clock in gpmi_nfc_compute_timings() and
rolling back with clk_set_rate(r->clock[0], old_rate) steps the clock away
and back while the DLL is active without disabling and re-locking it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-gpmi-nand-=
clk-rate-v2-1-f973e299b909@yinhe.ht?part=3D1
