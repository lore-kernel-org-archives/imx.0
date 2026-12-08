Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754769;
	b=UgK4N5hUsdCfubGx6sCMF6etytuuM1u7rqYXWVe8MIfZ4nxDG6wEXyhFPiBdDv0IQTjo
	 A6kYwtldRJNbEPE/nHRIeImUAvgobd2w1fo15LbVqf+vTWgK0lTvnbRxeZQc9uarU6pFu
	 p89djtQBdlOnccBVM3JfU19p150RBgllLHnvw9C1j3rKbKWzEzzByZHqAOZP4nA0hvvt8
	 ZEXjtM3eAtICZOABaWrqwh6E60auPHlVvwt8R9PXzrel+LOqAFbjCZZf5QypSxNvH/X1P
	 BPG65NXZXg3HLgXwAVXcBpRvLnCzXGn10vN4KfqLzHoNoDrIkV+HmmQ9iuA6ndWn+vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754769;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m6Ycsp1uC9LS/aW9eqb8acvfvrw06H0aG2+bkxR/ew8=;
	b=zcM1OBQYiZ3s2Pp3XoTokt9kIt8VnGcXy+/EGeLEgVSX9jwNc7f5vACwfOQ3apqQ02nM
	 wQO11L24qGfmDjesfi0Q3rDNoxEJZ2gQ7p09LcHivl+uGJnYKK5ufFF0LMJpYBg2egl3Z
	 m/vNI+5Iv377ZleQ+8+Yy8TwtNAG5T821rn9QiDsQv3lTHkQU2BOtI6+m0rBISmDEb+Hg
	 KlITG4859ASVzZIknpPg9H/nhMAJHSYLf1jyup1J2b4raqLKyi3kJ+CpIKtKtI+lZJTlt
	 sugbDdkp+pDB5LNt80RUtnhltwFM359/FMr09mg2+sDzkraghkShSYivY5pa3S7wQ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFB2+L0t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897AD606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 18:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFB2+L0t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 188591F0092B;
	Tue,  8 Dec 2026 18:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754769;
	bh=m6Ycsp1uC9LS/aW9eqb8acvfvrw06H0aG2+bkxR/ew8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oFB2+L0tMI9zfCiH+i2N9pqMrXSnsGrLiiCUt63wEPrkNc2YTXlOY0ewHwMF5pyKQ
	 UE50nWuzvtEqd+uZQwJ/bIseEXjM3A04Xaoj2Pye5DhoLq96Bl//ovkQAxzJSVquT0
	 Az5p2+i1PBc3S4RtejWmvjXT6CGVSeWvpT6cpDA+Cj/l3QeFjtm5ugMVqKhaEDRyzm
	 wF+NylGEasN3SU8UOAXdAOdFb3cZtlSvUUFaDur0yXV1jWrbabibeVaecY/OS+niWI
	 dM10kGFMFRq/G1yYcfuLRa+b0wQM6FfxF5FJP4fWUQ7pQAp/xTf/vPXh3Hd+VN7OMG
	 q5R7k1XfDsf/g==
Message-ID: <sashiko-outbox-257256@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] i2c: imx: do not carry the interrupt status over
 to the next transfer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261208181036.1795541-2-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
 <20261208181036.1795541-2-mehmet.fide@gmail.com>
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
Date: Tue, 08 Dec 2026 18:32:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] i2c: imx: clearing i2csr before i2c_imx_start() races with
  i2c_imx_isr()
--

commit bf18b93102ccbffa0ca8cce9e0727e9d92296339
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

i2c: imx: do not carry the interrupt status over to the next transfer

This commit clears i2c_imx->i2csr at the start of i2c_imx_xfer_common() so
that interrupt status bits from a failed DMA transfer do not leak into the
next transfer.

> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index 89f2b764bbc49..f20727ffb5cec 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -1657,6 +1657,8 @@ static int i2c_imx_xfer_common(struct i2c_adapter *=
adapter,
>  	if (result)
>  		return result;
> =20
> +	i2c_imx->i2csr =3D 0;
> +
>  	/* Start I2C transfer */
>  	result =3D i2c_imx_start(i2c_imx, atomic);
>  	if (result) {

[Severity: Medium]
Can an in-flight i2c_imx_isr() still repopulate i2c_imx->i2csr after this
assignment?

i2c_imx_stop() clears I2CR_DMAEN while I2CR_IIEN is still enabled and then
disables I2CR_IEN without calling synchronize_irq().  On SMP or threaded
IRQs, an interrupt from a prior failed transfer (such as a timeout or
arbitration loss) can finish in i2c_imx_master_isr() after the next transfer
clears i2c_imx->i2csr:

CPU0                              CPU1
i2c_imx_stop()
  clear I2CR_DMAEN
                                  i2c_imx_isr()
                                    i2c_imx_clear_irq(..., I2SR_IIF)
                                    spin_unlock(&slave_lock)
  disable I2CR_IEN
i2c_imx_xfer_common()
  i2c_imx->i2csr =3D 0
                                    i2c_imx_master_isr()
                                      i2c_imx->i2csr =3D status  <-- stale =
IIF

The next DMA read then sees I2SR_IIF set in i2c_imx_prepare_read() ->
i2c_imx_trx_complete(), returns before the address byte is sent, and
silently reads 0xff bytes without an error.

Because i2c_imx_isr() is registered with IRQF_SHARED and does not check
I2CR_IIEN, a shared interrupt firing before i2c_imx_start() clears
IMX_I2C_I2SR, or during i2c_recover_bus() before the retry i2c_imx_start()
(where i2c_imx_bus_busy() clears only I2SR_IAL on arbitration loss), can
also re-enter i2c_imx_master_isr() and set I2SR_IIF in i2c_imx->i2csr again.

Moving the clear of i2c_imx->i2csr into i2c_imx_start() right before
enabling I2CR_IIEN (after clearing IMX_I2C_I2SR and after i2c_imx_bus_busy()
succeeds) and synchronizing with in-flight IRQs in non-atomic i2c_imx_stop()
would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208181036.1795=
541-1-mehmet.fide@gmail.com?part=3D1
