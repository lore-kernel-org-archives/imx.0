Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969607;
	b=WMdIGtT8QHm0PvIwRnxU7eUlI1QifR9hi4FXDDaXVvqb3MfVzuRLecXNseSgc/7ybcb4
	 sDzfnsOJ36YtfFkHD+MrOb+AzmYF0WxTUaXN47BhUZ1FVlPs4qf+nySgPTsJNX24e+9Bj
	 VIKKFQ3gWTUJIPObyAHcBL+QtTz2pcfFOVjwhgG2woS0xZG9Tp3LhQrpNAhHxA7U9Gv6M
	 QZsscGFOrbbNK5drjOmMNvn1kL/YtmyblUIuLzI2CKpnpVfzXGu82ctP4fYoACbDEaa3G
	 qDIceQcSz4XytUb3YumKaDjdavjCOEZnFsmNKwcrZ+CucFrWpm6ShJs7i9Z0RCATV3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7LpK0giJY76PPEr6A4s/Tec3Ua6PtNXfDvfZGhbIrlQ=;
	b=Cg/ELwS0mJevaIUC+Ri2LcyPsfJAMaajS/hqmbBhuTdPgMQg5fwHCm8DanthylaKrHue
	 vrEZX8MwmMqv3P8dKA8umpsH0H0WtbXb7ta2MfDuQT6ZfkMKNn8rVUL9IW/I6HvZ5T6Vb
	 QSZWtbsbzk4dwPgqj4/BtQ2V+2OR2lR3WvjCaDrh5PVpOdu2QMXlj/oUD/XYkrk0kuUw+
	 gnDtjA/UkwN7nNY3W7pnTZNNhYrlEDGJKlFVJWUPeSzC6cWKtHoz29A4JKOpi45+vKDLf
	 3gNeNgh8uS6NLN2fuTjBKC7FDj8nvwMhyRELuhwOPUnr7oBZp2oxD+IyoegPZFCFs2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ku360Qkj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717E5606A33D;
	Tue, 22 Dec 2026 20:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ku360Qkj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 398961F000DD;
	Tue, 22 Dec 2026 20:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969607;
	bh=7LpK0giJY76PPEr6A4s/Tec3Ua6PtNXfDvfZGhbIrlQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ku360QkjSi4O4nW/BjCc1rCHjK1ZaRiepMHyKYn6PKaMds/2ZKRBjShtWZEtjGJU8
	 IAwpGqbGE4ukH+IKnKR+mI828yD9wzfVMFmrvVV11F18GU19E3GqekZcNu7NNFnWvO
	 G0nBCuUsihi65sqXau2HlZUqH2Bt71xcV0Gt/H6S9CIGunL1/ALvp9ScMCvabwnlYZ
	 1fS8FBgWW2jFuiprdya9HUdGSyKqvPQ/qIOsdheZzY1ZkZZuo7tRw42VIFsHeUVu+g
	 ayGQDLKxrt+hic8WuuiwCgj5mh+6e2JNSQ6BXepCR8BrYkY/5JmhUH2qVYTphLH45s
	 zTJCLql8euEeA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 263C5380823D;
	Tue, 22 Dec 2026 20:00:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next] dt-bindings: net: Move nvmem-cells into the
 bindings that use them
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179796960576.1176163.3628500829197101805.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 20:00:05 +0000
References: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
In-Reply-To: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
To: Joseph Telaak <joseph@telaak.dev>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org, neil.armstrong@linaro.org, khilman@baylibre.com,
 rafal@milecki.pl, olteanv@gmail.com, claudiu.manoil@nxp.com,
 wei.fang@nxp.com, xiaoning.wang@nxp.com, s.hauer@pengutronix.de,
 mohd.anwar@oss.qualcomm.com, heiko@sntech.de, dlan@kernel.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 parthiban.veerasooran@microchip.com, inochiama@gmail.com,
 jbrunet@baylibre.com, martin.blumenstingl@googlemail.com,
 bcm-kernel-feedback-list@broadcom.com, frank.li@nxp.com,
 shenwei.wang@nxp.com, kernel@pengutronix.de, festevam@gmail.com,
 troy.mitchell@linux.spacemit.com, mripard@kernel.org, f.fainelli@gmail.com,
 nicolas.ferre@microchip.com, claudiu.beznea@microchip.com,
 paul@crapouillou.net, gerhard@engleder-embedded.com,
 ratbert@faraday-tech.com, shawnguo@kernel.org, linux-imx@nxp.com,
 marcin.s.wojtas@gmail.com, lorenzo@kernel.org, nbd@nbd.name,
 o.rempel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 david.wu@rock-chips.com, wangruikang@iscas.ac.cn,
 christophe.roullier@foss.st.com, wahrenst@gmx.net, alchark@flipper.net,
 michal.gorlas@9elements.com, marcello.bauer@9elements.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-amlogic@lists.infradead.org,
 imx@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-mediatek@lists.infradead.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 08 Dec 2026 22:47:17 -0500 you wrote:
> From: Joseph Telaak <joseph@telaak.dev>
> 
> ethernet-controller.yaml defines nvmem-cells and nvmem-cell-names for a
> single mac-address cell, and every Ethernet binding includes it. A
> device with a cell of its own, such as the factory calibration of the
> RGMII delay lines on the Siflower SF19A2890 GMAC, cannot add it: the
> common schema rejects any other name, and loosening it would let every
> binding that does not narrow the properties accept any cell.
> 
> [...]

Here is the summary with links:
  - [net-next] dt-bindings: net: Move nvmem-cells into the bindings that use them
    https://git.kernel.org/netdev/net/c/ac2d0345734b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


