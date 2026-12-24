Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076395;
	b=hgxKrVfncjV79iHlOUxy0mHdEP6jJMoBi+x1i2mMjtE7DYBh003bNdANJwjU70NVGBuJ
	 pUs5X4v3J8sx0m2S16Qj5yXo7wvsLOJ6/DwYvBgccJvgYZmGV8oQhNis4LoFEYbPHfkKr
	 DKS8YNbbUdtKW2M4QV3n4weO2GVnDbnk7RpE2ifUBPL7ElV/gHJEHH685TQHe6Nh9c4gJ
	 wbKmzQjx54/QpoV/b70FUhzEfe+lJzT8dT3TxkAAdJMyknAG3MS4cXZNWbAIU7TCLHH7v
	 RFkOijaAYPvzfK2wQTHj2nup0oDxYqRQzDFJLu1LHZjwMAqk9XccQ6nm7k56DPquy4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aiRl/ljzPPIGhn44zgY9lVcAYlQU2ScYQ2Bs3M6A3j8=;
	b=lv0P1mGAtQXzlELC+vGFQunyA/yWmNB6lW3hlo8BFzLBwqKdQ5wIFQ3XFNFTTBAa5NUX
	 6MXp+hnjsx2cnEsQX7uLZYk8G1TOkgAWcy4m58VUjv6ZLqtHvX8rMMpdj1DT2ILZSXjSS
	 x0mwHaQgWgai41qnyPXcjzM0Q2Q8aaDsVSeYrvd0TS2qffWf7NXbgsqktrtx2dj85JywQ
	 0dVprTtRBVnN2KrxWxSV4/0JFMKw2qWAtztuXKsfbZKyZTXklxPZ9E/OSS5qRakWeytV6
	 TE1sSIMciMVhhwwnlrl0IE9pRFfsNACbRxT3SVm+xurAUIGZw8jo1qgv+ZacuCTHqNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXfctaBV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C68C606A31A;
	Thu, 24 Dec 2026 01:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXfctaBV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C95DC1F000D9;
	Thu, 24 Dec 2026 01:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798076395;
	bh=aiRl/ljzPPIGhn44zgY9lVcAYlQU2ScYQ2Bs3M6A3j8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iXfctaBVUBPyg+CNKF6xYTJu5TBpPihPxcMl5ecZevRTrsXqxN9mz2sP2Tj29SoWg
	 nVM6rQlDBDa5Gq44HWnMfQlqeMDNo6rE4zcSbs1+qYKQj1u1fIGYCn/4+YHQnDv6zc
	 ZWuFp7YBtijxUkaXVawnD57OnwX6vGPfAiZWS8TWyc1SKgFDghTngaQaUkzTDru2HK
	 asuUAku+oj+T8y32N2hXGDEx2IEuPOTjX8yNY+Lf8Q30fNWs1LEhnqv5ymhM29EFm1
	 1uATN7by9Lh8DyA+ymmpOx15lYTwBh7LIXMoFOo4OTHr+6StlVPuf697LgoAIjfV3N
	 ZzzbZxZaopn6g==
Message-ID: <sashiko-outbox-286726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/12] clocksource/drivers/orion: Put the clock on init
 errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: imx@lists.linux.dev, linux-arm-msm@vger.kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261224013057.3518964-19-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
 <20261224013057.3518964-19-oss.patchbox@gmail.com>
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
Date: Thu, 24 Dec 2026 01:39:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clocksource/drivers/orion: Fixes trailer cites c1e6cad00aa2 not
  fbe4b3566ddc
--

commit 8693938485658bc651f72d66f8f381569420cb5e
Author: Yuho Choi <oss.patchbox@gmail.com>

> clocksource/drivers/orion: Put the clock on init errors
>
> The error path of orion_timer_init() disables the clock but does not put
> it, and when the clock cannot be enabled it is not put either.
>
> Put it in both cases.
>
> Fixes: c1e6cad00aa2 ("clocksource/drivers/orion: Add missing clk_disable_=
unprepare() on error path")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

[Severity: Low]
Should the Fixes tag cite fbe4b3566ddc ("clocksource/drivers/orion: Convert
init function to return error") instead?

Commit c1e6cad00aa2 ("clocksource/drivers/orion: Add missing
clk_disable_unprepare() on error path") only added clk_disable_unprepare()
on later error paths without touching the clk_prepare_enable() failure
path.

All of the error returns leaking clk originated when orion_timer_init()
was converted from panicking to returning errors:

  Fixes: fbe4b3566ddc ("clocksource/drivers/orion: Convert init function to=
 return error")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224013057.3518=
964-14-oss.patchbox@gmail.com?part=3D5
