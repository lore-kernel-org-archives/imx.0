Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218835;
	b=FJF4fCRKcXzePQUP7EMIY9RYS4DuwYqg683ETDTr15S0ycCwG7OlrgncdVWLuwa8YoGJ
	 pQIifUdCzzt3RvU/wTndeV/psNnjA35dBH9TTJVRQtJgpRz2RaaBgOyfrT6DHVAb1eAwq
	 OS2/0SK8UTkCW4SkEcTPaQOs5oye8eedd3X0nD+gUbKupzNzZPZbQKSC6zdsHtxdIqBQH
	 amqkn+t3cZzuOrukcQnbaKR/wTFyjIQRsaVbGx3Fo+onc9Xbuphe9+HT4G3O9LnuRKed2
	 2NdtUTIOVc69QJo71uu89IzuJhfaZr8+W9vSqFLQW7Qz0F+A/0JnSbKb6RAbJYJAWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218835;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Am36MSsX8gMNybremiGsYc5XyBpRlEg1TDPMD6eq+QI=;
	b=hOsjexN6MAkwVdwlNAHYRQ6kZtdfCzmSdY+OKpbHnXtaU788xRGjSxVf8Ht009xHUfss
	 ibxzKtShRSJNvLD6FKx0umcpra+xIep6YjLWaP4/MBCtIFXiwTXDNNxUKfqP6fK/qgped
	 ybPmzsEKwz5u4VAzuGtPsGWfA6eA0zPYbjjuo76N+7xe/WZ86U7vVnabSuLoBRADtbGGD
	 +SVRvTGYXmLxKFQmlkYwic3DFcQwHTO4DVQqB8oHruD5G3MYoysdpMi6ih5RJoKEw5BVF
	 EvWIfOrSnu66Sl+S0Ie1Frx1Oiu6x5+0WXNe/SR9YkFqnKb4EgT/uOIQfeuqeizcGjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqYOXsfy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD41606A31A
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 13:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqYOXsfy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 153251F0089A;
	Wed,  2 Dec 2026 13:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218835;
	bh=Am36MSsX8gMNybremiGsYc5XyBpRlEg1TDPMD6eq+QI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dqYOXsfyCF8BBiDCgO8HtnTfP03Gbe7+/ILN+t/4CB14T2Ghx93/qbPsE2gtXuKQL
	 WcYmuwGlz9LW1NGJuABOEPM4YmIOf74pELpjLM0NDCS83JT0Tf+3PW7e97oyD2ZALn
	 imrX+QxQMdtAk3qXHjE6WekvZ4BogtPdHvL7cpwDHHgFTjQ6Zj4TKcufnCgTEAeWlq
	 cNuBGbjPGjzvty8ccX3UlyWAAGwhxq9C5PRE8oKAi6ogftHunWgKo/Kmr768/Bcdeg
	 Mx4PaDA4L71snKFKh4MWDRamJ7O58JaJJWWjM86VhgyUsuBg9gjIbyavZv73+HplKx
	 Ay8Jf66xSd9BQ==
Date: Wed, 2 Dec 2026 14:40:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: soc@kernel.org, Frank.Li@nxp.com, kernel@pengutronix.de, 
	imx@lists.linux.dev, jaidevshastri@vt.edu, ustc.gu@gmail.com, vulab@iscas.ac.cn
Subject: Re: [GIT PULL] drivers: imx: updates for v7.5
Message-ID: <20261202-slim-skink-of-support-a21fa2@quoll>
References: <20261125171832.3067690-1-Frank.Li@oss.nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261125171832.3067690-1-Frank.Li@oss.nxp.com>

On Wed, Nov 25, 2026 at 12:18:29PM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank.Li@nxp.com
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/frank.li/linux.git tags/imx-drivers-7.5
> 
> for you to fetch changes up to 398d92968e2c35be7788df3885ab6bd885b0b6ab:
> 
>   soc: imx8m: unregister the soc and cpufreq devices if action setup fails (2026-11-19 16:19:04 -0500)
> 
> ----------------------------------------------------------------
> drivers: imx: updates for v7.5
> 
> Fixes:
> - soc: imx8m: unregister the soc and cpufreq devices if action setup fails
> - soc: imx8m: fix clock reference leak in imx8m_soc_prepare()
> - firmware: imx: sm: publish the protocol handle after the ops pointer
> - firmware: imx: scu: publish the SCU IPC handles with release semantics
> 

Thanks, applied

Best regards,
Krzysztof

