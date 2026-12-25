Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167588;
	b=b94HsZQ3W0B/cSCGftYJdgWXEaXB/Kq05DIZAKtne1/bFWnjhnkNDs1XSdN8CuKhBy45
	 76wCCRM20cpvo3oea8jkL/AbQz8Obj7FjfDYkUOvwvisxKv5FVsZEKGhM0FKAGfymvpmm
	 RMyFogCrkqdjkvDRy0RgsYwQ0vEmA9FdAL4OvQkVB6DzneChKoZGVxe1ci9Dr0VFgzGVe
	 A3x9qJb0xk3GzVY8NgtC/N9rkuVH9ri0vmfyUMENCtU8I8sEOUqanFu/u8dmAGPeXVLdv
	 O0xuOFN9e6nAkSg6E3lXglsX0nifi9DVhTL2vaHmLfsrADpoQ7UrShKJVh7MaR5V/NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EpqiN/ktnAK9LtsUKcp7Nl1nDJG0UgPpHcIjLXtpfGU=;
	b=nrLHfqmnYOWO55H+StkzdcH3XBMN3dTgfFuAOD3qyNwEyrI7I0H/YzNirRVsKktu086z
	 K7a2IkSjWGa20uW26awjIARTXSbZ49Y+R+jVwkpveZPHRePR3O4P+nTBZsLqRAXaxyOhE
	 E1K/7Fpv9md3uND89mOcngogdPk6zodAA6YnOt3qyytAKtQzu+ej2uvoYG2I8mcoYBFTC
	 Ro8W0MVPSI7k+wm3Om1M7Xj6U9DI+7zkQ+XibDDc3SuX5e5rN7iBiweuIb1PYkkaSTjKH
	 Nrvyklqc8070rx7nvWbqQgPWt4saCGI5FyISRi5Djuby19N/TH8Ct+2HfhQsfuI0Tqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRRj5RyV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6222E606A31A
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 02:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRRj5RyV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7906F1F000DA;
	Fri, 25 Dec 2026 02:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798167587;
	bh=EpqiN/ktnAK9LtsUKcp7Nl1nDJG0UgPpHcIjLXtpfGU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dRRj5RyVYRz7kRy2tIZGMH404qgWqdERPcD/mBuJ9gLzlygAHssrEi2f64/0U6SCq
	 AuQZARfzoyf5zygGTy3wZOY89jBcnGkqC3by4XgxwEqi2zYAvOWLi5BDpDTRgNXfKL
	 RZ+/PpJ8GZjAI7HWMylHzeLpggKbhXxAYfSQyswVIpiRwpb6IbyTl8yaYbW4Yx0XHs
	 I3MXbYt4gGpfBqLwi7pPd+mZ6HQOs4mkkaTJ8uRWB0p44NGRLdQwpChV15eD4EBizE
	 mxqunP2zp/mtM3W7qRgs1ruc8301x/EJBJ/WvzcqBFn0W7Ml4rrWNTvxHMb4DIPBx5
	 Lv0U9SWblhS8w==
Message-ID: <sashiko-outbox-287859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PM: runtime: Disable stale wake IRQs after system
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U2hlcnJ5IFN1biAoT1NTKQ==?= <sherry.sun@oss.nxp.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225-pm_runtime_wake-v1-1-01f9c6351e7f@nxp.com>
References: <20261225-pm_runtime_wake-v1-1-01f9c6351e7f@nxp.com>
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
Date: Fri, 25 Dec 2026 02:59:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] PM: runtime: sleep in atomic via disable_irq_nosync() in
  pm_runtime_enable()
--

commit e5b0b264b30d72be1b6f68b750d2a0479dd595bb
Author: Sherry Sun <sherry.sun@nxp.com>

PM: runtime: Disable stale wake IRQs after system resume

This commit disables a device's dedicated wake IRQ in pm_runtime_enable()
when the device transitioned from RPM_SUSPENDED to RPM_ACTIVE while
runtime PM was disabled, and updates dev_pm_disable_wake_irq_check() to
gate disable_irq_nosync() on WAKE_IRQ_DEDICATED_ENABLED.

> diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
> index 344e0c4372808..a4cb1b4145e6c 100644
> --- a/drivers/base/power/runtime.c
> +++ b/drivers/base/power/runtime.c
> @@ -1651,6 +1651,15 @@ void pm_runtime_enable(struct device *dev)
>  		dev_warn(dev, "Attempt to enable runtime PM when it is blocked\n");
>  		dump_stack();
>  	}
> +
> +	/*
> +	 * A status change while runtime PM was disabled may have bypassed
> +	 * the wake IRQ disable in rpm_resume().
> +	 */
> +	if (dev->power.last_status =3D=3D RPM_SUSPENDED &&
> +	    dev->power.runtime_status =3D=3D RPM_ACTIVE)
> +		dev_pm_disable_wake_irq_check(dev, false);

[Severity: High]
Can calling dev_pm_disable_wake_irq_check() here sleep while holding
dev->power.lock?

pm_runtime_enable() holds dev->power.lock via spin_lock_irqsave().  When
WAKE_IRQ_DEDICATED_ENABLED is set, dev_pm_disable_wake_irq_check() calls
disable_irq_nosync() -> __irq_get_desc_lock(), which invokes
chip_bus_lock() and chip_bus_sync_unlock().

For slow-bus IRQ chips, those callbacks sleep.  For example,
imx95-phyflex-libra-rdk.dts wires PCIe Root Port wake-gpios to a
gpio-pca953x I2C expander whose irq_bus_lock() takes a mutex, triggering
a scheduling-while-atomic bug during system resume.

Dropping dev->power.lock around the call on its own would also race with
dev_pm_clear_wake_irq() freeing wirq or concurrent runtime PM transitions
once disable_depth reaches zero.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-pm_runtime=
_wake-v1-1-01f9c6351e7f@nxp.com?part=3D1
