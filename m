Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669232;
	b=sSdb6NsbhBQApl+0yu3GvqlOyANxULdTO4dSJZCSu8SvpaJHZNycYp++NfdbSPvl6UwG
	 Iu58GV1wHXQ55sZHYUwDWG63h+RZK0HVD9ZeD/lcGy9v+ZpFR0+qkgZ5gwMyXzHgkM4Dl
	 YvUGEXUbB9P1/ewJly2cg7Wn4SPVBduy7Br2W+lBgA275L/vZARFx/mOayXdCnIixVM+w
	 3B65jahbCqraeyIXTITvqy3ISVSENoleN8yP8aMVuCOLNyvsgGSxR6hEdEFf5svhvu2Du
	 X0Djv3aGP9ldVkH7mozOlBbEVqMwT+puGMBbr/iHKVLeYNRx/frVWygnhh9u0g89e0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669232;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UN45o0xyDy34gK10nFO2IwIbJWUF/dN4PxC49v48WD0=;
	b=JJRE13N4Adeyul89k5NjRtedxt6Augsio8glUa2BmpNTaoTxUcNMIiV/ZRMa/LTTKit2
	 WkrT1ZZ7aWTpPAT4ONWo6aufDarWlCxb31ePFEbRssp3I8j4S5e+dAcxmxJ7hPGZTbRYQ
	 eoOGrwAPDzyRj3JlyRc42Zhe/c4A7YOH36e1Z3BVk7B9rM+7jtqTs9dDMyGUY+TXfif7h
	 V36J4sH5wAl/F7Ej688REFgW//AKz4vpzgDEGzoYWjRIxC6bDyQSc7PDdnUCqD04uSlwC
	 vmAsA5MLdppHS6a9jEPaPh1SGRTc/gz2dyKJ3rZoBRTX/hxYnU/eWYcf/nrecPOd5MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2zs7OJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF1F606A32F
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2zs7OJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6822E1F00A13
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669232;
	bh=UN45o0xyDy34gK10nFO2IwIbJWUF/dN4PxC49v48WD0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=a2zs7OJf5YPa54xtnyUL8srcUG102X/93zX3uhQcD8GmSoo8cDbZA2GjICYcUiekS
	 aosClhkQgLqbFeP1vIKzMs2g7/iX5vga0LUUOScq9CuasbTlmWFhsDxT2t+H/13faY
	 dgMKhbnfofNMHYM9JRGOUo3DoePCJzPpRD0lRTO37XvWlvVkk1H7RrwOgX5cYultxK
	 9Fw5B6Ju5pxPQab2bMo4lRjT7Qhq6Qfp2TQDVORbvg5DFRr/sTR26/Prigcu387ZLs
	 1ZkzlytBUSVy1g7OhVwSlmffebqtdYLyQpvJAulo2ZpJOvRPYuvVZbKhW1s2c+bxvS
	 /i1WNtYrFVskQ==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso2660066e87.0
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 10:47:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE6NUpFyGiQA23vjGPyiMOP4FiFuvoEb1OZpgCzo9uZc0CVKrc1GqIYSayW1xk/qOd+aU0=@lists.linux.dev
X-Gm-Message-State: AB4q+uG79KakH+2pNoItlesvDIKYW1yfMn6gZ2BAWAOfbiK+OC7F5g9e
	iYaRXl9+1HfskWvEeUhlGcJSo1xSqZ0HgQVnZp7GtXlA6laAOqoXRQZRCsV+shkGsY2/CAD3WTv
	txJLVNEMf3vt05ocHcRrebJ6RiovpCwQ=
X-Received: by 2002:a05:6512:15a7:b0:5c1:ace3:1313 with SMTP id
 2adb3069b0e04-5c386178643mr3023903e87.29.1796669230819; Mon, 07 Dec 2026
 10:47:10 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local> <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
In-Reply-To: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 7 Dec 2026 19:46:56 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iuT49rHcgb_CqJD2tDJXQMFhJ62gkkWKfcBO-pz9af3Q@mail.gmail.com>
X-Gm-Features: Aa3M54o4LMx7ZrJuf-ZsiKW5PvZHGJDSprci4vb_mOzfdRkc1TnXZ-Qwzfvw7Jc
Message-ID: <CAJZ5v0iuT49rHcgb_CqJD2tDJXQMFhJ62gkkWKfcBO-pz9af3Q@mail.gmail.com>
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock registration
To: johannes.goede@oss.qualcomm.com, Konrad Dybcio <konradybcio@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Taichi Sugaya <sugaya.taichi@socionext.com>, 
	Takao Orito <orito.takao@socionext.com>, =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>, 
	Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Abel Vesa <abelvesa@kernel.org>, 
	Peng Fan <peng.fan@nxp.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Martin Tuma <martin.tuma@digiteqautomotive.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Mengyuan Lou <mengyuanlou@net-swift.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Chanwoo Choi <cw00.choi@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>, linux-acpi@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	linux-media@vger.kernel.org, mfd@lists.linux.dev, netdev@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 7:44=E2=80=AFPM <johannes.goede@oss.qualcomm.com> wr=
ote:
>
> Hi,
>
> On 7-Dec-26 17:48, Andy Shevchenko wrote:
> > On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
> >>
> >> Clock registration functions allow the clocks to be associated with
> >> their provider, e.g. to track their runtime PM state. Pass the nearby
> >> struct device ptr to enable that.
> >
> > ...
> >
> >> static int register_device_clock(struct acpi_device *adev,
> >
> >>      prv_base =3D pdata->mmio_base + dev_desc->prv_offset;
> >>
> >>      if (pdata->fixed_clk_rate) {
> >> -            clk =3D clk_register_fixed_rate(NULL, devname, parent, 0,
> >> +            clk =3D clk_register_fixed_rate(&adev->dev, devname, pare=
nt, 0,
> >>                                            pdata->fixed_clk_rate);
> >>              goto out;
> >
> > I'm not sure about this. I think for pure ACPI device we must have a pl=
atform
> > device as physical representation. ACPI device per se nowadays has to b=
e
> > considered only as a virtual companion. Rafael will correct me, if I'm =
wrong.
>
> I believe you are correct. acpi_device-s really are firmware nodes which =
are
> also a device for mostly historical reasons, but acpi_device-s should not
> be used as parent-devices since they are really firmware nodes only.

Right, thanks!
