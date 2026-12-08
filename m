Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740827;
	b=MaRiyiyJwAJ7nc3MQM8UmrLwrTKsLETwIuRSP+xZjQn2PQaqB0Inh2ZD1Bp4KYNaEb8s
	 p8ZLzCE6n7yJE6dzgo1a+Ea253M5aaGuOpt8ef8WQk4nAf7sIYQjK37FdbxYpgovfYe5U
	 DsEuoOYhxh0FYkpI4ieNcl1V/UutGt5Hw4rI3djo4T8UHQ82OKwjFhVvH3+vZ1w/h88QS
	 jBfmZmdJKCLe6QJGjgO1k7HUlM0v5odZMhh9ZFEWuwBs2nHk/dMNO+WeY0msupPsjF/HY
	 gAZ9hJMbjt838aUe7K1na8Br+P+6O7xwFADKDjS5fgoVwd041W4z4zSF0HJfhc60Cfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u/FOJ3wQbCeaJzeG4QkaZHok4GtE87xd5UbtjEkwSrs=;
	b=QHyt7ZqmrEyl7v5OuFB36NH2SKVs9+1sYw5EEcKPCDjl8FG0UN8qWpEji18rHvQ4XZN+
	 rg9waRlgxm07ZEv5flBEhwF4iTLhSsYcxh7iW3ycdHhIcue4l43K0UYdA5kM94PbV5l4c
	 ce7nEbQc/XS3q/P7oscHwsaOHxh9fIEaUr7fQXjQ+wXnfi/wa1kBTyZRlMltcwdrDSn5K
	 R6IZkWyfpfBQjTqi5286Gjp3ZzKL8wxybguchAte+lO3nL3DR8tR5j+W+EtHTbaMCy3Fr
	 UxsiQnNKHm8/HZY9GRuCAB2HcJIPjmP9hvzRgsoPkuRKZISM/5vFSYPFpa1ssNeJRyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5oNTqrr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760F0606A32D;
	Tue,  8 Dec 2026 14:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5oNTqrr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F61C1F0092B;
	Tue,  8 Dec 2026 14:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740827;
	bh=u/FOJ3wQbCeaJzeG4QkaZHok4GtE87xd5UbtjEkwSrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q5oNTqrrCWIvnhbErAVnQrlARYU+bjZL67hPW28v57fPdTXqxxPTazHqM4EivAXFF
	 ugaN0mY5EPLBjGmmOaZZIt0aEaYkDuvnlcamQQqJiI4B5L471GIHtxe7zEVzex5G4F
	 oxe3VHnrdMBeM5AKRMzutnwWrb1NIO0yuoQccZ2RygKaoumbXDPkBNEkkZ5r8h6Fow
	 8F+5gRk3UB2ocvVDY6On2AG3GyCUC9JSwKVzfnR2q8SXWqWZSkih3//xKGOo46vF9e
	 OgDOpoM1a/KW84j1c+U1ktiV55DN2fmrw6Bfsrxz9MZWEIW+iQrhcwCNGiPxdkhL3z
	 1KCu2oNzsAgfg==
Message-ID: <sashiko-outbox-256770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl-icore: fix 'clocks' /
 'clock-names' mismatch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roland Hieber" <rhi@pengutronix.de>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-dts-imx6qdl-icore-v1-1-60c8aebe9891@pengutronix.de>
References: <20261207-dts-imx6qdl-icore-v1-0-60c8aebe9891@pengutronix.de>
 <20261207-dts-imx6qdl-icore-v1-1-60c8aebe9891@pengutronix.de>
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
Date: Tue, 08 Dec 2026 14:40:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ARM: dts: imx6qdl-icore: RMII external clock selection broken
  in fec node
- [Low] ARM: dts: imx6qdl-icore: commit message misstates f3e7dae323ab
  clock history
- [Low] ARM: dts: imx6qdl-icore: missing Fixes trailer for f3e7dae323ab
--

