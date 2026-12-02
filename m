Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248364;
	b=Ft6cISv5duPaFFYW2cT476gKEhDLfPCXzaqGKXU/gXL9PT4Hh1lyvh4GwYhgBeysco8x
	 5jKfQS/bpcl4d/BaosfsZ7tlGXmsVgdk1GIZCF2N6Fmy3dsBjSnNWwJ2582G+5Imb3397
	 VrMa5VfEs4d0fvA3okdeFu1QclvfPsYC1sIxpMCslkAJBWTiyaUN0xsr9dp1Jvx7WT6d2
	 VKD0hIisYoUsFewq42AZvsE7EbqsnNXRDUJYB3NQilsJFBfc80ROqf2/XFnUvEnM2XYjF
	 Po2Z8LcgRFJvH3Na56B2MiPExcar/cWunAWK8UwFBoFBQ4BXmG6N4dsF6/1vvP3w/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248364;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=UOU7rbUgl7lUeSjU81RbRtTVhputHUsMpGk2ow9DIeQ=;
	b=oDFNL7vPB67mto8OIy/QFtrZrH70CXv6oZHB0nHFo5F7wlrMwOzHTOecmHKg491yTmWW
	 DUzemwqD8QUqq2AmFr1qMcDTv5F5GP+s35z18c1Slxx58diag239sjQ2mlPsGr53shWU5
	 mHCGm5CWY4GMvYee4tiVL7pFOGfCsizaPeeGbnWDOsbiuKa40CTHWfxGQ+IqqH/bC38t1
	 yVXDa4BsZIW3K7boStebOvnst0Ut/MLHADZRw41trfQecE1i6mLUF7OULRnaikkDEEylk
	 yMFPOqC8VsgzwGdbdokn8hBB8383w7ovZ8PtxLrgzcwdco16qx2WXciQUx069yDtiqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Rp1ZWKVk;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F56606A32F
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 21:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F56606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Rp1ZWKVk
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1F8E44E41845;
	Wed,  2 Dec 2026 21:52:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E315D6075F;
	Wed,  2 Dec 2026 21:52:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 57D6F11EA1DEC;
	Wed, 02 Dec 2026 22:52:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248357; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=UOU7rbUgl7lUeSjU81RbRtTVhputHUsMpGk2ow9DIeQ=;
	b=Rp1ZWKVkMevl2bSx/Z3W4SSdV0TKO5CfEp8PQkW0AgbSZoihRA12mw+tpGvVKcOmJJMal9
	gxsPyeJVrELLIohYb7B6GVOtJFsf7H2XqluMJuca7SlLCFZ+CgE1nF+SqvYQEavg5RviJ8
	j8iSVt7ARdFNoC/NvDc9z2xIGB0qIV1J7ok10pH6h6tbEX4h6Vy2x9xR3g0roVEqwIh1bl
	qWfRpuUIJEHE8CJ0a676WeIqpkeEZApgDL5N8Wjo0qgIDm+ULE0S7GpT3VaV/7A4uiOnZk
	5dCgHy2lZeLOr9mF/H6L5rfrg4B17vudRFhALMg+Xj5zq0hYRW3YzL8aFwNmMQ==
Date: Wed, 2 Dec 2026 22:52:35 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Miquel Raynal <miquel.raynal@bootlin.com>,
	Joshua Crofts <crofts@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH 0/2] i3c: remove redundant
 pm_runtime_dont_use_autosuspend() calls
Message-ID: <179624834707.683576.6582110326645879662.b4-ty@b4>
References: <20261107-dont-use-autosuspend-i3c-v1-0-80a1546354ce@kernel.org>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261107-dont-use-autosuspend-i3c-v1-0-80a1546354ce@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Sat, 07 Nov 2026 12:06:22 +0100, Joshua Crofts wrote:
> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
> driver core is now responsible for undoing any
> pm_runtime_use_autosuspend() calls on driver exit.
> 
> Remove the redundant function calls.
> 
> 
> [...]

Applied, thanks!

[1/2] i3c: dw: remove redundant pm_runtime_dont_use_autosuspend() calls
      https://git.kernel.org/i3c/c/148ad8c7d3d3
[2/2] i3c: master: svc: remove redundant pm_runtime_dont_use_autosuspend() calls
      https://git.kernel.org/i3c/c/d14ad3ac87c0

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
