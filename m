Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623993;
	b=xZJmyy79g0SzIFPrJWHkfBLvz+SjbvkoR+jkhi0CVvsbNk7uiuWF99TwNQgCv80BoaFx
	 PtlqF/3GFwW/sGGk+RfVOWXVhf9QmhIR1IFBb9AV8fJOF1wyzgJYDyIVgrCIhHGllicUK
	 3ORJrjUBWkP6V1hQpHeVzzUEscZVO8gki81C8NMxEFhYTfFOu1JXK08NlQ/2e30WlZ0oA
	 k7ZcWqnCSVxLl5BM9tfY/ma1dRvDU7UApkI6W/xk1VvETZPn8rc9qt730NT2sbTUnNPdS
	 puhB7gXyUGXttUuBvl4cRCyDYZNjMQehXPboAy39z8wS9KyfhZA20bO1aDf2K0M2v6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
	b=s4XGIOq0s/UwIEPIQmX9zHl15ozwbbWJYVm3ipWRY9S6dq4lQiNrjPOGDKOvXX9m+/Zs
	 tGvsJVOOe9brtqyajstJXVeuLzwNb1ST7OTM6s0U22H/rfhrqX89pDfb8926KOLTg4++L
	 7jrmDKZco+3vaAKj1adcV/ezd4YQiitnFuWe/nnawpi/D1FBHbC/JZHZa8yeuYsQR21sb
	 LPKPMcgsmjOpkFA809/o9j/h5KXbXw4U4pbWgXtjdUIkJimc6mFX5zFmCJ/WldgP3XG46
	 ipDy+bFQwXcDyX5IjdvDwgayjgy5pqsT8SPK96EYzeTrBQr386YgErgwFcp+GWemFRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="Hd9b/EpH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5191F606A33A
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 19:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5191F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Hd9b/EpH
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-68081eb31cfso1877554d50.0
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 11:59:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797623992; cv=none;
        d=google.com; s=arc-20260327;
        b=O/6Jzmlr4H7lfTAHfa3X0CkgHPXaGw4FAASuV1n6AEIvBH6GE+H7IUUxtogiogl1Qk
         6BCYlJQzkEJhTi7Tpq3k2mZdJ+oPAIz0wHP1diRXnL/vkdpgH9hsBc50GK/9tPaknwaO
         kqqiJqd0Eh5Rrammrxo12ow/jrYhD2ee19Gsg+aImM027qjJBnHxBfDXir3Qr16A2MxV
         Fc1Ws8jWSbaOpQT5v3KQBDKkmuAy/eiJAY723+8lQNTerGoumlmCcR/blx64WafVMgbn
         t4p5H58Dc1Y/TzXeCUVNLsR5+uDn6v/VVrj61RYQhx0tdu++AE18P3TTEaf5TpHPxipZ
         HCfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        fh=HIRBsiVM0o5fSOOlUSbugekHoupHHeLXqnAO75bYCcA=;
        b=kpCHQBld1gnbtAmYMs3a6eDQ/sFv51lUFgZjd4+bGr9iJhtb3e/CmGSFdGkuVzmCMZ
         O5TroRPBhSjxuGKOfapZSkG2B6rT6bRf+nw5fwg2w2/+mSvOZ6wVo75fT88pXCU2XSy2
         f4AaBFqRbTYGQ6BvMc1+ikctxNNpSv72gXAXQwb8x18C/YlZMpGafo6q6LAXuG8HWoox
         fEjHu4okhVti3C+oxim9JA8ShhAPVZP1j3oRmia/pq/n6HCbXwQM5H8AqAecxiuanuLQ
         hOCX7gcCi/ofB04tM7n/VKhhBPseeQQGfdlFDnnSs8o5MyQnzL/WxGTpWO5A0wAJHICG
         TZxA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797623992; x=1798228792; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        b=Hd9b/EpHbm+kat0HzYWk02BMqVk1zTz640kJKQKZrY9ZA2x6+sqp/ouCQJCA1ZJX+D
         fPZyk7t6t3VXvcTeZ6lVrQSZGqfOjCw/VrM7oJQx/j1no/Ppv1dREgeP8WliVSjRQAHo
         m9fwzEnkav/OV4W/zL2VjXQ8MxoO3s8yPjJCM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623992; x=1798228792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        b=uKrHjTusyUXSmD6dpkxNuqxGPyDx+0M01XUOuck1453zyj2CbiR12ifkPLfBUdS1Tk
         44anealWxvy2Wao/+wZzlaWDjzIoOUCnfccFd7MctBrOncG/qF731Lsz6G7oc/JNoR3M
         PB3fjG9JilzwQCkt0lLjcYnkduWqmOp02BP2gLjUTN0aEqmtimENqnBKl2wvh8B34/c1
         hxrmXW41RXBVqsV2rytiycNv50LmzXuCA/W9aj1J+m9zanLiAbVG1+prtQIVHJKqhWlT
         vjF1VQNQsMv/e32ftPABGpNOFOI/AUk5lg5s37GruQ3ixyWrV4XwL3oROEDh+d12o/52
         08gg==
X-Forwarded-Encrypted: i=1; AL+hErGd9X4Yi9hCUZJBzDceCNsg6k4GFvRrkDaMhV+RXzM/tkAk/ulQa8UkMT+Hnf744VlCQDg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHQoLgZ4OMhjiCcE+ojkyQ0RPlidSDg/IpEbT1Ptsl89JQQKGMt
	wdMf83yLi8rrpOpY6BlKbG6QUhHh3U1tESbiPZxR/Yg7B4+7LB0Zg8c0ShCxPhQRV6Y9nzR+ADe
	8WOj92d3N3pw/+A4eIKZMMSurqezxAi9u2OB/F1IAbA==
