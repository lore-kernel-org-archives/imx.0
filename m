Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026756;
	b=wk1t/SuqkOdiYg11nB1uqg0Geovih6JNye7zdCvQuidbf+Q/VUCo34QjccqrcUmJgaIH
	 XY7XiBBJxIOEv89BWXi9EZW7YCG/DiR7MATTrcQxCar7+4KSaBkd6GCR6cANSVYxW0hkz
	 jklENe7B8LMPou7dz6n34lj40zsUSoasPdpGdKKGDWj+H+rSwLmX0ffnGHsCvG4wVO+HQ
	 1+8etxL4iuLm9gBi1505r5TEPqbYoVZ4BzdJ9UdnfeQ1UUGwwtiKBB5lylH7umVzn7px1
	 GOsvo6eCVl7Xcimg4hE55V9XrJ7w09VuoMwTAmPnVLWDNmNYBSnN87uNm5f18gui5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Jdp0eGr5pcDB1huuFC/W7kANkgtdp6vT7tjI9dUl4Hs=;
	b=47C5ehQhk5tz/xuAzXH1ki3zeA2uPUPaVjFFPP7nYPL/C6X151oDZqPRNKadiJKEC0eh
	 uXkhLZ5BGfM3IxqNkPhPNx2z/kIzZb9U/VByCPQUZ+xpfcZT/iX6Kqby1mnGOQ+wVHsmC
	 uP45nmSQ8KmW8031VTevxs4H7CNK4q10ACwBshB8rZghuMcp+TCG4H7Aukq2CjI5iyZnt
	 /0bPc3aPT657LqnRr/8EF/Y+tZt438nQmye5eD6S9rWECRBWXD1Md6UkXj9Y3Oq/n7UPc
	 h0jti95+7dGIRSIjYcgiGm2cv8gepWiguB2vQVTh2UKEW7+W7ibG94YTTAv0zvFcLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqcM3kYV;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC609606A325
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 22:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC609606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqcM3kYV
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso847215f8f.1
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 14:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026754; x=1797631554; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jdp0eGr5pcDB1huuFC/W7kANkgtdp6vT7tjI9dUl4Hs=;
        b=WqcM3kYVmHLY33/vG5uhde3Atd7gKUrZHg/4Kw/yalMV82YbxvSXgu2U1ATgPs3ySL
         fnE/GiC+H7eXk+8hCwos1hibX/gd6tM3sDLI5SsWpN4QOZSOgXGXKztsVPLuXaEPQ/CB
         K17EHxwqe6pdimp9lv2JmXy3mysg4hJ3y2kX9O/7Lmo3ZM9mkIGjldSUDbYJtTFEACmc
         2xzOVqjEFHFcH0WH1qSIUUynNlL2Jh+e9Sqj6jD3/RVs1yD2NJrWgRcHGavzJTX/wzLf
         bmUsG4IQ8N6J6XeK5vWgHKUWvn4UKUso97pKJeJiH+w4FeQ4z7kbyD7iZUQQ56XMoD9D
         Z/0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026754; x=1797631554;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jdp0eGr5pcDB1huuFC/W7kANkgtdp6vT7tjI9dUl4Hs=;
        b=Of+iyWc3GSpSpjjwJbu05A5CXH2vVZO5sWjGj8zhG8K0WI8Qq0XXT7Y+yFT6CGi3vH
         2cLIMlkqTA8aE3EmqasYGwZlj08wn9t92sY5cZgm2ej/TFbqphWXGdAmZcTSa/DiAx1i
         VMk/IMkdCcejwT2Tb0drOpUFx8pw1qwU+Ot5P21J0PiYgex6R0UGymgFtJ0RVm4DYp2f
         G+XHfbEhpDElmWU2GIwdjqwHERUbOqgbdVqGTCmMIMkaO4kzBvLHlqIPQwWPCMnW3RuX
         4F7BrhvDM55TbfA4v0OHWrspAcSLAFeUGOhyLW/Nap7QNJr6ogcGYsGmVJjUrhmaKD3P
         JbrA==
X-Forwarded-Encrypted: i=1; AL+hErFiPrua6EC1KLEOils61odqP5FrG1KToIchnXr67ZkPhwOnUcvKdbgY2GsQhnLpEL2qews=@lists.linux.dev
X-Gm-Message-State: AB4q+uGox0Ph39fTvfc5+ZZjH0a3PPgoUzfJnUmOsSAPjlHcDG6azYKL
	eIo9ye7FoVOWTmjOEvuWOXH6KRaJuIYVh4wzde9D+HBj1+er6lUfkIwb
