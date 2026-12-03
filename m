Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291190;
	b=rAgLSizBh3DeH0CWpmHuv5NNMRGoxWFCqdz5YvDhPhZHLV6vMKNLXr8S4qQMi+ZuKW9c
	 HEy0WFLEULcU24OFWHaa6Wwl9eAiSiGUjW2Aeq6bbqnngJV8w4IRPsJwZ4d3/dY8odgLQ
	 L8V5PmTD/kED/gUrHNTJ9Ouc7/tMrF0mgeoTs/xO4lgWZ3WFxZBKz7XRQfI3xaNnIB/Qb
	 FdvBKNpL7IDJzY3FIwStzRa/xlmGA+PyswkO3byeIh5OygNatsSzld24cgyCMQzpeSeWC
	 14eKGnMznLZnogfRS6hjQDTtLk5pXJiXigdykzdsb9y07wOh9LXBVCwsCQW3958QOqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291190;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=isDlMg8aGRkx5nFwm/gUUtSiq1n8cQ0JfNPCLBDhH8g=;
	b=B1u49Q29yehf/pkrrg1Q3je2yYm1w2kkcQnL+Ih0rPIrKyfN2DiiLvvvZECcJCuLYDA2
	 +Jcdu8vCkACsAVf3hCla/3dO4W/Ak4k4uaRKF/9qKncYWdy97VRuG1sc1gi5ATOe9JW/7
	 6ftT8Js9SoQ9BOxHPFdlYamE55udUxxsjm03CJbsQzY66gHeT1+Rt/AkJ2ocsXFRC6wpQ
	 CblNlhZXhwWjGGir9YsYbqpXhuM+D7m90BTCcpItPvLeL9rM10sf55MjJQGm3RA1vgLMG
	 oJL31FwzdH/qG6oYSRWMgFXWtFwVd0WiCOf5+0aCm/Zn0GNO+ZHMUT8vpqEmqgAnzhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2Vu2PhF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D04606A33C
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 09:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2Vu2PhF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D69271F00896;
	Thu,  3 Dec 2026 09:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291190;
	bh=isDlMg8aGRkx5nFwm/gUUtSiq1n8cQ0JfNPCLBDhH8g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i2Vu2PhFfxRaWtP1pWK0SCUOOxCDS8GCt9xrnrUdltJeuvTaQUcl6XTf91/oUs+1c
	 1rup5TfM0kcaIDlC+k+Etaifjb4ZcbrhRbRerKneWh54V4A++guebcDz2zSZCNiCQi
	 awfsl3rVXa7e7dKz6V01jp6fP1ZggVa496rKKPmK1OPjb/rePVyqIwi0wCz0P+7Jca
	 Rt1yIyxIf7Wx03MbqP5TyPSj4vVlhZIpV29KpN6InpQimLVDbSfDXXUuSrzR9Gy1+W
	 mxWIIhqu18her7g+HIO2dkiqBWLZAYLk0EgZTZYxuAB39ehf9Hsfjl7qrYv0Aqm89W
	 k7x8RQgcrwuIg==
Message-ID: <sashiko-outbox-247497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/8] irqchip/imx-intmux: Don't WARN on malformed
 interrupt specifiers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Fan" <peng.fan@linux.dev>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261203-imx-intmux-v2-6-a6db1eed3b5f@nxp.com>
References: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
 <20261203-imx-intmux-v2-6-a6db1eed3b5f@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 09:46:29 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] irqchip/imx-intmux: missing Fixes trailer for commit
  2fbb13961e74
--

commit 14870f9b46fe1eda35fb46aa8429184e92a348d1
Author: Peng Fan <peng.fan@nxp.com>

> irqchip/imx-intmux: Don't WARN on malformed interrupt specifiers
>
> The xlate callback validates the interrupt specifier cells, but uses
> WARN_ON() for checks that can be triggered by user-supplied device tree
> data. A malformed specifier is an expected, recoverable error, so the
> WARN only floods the log.
>
> Return -EINVAL without the splat. Also reject source numbers beyond the
> 32 inputs of a channel instead of letting the association hit the WARN
> in irq_domain_associate_locked().
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>

[Severity: Low]
This fixes the xlate validation bugs introduced with the original driver.
Should this include:

  Fixes: 2fbb13961e74 ("irqchip: Add NXP INTMUX interrupt multiplexer suppo=
rt")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-imx-intmux=
-v2-0-a6db1eed3b5f@nxp.com?part=3D6