X-Gm-Gg: AZFdTZdTpex5bXT/15V7Q3Mp18HNmEVQ/rZ8TfJFiw1svvOX94G5KYCp7OEX+rzlmvy
	M7tWh/NSl8vE+2lcLCjkO/7W2esmOZuTlWCGKSFsXQyFqgOXwU4ksLSPAgD6CEDws+OzidTo97K
	uowjyIdEz5qhEFVdNSLwU9rkFwrflS9Au0GonBNsNj1xbqoW50p3/ln7u4rzP0lWf4OWZ89ALeY
	8XJsLdQwAfsd3d9WdLzjhnpwXwocpcPC1qqiXFLJP4Te46Vn96g9LJOtBeLgRB7TqRKrfp3GwOl
	RZETRAOItWcXLObDqmgfubi5Bnn2YSvuUnZf1FzHALEPvQJK/dXRfjeeIc9V+Qhdl+ARxEmmtLU
	g3+NifKskmAf0bSecvh4X+ngx+19YwFHn+qfjyNBYVnopbl/vbzTH0B2vcFKsEw7dS61wiUBRzH
	1wZV165DClP0A=
X-Received: by 2002:a05:690e:d53:b0:680:6002:1846 with SMTP id
 956f58d0204a3-680bd37aecdmr2060932d50.14.1797623992312; Fri, 18 Dec 2026
 11:59:52 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261030171910.2822677-1-dario.binacchi@amarulasolutions.com>
 <f5ddf27a-9771-4967-a9d0-13c09f588402@leemhuis.info> <CABGWkvor=2AWC06iRvONAAPu6b8SS-JnJYmeALCYg_r4bh3wtQ@mail.gmail.com>
In-Reply-To: <CABGWkvor=2AWC06iRvONAAPu6b8SS-JnJYmeALCYg_r4bh3wtQ@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 18 Dec 2026 20:59:40 +0100
X-Gm-Features: Aa3M54rPGcL9tYSf7UVDBvmTbEdk8WNVikvOyIehReqAFA3kz6PIkCCdhlo2_yI
Message-ID: <CABGWkvoLVbO=e=YAsaf9TO0pO7L7Wk09ZsTHySb6XuFJmRpcPg@mail.gmail.com>
Subject: Re: [REGRESSION] cpuidle: psci: boot stall/hang on i.MX8MP
To: Thorsten Leemhuis <regressions@leemhuis.info>, Ulf Hansson <ulfh@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Russell King <linux@armlinux.org.uk>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev, 
	linux-amarula <linux-amarula@amarulasolutions.com>, 
	Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten, Ulf,

it showed up again and this time I found the cause. Commit
65705b18162b is not wrong, it only exposes the problem.

On the i.MX8MP a read of the peripheral ID registers of the ETMs
blocks while CPU0 is powered down. With that commit cpuidle starts
before the AMBA bus reads them, so the read may find CPU0 in cpu-pd-wait.

This device tree patch avoids the read at boot.

https://lore.kernel.org/all/20261218195611.3026387-1-dario.binacchi@amarula=
solutions.com/

Thanks and regards,
Dario

On Wed, Nov 11, 2026 at 8:15=E2=80=AFAM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> Hi Thorsten,
>
> On Tue, Nov 10, 2026 at 10:12=E2=80=AFAM Thorsten Leemhuis
> <regressions@leemhuis.info> wrote:
> >
> > On 10/30/26 18:19, Dario Binacchi wrote:
> > > Hi Ulf,
> > >
> > > on an i.MX8M Plus Dual board (Engicam i.Core MX8M Plus), mainline
> > > c339f4010dea sometimes stalls for ~0.9 s at boot, or hangs until the
> > > watchdog resets the board, right after:
> > >
> > >   [    0.806123] ledtrig-cpu: registered to indicate activity on CPUs
> > >
> > > On a good boot the next message comes ~11 ms later.
> > >
> > > About 1 boot out of 3 stalls or hangs. With cpuidle.off=3D1, or
> > > with commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> > > earlier in the boot sequence") reverted, 10 out of 10 boots are fine.
> >
> > Hmmm, nothing happened here. Might have fallen through the cracks, so
> > maybe this mail will get thing rolling. If not, I'd suggest you submit =
a
> > revert.
> >
> > Or was there progress or even a fix and I just missed it?
>
> Sorry for not following up. I can't reproduce it anymore with
> current mainline (b3dfbde62cf1, v7.4-rc2+) on my current setup, and
> I'm not sure what changed. I'll keep an eye on it in my next tests
> and report back if it shows up again.
>
> #regzbot inconclusive: can't reproduce anymore
>
> Grazie e ciao,
> Dario
>
> >
> > Ciao, Thorsten
> >
> > > I haven't dug into it much. The stall seems to be in
> > > pl330_driver_init(), so my guess is that it is related to the AMBA bu=
s
> > > reading the ID registers of the CoreSight ETMs while a CPU is already
> > > in cpu_pd_wait, but I may well be wrong.
> > >
> > > Any idea?
> > >
> > > #regzbot introduced: 65705b18162b
> > >
> > > Thanks,
> > > Dario
> >
>
>
> --
> Dario Binacchi
> Senior Embedded Software Engineer
> M. +39 328 0625246
> dario.binacchi@amarulasolutions.com
> =E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
> Amarula Solutions SRL
>  Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
> info@amarulasolutions.com
> www.amarulasolutions.com



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