X-Gm-Gg: AZFdTZfx4S7TjUa4+6b2pXy4f9xpStUcP+ZKAT6kL6wlPUUfXPlwm/0nhOjYKefwKm8
	QNAcFmmsljtsMt195j20cDGjZlAnsJBJJV85GDr2EKBITDBAGmBKMmm9EvoB/tkN4VI6BP+rxTN
	zNJHGv0qq1zfCO8apnxXPIF5tp9PfIhjNPX1RBUCVpZ3KKBXdCUcs43ZcAtM79jJQ3jidx5rBlH
	cBpXdA4oOTx2AeCv//07pMpIQPdxZtBa2OuiJGZt3qOXWbzfpuTUuHNu/Lf5HYBU+Lw5M5CTNW3
	jdMpeGywD+NOW8Uipy1lnpyNrv0cVBT2E4YMCGPiCs0pc7ZAdHig5LzxbD9pFT3i7U0GVxv2qY7
	epS6D4qX11E4gu7qiW1B5m5uCT8McNzDJo6j36pY/Me0YCA8psQabZBODBwo50RkOnug1AG5Ozd
	MMTLLDZ4H9aJTZm+Q1RJVq3+E+6KzofaxRqQ4WVzp2H8YDqOZcCcnmFx0O98IWDYHfSuJs5driL
	/sgCrgZO94+3c5e00T4ekSL/cg3LLkQD7XHjGrLlC8S1sDYx7/E0z/1xIn708Dk4hKdiE/vbKNP
	rXyP8Y7hg1JGLbNRjQCnfdKBwz4TLwSyn5nCIAj5mcjcuHBdvLvqKg7hq8WkKn3TC2HHy+EWH4T
	gZpKM2ohmCX6LdVyY
X-Received: by 2002:a05:6000:4412:b0:4aa:5396:a7bc with SMTP id ffacd0b85a97d-4e33db0e440mr5413704f8f.40.1797026753806;
        Fri, 11 Dec 2026 14:05:53 -0800 (PST)
Received: from ?IPv6:2001:8a0:c4c6:f00:19ef:241b:a094:3f5e? ([2001:8a0:c4c6:f00:19ef:241b:a094:3f5e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e4707d41cfsm1978977f8f.32.2026.12.11.14.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:05:53 -0800 (PST)
Message-ID: <ac8f895eeeda8ec28cdee4b838d626cb4956ef9a.camel@gmail.com>
Subject: Re: [PATCH v2 0/2] pmdomain: imx: fix suspend/resume order of the
 blk-ctrl virtual devices
From: Vitor Soares <ivitro@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
	 <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>,
  Fabio Estevam <festevam@gmail.com>, Vitor Soares
 <vitor.soares@toradex.com>, linux-pm@vger.kernel.org, 	imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, 	linux-kernel@vger.kernel.org, Lucas
 Stach <l.stach@pengutronix.de>, Advait Dhamorikar
 <advaitd@mechasystems.com>, Marek Vasut <marex@nabladev.com>, Peng Fan
 <peng.fan@nxp.com>,  Adam Ford <aford173@gmail.com>
Date: Fri, 11 Dec 2026 22:05:50 +0000
In-Reply-To: <CAPx+jO8trn3vjCUfkWnzFo5vA8m011YQMrBd8WpcAUX6-VM4fQ@mail.gmail.com>
References: <20261126164058.2373605-4-ivitro@gmail.com>
	 <CAPx+jO8trn3vjCUfkWnzFo5vA8m011YQMrBd8WpcAUX6-VM4fQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Ulf,

On Thu, 2026-12-10 at 19:00 +0100, Ulf Hansson wrote:
> Right, but rather than using runtime PM to control the parents, can't
> we use the genpd power on/off notifiers to control the sequence of the
> reset/clocks? I did have a look at the code a while back and to me it
> looked doable, but I may be wrong.
>=20
> More importantly, the problem with using runtime PM for these kinds of
> cases,  is that I think it just works because of luck. For example,
> what happens if user space writes a value to the runtime PM's sysfs
> control node for the device? I believe that could break the required
> sequence, right?

I have no answer yet to these two points; I need to look at them in
detail first.

>=20
>=20
> The above said, I still think the series makes sense, at least as an
> intermediate step.
>=20
> Due to conflicts with queued changes for
> drivers/pmdomain/imx/imx8m-blk-ctrl.c, I only applied patch2 for
> fixes.
>=20
> Please rebase patch1 on my next branch and send a new version.

Thanks for picking up patch 2. v3 of patch 1, rebased on next:
https://lore.kernel.org/all/20261211215751.510915-2-ivitro@gmail.com/

Best regards,
Vitor
