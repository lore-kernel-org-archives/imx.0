Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796328594;
	b=GEQ6s8CG5W5j4daO91eC+NZPEdQKUCFawDcddGaBt4PxSsC6+bDuByN21GPlNcMTWjIj
	 HJ3MLomA3U1Dus9zrehsi242TR9Uq1s4wiumtEdMo9UnicHsr6Bu9J2JkSTYbTvY9Ztug
	 8sApuDoD9PcUVere9AYi9kldya1iszRv8aM2A6natmQ/Z6tutWzgK3ItOTc33xnGEbGQO
	 Z41H9PUIqFMba/3vd8kG5Q7eFSl3EoeMco38MtAZNpXBMgiZIBTx3V46ah3HStBQ1iaQO
	 dBXYMOex9yHPDXP9CvwCNeJCyjkbHKWdhh8DfOu6D0zDUSI7n2W6vy5Y3+a7bHhLOTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
	b=LbssBxa+ex3OzHDsbHrc7nzXfGPGtO+riy49sok2/Vm6w5uGiNfSKqXuQ70zJRSkrqCE
	 C9TnKA8xIYQmxmN8qQ+9XkZGeQmqJG8u1clP4Nq9l+bNYJKqjsLqiofLm0P5yCmNt56AU
	 QMvu2TzY7fz+y/CrZ9VNkCpeVopBfN91M1yB0f5YWkPPQDgUrzDq8yhoELXeIl2fdOaA5
	 aolJqx6trc85KOZwmRxvjxt8hePYaPsK4eMyv40GOER2Uj+bbHjiLBEct/Nj6oiZ3zGQd
	 acUHcBcA9S30KgNCjNN+Z/mGsvDRRJ7xPDZNOVaKkUe/F7WR82Fh+54aZxUro+DSshQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJ6r8qGM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10415606A336
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 20:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10415606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJ6r8qGM
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so45487241.2
        for <imx@lists.linux.dev>; Thu, 03 Dec 2026 12:09:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796328593; cv=none;
        d=google.com; s=arc-20260327;
        b=VwBwJr4vNRfCD3uKIinTVzs9h3Hql47WlM2Uxu2k3wqUA4NC9gI1FfF7eFNTTCXFHq
         9lCFxEZVTa5Sbkv+E4ibrIpv2k5FeD82GnrQHb6PXq4l/JeBTwpanIZC7dVmji6MoqjG
         eWDpBl1l2bdwD8UWtE5WahJL5tXVwBccYKTL7priu5uKISFJi7oyeIPfuCzHEsNUE2U8
         Lse+cLYcKPhR/RNlgh82ybSlH9oQfcyHnvwmHnysJLG6Pjo+wI1SPoKz+IOl0aJflrXL
         E2KWgLapX2nu+lySD8e7DCJorWv+A2/avaeSXXWjdWQ1Acg7eoJZ/Ad3TpAy/IpN1S6o
         OPCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        fh=3HLB/D/sLNLHr4HjfVVHaoFOzL3U95sz576sxD4mumU=;
        b=WugL3dDoCn5vmtvqRxV3GBhKAwRW0tDrf7+YMzSYI1lyhv6xWH3I5TM4oHfpe+ahte
         i5u5IndLXorgBfS9vEJsSru0l8TTilADd+3jby74929ucd5iGmLHMeTF4SZpw/3Itj5R
         9zPFAMgDSHsex6XK0GmTMm6wJW3cdw7mxYMoE/plXE/z84JuEBeECtDCZeQF1IU200C5
         YOs+AsCiCsR7u5glMvjaNnr3IE8lZdf0UhzP+G4e7e6X5OumnTUSAgZksXrMGKQwXVyp
         k6AR7PYYI6DFD1FDXKVJAzzK0oHc+jU/G87UUegHnJ0knHWhCa82rwXI+lI00vWWL0tW
         n4Rg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796328593; x=1796933393; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=EJ6r8qGMa3vxmusYhZL1V1eU/yS7px6tJeYNaFdXC+AwHQrWGGErgqs0TMc9mLaHQG
         2l0o4sYYsNj3Yf0nUdOxAEfmnB2G6hxpDt1yRnchg2wiv8G3GfWlxphxE0fzyDqZ5+Z9
         pa/U0iP6f2huq2D1EBwgP82gZOOa9rwv3PvRFaHFmnVnSyZkoNUIXjXM3LO4ocMUk1fF
         pkFeVmj+le91ft8+CMaCdSCTyudqF1OmAULOZ+JmY7D6ZZ5Dl47B65241NiOqy9QAMaB
         WQO4JRofVCDPX70x+8mZXRWPQupmUowlm22ec8w/MuOUWyyEyORjqKKhwf3Vb2PokLOW
         gIGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328593; x=1796933393;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=0A8rwfk6EQB2EF3yBfHBVo3htFGs16m1hAa448mva57s2jD40X3lneDDwa2dqKZb2J
         M10Ccr2jVk2EQEfX1Lf+JjAuGZdtMu0yII74esDz7NyPWIRwb67X9kTEhG6q51byt/hu
         WuXqcH8Nmn+Nxvu9tqz6EMkZ3HaC2cvNvXa7HjG4AzddBJjF6tF3Gt1Slz/UlLJBWwiL
         71CPMNexwC9DE57K14yFyJW0k/wYby6ZMXAw2GuKPdWyULonZDvh8i7bvfga3hzKubbB
         Z78IdcNZIt1D/09iug0/TUDPffqAOybHUR9Z9Hm/Y/7138CLSXqbPEPZFe3qEpBgpoxE
         RkNg==
