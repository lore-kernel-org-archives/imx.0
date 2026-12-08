Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717693;
	b=I11/vZXfFsgUgSKmwbeG5s2ocrOiix3Sq+bWI69oiv3adYZAYyi0DkAalrceZvWpr5GU
	 pMK+6FRIzL6p2PHCg+N2dGNvg3hmi61fuA+vuaW9C9BvzsMd4RLdnbAo1lPnMbbR4aL0F
	 JUhTl+SAg67BO21HNfZhTm4kajyAvyyZro8MwmaRMaKhvnxEu5ouiq7rYFwNdDC8uyu5b
	 Dqr+Q0EzFGg3EBDRXrGW0SkU3eR79cEMS7dYhWRCcFSlt0/f5odoNuOy2jm2ggUAIdMkK
	 2FsgyiExX0J6I3Pthl0KRlC77gkY41hTHj142bXeGNbhNXcRGv+Z1DlVwXCxIY+g0Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mS1tpNfUHtuTaR7q3MXk5k0Qua5Y9ZvlczIwJtcAj04=;
	b=ILz5xZABHM9qe8DTmbdWnDM8fFLQ/0QIeq5g37CYkNgKi4WhT6O/TvjnSjJTweImBlih
	 vKNcfFy5+R7BT5nqEaDCVQ9FJJrtijCFpbN/Qa4cvgcuWSDRr+GI2+ZOwIfDfhmxdAtq4
	 IhNB6Ej7N2Yv6U+nBPwXKRxGXxIP3uqu4Xhu9ZSztgp8QKZlEYe0HupsvE156148ks6XS
	 /WQqm9OqICc9t6xOIekEaDilZGH106hhAseZMUnG34eHsRV2DbUNyXYEBODpptJ8Z+bGl
	 qODJBTh6MFGQdeWK1fDaPnz0Ge1rEwxti03VY5FMZ52cO3/1f2owQ8pqZriJQqzU7SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgW9IO2b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EE4606A32D;
	Tue,  8 Dec 2026 08:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgW9IO2b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1A691F00936;
	Tue,  8 Dec 2026 08:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796717693;
	bh=mS1tpNfUHtuTaR7q3MXk5k0Qua5Y9ZvlczIwJtcAj04=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JgW9IO2b1pFt/LmNlxq9mzo3EHQvYftSQvme9XA4fAjN5HbHjowUNI75KGm6hno/F
	 cLMuJ8i8l0WX8ABVAl5kK3qd+hz8iUeOI/AAstcL6pvTzjPtVVyfzmr1Fkd/fmN8uB
	 BCncVVie1tsXn0FjyiK8VSsi3g5N3ocivX1JgJ450nJv92K1reAPY7UR7Qj/GkPO3v
	 bMtv32xouIAGyQXPcMPbdqjqgwNl7HaGAtjTGE+c9HywbCA7sEaXhXQP3NpiLKVrsz
	 WDPpFLLbebcFtsQ8QOOb95hJO0m1hvFb96vYwDV1JCS99c4gVK2vEulRHEw9V4mami
	 AN189aqyZB51w==
Message-ID: <sashiko-outbox-255968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/panel: simple: Use datasheet timings for
 POWERTIP PH128800T006-ZHC01
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrej Picej" <andrej.picej@norik.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261208075341.1718159-2-andrej.picej@norik.com>
References: <20261208075341.1718159-1-andrej.picej@norik.com>
 <20261208075341.1718159-2-andrej.picej@norik.com>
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
Date: Tue, 08 Dec 2026 08:14:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/panel: simple: pixel clock change breaks i.MX8MP LVDS DT
  compatibility
- [Low] drm/panel: simple: missing Fixes trailer for PH128800T006-ZHC01
  timing fix
--

commit 672f50aa7fc37b17109cca2fc21ad2e0e545c2cd
Author: Andrej Picej <andrej.picej@norik.com>

> drm/panel: simple: Use datasheet timings for POWERTIP PH128800T006-ZHC01
>
> The PH128800T006-ZHC01 mode runs at 66.5 MHz with 1368x824 total, which
> is below the minimum values of the panel datasheet [1] (Ed.003):
> 70.0/72.4/76.6 MHz pixel clock, 1410/1440/1470 horizontal and
> 828/838/868 vertical total.
>
> Describe the panel with a display_timing using the datasheet values. The
> datasheet gives only the totals, so the porch and sync lengths are the
> ones of the EDT ETML1010G3DRA, which has the same totals. With a
> display_timing, panel-simple also accepts a panel-timing node in the
> device tree.
>
> [1] https://www.tme.eu/Document/cc3eeaa0c96a5ed98ea714eb7a1bab84/PH128800=
T006-ZHC01+%281%29.pdf
>
> Signed-off-by: Andrej Picej <andrej.picej@norik.com>

[Severity: Low]
This fixes the out-of-spec timings introduced with the panel entry.
Should it include:

  Fixes: fd6aa8f2dcb7 ("drm/panel: simple: Add POWERTIP PH128800T006-ZHC01 =
panel entry")

> diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel=
/panel-simple.c
> index a944c34642dcc..3447c63f54c5a 100644
> --- a/drivers/gpu/drm/panel/panel-simple.c
> +++ b/drivers/gpu/drm/panel/panel-simple.c
> @@ -4189,22 +4189,23 @@ static const struct panel_desc powertip_ph128800t=
004_zza01 =3D {
>  	.connector_type =3D DRM_MODE_CONNECTOR_LVDS,
>  };
> =20
> -static const struct drm_display_mode powertip_ph128800t006_zhc01_mode =
=3D {
> -	.clock =3D 66500,
> -	.hdisplay =3D 1280,
> -	.hsync_start =3D 1280 + 12,
> -	.hsync_end =3D 1280 + 12 + 20,
> -	.htotal =3D 1280 + 12 + 20 + 56,
> -	.vdisplay =3D 800,
> -	.vsync_start =3D 800 + 1,
> -	.vsync_end =3D 800 + 1 + 3,
> -	.vtotal =3D 800 + 1 + 3 + 20,
> -	.flags =3D DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_PVSYNC,
> +static const struct display_timing powertip_ph128800t006_zhc01_timing =
=3D {
> +	.pixelclock =3D { 70000000, 72400000, 76600000 },

[Severity: Medium]
Does changing the typical pixel clock from 66.5 MHz to 72.4 MHz break LVDS
output on i.MX8MP boards with existing DTBs?

Existing i.MX8MP overlays for this panel (phyBOARD-Pollux and Libra RDK
FPSC) assign IMX8MP_VIDEO_PLL1 to 465.5 MHz (66.5 MHz * 7).  During
modeset, lcdif_crtc_atomic_enable() requests 72.4 MHz on
IMX8MP_CLK_MEDIA_DISP2_PIX, which has CLK_SET_RATE_PARENT.

Because 465.5 MHz is not an integer multiple of 72.4 MHz,
clk_divider_bestdiv() reprograms IMX8MP_VIDEO_PLL1 down to 72.4 MHz.
fsl_ldb_atomic_enable() then requests 506.8 MHz on IMX8MP_CLK_MEDIA_LDB,
which lacks CLK_SET_RATE_PARENT, leaving the LVDS serializer 7x too slow.

Commit "arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for PH128800T006 panel"
updates the in-tree overlays to 506.8 MHz, but deployed DTBs will still
break on kernel upgrade.  Applying this DRM patch separately from the
arm64 DTS patch, or bisecting between them, also breaks those boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208075341.1718=
159-1-andrej.picej@norik.com?part=3D1
