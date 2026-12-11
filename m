Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947289;
	b=YTyVk+SohndTARVH1rYGMzJDMLe4cybr7AHdS5c3yOS8dpwWm88g3bfNzLIC04zDmZCu
	 8Y7/SnP72h8DmZ26DW6GkpJzqKXCm+Mu6yFhfi6kayBmiOmMNGMGM2xGgq8iGv5XqMwSU
	 c2c+BbrsVW+barR6mummBV3903Kd1hcoBmgl9ewZrVrtYUOLQT7b25wkxC+kUY/keYIWd
	 f9UrOmmwm4MLSINLcebL7FVpTSYmOwliaRR+OUSgGrl3E8I70tTnWblL4HXpHuj+75/kO
	 tEQMXYcu5P//vseu7eWHV8Cq+oCm2RxnBrAtCnZDFB7bQDbgs6Whkfk97cwvECzcDSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aUEkPWybCVdSGnB32MSK/C3WYIz614qIIG91KTx9wlE=;
	b=GppbVvO8205dMtF8/39IGrOsSjJteVKr4/lHnqDiAweqz+NnRukuUmtiTDj23hNnSDIH
	 kUTrvgH/t/O9+m9L2mBrIK4zZU2D6uO580mntHdESdlhdBjUwHXORXuWjJuzQOtAw1Csj
	 i9BDl8TMTURW/OdDIFXslEeWIYfIOFfXUxeDgF5xonnD1faWuDUzS+LXjLg1X6ktSGxgN
	 em17J357IowxsJRKRPeOvthH1zsQAXGD2f8fzL1nDj6Ps4R/U8pp4oUjLsd4Hm/LVs+0A
	 r5Um1JhRO+JcJDId72j/UyV684LC78RTfcEGsXRF7t7XuZnKmtcCdDFJ94co3dwgpig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHI0BhMd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A745A606A31A;
	Fri, 11 Dec 2026 00:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHI0BhMd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4607F1F0092B;
	Fri, 11 Dec 2026 00:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947289;
	bh=aUEkPWybCVdSGnB32MSK/C3WYIz614qIIG91KTx9wlE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MHI0BhMdcf7IAgkv/573NoB0luKMWTht7s8GvnnlFKQsIF896RfoXuDZQEaHocxKa
	 R8NyiHSJn2HjD0lvkRTT7wdn0cpp9uZ2cd0sZt0aG18V/JzzwA+XF219xF3NGdYORs
	 36dbrv59LN/OFsGVQOQL8Jzp00r1+IkAsWXidqROqNursBBPmclpf3AMbp350b9gi+
	 DHip9f+3fCGdtxSicluUsOQEQdDaFCHV7FEDmfTQ+pY0J1TORXh7j1TBPCzwCk8SGb
	 sVKpCa8Xs8UhJ9xgD9inaeWeV7SMcbvVCW40KuZizfnPbLZ5IDcCvCTJVYdjKd5BEx
	 28jdax7pbhjug==
Message-ID: <sashiko-outbox-262227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/2] arm64: dts: lx2160a: describe the pad muxes as
 the DCFG RCW override
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Jardin" <vjardin@free.fr>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-1-9a25ae5b2aa0@free.fr>
References: <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-0-9a25ae5b2aa0@free.fr>
 <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-1-9a25ae5b2aa0@free.fr>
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
Date: Fri, 11 Dec 2026 00:01:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: lx2160a: missing fsl,lx2160a-rcw-pinmux driver
  defers probe
- [Medium] arm64: dts: lx2160a: dcfg simple-mfd and pinctrl@12c fail
  dtbs_check
--

commit 33b0ed94996ba748bf9dcff536c8d5986f75df53
Author: Vincent Jardin <vjardin@free.fr>

arm64: dts: lx2160a: describe the pad muxes as the DCFG RCW override

This commit replaces the standalone pinctrl-single node in
fsl-lx216x.dtsi with a pinctrl@12c child node under dcfg using
compatible "fsl,lx2160a-rcw-pinmux" and adds the DCSR register window
and simple-mfd compatible to dcfg.

> diff --git a/arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi b/arch/arm64/b=
oot/dts/freescale/fsl-lx216x.dtsi
> index 66c738fec3a25..b0bb7bf944059 100644
> --- a/arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi
> +++ b/arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi
> @@ -669,9 +669,209 @@ clockgen: clock-controller@1300000 {
>  		};
> =20
>  		dcfg: syscon@1e00000 {
> -			compatible =3D "fsl,lx2160a-dcfg", "syscon";
> -			reg =3D <0x0 0x1e00000 0x0 0x10000>;
> +			compatible =3D "fsl,lx2160a-dcfg", "syscon", "simple-mfd";
> +			reg =3D <0x0 0x1e00000 0x0 0x10000>,
> +			      <0x7 0x00100000 0x0 0x10000>;
> +			reg-names =3D "dcfg_ccsr", "dcfg_dcsr";
> +			ranges =3D <0x0 0x0 0x1e00000 0x10000>;
> +			#address-cells =3D <1>;
> +			#size-cells =3D <1>;
>  			little-endian;
> +
> +			pinmux_i2crv: pinctrl@12c {
> +				compatible =3D "fsl,lx2160a-rcw-pinmux";
> +				reg =3D <0x12c 0xc>, <0x168 0x4>;

[Severity: High]
Does removing the pinctrl-single node here permanently defer probing of
consumers such as i2c0..i2c7, fspi, and esdhc0?

There is no driver matching "fsl,lx2160a-rcw-pinmux" in the tree, and
drivers/soc/fsl/guts.c has no LX2160A soc_data or RCW override helper.
With CONFIG_MODULES=3Dy (as in arm64 defconfig), really_probe() ->
pinctrl_bind_pins() -> dt_to_map_one_config() returns -EPROBE_DEFER when
no pinctrl_dev registers for pinctrl@12c, leaving all referencing
peripherals permanently unbound.

With CONFIG_MODULES=3Dn, pinmuxing, I2C bus recovery, and board hogs
silently stop working instead.  This also breaks DTB compatibility with
existing kernels that lack the new driver.

The fsl,lx2160a-rcw-pinmux driver and its fsl-guts support should be
merged first before switching fsl-lx216x.dtsi away from pinctrl-single.

[Severity: Medium]
Will this break make dtbs_check for LX2160A and LX2162A device trees?

Documentation/devicetree/bindings/soc/fsl/fsl,layerscape-dcfg.yaml only
allows fsl,lx2160a-dcfg with syscon (restricting simple-mfd to
fsl,ls1028a-dcfg) and sets additionalProperties: false with only
clock-controller child nodes allowed, so pinctrl@12c is rejected.

In addition, no binding schema documents "fsl,lx2160a-rcw-pinmux".  The
binding updates should land before or together with this DTS change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-for-upstre=
am-lx2160a-rcw-pinmux-v1-v9-0-9a25ae5b2aa0@free.fr?part=3D1
