Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717303;
	b=3draA3HL8lyD4nJsnQ0mRvM7ByD0/BZxJWATn/uMCTM8C8nCPHz6mB8j2W+Q8KvR5DW5
	 vQK24ijV9JMUwWEVcFugGe+H44jLk3jQUzod5zdCexeMv0mKPlwwE07KLigykxbhhcPqs
	 FMXHlXi1ohP65BWg1g9Fi4tjgcmS/8Nrn9aSbCd2FJLqs/3ja3QflVGGQLLedyixtRzYL
	 r3THS7v6Gip6gegA7Z+qcjKtcE73fLnQKp4XjMVCp+GS3JYHfGnwdgvsrPSSd26NqhkVq
	 K9RCPEzf34IHBTqCro87OaG4VchWJKA88FuZM+OP/BY3lffa+JR/eLUiiyjOkG5/F0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CYqyShMHBVv3zFz0HmEs8SqEdRbHeIp1owAcjFEpVyc=;
	b=n9POrXvx7EdYwHk1IZfVUNM1HIoFvg6pp6Sx6QGtvMe0z3v8Ho/atTU74aa2VSGiZtcV
	 TvFPrl7sYeizag4ZKXyEL0OCt7EVjOvr8Wi7pLeGODRkLcZK+B0CcMMTY8e1LmmfGreJS
	 vScnrFfjh6sud7hrrLEI4uI6X59LfUZD53xKW+KtJFsOKLKskunp2JZgUgPX5VYp5npFh
	 dBgdUcV1WOD/nP7HxYkW1Fyo8r+x5M1t71fzLaJbRcP1jgDrAdX2u4ZTp3r4/snDZ8fPS
	 PbJJ2hq9f5UWTqN4tD07l6sP6E3iWCYvz5DLFlKgrucCorznE1Xki4nuRQPV5xQpgnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2+1yR+U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D6DA606A31D;
	Tue,  8 Dec 2026 08:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2+1yR+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB60E1F0092B;
	Tue,  8 Dec 2026 08:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796717303;
	bh=CYqyShMHBVv3zFz0HmEs8SqEdRbHeIp1owAcjFEpVyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q2+1yR+UxDbQoumw3z96mElJrvK3tsKFwfaE2yc0m05X0ilX2l+p3fjq8sTL15bo5
	 vUsbe/DhmTouaiI6u+n0aADIs/CJeySlsTB9GgkVGBCumHmebNzsdZC6dfA/8SVUi8
	 8Wz0XfguACGA4KTeDoP/wiwEygGN+UAoQDl0mP04RL3FTwARdYEIZCe5lzs9BgDuwV
	 BBDT6EtLaFyoM5HGGlAz4stC+qDoeFUMk67JA7+pPm28F0hgvztySHV/o8rRlzd9uo
	 YnRndUAVxlLjn7UjQd6lOvOQ74XsL42McWn/PW/lPXUpIQ+ehXhOIlM8YePqade6DY
	 E90tkHJNEtJIA==
Message-ID: <sashiko-outbox-255965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for
 PH128800T006 panel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrej Picej" <andrej.picej@norik.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261208075341.1718159-3-andrej.picej@norik.com>
References: <20261208075341.1718159-1-andrej.picej@norik.com>
 <20261208075341.1718159-3-andrej.picej@norik.com>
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
Date: Tue, 08 Dec 2026 08:08:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: imx8mp: bidirectional DT/kernel ABI break on
  VIDEO_PLL1 update
--

commit 5c2c1fc151f84ceae14ebb0eb1f7b6a1e3fba261
Author: Andrej Picej <andrej.picej@norik.com>

arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for PH128800T006 panel

This commit updates the assigned IMX8MP_VIDEO_PLL1 rate from 465.5 MHz to
506.8 MHz in the three PH128800T006-ZHC01 LVDS display overlays for the
phyBOARD-Pollux and Libra RDK FPSC boards.

> diff --git a/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph1=
28800t006-zhc01.dtso b/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-=
lvds-ph128800t006-zhc01.dtso
> index 418c8536e791c..ef1b2b855f4c7 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph128800t0=
06-zhc01.dtso
> +++ b/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph128800t0=
06-zhc01.dtso
> @@ -26,11 +26,11 @@ &lvds_bridge {
>  	assigned-clocks =3D <&clk IMX8MP_CLK_MEDIA_LDB>, <&clk IMX8MP_VIDEO_PLL=
1>;
>  	assigned-clock-parents =3D <&clk IMX8MP_VIDEO_PLL1_OUT>;
>  	/*
> -	 * The LVDS panel uses 66.5 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
> -	 * 66.5 * 7 =3D 465.5 MHz so the LDB serializer and LCDIFv3 scanout
> -	 * engine can reach accurate pixel clock of exactly 66.5 MHz.
> +	 * The LVDS panel uses 72.4 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
> +	 * 72.4 * 7 =3D 506.8 MHz so the LDB serializer and LCDIFv3 scanout
> +	 * engine can reach accurate pixel clock of exactly 72.4 MHz.
>  	 */
> -	assigned-clock-rates =3D <0>, <465500000>;
> +	assigned-clock-rates =3D <0>, <506800000>;
>  	status =3D "okay";
>  };

[Severity: High]
Does changing the assigned IMX8MP_VIDEO_PLL1 rate to 506.8 MHz create a
bidirectional DT/kernel ABI break across all three overlays?

If one of these 506.8 MHz DTBs boots on a kernel without commit
"drm/panel: simple: Use datasheet timings for POWERTIP PH128800T006-ZHC01"
(66.5 MHz pixel clock), lcdif_crtc_atomic_enable() calls clk_set_rate()
before fsl_ldb_atomic_enable().

Because 506.8 MHz is not an integer multiple of 66.5 MHz and
IMX8MP_CLK_MEDIA_DISP2_PIX has CLK_SET_RATE_PARENT, clk_divider_bestdiv()
reprograms VIDEO_PLL1 down to 66.5 MHz.

IMX8MP_CLK_MEDIA_LDB lacks CLK_SET_RATE_PARENT, so fsl_ldb_atomic_enable()
cannot raise VIDEO_PLL1 back to 465.5 MHz.  The LDB stays at 66.5 MHz,
triggering the fsl-ldb clock mismatch warning and flickering vertical bars.

Existing 465.5 MHz DTBs break symmetrically once the panel commit switches
the pixel clock to 72.4 MHz.  Since panel-simple.c and i.MX DT overlays
merge through separate trees, merging them asynchronously breaks LVDS
output in either order, and git bisect breaks between the two commits.

Avoiding this flag-day coupling would require dynamic VIDEO_PLL1
coordination in the i.MX8MP clock, LCDIF, and LDB drivers before changing
the panel's default pixel clock, or keeping the existing compatible's
default timing intact alongside coordinated tree merging.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208075341.1718=
159-1-andrej.picej@norik.com?part=3D2
