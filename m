Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563382;
	b=tDPzKBwZRS7JNzHz7lWocqNCLHQfbBSPeCLMo09B1G1ujUaXbvWnfWY5z77KSiM5xcQa
	 KBJ8HEO2AQQj/VwgjeQuxgg4aJHm9VIHRyvA4AkE0kb6Fr/W0AhOZ2s1/LNQX1jAjDcib
	 xvtoPviTpwEjaPZNX1jHAQE4Lh6p2GCidlnxspENQIwkv6JI726l0cHU7fjl+mC1C/9wx
	 2wYNuAu4gd7qHDb1bwfviikufJmU7miHvoX+vLNix23nB2uo584ADKwpS8HyRH30oghya
	 6SMqD7dJoPwYIpSIv2ogwFIHl0K6aSmcvHoMtWWrpFP4ycs4+IYj/Im8Bjs6oFfSqYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3t2d0OnQgj4Gt7mBJIf2IfKzJRc+g1Ze5obKkv+f4/k=;
	b=36hoBFTYXudKbETZBwrYgx7JZOjmEiiQcEMzH2aEbJiRSawtPtAU4vc8HOSarWyCarQu
	 4Lye3rYf4VdGWmDPccBGu3EuKL0vXaGnwbT+uZW60dRVp5uzAxG1kn7ITGpkQNOxGsRLR
	 fJwsD1kN9T6DTxL1yrB21MwA25z0xIIgOqO1NGA4CS4qpWik8q2bzD9AynqjlyQNORN6Y
	 kUzS7NwP+h0q2z+baa3UWfidexyq083weTITXpn5DVKRMGz3BARuOUyiu/47DukHLqt5M
	 G8ScdwQefOlK6giBhKPiEBsVp6PZORd8KYuL/f5s+3WGvcPO1JkjHQkwOYVxFOcff+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUgvIl2D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F111606A68A
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 16:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUgvIl2D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445871F000D9;
	Tue, 29 Dec 2026 16:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563382;
	bh=3t2d0OnQgj4Gt7mBJIf2IfKzJRc+g1Ze5obKkv+f4/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CUgvIl2Dw1s/PzlDwrR7fVLEAYJsqbXkltsVKrBqHE9dwJZfgAu55P7f1z8r3FWLq
	 re3qy62zAFhSd3VjzC7XKCjyz/CcVDsqw6wNcFvebZlreoC7CV0EwwAWpqUNrD3C2a
	 4O4IpMlQ1VuqyXHzS1w2VHD7/meHbtAjg1ubY87rEgkTdp0xN1U3piy6f3tRU/RyQo
	 sNYPfZiwjLvk1oJNQ3O9yyP7VXhz66aqVcIjZdXuQvD92Yq+U5z8gX9oB0nNP+zqUb
	 tj+h0rsOSqBleydzQRjy3GVhIBuIB0kP0t92E+uvbYmThXFkj1hmK+Yz5MsYmVgARh
	 t3yrxDSyV008g==
Message-ID: <sashiko-outbox-291859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 6/6] drm/lcdif: Skip the modeset for an equivalent
 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261229163429.400131-7-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
 <20261229163429.400131-7-dario.binacchi@amarulasolutions.com>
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
Date: Tue, 29 Dec 2026 16:56:21 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/lcdif: clearing mode_changed skips bus and plane
  format/pitch/CSC setup
- [Medium] drm/lcdif: clearing mode_changed cancels connector and bridge
  modesets
- [Medium] drm/lcdif: lcdif_mode_equal() live clk_get_rate() races
  nonblocking commits
- [Medium] drm/lcdif: int overflow and unchecked zero rates in
  lcdif_mode_equal()
- [Medium] drm/lcdif: clearing mode_changed skips downstream bridge
  clock/mode updates
- [Low] drm/lcdif: lcdif_mode_equal() compares unadjusted mode.clock
  against lcdif->clk
--

commit eb31f4eda53ac16f68e1c847f106101dcd347251
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

drm/lcdif: Skip the modeset for an equivalent mode

This commit adds lcdif_mode_equal() to treat modes with matching timings
and the same rounded pixel clock rate as equivalent.  It clears
crtc_state->mode_changed in lcdif_crtc_atomic_check() when an active CRTC
stays on an equivalent mode and ignores the clock difference in
lcdif_crtc_compare_state().

> diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lc=
dif_kms.c
> index d784486848da0..ce60c463f51a6 100644
> --- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
> +++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
> @@ -444,12 +444,35 @@ static void lcdif_crtc_mode_set_nofb(struct drm_crt=
c_state *crtc_state,
>  	lcdif_set_mode(lcdif, lcdif_crtc_state->bus_flags);
>  }
> =20
> +/*
> + * The clock of a mode read out is the one of a standard refresh rate, so
> + * compare the rates the controller runs at.
> + */
> +static bool lcdif_mode_equal(struct lcdif_drm_private *lcdif,
> +			     const struct drm_display_mode *cur_mode,
> +			     const struct drm_display_mode *new_mode)
> +{
> +	if (!drm_mode_match(cur_mode, new_mode,
> +			    DRM_MODE_MATCH_TIMINGS |
> +			    DRM_MODE_MATCH_FLAGS |
> +			    DRM_MODE_MATCH_3D_FLAGS |
> +			    DRM_MODE_MATCH_ASPECT_RATIO))
> +		return false;
> +
> +	return cur_mode->clock =3D=3D new_mode->clock ||
> +	       clk_round_rate(lcdif->clk, new_mode->clock * 1000) =3D=3D
> +	       clk_get_rate(lcdif->clk);
> +}

[Severity: Medium]
Can consulting live clk_get_rate() here race with a pending nonblocking
commit?

lcdif uses drm_atomic_helper_commit(), so a nonblocking modeset C1 swaps
its state into crtc->state and drops modeset locks before commit_work runs
clk_set_rate() in lcdif_crtc_atomic_enable().  A second commit C2 enters
lcdif_crtc_atomic_check() before drm_atomic_helper_swap_state() stalls on
C1's hw_done:

Userspace / commit C2              kworker (commit C1)
drm_atomic_commit(C1: M0 -> M1)
  drm_atomic_helper_swap_state()
  queue_work(C1->commit_work)
drm_atomic_commit(C2: M1 -> M0)
  lcdif_crtc_atomic_check()
    lcdif_mode_equal()
      clk_get_rate() -> R0
    mode_changed =3D false           <-- still reads pre-C1 rate
  drm_atomic_helper_swap_state()
    wait_for_completion(hw_done)
                                   lcdif_crtc_atomic_enable()
                                     clk_set_rate(R1)
                                   hw_done
  commit_tail()
    (skips atomic_enable)          <-- hardware stuck at R1

Hardware then stays permanently at R1 while crtc->state holds M0 (R0).
Conversely, if C2 requests a mode equivalent to M1 while C1 is still in
flight, live clk_get_rate() returns stale R0 and triggers a spurious
modeset or -EINVAL when allow_modeset is false.  Comparing the rounded
rates of cur_mode->clock and new_mode->clock avoids reading live hardware
state during atomic_check.

[Severity: Medium]
Can new_mode->clock * 1000 overflow 32-bit signed int, and can zero clock
rates match falsely?

struct drm_display_mode.clock is a signed int, and drm_mode_convert_umode()
accepts values up to INT_MAX kHz.  On pipelines without a .mode_valid clock
cap such as samsung-dsim, a userspace mode with clock above INT_MAX / 1000
overflows signed 32-bit arithmetic, triggering UBSAN and wrapping modulo
2^32 to match the live clock rate and bypass mode_changed and
DRM_MODE_ATOMIC_ALLOW_MODESET.

In addition, clk_round_rate() returns a signed long (0 or negative errno on
failure) while clk_get_rate() returns unsigned long (0 on error), so two
modes with matching timings compare equal whenever both calls return 0.
Multiplying in unsigned long and requiring both rates to be positive avoids
both issues.

[ ... ]

