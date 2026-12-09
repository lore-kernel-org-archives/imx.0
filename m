Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850497;
	b=s632AZT2p4PM7ty0wjm0FvGlW/Yop6TEDV4NdU7yZtYXNAFYuxUNiUbnoK27YsO/UPIQ
	 1Bv3TyQ5uVDnEIQVLNGduu0x5uk4zi6tE3tlZ8UrK5H41280kj8ml62SS7cvOMIHZaM/k
	 I5GsTFFhfKg3QlwKyA2imdNxV4Qfucrx8wnke7p+IwlwZfPJpSAMWlIrlFjV33l2k5hmw
	 xmK8pXNt+N5qLXoLlMiBjq1dxolqIgOo0W7zfkMtMDuTNnpvPKRBVZBuktOC0A4EHptXx
	 cDuPh6PilKhedfg0UPilAJ4pnPMY/crGD/1fRNQF4iOPvAxn9WRTChG8ZbvNY7N6axA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v+9Sqz14go62o9OnYYR0jcJqfLuCahLqaAjG4CSRhuk=;
	b=q93ZKt6y2zH0NvxUOXIh5FCgnVfPw+YBd8AQA/+VDtcEIqLTlOzbiDRDkOQHmcJIhyt7
	 yO00soWxou58Tb+RR9hYfbDJsF/oxp866yWb6TONyVhxQJPnk94v7AiKxt2A8J348s4lf
	 6AHdKNkNDX7ZZ4R3P2NMF80vgXiv4gifuU9HdOWVUXRP6BGpLZtugd3NBzUu17o602hdG
	 3TZ8fRXh8z8r3HsBRlwKfkz7qJz6YLmAwApqYyOFOKJc6H8xKLdVnezhLFboNOoOOf5zs
	 Cvv+rLKNFGZQuh+R+3Rfi1Ztkx4fLnUcDGJCJkO1emezuUnm/kF3+LRpPrw8lwbtBzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvFbugHH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338E4606A31D;
	Wed,  9 Dec 2026 21:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvFbugHH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A73A1F0092B;
	Wed,  9 Dec 2026 21:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850496;
	bh=v+9Sqz14go62o9OnYYR0jcJqfLuCahLqaAjG4CSRhuk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hvFbugHHk3a8Xp+phF2UksbUhhxllhPZXGbGsguknitNBHzibUy+Q8+kAW/z6i0Ux
	 4NVlEI8jgcXFT46bzZkeX8s5qOIo59XxQulvI4qpA7XK77k2MqQEkC/oBzzNC7Z46z
	 1H37t02cGeJ74Y7iUR1Cj6DwOmnRbBS629nc795vzfMNJE6S+Bt4VDpMiGCwwrgGsI
	 ZBEGZ0LP3PQwavXrzgaFP8nt5YCy7Me4C3DYYGdwRyMDAAO4SWXdrXf5pLZpGQSWO/
	 +ADZk1PkpbOzinUXmlMyybCHZYe8qnO/mdGhbTNuG4KHOlMMhfLBdTcHXrwuTkBjve
	 d31bsgxCE1RJw==
Message-ID: <sashiko-outbox-259692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] timer-imx-gpt: avoid UAF if requesting IRQ fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261209-imx6-idlestop-v3-1-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
 <20261209-imx6-idlestop-v3-1-802ae284208c@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:08:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] timer-imx-gpt: commit message says clocksource instead of
  clockevent
- [Low] timer-imx-gpt: Fixes trailer cites wrong commit e510d2015d38a
--

commit b2d9cb77f903c4bbbc21359f6c01525d7a4f86e8
Author: Andreas Kemnade <andreas@kemnade.info>

> timer-imx-gpt: avoid UAF if requesting IRQ fails
>
> If the IRQ cannot be requested, the clocksource is already registered but
> imxtm is freed. It might be used from the clock source.

[Severity: Low]
Should this say clockevent instead of clocksource?  mxc_clocksource_init()
only passes the counter register address to clocksource_mmio_init() and
still runs before request_irq(), whereas moving request_irq() ahead of
clockevents_config_and_register() prevents a use-after-free on &imxtm->ced.

> Fixes: e510d2015d38a ("ARM: imx: move clock event variables into imx_time=
r")
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>

[Severity: Low]
Is e510d2015d38 ("ARM: imx: move clock event variables into imx_timer") the
right Fixes target?  At that commit mxc_timer_init_dt() did not free imxtm
on error, and the hash also has 13 characters instead of 12.

The kfree() that introduced the use-after-free was added in 8051a993ce22
("clocksource/drivers/timer-imx-gpt: Fix potential memory leak"), so should
this be:

  Fixes: 8051a993ce22 ("clocksource/drivers/timer-imx-gpt: Fix potential me=
mory leak")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-imx6-idles=
top-v3-0-802ae284208c@kemnade.info?part=3D1
