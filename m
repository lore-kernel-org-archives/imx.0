Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932919;
	b=414PVySUIIwLgspjnK3ARPiUXwFvJozULlFHpnqqkMLY55XxEvkb2Y7gMndDgdnUMazU
	 /k7CDgtMSbR5OBnB1hPxOidYw9XUH27lVOokv6u2flxnQLDBQgBKBcef1csN4/CpJwkif
	 yWHfbA8nNqXLBUaL+8ik+UypOXGOVe9BhqjqEWMDD2iSXNdpCyYx89eqNhI648vAoULUZ
	 vLIEXkwwvD1wyjO1xL9J/kqjhb5lidNtgQ+ktGg9soVvQdEVRu3NZ7bFYTuLBI/Wg35bz
	 vRQuhO0L7xYQxFdinkM89WgFCm+xK+HWd6e/NJ2GsLWYixY7Ku19gBgX06rb5zQI5wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932919;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=27dqUFB1VQMCh+qt2iluFGGB66tdtEF+EDi+0NpeOYY=;
	b=FzmkGcIrMVUsOETEObrH5wlzBbldKoQj0bG2RG2We2QUGovQ15nFYwDACo8eGpdYRJQg
	 hx+RS/YJGeUP1msRC147Ldvg/Jr6sX+WlT/y74zVYadc8YzbifUZomEvEc2mbmw5Oqv5Z
	 wes2G3RDrhufkDO7Yq/5CQU35w1+JsQ4rmc76bc1gFrEf7kniAH7ru3jYir5fGCndcNfm
	 aS0lBGLUwqMdEEV1Dyj7oeRWspQifwbSuwLcJPBbhV0payVRco6h1bW2sJaGGw2X3eCKm
	 X/ea/YpIsOpoKOlERrZJVANb1uYueo+gy91DnNQt4MVyU6HhCxNUv0U3yyhE1/vOEuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JD0Vrevh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DA0606A689;
	Tue, 22 Dec 2026 09:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JD0Vrevh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9702C1F000D9;
	Tue, 22 Dec 2026 09:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932919;
	bh=27dqUFB1VQMCh+qt2iluFGGB66tdtEF+EDi+0NpeOYY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JD0VrevhuI80oNjmKFcDSYzDIoAb2MFwT6jIvdi4CQAi5QFDFGKGuDKkqAXdNQ3w+
	 gztRh8NWuwlSdMjqMILWxoJmPOlywEo+x7IzkospHapNxGX2s91AVrIqhMMEtSe+bb
	 jzf9802RHOj8C/CowVdFFXquQe5j9pV+1RWW6oUW6j4bC+HkkD6d3qC8C0WzP6OMVO
	 tVOKIh4mDaP//m32pkBUU4HmPCj5cIOr2fiUwASZKhFzu4pOWtkZ2JGxz1yl3KU9FK
	 Sx+b9BdBc6xZujreLpqPZqQGSscAZ293nKhSLCzFd1SAtO4VdqllQghNo9FE4ADDbP
	 g71GBgq+gcHYQ==
Date: Tue, 22 Dec 2026 10:48:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Joseph Telaak <joseph@telaak.dev>
Cc: =?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
	Shawn Guo <shawnguo@kernel.org>, Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Paul Cercueil <paul@crapouillou.net>, Yixun Lan <dlan@kernel.org>, 
	Marcin Wojtas <marcin.s.wojtas@gmail.com>, Felix Fietkau <nbd@nbd.name>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Kevin Hilman <khilman@baylibre.com>, 
	Fabio Estevam <festevam@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	Christophe Roullier <christophe.roullier@foss.st.com>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Claudiu Beznea <claudiu.beznea@microchip.com>, Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
	linux-kernel@vger.kernel.org, Oleksij Rempel <o.rempel@pengutronix.de>, 
	linux-arm-kernel@lists.infradead.org, Sascha Hauer <s.hauer@pengutronix.de>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-rockchip@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, Florian Fainelli <f.fainelli@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Wei Fang <wei.fang@nxp.com>, Paolo Abeni <pabeni@redhat.com>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Eric Dumazet <edumazet@kernel.org>, 
	Alexey Charkov <alchark@flipper.net>, linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Maxime Ripard <mripard@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org, 
	Michal Gorlas <michal.gorlas@9elements.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	linux-riscv@lists.infradead.org, Stefan Wahren <wahrenst@gmx.net>, 
	Heiko Stuebner <heiko@sntech.de>, Frank Li <frank.li@nxp.com>, NXP Linux Team <linux-imx@nxp.com>, 
	Conor Dooley <conor+dt@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, spacemit@lists.linux.dev, 
	imx@lists.linux.dev, Vladimir Oltean <olteanv@gmail.com>, 
	Clark Wang <xiaoning.wang@nxp.com>, linux-sunxi@lists.linux.dev, 
	Vivian Wang <wangruikang@iscas.ac.cn>, David Wu <david.wu@rock-chips.com>, 
	linux-mediatek@lists.infradead.org, Inochi Amaoto <inochiama@gmail.com>, 
	Claudiu Manoil <claudiu.manoil@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, 
	Gerhard Engleder <gerhard@engleder-embedded.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Po-Yu Chuang <ratbert@faraday-tech.com>
Subject: Re: [PATCH net-next] dt-bindings: net: Move nvmem-cells into the
 bindings that use them
Message-ID: <20261222-benevolent-jellyfish-from-ganymede-fb6e0e@quoll>
References: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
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
In-Reply-To: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>


On Tue, 08 Dec 2026 22:47:17 -0500, Joseph Telaak wrote:
> ethernet-controller.yaml defines nvmem-cells and nvmem-cell-names for a
> single mac-address cell, and every Ethernet binding includes it. A
> device with a cell of its own, such as the factory calibration of the
> RGMII delay lines on the Siflower SF19A2890 GMAC, cannot add it: the
> common schema rejects any other name, and loosening it would let every
> binding that does not narrow the properties accept any cell.
> 
> Define the properties in each binding that uses them, and drop them
> from the common schema. Those are the 16 bindings with nodes that take
> their MAC address from nvmem, in net-next or queued in linux-next,
> ethernet-switch-port.yaml for the switch ports that do, and four
> bindings that listed the properties as "true", leaving the constraint
> to the common schema. Each allows the single mac-address cell, as
> before. The users were found by running dtbs_check on both trees, on
> arm, arm64, mips and riscv, the only architectures whose device trees
> use nvmem cells, without the properties in the common schema.
> 
> A binding that does not list the properties no longer allows them, so a
> board can take its MAC address from nvmem only where its controller's
> binding does.
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