> @@ -461,6 +484,14 @@ static int lcdif_crtc_atomic_check(struct drm_crtc *=
crtc,
>  	bool format_set =3D false, flags_set =3D false;
>  	int ret, i;
> =20
> +	/* The new mode programs the running controller as the old one. */
> +	if (crtc_state->mode_changed && crtc_state->active &&
> +	    !crtc_state->active_changed && !crtc_state->connectors_changed &&
> +	    lcdif_mode_equal(lcdif, &old_crtc_state->mode, &crtc_state->mode) &&
> +	    lcdif_mode_equal(lcdif, &old_crtc_state->adjusted_mode,
> +			     &crtc_state->adjusted_mode))
> +		crtc_state->mode_changed =3D false;

[Severity: High]
Does clearing mode_changed here skip reprogramming bus format, bus flags,
and primary plane format, pitch, or CSC?

lcdif_crtc_state->bus_format and bus_flags are computed later in
lcdif_crtc_atomic_check() and never compared against old_crtc_state.
Moreover, lcdif_plane_primary_atomic_update() only updates the DMA base
address, while lcdif_set_formats() and lcdif_set_mode() (called only from
lcdif_crtc_atomic_enable()) program bus format, bus flags, pixel format and
BPP, YUV CSC, and scanout pitch in LCDC_V8_CTRLDESCL0_3.

When an equivalent-mode commit (including the first client commit after
bootloader state readout) changes bus configuration or switches framebuffer
format or stride (for example from XRGB8888 to RGB565), skipping the
modeset leaves hardware scanning out with stale format and pitch,
corrupting the image, failing state readout comparison, and causing DMA
reads past the end of a smaller replacement framebuffer.

[Severity: Medium]
Can clearing mode_changed cancel a modeset explicitly requested by a
downstream connector or bridge?

drm_atomic_helper_check() runs drm_atomic_helper_check_modeset() before
lcdif_crtc_atomic_check().  For HDMI bridges attached through
drm_bridge_connector, drm_atomic_helper_connector_hdmi_check() sets
crtc_state->mode_changed =3D true when properties such as hdmi.broadcast_rg=
b,
hdmi.output_bpc, or hdmi.output_format change without altering the display
mode or setting connectors_changed.

Because lcdif_mode_equal() returns true when cur_mode->clock equals
new_mode->clock, lcdif_crtc_atomic_check() clears mode_changed, silently
skipping CRTC and bridge reconfiguration and bypassing
DRM_MODE_ATOMIC_ALLOW_MODESET.

[Severity: Medium]
Does clearing mode_changed based only on lcdif->clk skip required clock or
mode updates in downstream bridges?

When mode_changed is cleared, drm_atomic_crtc_needs_modeset() returns false
and atomic helpers skip disable, mode_set, and enable callbacks for every
downstream bridge.  Bridges wired to LCDIF configure clocks independently of
lcdif->clk, such as fsl_ldb_atomic_enable() setting its separate media_ldb
clock to 3.5x or 7x mode->clock, or samsung_dsim_enable_clock() programming
its D-PHY PLL from dsi->mode.clock.

Switching between two same-timing modes whose pixel clocks round to the
same lcdif->clk rate leaves those downstream bridge clocks stale.

[ ... ]

> @@ -761,9 +792,17 @@ static bool lcdif_crtc_compare_state(struct drm_crtc=
 *crtc,
>  {
>  	struct lcdif_crtc_state *l_expected =3D to_lcdif_crtc_state(expected);
>  	struct lcdif_crtc_state *l_actual =3D to_lcdif_crtc_state(actual);
> -	bool ret =3D drm_atomic_helper_crtc_compare_state(crtc, p, expected,
> -							actual);
> +	struct lcdif_drm_private *lcdif =3D to_lcdif_drm_private(crtc->dev);
>  	u32 bus_flags =3D l_expected->bus_flags & LCDIF_BUS_FLAGS_MASK;
> +	bool ret;
> +
> +	if (lcdif_mode_equal(lcdif, &actual->mode, &expected->mode))
> +		actual->mode.clock =3D expected->mode.clock;
> +	if (lcdif_mode_equal(lcdif, &actual->adjusted_mode,
> +			     &expected->adjusted_mode))
> +		actual->adjusted_mode.clock =3D expected->adjusted_mode.clock;

[Severity: Low]
Should lcdif_mode_equal() be called on the unadjusted mode when lcdif->clk
is driven by adjusted_mode?

lcdif_crtc_atomic_enable() programs lcdif->clk from adjusted_mode.clock,
not mode.clock.  When a downstream bridge such as tc358767
(tc_dpi_atomic_check()) adjusts adjusted_mode.clock away from mode.clock,
comparing expected->mode.clock against clk_get_rate(lcdif->clk) fails,
leaving actual->mode.clock unpatched and causing a false hardware state
mismatch here (and likewise preventing lcdif_crtc_atomic_check() from
matching equivalent modes).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163429.4001=
31-1-dario.binacchi@amarulasolutions.com?part=3D6
