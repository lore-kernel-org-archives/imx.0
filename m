Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932911;
	b=x6vdS667lHCCQzOyr4eBbAQSryIFLsazeu0YbDmO/NoZokCEOwkl3KtQjNbHbaJ/H9us
	 u+xAnk7G+5g2oR1FVXrEgx5UasBVE4Wxk6cbn+osG48imBVNCisoUPtQUMo452UNgGYMn
	 fJy161g+ezCNk0xjzxX0NYAcfm8dR4BcxaN0aBsJU2zDbq8sJXfP5tbJyNqKf3n2SY1g5
	 cQfLjSDCVQbDBngvDb6ndkUB4pU6Yg1DS5MZoXklnryM+rP6+8bSpmzx5xr9gezVGPGyW
	 vrIprMI8pvFiN5gPxEdFhaSC9mbZP6+ydLn3IF8oSYJsY+fUtWmFjs5x1NNxtq7taOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932911;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FAxcfHReFvOzp+tx3ge8d4i+knA2I7OGOYoTCGGNtDs=;
	b=qLQ/lYPXWXk2gxiCReAI5i88jhnSeumQQzGeT7kiaqMB0L1n2XslAH6UvBwCnKiCWHIe
	 X7DCkt5K6Jx54otf5+qwtPlSKXwN6We917ePfmONKK7DrmXdk2/T7SI9K0q2jqQuC6N2x
	 kcRAwpZvQ2WnVAGc/JPRPSNcaSTh3Lf4J6drE+mjSrYQeellzZD9ow9oYgt3YafR4uWnL
	 bhsi1RUPsVVnq6bkxo+FYfOtio8BazzjQ89Xuw62h6YSxyHCfSwirieBZviOcTv7luuQF
	 zE0QXk990Sa2YkyhjMBAy5dfXwv6Pe4CRjX8aDQiRR0DlQGAfe6VVd5ADLowrqPPAwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNV8MOKd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03CD606A31A;
	Tue, 22 Dec 2026 09:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNV8MOKd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECE401F000D9;
	Tue, 22 Dec 2026 09:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932910;
	bh=FAxcfHReFvOzp+tx3ge8d4i+knA2I7OGOYoTCGGNtDs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BNV8MOKdpdTmJAq1uZDQeScYJj0LVBfRgEWuHcpAb+87EKpO7POf9nFOeKSyTJ6ys
	 KeOhCW5HNDfoeNjTaMAu6q6c2+eALyTKWYjNdygOUtXEEK92TibnZJ9O6nEUUKwN0Z
	 QE9BflX2bE6fbWesCow7Zt+B4mPm8xB9PhodREAzKv8FVI74d6p2WLSlyU3xhE7Rxw
	 ULNTalSUc6rePOJ+0GTQMXsj1AEYG5xQ7uw47/nQmW9Iox6wL0IhGcr/4OJWRZikdN
	 S64wL717wGkWV4zm6Tv3fZ+vrNS4n1CSrtwPRJ7zCX678+z3rGyfmdMkU4PvppQHqA
	 QLkoD0JIUBmXg==
Date: Tue, 22 Dec 2026 10:48:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Willem de Bruijn <willemb@google.com>
Cc: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, =?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Vladimir Oltean <olteanv@gmail.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, 
	Wei Fang <wei.fang@nxp.com>, Clark Wang <xiaoning.wang@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Heiko Stuebner <heiko@sntech.de>, Yixun Lan <dlan@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
	Inochi Amaoto <inochiama@gmail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Maxime Ripard <mripard@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Claudiu Beznea <claudiu.beznea@microchip.com>, Paul Cercueil <paul@crapouillou.net>, 
	Gerhard Engleder <gerhard@engleder-embedded.com>, Po-Yu Chuang <ratbert@faraday-tech.com>, 
	Shawn Guo <shawnguo@kernel.org>, NXP Linux Team <linux-imx@nxp.com>, 
	Marcin Wojtas <marcin.s.wojtas@gmail.com>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Felix Fietkau <nbd@nbd.name>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	David Wu <david.wu@rock-chips.com>, Vivian Wang <wangruikang@iscas.ac.cn>, 
	Christophe Roullier <christophe.roullier@foss.st.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Alexey Charkov <alchark@flipper.net>, Michal Gorlas <michal.gorlas@9elements.com>, 
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-amlogic@lists.infradead.org, imx@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-mediatek@lists.infradead.org, 
	Joseph Telaak <joseph@telaak.dev>
Subject: Re: [PATCH net-next] dt-bindings: net: Move nvmem-cells into the
 bindings that use them
Message-ID: <20261222-enigmatic-blond-vole-19f7cb@quoll>
References: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
 <willemb.17d233ba165a1@google.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <willemb.17d233ba165a1@google.com>

On Wed, Dec 16, 2026 at 07:15:47PM -0500, Willem de Bruijn wrote:
> Joseph Telaak via B4 Relay wrote:
> > From: Joseph Telaak <joseph@telaak.dev>
> > 
> > ethernet-controller.yaml defines nvmem-cells and nvmem-cell-names for a
> > single mac-address cell, and every Ethernet binding includes it. A
> > device with a cell of its own, such as the factory calibration of the
> > RGMII delay lines on the Siflower SF19A2890 GMAC, cannot add it: the
> > common schema rejects any other name, and loosening it would let every
> > binding that does not narrow the properties accept any cell.
> > 
> > Define the properties in each binding that uses them, and drop them
> > from the common schema. Those are the 16 bindings with nodes that take
> > their MAC address from nvmem, in net-next or queued in linux-next,
> > ethernet-switch-port.yaml for the switch ports that do, and four
> > bindings that listed the properties as "true", leaving the constraint
> > to the common schema. Each allows the single mac-address cell, as
> > before. The users were found by running dtbs_check on both trees, on
> > arm, arm64, mips and riscv, the only architectures whose device trees
> > use nvmem cells, without the properties in the common schema.
> > 
> > A binding that does not list the properties no longer allows them, so a
> > board can take its MAC address from nvmem only where its controller's
> > binding does.
> > 
> > Suggested-by: Rob Herring <robh@kernel.org>
> > Link: https://lore.kernel.org/r/20261208160129.GA411475-robh@kernel.org
> > Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> 
> This needs a device tree binding maintainer ACK.
> 
> I see the Suggested-by, but that is not quite the same.

With a bit of delay, I provided now one. I guess it will wait for end of
merge window anyway.


Best regards,
Krzysztof

