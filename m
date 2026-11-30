Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074319;
	b=ERQUJu8W0DAabicSf9Dh59tGwGnE+7WUfOEtPOe5vUD4tl1tt97oDFGbbyN84JjFVbZj
	 GquIWsY9XDXLbOtZcbdU+w8v16uroNIP9ok9AfOuR/5F7Q/VTGuDEFeN6OXfovMwhWy8b
	 K5opBCBMD2XDzy3wRLdRh1R16ZppWmasnie8ajAZ5w0z8qCnp1039BHPQoQXk6FQh1oUu
	 Noh02b9RY8pkWa6c+j0Fy6gqKJAgCdMVegh+IlnmPioInJUiF3wLGIHUgybzQ9icExXGq
	 OuycTo5WWB5pV7XHAjwFKXIMlTvicJFTPWf1QSr57QxjOvfSs4aApanGOFNJEIhnrbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074319;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ni4U9D2h06009w7dBZMvymCu8ZhkN5bVuJQ4k8Xh5b4=;
	b=WjcZuged1bXHYDvV49oZurz6Og8o1MtUPFAAsZQQiGVvRwn94vKgw1KKAhz8eL6QiVOe
	 dGVcg1YdZBjEydiYAjLP4fBuv2wAfWxBZio1Zxyi+88lcCYu8UN5UOfP+DW5N4a21Sx3U
	 ki7iHNvsCz/2bwD6jmhKdbl5TsIKzyGGQBPlBsWAp6jMkRbW0QJ3XUBYeWfXir1KEzDfh
	 b+ZZWI25xCHr5gUJ710+yEvfv2G5A1wLO/RvVhAdulxNe3/VebFN3F37U7OS4u5DqT0NS
	 QleVaw49mxws+SsT1O4RW7fMrPSC+O52121BHbBc4A6MF5zAYsoh08k7+rRJ0vi/Q4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LC/ghAOR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC2B606A325
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 21:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LC/ghAOR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 996421F00929
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 21:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074318;
	bh=Ni4U9D2h06009w7dBZMvymCu8ZhkN5bVuJQ4k8Xh5b4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LC/ghAORHprQnqC9Lp3QlwFQFtQhUBFtGM3AjDm2AOd48/rCni1cDWr0dTCIzxo2U
	 6yX2jSInwQ5+kTCU1lv/+Fd7tOercG96J8nb68JdwQNPVnlOVlNe18IS6bdO9VhH8F
	 IrOBYbUyiAwbCr85vjL7jtXw8Zvuji0vgmgWNXSdcDFycDDX7cDlHtGXSwnYggEiub
	 a1cVEniFQaLPL1i7LMpsbjpgK00iYorjK9fFRDtSi+zC5E05XXz/q9qsjNuGkQ8r7b
	 +tqnU0Hs5CdBwPywt4ZXE98DdmBi+axj2HWX031uRC+4Da+vviNg3Bz6b7AeWr/MJR
	 3MAV/tWPaDDEA==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c31cdbeec9so4737211e87.2
        for <imx@lists.linux.dev>; Mon, 30 Nov 2026 13:31:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF0CQASa2jMmYf6zz/7WHUdZ8vxqFDd33pf4eHpPCCjZpQVlmElFCXDsXeDBSwBaxa7L1g=@lists.linux.dev
X-Gm-Message-State: APuU4Z+TNF+DMVbqgVCan2HYDI4GhVpRXoGO1ue34GGOFBk5O5pL54OP
	aWKcncTXV1bG8fhYrhS077hD1/JmZQKg3AZ3NfiKbnN7unBVOBhIttQYnj31dpKfirB+2NNj16Z
	k045II4psOFNeMwFIje9Z6SGpDJ/OK3U=
X-Received: by 2002:a05:6512:308e:b0:5bf:a2c9:97e7 with SMTP id
 2adb3069b0e04-5c1bc7f3716mr10375384e87.36.1796074317386; Mon, 30 Nov 2026
 13:31:57 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261120-b4-imx937-frdm-scmi-pinctrl-v2-1-911487a14300@oss.nxp.com>
In-Reply-To: <20261120-b4-imx937-frdm-scmi-pinctrl-v2-1-911487a14300@oss.nxp.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:31:45 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Y6i5JrbewYhKbr3B_ey-ZHiShL24X8kDW9UbO8yusHw@mail.gmail.com>
X-Gm-Features: Aa3M54pTbm-AdYOBLsZUBieBQlbPLyS7MhJYVDbQW9uYxscphGz5P135fWvHqig
Message-ID: <CAD++jL=Y6i5JrbewYhKbr3B_ey-ZHiShL24X8kDW9UbO8yusHw@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: imx: Use of_device_id match table for per-SoC data
To: joy.zou@oss.nxp.com
Cc: Peng Fan <peng.fan@nxp.com>, Dong Aisheng <aisheng.dong@nxp.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>, 
	Ye Li <ye.li@nxp.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, NXP S32 Linux Team <s32@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, linux-gpio@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joy Zou <joy.zou@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 11:46=E2=80=AFAM <joy.zou@oss.nxp.com> wrote:

> From: Peng Fan <peng.fan@nxp.com>
>
> Replace the hardcoded of_machine_is_compatible() if-else chain and the
> static string allowlist with a proper of_device_id match table carrying
> per-SoC data via the .data field.
>
> This eliminates the static local variable anti-pattern for daisy_off
> (lazy-initialized, shared across instances) and adopts the idiomatic
> kernel of_machine_get_match_data() APIs.
>
> A new pinctrl_scmi_imx_data struct captures the daisy register offset
> for future extensibility when new SoCs may not use register-offset based
> daisy configuration.
>
> No functional changes.
>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> Signed-off-by: Joy Zou <joy.zou@nxp.com>

Patch applied, thanks Joy/Peng!

Yours,
Linus Walleij
