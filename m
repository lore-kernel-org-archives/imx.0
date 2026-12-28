Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486680;
	b=iNYfyUmG0vEms8u86I0by/sebqexuYo0jrXC0Qebjryi33ycwrE2AcPioXTxcBgD79qU
	 jz4pFhPECLC6YzA4etxm9+aDqX/a9qsyP21h7ZhlHsuzPyKK+Vcgyz5AP9jiHTwKTUDuX
	 E+8ydLf09YeykQ4rEBT1odWelzSm2aJSa20a7sID9fI8hKXOO7HqXWvqLsPjwnvUqCWpc
	 9NQts9HWiFb20JtkyH9mzSkyHAwrE77DpK7w0rC/lYq3dx7qdVKmCrL+HwfO2codbZ4sZ
	 4fKJGzMSQXJjUrLo3dn8D6bBL3zZpxEvyQkjbAEwdqVdLwwCDu20ZD9P+EY4XkNnEbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486680;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AyK2WyFaaiQpPpamxZLGPKml+fjDJJO+pGISBAFNLCo=;
	b=IJpmKHbkmKBAtExgjQER3Aso/vEzLxD/ST1IGZ3jVbWeT7P6uU4eLpYM5y9WZFK7EwhF
	 6ObrDDLWB/QA3g9zqST4RlZhzSQm9vxp+oI4Zub4cgSkXf56VLETloeDbxlBqONgx6fdh
	 mfo0mbUqciqrTFdRhznh1gJ6uk5XUGxjYid5fS5jCAbJWePzbPqAsQdzSoIT4V/uEQ0Ys
	 I6r4oyko4qa2OdFjrpi9ExQ6Ui96JNim1ei9xn8a7KIUn9zQQIDd4c1qeRD13iZO5XS0f
	 EpVVe8oRs1I4Xl/XgbW7Jhzxw1TaVr7TXCJIYow8NS8hM9corsc04kIQwFxIa+tl3hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=WhKPP2z8;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C66606A684
	for <imx@lists.linux.dev>; Mon, 28 Dec 2026 19:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C66606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=WhKPP2z8
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xiGXd-00000005RhE-2kiA
	for imx@lists.linux.dev;
	Mon, 28 Dec 2026 20:37:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=AyK2WyFaaiQpPpamxZLGPKml+fjDJJO+pGISBAFNLCo=; t=1798486677; x=1799696277; 
	b=WhKPP2z8GZ2g7XTDacoSAutvC5hs8mJ6SavELMUtyoiWupGSwtLosyh+w65IqZdW6QfYTcopJgv
	GW5G9IpfLY521fcNdYfG5MhniQcOFfaquCZq2R1fgSunLlfFCucqYrRlgbCGc+QQAPocz2VdADx9t
	pVgzXVL41thuhab/Gckfaqzrh7/IIwW7PgkXyB+487lVLFg8OVtlBcx7teEJJ9B2vXOHHDOUNS+JD
	zBo8OBgUNoGvGQBFrtuYD2/g3E3mrEejdeYHUo60oGD1qpbdiDSFKIcf1+ZxasFrRnhy1uiy9Ei8V
	yO7L0VTEtEd/cXvGe1DH/mbcWIAY/xi7LmSw==;
Date: Mon, 28 Dec 2026 20:36:29 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Luka Panio <lukapanio@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, Jingoo
 Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, Griffin
 Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Helge
 Deller <deller@gmx.de>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
 <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>,
 junjie.cao@linux.dev, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261228203629.32880cc8@kemnade.info>
In-Reply-To: <20261228173355.56119-1-lukapanio@gmail.com>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
	<20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
	<179681574315.43862.5332645907446183833@kernel.org>
	<20261216153239.4107a2ef@kemnade.info>
	<20261228173355.56119-1-lukapanio@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 18:33:55 +0100
Luka Panio <lukapanio@gmail.com> wrote:

> On Wed, 16 Dec 2026 15:32:39 +0100, Andreas Kemnade wrote:
> > hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
> > end mess up with the parallel submission of two drivers for the same chip?
> >
> > In general before doing anything else, do your review comments indicate that
> > you are fine with having two separate drivers for AW99703/6? Looking at the
> > diffstat for adding AW99703 support to the AW99706 deos not look like much
> > similarity.  
> 
> Some context for Lee, since the two series were never linked on this
> thread: I posted a separate AW99703 driver in October [1], and Daniel

And you are replying on a separate AW99703 driver, I wrote in parallel.

I have put /* backlight aw99703 at 0x36 */
in the dts hoping that that will help me get notified if someone submits
a driver. But no tool picks up that.

> asked for it to be folded into aw99706 instead [2]. The result is v2 of
> "backlight: aw99706: Add Awinic AW99703 support" [3], which Andreas
> tested on the Kobo Clara 2e and gave his Tested-by for. Both series add
> the same compatible and the same awinic,aw99703.yaml.
> 
> Andreas is right that the register maps indeed have little in common, which is
> why most of the AW99703 part is per-chip data. What the two chips share
> is the rest: probe, HWEN and supply handling, DT parsing, the brightness
> write and the enable logic, and the fixes that go with them (the chip ID
> read before HWEN, the initial state fix Andreas sent).
> 
One bit to enable, two brightness registers (with a different bit count on both
chips), one gpio to enable, probably a lot of chips share that.

> Lee, Daniel: please tell which way  you want it, and Andreas and I will settle on one series.
> 
Yes, in the end it is you doing big part of the maintenance work there... 

Regards,
Andreas
