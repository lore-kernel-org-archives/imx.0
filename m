Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187786;
	b=HVoJCsbMLr4ePP5+4cypW8jQ/7OQkVxiD9/zQpHQdUqcYKYfvhSTxb76BSePoR9U5ovC
	 x0A8V+RZl6tsmRqnDxBAgAnuaNSuxMrG16RVKo1i+NZA99/EhcbbDXZNbQA5OQ1/BMA5s
	 kPltlupxjkSciIQpxao+2kmrccAlW2TWYIAS0wmOPjgZlB1y3Tz15iqBhwZVywpyBaY9H
	 r+OljAY9YcLVVcfjaggt9JNy++TirqIYZ4IE5fahuypVlkrR44pUDlVxlYO7wOrPzzQRG
	 tAi9+DL2ACAQDlpoXvu/vJC/etHMB0vvw8tupvh4eju+FlGeIIU7W7LTox+4oSYXLsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gk+WNSvL/npno4sesqN0M2lA6D/kuoVWbzuNpNHmVeY=;
	b=elmFa4yQPzUk98JcrZutAi8SYaCwZNXo8ZC7M9jsCO8j+9vRA3YS3Q62IMxOpJWVXcsq
	 Z/arviovdGEOy1IVKaxFfY05Grk32qXDtK5d4J/bcrG3vp5uvZB1FMb1Otv/ruIySGds0
	 Y0t3O5ElO33EZvCAN+TutNeyA1VsK/AWdqpvVFDWETz7Pwx3E5C7emwJI+fYxYZCwFSgS
	 bSiyx8eUw+pBN+T9wcmFHCH/ghxQRbaowukjqvxb4YsjN56KRWFS+2S231m3235/izJ3d
	 kBt/zcoKAy+PGXkGpqx8wq1ric59d1Ln0bUHvXuWlB85FLaAZsn0tyRe8kcYuC8irIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmSu6oLu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F94606A31A;
	Fri, 25 Dec 2026 08:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmSu6oLu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 602361F000DA;
	Fri, 25 Dec 2026 08:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187786;
	bh=Gk+WNSvL/npno4sesqN0M2lA6D/kuoVWbzuNpNHmVeY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CmSu6oLuWJGdVI96/KgoPFoUrAS+CNYu5Dxav2INx4nbiNtfNo49i9V3VQGR7kydN
	 1tbp9sZsCXGkrXYKEpFr3BZi1HSwCRyJ4LD43YUOj+YvtwxWmZc4riTtror2PkyztN
	 y4gwIdXxXm/YlpFZwVjmwzFXCn7J1Tv0nUgSyIcv2vlZenn7h5gNy+0nMhASpa4P1I
	 MvUIByKamWXxkyH/tQr3s8sNDal+Mtsch5an0IoSgmQRBWO9EqPrzGKtPcmyZrdqq4
	 D9ITl3c7YrCkedUCiH4fx6u/22AD0vXwz3eGmepmALnrfBXGmW9TjH+4Oh0jdiWHTY
	 zNWbwHulEckZA==
Message-ID: <sashiko-outbox-288076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] ASoC: imx-rpmsg: Acquire the headphone GPIO before
 card registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chancel Liu" <chancel.liu@oss.nxp.com>
Cc: linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225-for-next-v1-7-2fb051092f4e@nxp.com>
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
 <20261225-for-next-v1-7-2fb051092f4e@nxp.com>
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
Date: Fri, 25 Dec 2026 08:36:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: imx-rpmsg: missing Fixes trailer for commit ec74d4f934a6
--

commit eae3c66e86786674bc97cac51082addff252cf82
Author: Chancel Liu <chancel.liu@nxp.com>

> ASoC: imx-rpmsg: Acquire the headphone GPIO before card registration
>
> The RPMsg machine device temporarily uses the CPU DAI's DT node to
> parse card properties. If ASoC defers card binding, that node is no
> longer available from the machine device when late_probe runs.
>
> Acquire the descriptor while the node is available, attach detection
> in late_probe, and detach it before DAPM teardown. This also lets GPIO
> provider deferral reach the driver core.
>
> Signed-off-by: Chancel Liu <chancel.liu@nxp.com>

[Severity: Low]
This fixes headphone jack detection when card binding or GPIO provider
probing is deferred.  Should this include:

  Fixes: ec74d4f934a6 ("ASoC: imx-rpmsg: Support headphone jack detection")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-for-next-v=
1-0-2fb051092f4e@nxp.com?part=3D7