commit 6fdc5ea41c560efe7d9efabb28e633febf71cefe
Author: Roland Hieber <rhi@pengutronix.de>

> ARM: dts: imx6qdl-icore: fix 'clocks' / 'clock-names' mismatch
>
> Kernel commit f3e7dae323ab ("ARM: dts: imx6qdl: add enet_out clk
> support") (merged in v5.10-rc1) added the 'ptp' clock as the third item
> in imx6qdl.dtsi, and thereby moved the 'enet_clk_ref' to the fourth
> item. Make sure that imx6qdl-icore.dtsi follows suit, using the
> 'enet-ref' clock as a suitable provider for 'ptp' like in imx6qdl.dtsi,
> and therefore make sure that the number of 'clocks' items matches the
> number of 'clock-names' items.

[Severity: Low]
Is this description of commit f3e7dae323ab ("ARM: dts: imx6qdl: add
enet_out clk support") accurate?

imx6qdl.dtsi already had ptp as the third clock before that commit.  It
added enet_out as the fourth entry, and commit 006ab3142f31 ("ARM: dts:
imx6qdl: use enet_clk_ref instead of enet_out for the FEC node") later
replaced it with enet_clk_ref pointing to IMX6QDL_CLK_ENET_REF_SEL.

>
> Signed-off-by: Roland Hieber <rhi@pengutronix.de>

[Severity: Low]
This fixes the clocks/clock-names mismatch on &fec introduced by commit
f3e7dae323ab ("ARM: dts: imx6qdl: add enet_out clk support").  Should
this include:

  Fixes: f3e7dae323ab ("ARM: dts: imx6qdl: add enet_out clk support")

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi b/arch/arm/boot=
/dts/nxp/imx/imx6qdl-icore.dtsi
> index 9975b6ee433d1..104b4c897c53a 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
> @@ -150,7 +150,10 @@ &clks {
>  &fec {
>  	pinctrl-names =3D "default";
>  	pinctrl-0 =3D <&pinctrl_enet>;
> -	clocks =3D <&clks IMX6QDL_CLK_ENET>, <&clks IMX6QDL_CLK_ENET>, <&rmii_c=
lk>;
> +	clocks =3D <&clks IMX6QDL_CLK_ENET>,
> +		<&clks IMX6QDL_CLK_ENET>,
> +		<&clks IMX6QDL_CLK_ENET_REF>,
> +		<&rmii_clk>;
>  	phy-mode =3D "rmii";
>  	phy-handle =3D <&eth_phy>;
>  	status =3D "okay";

[Severity: High]
Does moving rmii_clk to the fourth slot (enet_clk_ref) break RMII
Ethernet on i.CoreM6 v1.0 boards?

imx6q_clocks_init() sets IMX6QDL_CLK_ENET_REF_SEL to IMX6QDL_CLK_ENET_REF
at boot, setting IOMUXC_GPR1[21] to IMX6Q_GPR1_ENET_CLK_SEL_ANATOP.
Previously, imx6q_1588_init() failed to find enet_clk_ref, checked the
third clock (rmii_clk), and cleared IOMUXC_GPR1[21] to the pad input.

With four clocks present, of_clk_get_by_name(np, "enet_clk_ref") in
imx6q_1588_init() succeeds and returns early without touching
IOMUXC_GPR1.  Because &clks never reparents IMX6QDL_CLK_ENET_REF_SEL to
rmii_clk, IOMUXC_GPR1[21] stays set to the internal ANATOP clock.

The SoC then drives its internal clock onto GPIO_16 in contention with
the external RMII source, and without the SION bit in pinctrl_enet, the
FEC MAC receives no reference clock and Ethernet breaks on boot.

To fix this regression, either wire rmii_clk as enet_ref_pad in &clks to
reparent IMX6QDL_CLK_ENET_REF_SEL (dropping the &fec clocks override) or
keep the three-clock layout with an explicit clock-names property.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dts-imx6qd=
l-icore-v1-0-60c8aebe9891@pengutronix.de?part=3D1