X-Forwarded-Encrypted: i=1; AL+hErFYnKW3l6X2lQQSlRKgUED0FCGtrfCyC616oxLJhcmiayhw0awMkPd4BMq8SpO4VC9VUl8=@lists.linux.dev
X-Gm-Message-State: APuU4Z+l0hnooeTTlwi29SJTf85qcZCvGCXZes36eH/RByoz1jnBxyGj
	08wN2Lb3Up8MDg/eWRUE0Puofq0vqX26L32wb/35Q9Bt/zwdfra9TcmJzgBEMrybHKdiu4IMC78
	sKsmC5v05cgMhacqMPzgEt4+V62YUWJI=
X-Gm-Gg: AZFdTZe7xOoSstum0oqLk3HF4LOnZ9VFxaWZm+G1ZbT/O87ALne5zm6icyS8oZPCl2T
	tWtkMps+WIyk0zZ9bN/YrCz/O3PZeNSAHjxXP5jKtfQbnhWsdzcyI6SXq9S1/nbTicgk3BQDn9v
	28q9ofc7O9zgaCFWbOW3FjlZALs0BD3lgDski3ioauwpB9EMAyRmwLQVYPx7YEJ8NR1TrB06rui
	mpl2qrZCVhFdRRT7XxJVSQma+GElGSPwpPbRS1xoexpJX88sbE/v1NQ1NFgp9cSO+NECKlvGFg7
	HG9Ks4uDEAyBlH2uEduWLf3dQ3lKWVKcUH6+bILwJNj7V7Ft91M75OjlpqVGnwTbwbOPeZ15qC7
	iHHDJXjs1HqEZ1RoJ4psBT/LsQCyTcOtM0thbxsC5FGcd5gbeYX+TrbCO5s4yP+AJD6bmy78RDY
	gdG1eUAyAf1GsB3os1WjIbNvvNxWbMN+OjHTFomBwYVCTGDOS+l9nq+oJGM2Zd9VITewEqjmj5/
	AUMli39IDltAcwdq+vKf1zm9Tmpc4+hKHQamYqd4H/A90MJ5r91
X-Received: by 2002:a05:6102:688c:b0:7cc:2086:34c9 with SMTP id
 ada2fe7eead31-7d72b362702mr33150218137.2.1796328592908; Thu, 03 Dec 2026
 12:09:52 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261115-submit-rawnand-retained-handle-lifetime-v1-v5-0-cbc49c5c5e74@gmail.com>
 <87v75tc7i5.fsf@bootlin.com> <CADvTj4opS_oL0AZjL=eBArgpbqtyH-MQxxSC1KdTxDm88OXpKw@mail.gmail.com>
 <878q26k5g0.fsf@bootlin.com>
