Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466551;
	b=OB7ZZQ28a2zVotbUPHjYQjSQNZRr2Vzjh1QCUo+3j/w6IwdMa4s653NI38RuBciLbEoJ
	 aclfGlTOQTQ3j2yWHzsEEPRtpQt3F0S/di0dx8++qyMkB5+Q9xsoyVw6Im5uAy3TVwzYK
	 nr/Y8VQRQ90TCm37u1W1endjRY4xZfvamaYHzZhTb9Rh7/tJ/rUGzAmldPoDA02UzMKwN
	 HApzw9lX5I1tLZcM6QoGyb7rQhDawEn9p0GTxN8H7yM5lycETJvytTAR732pkeFFr3q0Q
	 GoGG9wfidZcYx/OhoS4HbfZPbtHuu+pTP7dCsbHwy5HI1D9WOzcc1BIUw85lc10Nwug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wI4srzAJV/fyaxUYwCceGSup65oYB5n1Osq7IrlQSRU=;
	b=G9cNkq8pSdQiDIgJ90Yw404TJl4Y1dhI9JBkyuH/5qMjmz3jsy33KKZrpajgoMXMFV+n
	 srCH3TKdzgw1Snbwci3kQMr0+wApEIDLofPKvGvWmiW1k/dC7fHHZfLT/4GnhCmQ6lfvL
	 ts9wZwJaRhJVjG5xKKEiI9Sz8J+BkdZry9vyUxaNBKs9neBgPCGT4rFMXAAkVXg3s0m4d
	 plFCVouUBTslAaMfNRTqiWG+HKv9aYWV96VHTsYSssqrg1klfBSDaZIa9Ez8ULtyoUU8r
	 7mRMaOWtbfHJi4+R7fnXWc99uQ8SggYFIOYpSvk+8yB1LBNDuCzWe/tRwZiID/8qb6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=llzjrScM;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9035D606A33E
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 00:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9035D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=llzjrScM
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54af6c38092so3083171cf.0
        for <imx@lists.linux.dev>; Wed, 16 Dec 2026 16:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797466549; x=1798071349; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wI4srzAJV/fyaxUYwCceGSup65oYB5n1Osq7IrlQSRU=;
        b=llzjrScMJCSV4VB8kJy7793ok8Cwxnds4xvVgSxx/4EDbkRM5WtAbTw8J8kons9i6O
         XdyL+Xg2Jebte3mUFg8sORh2PodSQ6+GHVi0/0u+WkXLLX/Z1PEAdHdQvSr/quf0lnD4
         j/O8Z/OnV0UNm7AWMY5jGVNScfFpjgn1YQV5ymjSawLXykN/A8kqY4rQhZISuCeFvnER
         BICf66ddNTLhYCdx2HNFsnKa+rLf7SOoVsjYCKKjKTTgPC4sxXeMtpx+vPUohLP3SUF1
         geUGugolULAbnDrtpJy7XmBvPQu5Jv7cw6SNrKVa3/Osmh1re7C8HkB7Ss+0ACuwvhd1
         fg1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466549; x=1798071349;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wI4srzAJV/fyaxUYwCceGSup65oYB5n1Osq7IrlQSRU=;
        b=FuCSjflhAGc/ab6YAXdMSVKWC84G7W2zUMy6Cdz/pnPjr1rhu0XjCxTEctIFzNkxsI
         zZOcMcfWCoBKtqTIVAQnzFXQdRFJGuuzD+lJD4cUM4/6Rx4qxD8sacywDhgGxORm7aKQ
         yTBqQZAMi/OsSI2kqVTePCMrt56KP0naNxpnQxdZZE6U3WEzCi+0buvlIJLjOguztmTQ
         XkhzZxzX0B+qfjNtFi1zS5r/1KxmHnj/FrDybQZjzQizAs7BrcmBJOEI+hYQVwp3JDZP
         70yXQX7JGU4ZTbT2PRgyUWXRgv4bJtG37tx0CYGJrsa+E3omrPiHqgsH6RF33QGQq3Ei
         YnRQ==
X-Forwarded-Encrypted: i=1; AL+hErHJAaxQoQ3ddSXBecQkqQCQv5Ea9d25t4bGlY1I3BkQVAfbCm4jNrt0PFUwDKrjbDmn6K8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHIWVat8xMMtsaStys2Rt5NM4I7I7ib3CprRGBfzaqLJEMzt2v3
	sEg0KQsHNNL54mdzQT6Iy0CMGd05AUxGkotJyQUAfsO0z0zLmfnaZg0bc4QWqkxXEqt/uzZv02E
	LxUOPYs8wIw==
X-Received: from qvrr15.prod.google.com ([2002:a05:6214:c8f:b0:91e:a5c6:343])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622b:309:b0:55e:323d:7828
 with SMTP id d75a77b69052e-5603ff9d1f5mr52629871cf.65.1797466548010; Wed, 16
 Dec 2026 16:15:48 -0800 (PST)
Date: Wed, 16 Dec 2026 19:15:47 -0500
In-Reply-To: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
Message-ID: <willemb.17d233ba165a1@google.com>
Subject: Re: [PATCH net-next] dt-bindings: net: Move nvmem-cells into the
 bindings that use them
From: Willem de Bruijn <willemb@google.com>
To: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, "=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=" <rafal@milecki.pl>, 
	Vladimir Oltean <olteanv@gmail.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, Wei Fang <wei.fang@nxp.com>, 
	Clark Wang <xiaoning.wang@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, Heiko Stuebner <heiko@sntech.de>, 
	Yixun Lan <dlan@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, Inochi Amaoto <inochiama@gmail.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Frank Li <frank.li@nxp.com>, 
	Shenwei Wang <shenwei.wang@nxp.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Maxime Ripard <mripard@kernel.org>, Florian Fainelli <f.fainelli@gmail.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Claudiu Beznea <claudiu.beznea@microchip.com>, 
	Paul Cercueil <paul@crapouillou.net>, Gerhard Engleder <gerhard@engleder-embedded.com>, 
	Po-Yu Chuang <ratbert@faraday-tech.com>, Shawn Guo <shawnguo@kernel.org>, 
	NXP Linux Team <linux-imx@nxp.com>, Marcin Wojtas <marcin.s.wojtas@gmail.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, David Wu <david.wu@rock-chips.com>, 
	Vivian Wang <wangruikang@iscas.ac.cn>, 
	Christophe Roullier <christophe.roullier@foss.st.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Alexey Charkov <alchark@flipper.net>, Michal Gorlas <michal.gorlas@9elements.com>, 
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	linux-mediatek@lists.infradead.org, Joseph Telaak <joseph@telaak.dev>
Content-Type: text/plain; charset="utf-8"

Joseph Telaak via B4 Relay wrote:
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

This needs a device tree binding maintainer ACK.

I see the Suggested-by, but that is not quite the same.
