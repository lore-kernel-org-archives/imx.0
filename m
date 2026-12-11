Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947602;
	b=Hrkj5gIDIWNSwkyPcXtpiTudnbXaRQtMV1iNgDDskfDEiADy0VxcLtVBIljDyQvopq8i
	 Cl4RcP5qaW25eH+cXsnFlmyPX0JIq9+mx+++PPLX5ClRd54AAwTak+xGL++UZxQhSFFe3
	 gq0orQguMT36EMQfsa5p+aMFVNtwofm/UHVQQcmRNlpMGodfLbePguxclidaOrWQRizQx
	 pvlFVDV5zq9wCIUF9QRlVXnON79ZDd+qg4h/1Vb5q8MqLLo6Z9jISGoh1OhFoo1CuMxOk
	 GiwyrfMWA7VY6NUY3KPOYlqxxMEHGF5XLMMdsbBrHwKblvKs0e9TwsFQYysQ2WxrYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947602;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=bpQILe9SnKJFZ437Txj3iS2YSz/v745+0NNEFCA7xuA=;
	b=VuTajXMkV3mu/uUAOXvb5tholXcKEk+VPlltTWbbM2aKdZ62au9tuVUAnieoKJKQOrIs
	 oc2Heic8sfHvtfZ0I+tZN2gSUJfedTItTqnOxWMKD2FU25FZqyLkr7E6HiFgvFmoA5B6Y
	 +zj0GpToZL0BkdAI+Z88wRncR+O8VIyuPSeFE/PHq+hRN2VOsiCe+jBg3VIOIbNsrvoZE
	 AKPq3QJoPCysNOQJaHOgYsvC3SOGJ53w2eFvyImZvu+Mdv1FjXrYPfHghOItWkU7onQZt
	 hQMqzRrd7C4ma/xLu1nY4UivgnSfxoJpBT/KSp//jYR9SmAQHeOHwalh69SNNNw395g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=llx4ToOM;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDD2606A325
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 00:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBDD2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=llx4ToOM
Received: from L30177.local (unknown [IPv6:2a01:e0a:ac2:22b0:f051:2d02:32e9:bf9a])
	(Authenticated sender: vjardin@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id 2B665780316;
	Fri, 11 Dec 2026 01:06:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796947593;
	bh=FF0n7r8Oon+Fd1cmEgypQjSMFsLa7xVggULRc/eb6vc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=llx4ToOMzDJPzx2D/CW7BHrVboKgVhHB3KGogs5qZzyJIG1IclQgWwSePq8s2sXct
	 dUnwF3gZRIgoPKtTJUQKBS27iooGnNPBEhqP9rB7mIdX9EIrKC0Tza2QG8pgxJt+PW
	 4lJQXodgSpfryovBSskjzWoiDEJmOKO9ieTe1hmyXwmVVERohtIllx8x2542sBXER6
	 buPsWRAssDdjDxDJvDP3WcLI2Ju0bm8Kz5TbkLB9LrmYUJCshwMhMe8N75ImO1/MwR
	 Dx/7QXjN2P7ij3549j9U5brOL0gUJR2RgNgPUl1kaDDnMcBsH6xZ1Yaz/AFpJzMZgq
	 RHgzEgOqXdJEA==
Date: Fri, 11 Dec 2026 01:06:14 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>
Subject: Re: [PATCH v6 3/5] soc: fsl: guts: add the RCW override of the pad
 muxes
Message-ID: <axs-duckfxF24kCO@L30177.local>
References: <20261115-for-upstream-lx2160a-rcw-pinmux-v1-v6-0-fbdce4565a5c@free.fr>
 <20261115-for-upstream-lx2160a-rcw-pinmux-v1-v6-3-fbdce4565a5c@free.fr>
 <avs4l1otw6ACW5P4@SMW015318>
 <avs9fmJqYShOIPMK@l3017729.home>
 <CAD++jLnF07h3Ng5O=xcgKhTEkV9ij2ptzktAfi2Kt45smdEjpw@mail.gmail.com>
 <awebHKtul2FHepc7@SMW015318>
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
In-Reply-To: <awebHKtul2FHepc7@SMW015318>

Hi Frank,

On Wed, Nov 25, 2026 at 08:36:12PM -0600, Frank Li wrote:
> Patch 1..4 through pinctrl, after that, I can pickup 5.

Linus Walleij applied patches 1 to 4 to the pinctrl tree for v7.5:
  https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git/log/?h=devel&qt=author&q=Vincent

The two DTS patches are also rebased on imx/dt64 as a v9,
can you pick them up ?
  https://lore.kernel.org/all/20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-0-9a25ae5b2aa0@free.fr/

Thank you,
  Vincent
