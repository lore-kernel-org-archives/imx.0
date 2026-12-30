Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666111;
	b=u2mSjYXj+TZDqxoocYMWvmXI+DgYAMsHLlIMoHUlHNFfdxR1+fzQV1cm/pCi1jDzY2FP
	 CFGiZZ8SIHO1S79PCEOXZSkrH+m5XZ4kjo3rwXFRz1uLAfMvGIdRg6Yo4GfWMNkQHmeGn
	 RPbSnJ40KfoAvoHK71YoUws2bvZksWPbxZGMrJ2eq16qwmc61wgs0VAOI6RuqMZj3R7XQ
	 njWnnp0uH8KP/Ikp2fSPxU9s//thI9qSThffrk1cnm+N2JkDI3aOTEfMqDGtU8u1sZMSe
	 JVpWro1PDLpBijeRc9mHUsMcq846ekDDVkYxJg7Vt8Xt+NgoPNmxvrdbjj9z1QJLmrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MoRqD7Zyq/vDV19Hq3OyqiBJwvmkPrwz4V7PR0hODyc=;
	b=vcJIuA1/hvDoK+qt0fWhHpvhIaZe0d1+9HdbxHjZ0n0T2CXuzXGFxDifV8wDb5vfYrLV
	 kmwsg8b/bBrHHrSy+NbQzFaa+T/TSPt7InBgI79Ie6/Mb95kB1Dr8g9bzWO9/Lm0/ZaLI
	 CeOyX4+QOerTwPw5JASNX+TwM3pWNKthz8vh/WvweAv39fk7/32903sLFUi8OPb9yMHU8
	 Q5xwes59lKzU6dg41L7kZpbWUGr9xkVSQah5og8nz7J75tLnZi+6ba7kkKxHBcQwaQNmV
	 PPYsEuUoiOuJtnTN8xOhmMJfa6Of/yWexWVtVA6qxQSoRLjUylCCP7uT4cfDdAIEyKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqXdGgQB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A27606A31F;
	Wed, 30 Dec 2026 21:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqXdGgQB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7931F000DA;
	Wed, 30 Dec 2026 21:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666111;
	bh=MoRqD7Zyq/vDV19Hq3OyqiBJwvmkPrwz4V7PR0hODyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CqXdGgQBYMoGgi7DjxZ/RbtjGgUfHqk8f3Z6G//7K/RvNU3XPg5ikyeqBYwYqE2+8
	 GFjN7QnlH5jtHmWpeDnTgP6puToTvq9Xy4N8t5n3xidu0CSHN+P0nBb+dJYvtCru/2
	 siqCIC5El7BnU6lc7mlJt8DTryi1T3q4HWOGQ9iB3fXcKCKjn+sbdJwZan7J/S2w8w
	 DiobQGjbPFFYm48+jMk+tfl6BwUzt27vdTV8zcY/j/rph9mb8ASObCj6GG+ST/pkmo
	 5KqPbHl9T/hEktiGk5iQL7DEBXXmEZgU+oZAuZrxvcWRBibDBZVp5UcG1K9tJL8HUu
	 M6L2xRiMbCVgQ==
Message-ID: <sashiko-outbox-293318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: imx8mn: Fix LED pinctrl name on ifm VHIP4
 EvalBoard
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marex@nabladev.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261230212246.346447-1-marex@nabladev.com>
References: <20261230212246.346447-1-marex@nabladev.com>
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
Date: Wed, 30 Dec 2026 21:28:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: imx8mn: ifm_led pinctrl-names/pinctrl-1 mismatch
  in v1/v2 DTBs
--

commit c39a98c2554b2a06d71e07bf6a367428bf4218ca
Author: Marek Vasut <marex@nabladev.com>

arm64: dts: imx8mn: Fix LED pinctrl name on ifm VHIP4 EvalBoard

This commit removes the "extended" entry from pinctrl-names in the ifm_led
node of imx8mn-vhip4-evalboard-common.dtsi.

> diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.=
dtsi b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
> index d420ab398b22e..5cb7f0af29c17 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
> @@ -61,7 +61,7 @@ button-3 {
>  	ifm_led: led {
>  		compatible =3D "gpio-leds";
>  		pinctrl-0 =3D <&pinctrl_gpio_led>;
> -		pinctrl-names =3D "default", "extended";
> +		pinctrl-names =3D "default";
> =20
>  		led-0 {
>  			function =3D LED_FUNCTION_STATUS;

[Severity: Medium]
Does dropping "extended" from pinctrl-names create a mismatch with the
pinctrl-1 properties added to &ifm_led by both board DTS files?

Both imx8mn-vhip4-evalboard-v1.dts and imx8mn-vhip4-evalboard-v2.dts extend
&ifm_led with pinctrl-1 (&pinctrl_gpio_led_v1 and &pinctrl_gpio_led_v2).
Leaving only "default" in pinctrl-names violates the pinctrl binding in both
DTBs, and pinctrl_dt_to_map() falls back to state name "1" for pinctrl-1.

Leaving those phandles in pinctrl-1 also means the board-specific LED pads
are never muxed by Linux, since pinctrl_bind_pins() and leds-gpio only sele=
ct
the "default" state and imx_pmx_ops does not implement gpio_request_enable.

Should pinctrl-1 be removed from both board DTS files and merged into
pinctrl-0 alongside &pinctrl_gpio_led instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230212246.3464=
47-1-marex@nabladev.com?part=3D1