In-Reply-To: <878q26k5g0.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 3 Dec 2026 13:09:40 -0700
X-Gm-Features: Aa3M54qHvYpFHYQIjNc5ceWZrbPYnHT48Se0p15z3IHlqBKj54D8I5FNO--Xvro
Message-ID: <CADvTj4pTU2MKhv5Wzg98hQ73ksnXDTa7gOs+moOqdL-pfPci4Q@mail.gmail.com>
Subject: Re: [PATCH v5 00/58] mtd: rawnand: retain chip and controller state
 across removal
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Tze Yee Ng <tze.yee.ng@altera.com>, 
	Richard Cochran <richardcochran@gmail.com>, Jonathan Lemon <jonathan.lemon@gmail.com>, 
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, Yuqiang Sun <izaiahsun@gmail.com>, 
	Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Bernhard Frauendienst <kernel@nospam.obeliks.de>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	Arseniy Krasnov <AVKrasnov@sberdevices.ru>, Boris Brezillon <bbrezillon@kernel.org>, 
	Brian Norris <computersforpeace@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>, 
	David Woodhouse <dwmw2@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Wool <vitalywool@gmail.com>, David Woodhouse <David.Woodhouse@intel.com>, 
	Russell King <rmk+kernel@arm.linux.org.uk>, Mike Rapoport <rppt@kernel.org>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Christophe Kerello <christophe.kerello@st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Jason Roberts <jason.e.roberts@intel.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Michal Simek <michal.simek@amd.com>, Mason Yang <masonccyang@mxic.com.tw>, 
	Ramuthevar Vadivel Murugan <vadivel.muruganx.ramuthevar@linux.intel.com>, Lucas Stach <dev@lynxeye.de>, 
	Dmitry Osipenko <digetx@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org, 
	Stefan Agner <stefan@agner.ch>, Thierry Reding <thierry.reding@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, linux-mediatek@lists.infradead.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-rockchip@lists.infradead.org, Yifeng Zhao <yifeng.zhao@rock-chips.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	linux-mips@vger.kernel.org, Shan-Chun Hung <schung@nuvoton.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	imx@lists.linux.dev, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Han Xu <han.xu@nxp.com>, 
	linux-renesas-soc@vger.kernel.org, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Kevin Hilman <khilman@baylibre.com>, Liang Yang <liang.yang@amlogic.com>, 
	linux-amlogic@lists.infradead.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-arm-msm@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Kamal Dasu <kamal.dasu@broadcom.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Vladimir Zapolskiy <vz@mleia.com>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Paul Cercueil <paul@crapouillou.net>, Maxim Levitsky <maximlevitsky@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:46=E2=80=AFAM Miquel Raynal <miquel.raynal@bootlin=
.com> wrote:
>
> Hi,
>
> >> Maybe the problem is MTD refcounting? Maybe the problem is the devm_
> >> orderging? I don't know, I haven't looked in depth at all the
> >> patches. But the current approach is clearly not acceptable.
> >
> > The issue is what the MTD reference owns. The change in [1] defers MTD
> > core cleanup until the last reference is dropped. In raw NAND, though,
> > the mtd_info is embedded in the nand_chip. An MTD reference doesn't
> > keep the driver's allocation containing that chip alive. Reordering
> > devres cleanup can't protect a close that happens after detach.
> >
> > One way to keep the fix in the core would be to give consumers an MTD
> > object whose storage is separate from the chip. At unregister, the core
> > could disconnect that object from the driver and drain operations that
> > already have access to it, much like NVMEM does for provider operations
> > [2]. The driver could then free its private state. Reads and writes on
> > the old file would return -ENODEV, and close would drop the reference
> > without calling the driver. The main change for raw NAND is that it
> > could no longer recover the chip from the consumer's mtd_info by
> > assuming one is embedded in the other.
>
> We already have helpers (nand_to_mtd, mtd_to_nand) doing that, so the
> transition could be rather smooth. But storing the framework device in
> the driver data is very common practice, so there must be another way to
> handle the problem.

Those helpers give us a place to change the layout if needed. Embedding
mtd_info is fine as long as an MTD reference keeps the enclosing
allocation alive. With a devm-allocated nand_chip, unbind can free the
chip while an open file still holds a reference to its mtd_info.

> > The other way to free the chip at removal is to keep the current layout
> > and have every consumer drop its MTD pointer at unregister.
>
> There is already an mtd_unregister* call, so that would be pretty self
> contained.

Unregister already notifies MTD users, but it doesn't disconnect the
pointer saved by mtdchar_open(). Even a writable fd that never issued a
write calls mtd_sync() on close. On raw NAND that takes the chip and
controller locks. Skipping the sync alone wouldn't fix it either:
put_mtd_device() still needs a valid MTD object.

> > That could
> > work for mtdchar, but it would also have to cover in-kernel consumers
> > such as UBI. Fixing the close path alone wouldn't be enough.
> >
> > A shared allocation helper or a per-provider reference, as proposed for
> > SPI NOR [3], would keep the allocation until the last put. That's not a
> > permanent leak, but an idle file could still pin driver-private memory
> > indefinitely.
>
> What's the problem? Isn't that normal behavior? If there is an user,
> there is an user. I don't get why that's a problem.

It is normal. By "indefinitely" I meant that userspace decides when to
close the fd, not that retaining the memory is a leak. For r852, it's
fine for an fd to keep some memory for an ejected card. What matters is
that it can be closed safely and can't read or write a replacement card.

> > Waiting for the last put during removal would instead let
> > the same file block removal indefinitely.
> >
> > Would it make sense to pursue the core-owned MTD object, so an open
> > file can survive removal without keeping any driver-private memory
> > alive?
>
> You can try, but I will definitely discard v1's idea.

The reason to try a core-owned MTD object is to keep the controller
drivers' existing devm_ cleanup. Unregister could stop new operations
from reaching the driver and drain those already in progress. The old
fd could then keep the disconnected object until close, without making
removal wait for that close.

>
> Thanks,
> Miqu=C3=A8l
