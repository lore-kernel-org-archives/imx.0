Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513158;
	b=flVwK8AYaXjZR+0gCbHFO5tQfm5CjQkatQvIOBDYAzfkj7ZsK5HateI14jvWRTGHDgTh
	 t/kE+sNyZRscwWWyCBoU38aqL8P5KDUfJU442VZdW5neLESz59nlOFEU6bzryC+zqejCT
	 m889K/a3iYsjP+XigJ/s6tcO7H467LRbsiZl0mI+kJQU5YcPBd8v9t+UPg/TFx9AOKG3t
	 MccRwGbQNXqoEofxEaGdPDMRY6XTCYT3KhaLDJm8vXx8M04IQvBJihMPPUO2K7/cOGZf6
	 AeBCPMgZvY0vy9jfVxRptGNIiFp+5agv11sJHm5M5dUm1H2Grr77t4rNNUd7+rq8QPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513158;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FTSgW15EXIRs8C4fwHfYMG+ObrdPdrMTloc8ydMN2Aw=;
	b=iAN5hFwQ96FQFOwzCuGN18wdp+vrxuncQwnZk4ELuL+kQLD31rCdH+HLDx8AG+1Wp7LM
	 BGBxB9vea9NLpxV43F6s7ejQoGARKTaYSeOYzmGlJeIsOnrUBbHC5/YPfvpOiY22IBb3V
	 wH0UGLDiBHwHOr+6lW7o2uRXmYG13iCaR2eRG8bhuqz52C/xx8y5lvD0Y/juonB3ZaLNc
	 OH7r3Gk0nfr86ATlfAwAEukVLt3+gc4MUvO6DqZ4BBAxC17QW3no10+093WzPV/VqP3Gs
	 HQhCatzVYeBvd4Xf8PdykOH47lTMZMabAsY0Wb/X9GlLAT4slrreCLzycwm4fv0saog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9vB2QoW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10CA606A332;
	Thu, 17 Dec 2026 13:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9vB2QoW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828AA1F01567;
	Thu, 17 Dec 2026 13:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513157;
	bh=FTSgW15EXIRs8C4fwHfYMG+ObrdPdrMTloc8ydMN2Aw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P9vB2QoWCw6N1FyOyJfJTjurSY3TNYBSGNnTkFbH1IR6pUOSwOLYMZtx9/IjEDgcP
	 Cv1h/BNhJA6bvlXsos2DmVrz3wuMvCcVB6kbyTmSuYWh/fHCkNebh3+myxhZ1B2b8o
	 LkOTz56CTjq/qAsycst5SRNvUtq0AFGLERazUdBUheUeRHODthvhfj5k4keeFTUTTV
	 9hEMF2pe0ea7PLj6PHPhFOPObM19w67HB03XAp5VRlGIiAYg3eodKgJpS3gAZrDshX
	 uDdDo7HB54JPl1i2Y5sDU9UfBO6DCYNn22+uNQulT2wYq68fLxCJ5yUSkOx01nUO2w
	 y9aHeJtsw3pqA==
Message-ID: <sashiko-outbox-275307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 13/19] ARM: dts: imx6ul: Add WM8904 audio to
 VAR-SOM-6UL and DART-6UL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <e469015df8b06a181f614a159069c68e845da585.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
 <e469015df8b06a181f614a159069c68e845da585.1797508448.git.stefano.r@variscite.com>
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
Date: Thu, 17 Dec 2026 13:12:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: dts: imx6ul: unrouted Microphone Jack widget in shared
  WM8904 dtsi
--

commit 5d55196ca7191343d105d32a1ecdd63cbd8fc3be
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ul: Add WM8904 audio to VAR-SOM-6UL and DART-6UL

This commit adds WM8904 audio codec and sound card support shared between
VAR-SOM-6UL and DART-6UL, configures I2C2 with GPIO recovery on
VAR-SOM-6UL, and adds DART-6UL microphone routing and audio PLL rates.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi b/a=
rch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi
> new file mode 100644
> index 0000000000000..c95dbf3824af0
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi
> @@ -0,0 +1,68 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
> + */
> +
> +#include "imx6ul-var-som-audio.dtsi"
> +
> +/ {
> +	sound_wm8904: sound {
> +		compatible =3D "simple-audio-card";
> +		simple-audio-card,bitclock-master =3D <&sound_master>;
> +		simple-audio-card,format =3D "i2s";
> +		simple-audio-card,frame-master =3D <&sound_master>;
> +		simple-audio-card,name =3D "wm8904audio";
> +		simple-audio-card,routing =3D
> +			"Headphone Jack", "HPOUTL",
> +			"Headphone Jack", "HPOUTR",
> +			"IN1L", "Line In Jack",
> +			"IN1R", "Line In Jack";
> +		simple-audio-card,widgets =3D
> +			"Microphone", "Microphone Jack",
> +			"Headphone", "Headphone Jack",
> +			"Line", "Line In Jack";

[Severity: Low]
Should the "Microphone", "Microphone Jack" widget be moved to
imx6ul-imx6ull-var-dart-wm8904.dtsi?

Only imx6ul-imx6ull-var-dart-wm8904.dtsi routes Microphone Jack, while
the VAR-SOM-6UL Concerto boards include imx6ul-imx6ull-var-wm8904.dtsi
directly.  As a result, those boards register an unconnected Microphone
Jack DAPM widget.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797508448.gi=
t.stefano.r@variscite.com?part=3D13
