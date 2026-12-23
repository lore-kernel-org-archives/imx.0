Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024281;
	b=xxitc0Vt2x6C5EyI0Yew4+v/LgrI77eLhiiN7q224CzZiYyr/BPgFm/+31Q0vQ/+8LFf
	 6IKq3ZE9D3/hVcK8k4UGNKNocVIOsxZDoXOMyhv6NYL8GkmpXOTGNfP+3BDpRIeXs7IYW
	 CA/CfQY9763kEySvGLJDJkIG8C3NwPzWLmmDw7AYgL5ByJeYyjUh1LgbQxpMIDwk3CCNn
	 puS/lEFo3rAQhODh0MijLBl/nlLC1QKb03Ra/2yvXswWbYgNwKN6118Z6oVW06+5FuiVi
	 g8VygUu0l8ThL9/4ZH11sfqL63ewBUfRRaIkujY9WKMk02SCbaSXTF8W33DIrbkZP4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Un74DSNej4+S2zLCHputLMbMHJyHDHfgvaA6ajWg5Xc=;
	b=Iv3Kzr9AQjx6f7crsp2NxN71Vs7zvVMxu5hpX07fbWbY9E2KMeaOL2hUV4Tdmy3sv+Nt
	 GUMSOm5Wmw1GkBZFBsYbPJorHL5HCZCgkoQXZcjnSIM1Syvg9fxXMrFEk46cthSHQyu8G
	 1/rDcyKGUJJrRtDZYcQtew4WDk+UoHrJC0P727TAQCosnXeafnqvNjdbfAq0OxhgGkjkg
	 EKCE6sZ9fTXXUndvKNiF4kwzb75E4D1SERBUrUx+GDWj9zbhCFsqmJDGRPqMv5TMXwk0f
	 tq0frbD3Oa9uTtpDrMBGtLmFaSIqCFesg5MK5a0ONpaM7R1lUBQ6wItNgmrhPBxmzig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHIQVhHC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C09606A31A;
	Wed, 23 Dec 2026 11:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHIQVhHC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7461F000D9;
	Wed, 23 Dec 2026 11:11:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024281;
	bh=Un74DSNej4+S2zLCHputLMbMHJyHDHfgvaA6ajWg5Xc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LHIQVhHCu1D3+rKZg7XXUrYwfoR7IJD+DluC4Un65UlCGk4Osn0M7DRJ4oVA6XgJX
	 8StZIsqD+AwKemuat4WXAWxDD1NWkQr7rWQPhSAnZR02K0Q+u5O7ldIPPKVKVxDslQ
	 Hyq0JLhb885f1rXrv+lG57MDA6Pib1WzoLUiF1ThLMmCCQJ5C7B2gAfHpzo18G45AL
	 sllxmFOGbPebdC1/fUAdXXbGzz9Et8bLzeXFAzqzRlWpSBAWilFxHip5FATJDv8QW/
	 RCx4HDrN+a/dSen8ANNtN0I5FTOH5eEzgY1737v9l/csZyGcq0b2BqEDqotz1ZjXyq
	 1/ruxrSNzTYXQ==
Message-ID: <sashiko-outbox-285957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom:
 monaco-arduino-monza-camera-imx577: Add DT overlay
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261223-monza_sensor-v2-3-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
 <20261223-monza_sensor-v2-3-b1abc59269db@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 11:11:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: placing cam_clk under &clocks breaks
  dynamic overlay apply
- [Low] arm64: dts: qcom: fixed-clock node cam-clk uses deprecated
  non-generic name
--

commit 6152bfdd3e5c491e4510cdb4cddc25303982ec3e
Author: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

arm64: dts: qcom: monaco-arduino-monza-camera-imx577: Add DT overlay

This commit adds a devicetree overlay enabling the IMX577 camera sensor
on CSIPHY0 for the Monaco Arduino Monza board, along with a clocks label
in monaco.dtsi for the sensor's fixed 24 MHz oscillator.

> diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.=
dtso b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
> new file mode 100644
> index 0000000000000..dee2f4d8cb587
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso

[ ... ]

> +&clocks {
> +	cam_clk: cam-clk {
> +		compatible =3D "fixed-clock";

[Severity: Low]
Should this fixed-clock node use a generic name matching the clock-*
pattern?  Documentation/devicetree/bindings/clock/fixed-clock.yaml marks
other names as deprecated and prefers clock-<freq> (for example
clock-24m or clock-camera-24m).

> +		#clock-cells =3D <0>;
> +		clock-frequency =3D <24000000>;
> +	};
> +};

[Severity: Medium]
Does placing cam_clk under &clocks break dynamic runtime overlay
application?

The /clocks node in monaco.dtsi has no compatible property, so
of_platform_bus_create() skips it at boot and leaves OF_POPULATED_BUS
unset.  On dynamic overlay apply, of_platform_notify() only creates a
platform device when the parent is root or has OF_POPULATED_BUS.

Without that platform device, of_fixed_clk_probe() never runs, cam_clk
is never registered, and the IMX577 driver stays stuck in -EPROBE_DEFER.

Referencing &clocks also breaks applying the .dtbo onto existing
monaco-arduino-monza.dtb binaries that lack the clocks symbol, and
requires an otherwise unnecessary change to monaco.dtsi.

Placing the fixed-clock node directly under &{/} allows both static and
dynamic overlay application without modifying monaco.dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-monza_sens=
or-v2-0-b1abc59269db@oss.qualcomm.com?part=3D3
