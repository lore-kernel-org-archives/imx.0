Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911413;
	b=VvxxeqdF/tA44HQ6b++uWoSQ6db4ESU0vuvQ0B7R4OKIFM6szXX+wRGe77dOemcoLhem
	 rVSArnJy+nEx9jPM4Mf/PIju83iPrnwsyXVfrvhmkJE5QBvXVJoR0gONXPsrsDUjOercn
	 FPue0k/8R1H8Ixh4llEzXw9OilHAQMePH+G23K3X+pkHtxz5uc0w8hBs+4cHashqI1GLb
	 H0WjdZ0vjvYbFeFF2ASOmjE+r+ScpZHO/1q5MZzMdvIrfaCqUH9c55IKWgMWvuxZ0CJnD
	 XCazU8LWXBuWsw2SK/3w9sXV2x3K3pq2AL73tcKR0kHbE+xaau83T1zRFuNpTn+NDZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rPIp2XW/3JbdRjaYnE+tnTcDQprm/z+F2AAIQ8Yl07w=;
	b=YZAN3HqiuPV88gV53AsligWUxlFRrKqUnN0JCA1BIQH3qYEqWHRcdwoMUrWOjNQe6wWe
	 i4/t6kruPuJUSnYKUcS5oE10brxakPSaFIPuuEyXKol8pEU9k4ZQKVF9lf8Yad9hy5RNz
	 beLEnjasAa95yslIV08xCUQLGQY6N7RaOE8vPfeC+Xfx0nvmzSTHAFOBJI4jaiDpd4ihe
	 jzDlKYZ6e+WnZNPW8BVeLFeAq6upkRhPT5VpQRW1Iu6i8ojOFPEcjeJXWnM1diZ75sPZ2
	 Gg5a0s3636N4HPleHuYWp5oS/H6750bpdicNuk9vSBEF91cBUlWqZZey7YgkoarsMJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIBqL0Jp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455F3606A32E;
	Thu, 10 Dec 2026 14:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIBqL0Jp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 906501F00A06;
	Thu, 10 Dec 2026 14:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911412;
	bh=rPIp2XW/3JbdRjaYnE+tnTcDQprm/z+F2AAIQ8Yl07w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OIBqL0JpZPeM5RbGiiFW3UH1wkp9YUa96ftInWccxJacwZJ9eR4sJPmQ35nIECciq
	 TYNnUkuD1UO/7ND6dVkJ2p4QJjZPSit/FsYMpM1AUDyoi8G7rLNvpXSTGuuu7oShe7
	 IgFE5vJEmCNPZhHcQJhM+UPL+3SleBjgOi0cPytNp90OrFxi4UZ8j5/OCO21ADNsrv
	 a4kJaeZTgynwgCNec9zwROFUOcSNkaDMv5fn+tR2Yi7mICcOpM5aQ3oFvdToc9pYuY
	 LzDCHxVoVFYvv76Hj2GXp7hRDzqKOWfRnE5K/n/vZ6/hkl4Lu2pIQvtJSGAr/JgfYC
	 khgYBzD28p66A==
Message-ID: <sashiko-outbox-261224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] arm64: dts: imx8mm-kontron: Run eMMC at 200 MHz in
 HS400 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frieder Schrempf" <frieder@fris.de>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v1-4-48b145dd6975@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
 <20261210-upstreaming-2026-12-dt-fixups-v1-4-48b145dd6975@kontron.com>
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
Date: Thu, 10 Dec 2026 14:03:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: imx8mm-kontron: missing assigned-clock-parents
  for USDHC1
--

commit 5f66f6994790854fe36af0a70672608a1ae7da50
Author: Frieder Schrempf <frieder.schrempf@kontron.de>

arm64: dts: imx8mm-kontron: Run eMMC at 200 MHz in HS400 mode

This commit sets the IMX8MM_CLK_USDHC1 assigned clock rate to 400 MHz for
the Kontron i.MX8MM OSM-S and SL devicetrees so that eMMC runs at 200 MHz
in HS400 DDR mode.

> diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi b/ar=
ch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
> index 06b6de220a803..9306a86e2a28f 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
> @@ -427,6 +427,8 @@ &usbotg2 {
>  };
> =20
>  &usdhc1 {
> +	assigned-clocks =3D <&clk IMX8MM_CLK_USDHC1>;
> +	assigned-clock-rates =3D <400000000>;
>  	pinctrl-names =3D "default", "state_100mhz", "state_200mhz";
>  	pinctrl-0 =3D <&pinctrl_usdhc1>;
>  	pinctrl-1 =3D <&pinctrl_usdhc1_100mhz>;
> diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi b/arch/=
arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
> index dbdf503980fe7..4c83c367ae443 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
> @@ -207,6 +207,8 @@ &uart3 { /* console */
>  };
> =20
>  &usdhc1 {
> +	assigned-clocks =3D <&clk IMX8MM_CLK_USDHC1>;
> +	assigned-clock-rates =3D <400000000>;
>  	pinctrl-names =3D "default", "state_100mhz", "state_200mhz";
>  	pinctrl-0 =3D <&pinctrl_usdhc1>;
>  	pinctrl-1 =3D <&pinctrl_usdhc1_100mhz>;

[Severity: Medium]
Should both &usdhc1 nodes also set assigned-clock-parents for
IMX8MM_CLK_USDHC1?

imx8mm_clocks_probe() registers IMX8MM_CLK_USDHC1 with
imx8m_clk_hw_composite(), which sets CLK_SET_RATE_NO_REPARENT.  Without
assigned-clock-parents, clk_composite_determine_rate() stays on whatever
mux parent the bootloader left selected.

If the board boots from SPI NOR or SD without initializing USDHC1, the
clock can stay on osc_24m and silently run at 24 MHz (12 MHz in HS400 DDR
mode) instead of 400 MHz.  If a bootloader selects sys_pll2_500m,
CLK_DIVIDER_ROUND_CLOSEST picks divider 1 and overclocks HS400 to 250 MHz.

Adding assigned-clock-parents =3D <&clk IMX8MM_SYS_PLL1_400M> ensures a
400 MHz root clock regardless of bootloader state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-upstreamin=
g-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com?part=3D4
