Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181713;
	b=G6xqfEXCEH0tg6xMl/gSw9eDZ4pV/vPYUdWVP2D/qQkMgWnWPqrVMaHMZprAhA4yOdsT
	 b2i0QaJguU7/YJbSF0BSq3Vt0eZJDl+uJooCGtpBH8wOow0Pnc87UF9QegD8vOGJOhW7F
	 H9SCbHXj8kqTHEzV4KJ1ofDNHWoRtlzCl9G738N5bamCWK/CKn9TsmXRGT4HoLbGnI8+S
	 1FwVh+Y/lSfjFNhASSilY1jL0paurtWRwFAIwiTeAH+etyCVB3Gv2HWOi+AJ+DnTFMAuO
	 fGzHlouyh0Y3Web3ENLGZ6htTTqTZoyJsjp8Dtv538o+061yxMrZXvsFyQkztJHaKZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h0xQV0JuFEwuO60/XWCSVicYH81nQNxddzX7TR8Xksw=;
	b=zMZoWpH9IIH78rZvY2PrMRUXaLHYPID9s4Kq+g+8YjmsrfXfvmkeyICzqBW1bvFZ1dLx
	 95TkUPoE8utD3znvXAdR7U6BmaK1svkTXysRUly5NA2/99I7CWlqz4vI74wXwze+5iFJr
	 zfHl/MHgdw0SIBKhm5d/uFuRafRYwv8/JDapkSNvy1qgRJculw7EOOr/Kbw00hTmkczG/
	 /8tEUqvUKIRGzcI/6x+tixTpszxRZx/RdL/cYwS+fw5/wXbfd74LDzcNcgifpmn5GN2re
	 aJtm7JxeT7jrrfAgpv7ez937hKXUnKyP9U0jUf2jGJfo47T21KmpdYBft+rjI2mX/EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b27vISQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830DC606A31A
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 06:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b27vISQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038FA1F000D9;
	Fri, 25 Dec 2026 06:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798181713;
	bh=h0xQV0JuFEwuO60/XWCSVicYH81nQNxddzX7TR8Xksw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b27vISQ1vDbY7UupNQnyku2w9QJ4Syi1ObpmswgBZM832XvThewf6skiaZBp2YvQt
	 xSvY3pMl5VO4BBEhsI35ZSS1Z/c6SFfJYSTSaDhJm/CzshWKIu7/FT9kZ3gWCQK4RZ
	 eaDAPt1oKW5r1KhwCuMpDSlKv2pcrrelfPoCF7GEiAuNQLiKWH5JNUP9h8gwyaGiQj
	 upvVxgfuoO4oLfr4bTAA9+X6eKzgSt5il66A4oDQMqJq91OLcwtcHnbOSMBTYSB0xY
	 QQJl0nfuYseVWUOjMBuam9IMoZyht/zQSMVvgG6mCfLngii0Z2gGJ6YkByGSrRnOBS
	 vJg7+7NuqJcvQ==
Message-ID: <sashiko-outbox-287963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] thermal/drivers/imx91: resume device before devm
 clock teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225064246.147738-1-congnt264@gmail.com>
References: <20261225064246.147738-1-congnt264@gmail.com>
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
Date: Fri, 25 Dec 2026 06:55:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] thermal: imx91: unclocked MMIO and clk underflow on resume
  failure
--

commit 3fcddebfedf06a2f8415f7fb6cd2fc81527e644c
Author: Cong Nguyen <congnt264@gmail.com>

thermal/drivers/imx91: resume device before devm clock teardown

This commit replaces devm_pm_runtime_enable() with pm_runtime_enable()
and a devm action that calls pm_runtime_get_sync(), disables runtime PM,
and drops the usage count with pm_runtime_put_noidle() so the device
stays resumed for subsequent devm teardown.

> diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_ther=
mal.c
> index 081e9f8128868..834f4cc739e71 100644
> --- a/drivers/thermal/imx91_thermal.c
> +++ b/drivers/thermal/imx91_thermal.c
> @@ -172,6 +172,19 @@ static void imx91_tmu_action_remove(void *data)
>  	imx91_tmu_enable(tmu, false);
>  }
> =20
> +static void imx91_tmu_pm_runtime_disable(void *data)
> +{
> +	struct device *dev =3D data;
> +	int ret;
> +
> +	ret =3D pm_runtime_get_sync(dev);
> +	if (ret < 0)
> +		dev_err(dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
> +
> +	pm_runtime_disable(dev);
> +	pm_runtime_put_noidle(dev);
> +}

[Severity: Medium]
What happens to imx91_tmu_action_remove() and devm_clk_get_enabled()
teardown if pm_runtime_get_sync() fails here?

If the device is runtime-suspended on unbind and resume fails (for
example, due to dev->power.runtime_error), tmu->clk stays off.
imx91_tmu_action_remove() then writes IMX91_TMU_CTRL1 with the clock
gated, and devm_clk_release() double-disables tmu->clk.

Using devm_clk_get() with an explicit clk_prepare_enable() and a single
devm action that calls pm_runtime_disable() and only disables the TMU
and clock when !pm_runtime_status_suspended(dev) would avoid resuming a
suspended device during teardown altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225064246.1477=
38-1-congnt264@gmail.com?part=3D1
