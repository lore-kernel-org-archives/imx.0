Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041973;
	b=jLVfK+bWdbf9k13ToW2H9T8iFhWwCxqh5OamoNePyvJGtVOSI8JNK4CIQky3w09g8f0t
	 GelCEAoetZFnFeO8gYVOlLm8YoRmdUcx8kgRczj05YtumMSFbDn4sf+UuiEd2otKwm/DT
	 adbM87DzezJHztEPalBKSWpGCsJpBUmVXZdnHmLUbWnjaIwXwU/gRL6sIQaYW4zwE0UK6
	 apM4Fu2BHS0UhCMeavGWRwrhZEngdDdML0F/Va6jMU5xtIM16YOdcpJSxG6/ThE/vjTWG
	 k7/GXjbKOhLzFCv+/mSuIhyFJkjXq8e6012PXo2JXgDIzyS4pqlNAq/zgm4G63utztA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0Bj/gvRn8Uy8exJ8yGRUpwSdv3TTcXQaabBBwE93dj8=;
	b=IkjwoNYZa0+3NyCCWkviQrnxZaNg8R/QgG0ISNk/MWBGosvS+XrBbx8ZLhREVQ0GXeAA
	 /yIdFlDEXz4WWwPrYDIHBzYrHFYhP1ls+uxbZoo1BVEuHtYmo+vRX3QpnE07IEfKA9lvv
	 rhEX020QsVY/wrLd2rZx/h6RCH0p7M/In9yS+zjFULFNlBgzsWJgvRmMNp3IyhSS4CkLp
	 r4hNLVXjRTbLbEC7cvW9GY197wXi9FIqrMktOAYD5O7Df7CldrfcZIENzgjR0lb81RRqP
	 KQ6bHkd+4iPv/IaJ9EDocSIqbBgjo3aKtrZC9Ty9tsKREreCd5YKN7XXwQDTWFvAQzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRJ9dqwA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D852606A325;
	Sat, 12 Dec 2026 02:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRJ9dqwA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33E591F01562;
	Sat, 12 Dec 2026 02:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797041973;
	bh=0Bj/gvRn8Uy8exJ8yGRUpwSdv3TTcXQaabBBwE93dj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QRJ9dqwA+DFphPUzrmGgcYE/4oM+Rxzqn/nyMth9zbNieJxqy5ZNmzsfZktZcP46/
	 /vBla2vPEfzMxb9KZ41IysufcNHVTcMpd4dh2fIUfyb6oHlk1XOC9NBLJMZ+3tNOBZ
	 qG6+3eVYeDoAB+t+bBDa5P7irka1G1xWsCjtTLcexndNJC3qjSHQ25CTOcbRygleAg
	 ovbehlNeq4VhN9vOPuNvOs9S0y7sSLw1Ht3iRr+dV8U+PjyGVcDCVh+8psN0/vMU48
	 xqbmFTUhKS66wmH1J4rjA7wcPAlNHuqfLRwDICezMJs6O/yNWzynsYFfbMsohxH99k
	 IEmb8xXnvMdeg==
Message-ID: <sashiko-outbox-264887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thinh Nguyen" <Thinh.Nguyen@synopsys.com>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>,
 =?utf-8?b?aW14QGxpc3RzLmxpbnV4LmRldg==?= <imx@lists.linux.dev>, Frank.Li@kernel.org
In-Reply-To: <a032dea1c7ffd863af1480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com>
References: <a032dea1c7ffd863af1480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com>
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
Date: Sat, 12 Dec 2026 02:19:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: commit message omits skip_phy_init from prior glue
  properties
--

commit ee66bbb8b036cc743d5d22e362393ed9f9f09df4
Author: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

usb: dwc3: Allow glue drivers to override all dwc3_properties

This commit replaces the properties field in struct dwc3_probe_data with a
fixup_properties() callback invoked after DT and software properties are
read, and converts the imx, ls1028a, and qcom glue drivers to use it.

> struct dwc3_properties holds all glue-overridable properties, but glue
> drivers can only set needs_full_reinit and gsbuscfg0_reqinfo.

[Severity: Low]
Should this also mention skip_phy_init?  Before this patch,
dwc3_get_software_properties() copied properties->skip_phy_init as well,
and dwc3_qcom_probe() set probe_data.properties.skip_phy_init =3D true
before being converted to dwc3_qcom_fixup_properties() here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/a032dea1c7ffd863af1=
480c763466f8b127f830c.1797040684.git.Thinh.Nguyen@synopsys.com?part=3D1
