Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667921;
	b=PsZbpa7RGaf3VZViPMg6S29BUrT8pGWa4wn+u1bN2dMptvMr+JTm0fgTeIoYP9YghuZU
	 MCz+Z9lSFGltGnN1q9Yfj9ENiBvHTve1AD4/8wU6ji6LHmQeeDjdpfDKczuZImiGaIVyk
	 9iSmDnLsWWHTjx/VVaYR5O5zWZ8PXg7S6tT7xacTAzXODNo4dYlBoR8Qa8OddUnG53Hoy
	 egqn87zTmy/Mbj9IFVzQvKA9ZAHvfoyH6KvE4lK+JE0E8zNqlUeHOThWv1qohXIV8NtDJ
	 zl1v8H5j411wEBPe0/YLDYhYFhpWQwVazPRmuFF4+nKGMLV7TKFuoO98ABAlf6gYzYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bf9KTOMtG1Xf+eCk8doOvLZIbm6FNfo4wRzBc9Oe6Wc=;
	b=ZzVv/YeHrEq3KZFHIlQQe+vmWLW0Shyw5W0jOXfHev1tE4J0uy4pgBq8vF2F+JTrXbVm
	 HKIeI0CM0jaIstxbYRDcZu79xycTiszxcLAkIDx8MSOADhaGq+DgIsEpfVu7HwC2CdiQw
	 /VtyRrMaS41yK/Lj6uS9wk52Yo2bcN71wUz1JZaVwjGbOCGImCFcMfFUxG1Wf0rq88N0i
	 pwh2sHxpg92xZI+aM6FM6GZwVLgHnuZ7WMqi2cXQZrH/+GEKc6YbqdT67SAQgjmm8G6U+
	 KH1Up3ofDpEvr0I5eFMEplvNPVpRUcRoE6PXBh34P/qnFvPx9M30JVKTZSr0a2QnIOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOd73TtO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D684A606A31F;
	Wed, 30 Dec 2026 21:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOd73TtO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C25A1F000DA;
	Wed, 30 Dec 2026 21:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798667921;
	bh=Bf9KTOMtG1Xf+eCk8doOvLZIbm6FNfo4wRzBc9Oe6Wc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jOd73TtOzVDG2JgEfWH2YyLBRiBh3vkvmMovVbsRYsRD9IzGgmz9sn398ggfu46ez
	 0AIsnjgUpVXjG4NL2eyEIalx3CZ4IALWKaXL+LEMoRtxRSzaV8ykOXdk/W9ye1JKRc
	 CSPuZLzDtrYrAX4jMR7V2CTkLQ4lbRdpslqj9D/CntWNV/kB+tFyG327rJU2Jasiqh
	 LiQlafTddK8vIuWkEPmjuxdohur6Vg1/6p9H/SWdx16GF3naLzOsEUwyWrZkcv1koL
	 LzB49Jd4LvTGVd7NPnB990jDpYCFMFEljyJ5baXEyn386z3I57npJqQAspec8D0JXC
	 rZTyH0ZxXUtuw==
Message-ID: <sashiko-outbox-293349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: imx8mn: Fix LED pinctrl name on ifm
 VHIP4 EvalBoard
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marex@nabladev.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261230215257.351743-1-marex@nabladev.com>
References: <20261230215257.351743-1-marex@nabladev.com>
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
Date: Wed, 30 Dec 2026 21:58:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: imx8mn: commit message contradicts diff and omits
  pinmux fix
--

commit fad074c7480295d18f8bdb1aad0565a64488b0f5
Author: Marek Vasut <marex@nabladev.com>

> arm64: dts: imx8mn: Fix LED pinctrl name on ifm VHIP4 EvalBoard
>
> The pinctrl-names of the /led node contain superfluous "extended" entry,
> even though there is only one pinctrl-N property in the node. Drop the
> superfluous "extended" entry from pinctrl-names and update board DTs.
>
> Fixes: 5eb7405db99b ("arm64: dts: imx8mn: Add ifm VHIP4 EvalBoard v1 and =
v2")
> Signed-off-by: Marek Vasut <marex@nabladev.com>

[Severity: Low]
Is this commit message accurate about what the patch changes?

Both imx8mn-vhip4-evalboard-v1.dts and imx8mn-vhip4-evalboard-v2.dts
previously defined pinctrl-1 on &ifm_led in addition to pinctrl-0 from the
common dtsi, so the /led node did have two pinctrl-N properties.

In addition, pinctrl_bind_pins() and leds-gpio only select the default
pinctrl state at probe time, so the old extended state was never applied.
Folding pinctrl_gpio_led_v1 and pinctrl_gpio_led_v2 into pinctrl-0 fixes
pinmuxing for the board-specific LED pins at runtime, which is worth
describing in the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230215257.3517=
43-1-marex@nabladev.com?part=3D1
