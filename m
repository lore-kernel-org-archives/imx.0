Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797863472;
	b=tIE0xscNw7rrI/NnO7qEj54WA7d6q2NDOsM9gOprSSMWOj3IqHiNkMhJHhhogW8z+5Zk
	 FPsrnUnhsuBVfYdouHaA0cGmp1OU9o2Yrx2aqqNegNJOTzG9/jYcv4QmEHPK2KawYEo32
	 ZBRblgrzCZu3i0nFdEHrsPSE9PfdPhyPS7NXZgVX8h5lYoZ6cZUhVxKcx3DhAS5vwp/SP
	 kzTCT7vFz+4mmWezjb4hgxwKl2thPo1PlCKfcV+Serzxu2fHECH0Xty6BsljyUh5Y35QF
	 W9rjpz8EvyQ6n3aw8rUz9D4ix4wPStPZ40SVXuM0KZQOzQi69lKNWE5DsRuBbWTy4oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
	b=YZO3m0dY0RJQFdmCXNtzKwrfMO5VI4pPSJmYDz5HsakQwjAaM/L7h4LaiAk/G+MzOCvB
	 1CjJ5I1U0BxNkWSLepV0pB8Dq1QYQBoCJZeWiNUP+rhx/0ijLURdxR6dvAOdeL0vYny0r
	 reJa7Y6bvs2EDgnbEfSO6XgLDRwHz3huMwtR/z8vLllNYqqNmGNk2TeC6OeLNHUYdQaY2
	 cVamklUqdiikf+jupGpqLCwV+V2J1w3H6muZl0MGaKR2p33bCk4Q9WZnPcCIes7xcS0d6
	 /ToypRV7iA1GK2ndo9KR/EHk3qNSkRIxQ219h3hFhoSnsQhk8QvZlmY18QvP2+nCphw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aKIlNbHr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C85606A6B1
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 14:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C85606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aKIlNbHr
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so40222947b3.0
        for <imx@lists.linux.dev>; Mon, 21 Dec 2026 06:31:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797863471; cv=none;
        d=google.com; s=arc-20260327;
        b=Rnp3AybjwRTkWHxMKP6rAjwHM5sR2nE21udOH9tNODtroPA/MjhdApskWMQvJSs0XD
         OwCcGMOzlgN9Dlji0uRjfPBRwVsmrJCaQiLXplGiN06e6zij+f4dAamRP9Eka0yW+SCe
         v8wsvvBLoPl66hyhs5XuKsDMXxs4fYqMHuHmOZwXtbfWGN/PcarLnXGDD6u48caZlq8q
         9d3GKt+8Jte5Ktpi55YvrzeRuFQ25vNPQn+zGtwdlncJD3/C9Yxg1eOP7RUkfrAoKdty
         bQAIckF/UH0DZBtFYdd+6ONtDiQPSq4KlP4U6fQmdOGDj9ZWYrjMGX6Tb0zNJrKkwaDK
         C3gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        fh=uEXdqVLcgmAsqvxvaHH6I5ZoX/AVULXzCRA7AAPN5Z4=;
        b=bKzRX6gD3zVXOsVe4057SjxMCb+tD4Mtt3QRhcsq6CW0Z5ElW5cjdQja69lLv0B6aZ
         eSNz91IzyB3t1otilCtHgs6JJULbZ+fhrPFAljJUFq+xyvPG5DllaQe3Ckw6lir6ihEp
         wxkBPVfIOe3Ivuz0fU1m03wABwrA0gwBJRTbDiSJT15nzTlXH7iEI0D2LoGCxD/gVGEe
         emLxDiDd+Uoky27IBEOdKyRL0PRP/QYogTxCtf2QuUSI8lllb8Z95RpgPgxdkAEv9CZi
         0EbDziaJJiVMY5Dj793oCamCtD3CHdB5P2+obf660l277jpppSUMfc4ab8S8ixng3mPR
         Ao4w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797863471; x=1798468271; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        b=aKIlNbHrt6ifcOmJJ4tc2IY/y93ekutE8G7F3+3BL7U2LnA5XhnvlAXiGn3xW/UK3y
         D9JdFUMhEtkKYQ3vW42NPjuNc5ihmk0q64ohbNHbE/9NqCTTq7VHyksTwmYygSm9HbfG
         6rGZn30kQJ4MHglmdhpew/fKmGxzDKonf4/tk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863471; x=1798468271;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        b=dY9O3hsR1EoPt+s2S2pe0pfyJQQxGcrG/mmNDSf/2okK1kr7ITsz9f5e05ufew1jHN
         4yw+kmYBl78m4qzpwmQSKxBLyQyRCZHHLwx9VhLL0gouV7hods+hycPjo5b4Sg9ODDTs
         Avf7PkJR4VMIN7d4hbcV6hP6HBHbVGiAqA8C00FIqaijKVzfZRGfNHC+evED61JMBxaH
         r6MhrIbIZYZ/xH35hZ6Kkx0PlOrXk1rMBjGG7aPwUwUsRjz6942YSg5aK3ckvDFZ4MVB
         RlXWvg16mYLCdpOMIZBgOag544D6CpmcW8xeUhGMl55ajLUZ6MWVS993960dr05woKri
         f7GA==
