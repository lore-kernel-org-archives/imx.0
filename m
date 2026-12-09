Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837953;
	b=npnl5SFDkbuiUjM1AktGHG/OrZsDGObsYf83bKtrV8ze+AYOT0rkkcOqF6sQj0LCCxpc
	 XqUP2R9dLJJrmgSl3Z75qMWRZjxU19NzWdoxlBG0w4O7A8KNtNGvy6NgPy9SwV9eqFP4h
	 uP07RwCjbWtpkDV2vZgYfxWGQB7WhuqoNcZQ0Xgdv/mSFwmNPu10bsWBJ3vat0SMv63lC
	 1LwmaeIIrR6u5OiRcEtSi7FdcloMsLUggcefDlQ37AKRvuf8Q2C1pmOGjYCHYuA/fz+Xu
	 lUVNVt6e3noy01R4482b15gg8KY7NAJDi+Z6uJk8M3JMustRBhzibRn1Zb2hW8wWPpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837953;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AW6EiOnY7Xyn8AeO8V5UcMJEqO3QOb1Wu7cqTEqR08Q=;
	b=wAab6FfiV0a0xJG9ktszynBQhZ+1CR3+P0zTxTrW06sGUeB9eWt21dTsfteS1UdTyj0N
	 NvamA/rX+JKVbqJKYUwh96/6Oiiki0/Iz5uleECrXJmnbAfqSacn7F6TJtAyvPoixwlCF
	 vLgiwTd/b0+TeUZBJKESSb5bujXrGeWk+LtV3u7mstam4jttwD8KY39BPRYP0SNbjYxV2
	 8YKxvfTmJREdXWB33zblstVtX6gi6ZR5TVuyqV+5T7t9rDvWXl9CbOQggB8EHzcH/qcEA
	 21ci3t1W2Zj0gUgSIiEu1sLC28bAJbSXC58zB5ot8RoZqVQywSxjXNN406Vy14ELX3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKOJXQ7e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF58606A686;
	Wed,  9 Dec 2026 17:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKOJXQ7e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17D161F0092B;
	Wed,  9 Dec 2026 17:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837953;
	bh=AW6EiOnY7Xyn8AeO8V5UcMJEqO3QOb1Wu7cqTEqR08Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XKOJXQ7elWGu2CkpP/FCwjw5uMQ1prVRMi2F8qynPGeGcuYFcbtjyjpzOHZZ0lDY9
	 6ABjrk1I5Tua3qPoBFNE6AzpaTKw24M5bNroUGheacMX63bv3lehEwr0qVr2FlCcYi
	 B877he0ouzX6BBtGjxdTLXRvCjmjVpSDKBu7n34SXBavqBOnx+o79LifD2D3ycKAqr
	 Lr+Pck8ZdbXxt/wpY6XkEcx4RQHUYrYx6qH5vk1aO+ZqFMAwqOwByeHQsU4Oejg087
	 XZR8PlzzHYBb5IRPwsH8IWsZtgjn+oi1Iqh7588Nr4VhLGA+VnMYBJNGq2sFLz8RWd
	 S6sF19CD4YFbA==
Message-ID: <sashiko-outbox-259303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/2] mfd: mxs-lradc: Pass parent IRQs to child
 drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabio Estevam" <festevam@gmail.com>
Cc: mfd@lists.linux.dev, imx@lists.linux.dev, Frank.Li@kernel.org, lee@kernel.org
In-Reply-To: <20261209172634.330445-1-festevam@gmail.com>
References: <20261209172634.330445-1-festevam@gmail.com>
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
Date: Wed, 09 Dec 2026 17:39:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: mxs-lradc: Fixes tag cites a85a6c86c25b instead of
  ead25133e935
--

commit 14ccb60825469e75a4ab6d9b94ff93899af76479
Author: Fabio Estevam <festevam@gmail.com>

> mfd: mxs-lradc: Pass parent IRQs to child drivers
>
> The MFD driver stores raw DT interrupt indices in IRQ resources but
> registers its child devices without an IRQ domain or IRQ base. The child
> drivers consequently receive the indices as if they were mapped Linux
> IRQ numbers. IRQ index 0 triggers the platform_get_irq_byname() warning:
>
>   0 is an invalid IRQ number
>
> The children then try to recover the indices from their resources and
> map them against the parent OF node. Besides duplicating IRQ names in
> the parent and children, this relies on invalid platform IRQ resources
> and fails when IRQ 0 is rejected.
>
> Resolve the interrupts with platform_get_irq() in the MFD parent and
> store the mapped IRQs in the shared LRADC data. Drop the child IRQ
> resources and duplicated name arrays, and have both child drivers
> request the mapped IRQs directly. Map the MMIO region once in the
> parent and share the mapping with both child drivers through
> struct mxs_lradc, removing the child memory resources.
>
> Tested on an i.MX28 EVK. The mxs-lradc-ts driver probes successfully,
> touch events are reported, and the touch-detect and LRADC channel 7
> interrupt counters increase as expected.
>
> Cc: stable@vger.kernel.org
> Suggested-by: Lee Jones <lee@kernel.org>
> Closes: https://lore.kernel.org/linux-input/CAOMZO5CgTzo6GuXptD4mFTN=3DUs=
JJqpkixDW1Q64gqZGrij8+uQ@mail.gmail.com/
> Fixes: a85a6c86c25b ("driver core: platform: Clarify that IRQ 0 is invali=
d")
> Signed-off-by: Fabio Estevam <festevam@gmail.com>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Acked-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

[Severity: Low]
Should the Fixes tag point to ead25133e935 ("mfd: mxs-lradc: Add support for
mxs-lradc") instead of a85a6c86c25b ("driver core: platform: Clarify that I=
RQ
0 is invalid")?

That commit only added WARN() for IRQ 0 in drivers/base/platform.c, and
returning -EINVAL came later in ce753ad1549c ("platform: finally disallow
IRQ0 in platform_get_irq() and its ilk").  Neither introduced the mxs-lradc
bug; they only enforced the existing platform IRQ contract.

The raw DT interrupt index resources were introduced by ead25133e935 ("mfd:
mxs-lradc: Add support for mxs-lradc"), paired with the child drivers in
6dd112b9f85e ("iio: adc: mxs-lradc: Add support for ADC driver") and
d81ca730e3e4 ("input: touchscreen: mxs-lradc: Add support for touchscreen").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209172634.3304=
45-1-festevam@gmail.com?part=3D1
