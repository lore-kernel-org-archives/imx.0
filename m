Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512560;
	b=CS1n1jvL7UOcwSokgKZuMV6sgXXrKxOfePn7cLlVA16AstW6MC5jAz+0lltTyhkzm6UD
	 Z4e5bY6F52UQ60J712px54/AJsj9POqSzESTrzsmeZNOOuyi6RQb6ZaLot2JJ0YZckEnM
	 cSjYah5NORw5QJuksirB2aVxiiqEtYWl49HSYE2BAxyOHx4hXJ0EeZN2Y9GRyGjqaMCzj
	 ewAPHdM4dkhFpCrJiBaXaUBZiTXua0Fz9ylcj4ZJmYSHzuEqoKDf7OUA9u0gsDDDpnUCO
	 nhLiYsv+FpIZHATitPHRSz6FNvTSFRrOjkH6G6LJAfkRX2VXIIt+LJx2+ZK2dzUQ4dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7gzVsGBS50gjqZvww5hYtQqOYrUjeFjm4TMfn7/LD+E=;
	b=qgXx7/Re9GzqreQwX+MXCYzcZ/Wbr3YVupX7nUfEk9tA9S7WTv9k4x9UY0taIyWc8BaV
	 Lhdw7ED0QYX0i6U0JjBW4FBZeueyqmwe4CZp2EStye5JOPv16bU5n5mAIhot7bS4VquxE
	 IyHcozG6hOcsKS9mAxUmwuAf8swc/IF126pMsWQosaFim4R+zZamAu+gKVZaXQuiYQqwD
	 jngeBZJIw5pZEBgN82Tm5jb/uRiWFRivbqxgq+Mmzhol8TtCWuunHzaTHPZrYWM1rPaEF
	 aTrlT+s3ah3wFmH64hH8PPDYF7VmS8LHE8IMBRl97A39bMxQ56P8/JWspd4KF1teAHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="efzw8lI/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64880606A31D;
	Thu, 17 Dec 2026 13:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efzw8lI/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A68D31F00936;
	Thu, 17 Dec 2026 13:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512559;
	bh=7gzVsGBS50gjqZvww5hYtQqOYrUjeFjm4TMfn7/LD+E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=efzw8lI/VtePacMw9c1QspcjyuW5CxWXAB8dlYS2vQRnSMFTKC+RSPubmuZnV4PlH
	 /J6v0/ZuUKFC6oSZIJd0eEKAZEhkBiFO5WL8bUWJhtk7jZTDE9UjBXFOdJriWMCNDA
	 SC5s7FqCprZRAlNByG7qhzOA7i3FfhHIoVQTE4musdRklpV8+T2ziEi7WX0dyRbl0D
	 2LzzPhfPqhjSm7OQ0rgcX8/uOtKFkY8UXsrENnlJ9auT9RcLTrDStbxjZPrg2WlIOv
	 h7xgBZVdL0e6kMLaBuCQ5ngkXmzX1QoPZdOUjkLfk8RrDdsbGeb+mBNCeoB0eu3FmP
	 edQo1IpzsrQNQ==
Message-ID: <sashiko-outbox-275285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/19] ARM: dts: imx6ul: Add LVDS support to
 VAR-6ULCustomBoard
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
 <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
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
Date: Thu, 17 Dec 2026 13:02:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: dts: imx6ul: split lvds_panel definition and redundant
  status in dtsi
--

commit 0f74c9a3ba6634a5d8a2f2d3b8ef4101a07e7916
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ul: Add LVDS support to VAR-6ULCustomBoard

This commit moves the lvds_panel node from the Concerto carrier dtsi into
imx6ul-var-som-lvds-panel.dtsi so both carriers can share it, and adds LVDS
panel support with PWM1 backlight wiring for DART-6UL on VAR-6ULCustomBoard.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi b/a=
rch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi
> index 996b37d35d6e0..f2ce219d9f3f9 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi

[ ... ]

> @@ -41,6 +42,29 @@ lvds_enc_out: endpoint {
>  			};
>  		};
>  	};
> +
> +	lvds_panel: lvds-panel {
> +		compatible =3D "sgd,gktw70sdae4se", "panel-lvds";
> +		data-mapping =3D "jeida-18";
> +		width-mm =3D <153>;
> +		height-mm =3D <86>;
> +
> +		panel-timing {
> +			clock-frequency =3D <35000000>;
> +			hactive =3D <800>;
> +			vactive =3D <480>;
> +			hback-porch =3D <40>;
> +			hfront-porch =3D <40>;
> +			vback-porch =3D <29>;
> +			vfront-porch =3D <13>;
> +			hsync-len =3D <48>;
> +			vsync-len =3D <3>;
> +			hsync-active =3D <0>;
> +			vsync-active =3D <0>;
> +			de-active =3D <1>;
> +			pixelclk-active =3D <0>;
> +		};
> +	};
>  };

[Severity: Low]
Can the port subnode from the &lvds_panel block later in this file be folded
directly into lvds_panel here, and that &lvds_panel block removed?

Previously lvds_panel was defined in imx6ul-var-som-concerto-common.dtsi,
which is why this file reopened it with &lvds_panel.  Now that both live in
imx6ul-var-som-lvds-panel.dtsi, the split node is unnecessary, and the
status =3D "okay" in &lvds_panel is redundant since lvds_panel is never
disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797508448.gi=
t.stefano.r@variscite.com?part=3D11
