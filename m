Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799718;
	b=1GF4heaXTvf7hyUUxVA+wyC1eFLX236MPlvL7kzcrpNERSMz41EL7J0ZYwbmXeMLGd6D
	 5Vr5Amb7ZLbzFmmhxMZ/9el2aGI1j2aDnSB90oBrn1QlQQ6Rwv4mTH7jC98qFrxH2eCEx
	 nz6BCa022k3Q2OY+mL0lI+32pl1bKi/Nj9MRGqhk6WOQ5303nGUcei8tvBbsCmat+nsoH
	 1o8Fx005NJ+XfmuN1hNZd5ysCyyUAlZ4Grm6q4DZMwRTTBDHhlYCz9QuoCVtw6sdSYUa3
	 O9iQIBKDSOb+9iV/MbxyZDaowcBnZHSQ/ONlNZGimpARwc0OiV7seMLg3702XN7tlig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799718;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=nTHO0KbOGzethN8TYF9cKxlJMyXafk5kJ6JBKYLkUj8=;
	b=P3AVt0OHwLnB6TUxotxubPH8pdgYWJ9i0g+V+oTCP35B80oxMbuE4gkVS+R4yVsPftlM
	 f1Y5R7lJ4c1fO9q4uUdB+unAeevmLvKKSsNt4RoxOAHTlouEMy1a2oDhKP37Rk8LilSjZ
	 wuPFYeLmkSHO7HG417ZljWdU7cDe6ynd6oCe6AQt5QsX5eTzMgtxC7l642WRN8sR5EuNE
	 xFGu9YgF3RT2VJiinCSSPpo/VdoTdMLuzt7sN6/KeSpin/sYlL1PJq8JYd5cGgKCvYC/R
	 39zgQUfw+dnFEdhLHGy7oHN6CyIPQEqxAPR+hySWYblysRkyzth0BdVSgILsRStu3Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E60606A31D;
	Wed,  9 Dec 2026 07:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E60606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from [192.168.0.103] (unknown [123.116.51.226])
	by APP-03 (Coremail) with SMTP id rQCowACnt5i2_BhrZd+tAg--.19238S2;
	Wed, 09 Dec 2026 15:01:11 +0800 (CST)
Message-ID: <b1f1fdbe-515a-444f-8278-e9153dcdf987@iscas.ac.cn>
Date: Wed, 9 Dec 2026 15:01:10 +0800
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] dt-bindings: net: Move nvmem-cells into the
 bindings that use them
To: joseph@telaak.dev, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, Vladimir Oltean <olteanv@gmail.com>,
 Claudiu Manoil <claudiu.manoil@nxp.com>, Wei Fang <wei.fang@nxp.com>,
 Clark Wang <xiaoning.wang@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Heiko Stuebner <heiko@sntech.de>, Yixun Lan <dlan@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
 Inochi Amaoto <inochiama@gmail.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Frank Li <frank.li@nxp.com>,
 Shenwei Wang <shenwei.wang@nxp.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Maxime Ripard <mripard@kernel.org>, Florian Fainelli <f.fainelli@gmail.com>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Claudiu Beznea <claudiu.beznea@microchip.com>,
 Paul Cercueil <paul@crapouillou.net>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 Po-Yu Chuang <ratbert@faraday-tech.com>, Shawn Guo <shawnguo@kernel.org>,
 NXP Linux Team <linux-imx@nxp.com>, Marcin Wojtas
 <marcin.s.wojtas@gmail.com>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Felix Fietkau <nbd@nbd.name>, Oleksij Rempel <o.rempel@pengutronix.de>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, David Wu <david.wu@rock-chips.com>,
 Christophe Roullier <christophe.roullier@foss.st.com>,
 Stefan Wahren <wahrenst@gmx.net>, Alexey Charkov <alchark@flipper.net>,
 Michal Gorlas <michal.gorlas@9elements.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-amlogic@lists.infradead.org,
 imx@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-mediatek@lists.infradead.org
References: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
Content-Language: en-US
From: Vivian Wang <wangruikang@iscas.ac.cn>
In-Reply-To: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:rQCowACnt5i2_BhrZd+tAg--.19238S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJF47ur1kZrykXr13GrW8Xrb_yoW7Jr1fpF
	WfCF1ftr1ktr1xW39aqw48CrnxXrnYya1UKFn2v347KFs8GFySqr4a9rn8XF1UCw48Wayj
	qF4j9F1rKFyDA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvEb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_ZF0_GFyUMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r
	1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CE
	b7AF67AKxVWrXVW8Jr1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42
	IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI
	42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWI
	evJa73UjIFyTuYvjxUyPr4UUUUU