X-Forwarded-Encrypted: i=1; AL+hErGQQ9+yoDlaFH0K7WW4sRw0bRTRtILbLbaN+io4H1JGaEwIANGRbhNyW6wtX4v1Qf/PKts=@lists.linux.dev
X-Gm-Message-State: AB4q+uGdxkfCyqYaEBsUYbI6axwJVhSDyJnJwUM8l1JeeAzFEvBYUNKo
	ZjGK8Pz4aIP8qEBApUR/CMbYcLr0FKt8lMfXz5UmQAO2dvvG1B6d+v0AwkOyyt7nYRRB3osiMuc
	u7WiIzLVsZF37X9CVRadnTiejNk0rCjKjt/Xcy09jXA==
X-Gm-Gg: AZFdTZcwYVU3kvKVomvKNDoL7KY8bqgWXY59bE2lOvGLsGKj1bUDlUHkMjl4osloLlW
	G1GKg0HMLK/HZGef5fs39SXJAN7RhfVCxdcZ6HuM0spE1Y9/kxDwBLqENJ+pi/yi2FZCMQm/zKV
	cZueJP+gq2vZ3Ju9fwdNtHrBiOpNSlkAn0/Fk8OxXmSrzzPeoHMOFLTy8RvdoYLy+ecp8D7pGO5
	a5fc9UkJmSjA87jl9kgeT3iGNDJLhN91eEOuhUg58JrNSOF9ITRcapQLxhR8N2TqhGGQfyGd2Uq
	8b3B3uphDqKMRbEpdxhEywaQbGmL1D6mnXXQrRo0DhVRXj3RlSVt3SuTmHV0UPEeePPyV3uz5pl
	yEx0Oa74TyBDn+z3MMpKc/1gIriYM2rBodt+nI5AkCHM2J+sG0zHueYUnDhKaVcxjJ360TZAHdc
	7OahtaZtiSUIBDlA==
X-Received: by 2002:a05:690e:4853:b0:67d:994d:3923 with SMTP id
 956f58d0204a3-681da78b007mr1020258d50.70.1797863471561; Mon, 21 Dec 2026
 06:31:11 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com> <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com> <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
In-Reply-To: <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 21 Dec 2026 15:31:00 +0100
X-Gm-Features: Aa3M54oe_JbbocIUchO2pWyuHxoBEtu4XINVJ0bVUSGam47wW0JrqHLALYopYC8
Message-ID: <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org, 
	regressions@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, James Clark <james.clark@linaro.org>, linux-pm@vger.kernel.org, 
	Mike Leach <mike.leach@arm.com>, Christian Loehle <christian.loehle@arm.com>, 
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>, 
	michael@amarulasolutions.com, Conor Dooley <conor+dt@kernel.org>, 
	Fabio Estevam <festevam@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sudeep,

On Mon, Dec 21, 2026 at 3:00=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
>
> On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> > On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> >
> > [...]
> >
> > > > The change below uses a CPU hotplug callback to read the ID on that
> > > > CPU, either at device registration or when the CPU comes online.
> > > > Could you confirm if it can fix the issue?
> > > >
> > >
> > > Well that is still not complete solution as we may need to take care =
of
> > > the same in CPU suspend/resume path ?
> >
> > If the CPU is already online, cpuhp_state_add_instance() runs the
> > callback on that CPU. If the CPU is idle, it has to wake up to read
> > the ID. So I don't see how the local read could race with CPU
> > suspend or resume. Am I missing anything?
> >
>
> OK, if it is always local read, then it should be fine. I was thinking if
> there is any sysfs entry that can be force read on any CPUs.

On this SoC a local read does not seem to be enough. A read of the etm1
registers done on CPU1 blocks while CPU0 is in cpu-pd-wait, until CPU0
wakes up. With CPU0 offline it never returns. CPU1 powered down does no
harm to a read done on CPU0.

So here the access depends on the power of CPU0, whatever CPU the ETM
belongs to. I asked Frank and Peng about it in the notes of the patch.

>
> > > Just disable coresight on this
> > > platform or don't do power management. Looks like both are mutually
> > > exclusive features on this platform(either because of h/w or f/w limi=
tations)
> >
> > It's common to enable both CoreSight and CPU PM.
> >
>
> Understood, I was referring only this platform.
>
> > The ETMv4 driver already reads the ETM registers on the local CPUs.
> > CoreSight also has callbacks to save and restore context across CPU
> > suspend and resume.
> >
>
> Agreed.
>
> > I think we can keep both features enabled if the AMBA bus driver
> > also reads the ID on the associated CPU.
> >
>
> Ideally, it should be just power domain needs to be turned on to read
> those registers.

That matches what I see. The ETM nodes of imx8mp.dtsi have no
power-domains property today.

Thanks and regards,
Dario
> We can't may AMBA peripheral ID register reads CPU
> specific, that may need some new binding. As Suzuki points out, the cpu
> property doesn't explicitly call this out today and (re)using that may
> cause issues as it was never intended for that and we may break
> compatibility if we try to use it now.
>
> --
> Regards,
> Sudeep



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