X-CM-SenderInfo: pzdqw2pxlnt03j6l2u1dvotugofq/

On 12/9/26 11:47, Joseph Telaak via B4 Relay wrote:
> From: Joseph Telaak <joseph@telaak.dev>
>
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
>
> Suggested-by: Rob Herring <robh@kernel.org>
> Link: https://lore.kernel.org/r/20261208160129.GA411475-robh@kernel.org
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---
> Rob suggested this on the Siflower SF19A2890 GMAC series [1], whose
> binding needs a second nvmem cell for the factory calibration of its
> RGMII delay lines. That series will be based on this patch.
>
> With this patch, dtbs_check with CONFIG_OF_ALL_DTBS on arm, arm64, mips
> and riscv, and dt_binding_check, report nothing new on net-next or on
> next-20261208. One warning goes away: the dm9000 node of ingenic/ci20,
> whose name fails ethernet-controller.yaml, no longer also reports its
> nvmem cells as unevaluated.
>
> Two of the bindings have users only in linux-next so far:
> microchip,lan8650 (imx93-charge-control-y, from the i.MX tree) and
> spacemit,k3-dwmac (the K3 CoM260 boards, from the SpacemiT tree).
>
> Two series in review also use these properties. Alexey Charkov's [2]
> adds a "unique-id" name to the common definition; with this patch, the
> bindings of the controllers that use it would list that name instead.
> Michal Gorlas's HPE GXP UMAC binding [3] uses a mac-address cell in its
> example, so it would list the properties itself. Whichever lands second
> needs the change, and I can rebase on either.
>
> [1] https://lore.kernel.org/r/20261201-sf19a2890-gmac-v2-1-8d2c513db496@telaak.dev
> [2] https://lore.kernel.org/r/20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net
> [3] https://lore.kernel.org/r/20261205-umac-v1-3-0796aa6e51c7@9elements.com
> ---
>  .../devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml        | 6 ++++++
>  Documentation/devicetree/bindings/net/amlogic,meson-dwmac.yaml    | 6 ++++++
>  Documentation/devicetree/bindings/net/brcm,amac.yaml              | 6 ++++++
>  Documentation/devicetree/bindings/net/brcm,bcm4908-enet.yaml      | 6 ++++++
>  Documentation/devicetree/bindings/net/cdns,macb.yaml              | 6 ++++++
>  Documentation/devicetree/bindings/net/davicom,dm9000.yaml         | 6 ++++++
>  Documentation/devicetree/bindings/net/engleder,tsnep.yaml         | 6 ++++--
>  Documentation/devicetree/bindings/net/ethernet-controller.yaml    | 8 --------
>  Documentation/devicetree/bindings/net/ethernet-switch-port.yaml   | 6 ++++++
>  Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml      | 6 ++++++
>  Documentation/devicetree/bindings/net/fsl,enetc.yaml              | 6 ++++++
>  Documentation/devicetree/bindings/net/fsl,fec.yaml                | 6 ++++--
>  .../devicetree/bindings/net/marvell,armada-370-neta.yaml          | 6 ++++++
>  Documentation/devicetree/bindings/net/mediatek,net.yaml           | 6 ++++++
>  Documentation/devicetree/bindings/net/microchip,lan8650.yaml      | 6 ++++++
>  Documentation/devicetree/bindings/net/microchip,lan95xx.yaml      | 6 ++++--
>  Documentation/devicetree/bindings/net/nxp,dwmac-imx.yaml          | 6 ++++--
>  Documentation/devicetree/bindings/net/qcom,ethqos.yaml            | 6 ++++++
>  Documentation/devicetree/bindings/net/rockchip-dwmac.yaml         | 6 ++++++
>  Documentation/devicetree/bindings/net/spacemit,k1-emac.yaml       | 6 ++++++
>  Documentation/devicetree/bindings/net/spacemit,k3-dwmac.yaml      | 6 ++++++
>  Documentation/devicetree/bindings/net/stm32-dwmac.yaml            | 6 ++++++
>  22 files changed, 118 insertions(+), 16 deletions(-)

Acked-by: Vivian Wang <wangruikang@iscas.ac.cn> # spacemit,k1-emac

