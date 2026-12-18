Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559057;
	b=T2cO8QpMEOsNDLNJMDyf3sHDYDMdmKCX3Z0DHmP6jvOCK2zV4bbGtRksrHZH+qXJDktj
	 n8Ngw4BFcZl6EtFOmBrwbgq20vfFuXCgg0qZO8peeElBo3c4QiCJiUHT4ioEKuTowH02q
	 YUirC54YwGmd2pk0eUw1Fx5md7GBil32JZWBKYn6PA4nxtIty/WJgxL7KEQGPofzLVLyI
	 1dgiAEcpdjbCbEHWTHaKHrf7o7bUx3RqIcpIZKrwnG2NIhi4U+P33zuGy1En0B3lADEzL
	 vxSMZG0Dn5JzkTO8D7Fs9Hy8h2+WsvbJBUXuG/srLgGft+D1ZnYvzC9qhQLNz9wpgaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=WMNk9l/yg9M3T1H7iS2aECQihukhEIIrR2c3SU0M2mY=;
	b=iKP4LbYU3yrQ3JIkY7UMLk0yCCwbB4r9i+0ybnCtW0snu0u3LOsYVMP26H6EQdT6XzHg
	 iIdmP8T3t+Vnel/DDSSGelcRLJjEa9MfSxQBj4NEt/QXkD2RF5KX5VXGMuW8QurVviKCx
	 7fe573IxPd0hHgMaWt+cNQHr8OURb8CGG6RnzhHmkkal1485V3FqCkKyJPWGVHCd8xar5
	 KXl6ZJ4Vhpkk14xxp5m0AzgXAbru2VxC0vVo8WUIBaiwjFYaz6oZ0EqGRgGKfD3X8VAq0
	 ugI3AQtpQmhxM5gcJg+K06rsz0sUYzXFS4RILvR97LJtfHcNLfOO7plSthCbw0GAz7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHjON2mU;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C581B606A69B
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 01:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C581B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHjON2mU
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso733281a91.3
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 17:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559055; x=1798163855; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WMNk9l/yg9M3T1H7iS2aECQihukhEIIrR2c3SU0M2mY=;
        b=hHjON2mUuFBttAil0JinIFqwi+8+qkc1OnM1QkX86TfHIgQBhdW+mWwUC0cglZkXQT
         BIIFY1OXzuEsNSBWe+N3U6HxBXaQpSEfKenQvUgZQlxp+5wFMQJdevrnrmx57q3SBzny
         23wV5QtM3NlLKvUPeH9cx0afP5vj1OwH0OnMRisHIT2dDbhGFIuNDaY9vp7hkxwPAeHq
         /vU+avHBWKp0Vvs3QlafKOaq5hctyC3LfiIuhE99n0JmkyLq806UHFc+1148fKNGpMTc
         2PCKpEfRzHkR4KFQLqSFj6fGB/+NiiPuWS5naxLfYLeaTIrRBmMDMdvd2UCNDgHW3kVD
         XWjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559055; x=1798163855;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMNk9l/yg9M3T1H7iS2aECQihukhEIIrR2c3SU0M2mY=;
        b=CGW6Q4jASQ1Ry/xtWgC2JurONONxaqZjytNWhAZVa4bF8e/eMAz+Wv4OLlcPjCH88+
         vbJ9yVDKWYkPUTZNi43Yr052qKLw6LBijV6PPMUDP/qXnGTluymVPIlTWQ9mHtKWU6EM
         PP9Cw9SA7/AaTRok5s/xEEtnd/ULj6U5hFfQYnljP+mvBeaOAbusy2/m+thpN6vlQHIl
         GpHS90aYuWPZusm6qKW1liHzFKpoHwsEbJ1iHvpleat+tTq0Hav/Ab5cGgfmThHlxpeY
         kqOrCGTj/096XXUPlhx4Ud88A4Und788SnUS0Zm1641bnnpyDj6ItxfgxvrxNCxexzTl
         nN4w==
X-Forwarded-Encrypted: i=1; AL+hErGaTZix8TktAFi9Z8aVRRgXBDNAsdQQ88EXV/hSsE1fsLLNU+zY9p6x+OKYkW8vdPOCVfY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHkRobqea6t9k9JgtOeLpZ6jhAJFoczPgJMLsJpmVCPu2bN2nqK
	V4vypUWHZlirD7XB9x2E0/AMivN/ylEtPySqhbAUVZwrCj2BAuZ20zA9
X-Gm-Gg: AZFdTZdtHjNgSahEgic7838gv5LbYT4NxHbl9EtUCyRMSQzmLeejbBPCiCuylgaLZJB
	B94WlHf7CXLp62gf+z1i3bKCOQWjdmvE253hmxV+c6X7Zsqj2u/2k/5NV12479QoJHpVWRo3YPO
	vOF9xuwO6KzEnGEid1ZOMJRwIxKdDMKgj9uJHHRK+gNDo/9RhJ/S+d0N1vlMjOd3QnBSqvYGp4i
	8qQfNaLQR54/ffEIhKs9TqMsohByIu9Fysxm5RzCezFXLmpIIqsNw46vNXeyMvIjdXO2RxL7LnK
	lgwrwxxcQFTU4FhCt1QDblqj6ftmIsGfOO8pyxs057cG3XSxNjPKF4f6PCEGUigIHJY1uqcDhgK
	3O1O4MKwVcigrStpw/B7aPqY1+ttAFncd95pEcf6rvezWzMoC1Cu8l4wS1lntn/vlE4gvxD/buD
	gUhpXTFtiqer/QpQYlJKCaES2UAa7XEGKU7xDMdkn8vb5LYkYXzlyCZ1IJkaMItOkJXLcVrnjO0
	1kBAx0Cg2gInYvL4U9gPtRjtY5uCX8yUfw3ihL4s5jSe9giVRp1aYKakyBy5tAzjfIktPGkzmMt
	yQPjZmsoitVBVrFHwaA5urZQKaEPyMC9L2WDl9ZQvc8OQV6D325iQG2pNRkymP2mXGCNybHLi6r
	HcrHRkrMlRGZDHa/rqxt8mMiRLEAx2jh8VZSTqX9mYrgzGT+SeB6hIBa41tKfuXgCz0E=
X-Received: by 2002:a17:90b:4fc3:b0:3b9:5155:eafa with SMTP id 98e67ed59e1d1-3b96ff8d5e9mr3158019a91.36.1797559054928;
        Thu, 17 Dec 2026 17:57:34 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm6076548a91.3.2026.12.17.17.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:57:34 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Wei Fang <wei.fang@nxp.com>, Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Fri, 18 Dec 2026 09:57:30 +0800
Message-ID: <179755905046.2804281.3946823514800413233.2804281@gmail.com>
In-Reply-To: <179752697810.3147.10758551860168725975@kernel.org>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com> <20261215050030.1809001-3-shunsheng1218@gmail.com> <179752697810.3147.10758551860168725975@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 17, 2026 at 05:02:58PM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can this loop spin forever with interrupts disabled?
> fec_ptp_disarm_tcsr() has no iteration limit or timeout.
> fec_ptp_clock_off() runs it with tmreg_lock held through
> spin_lock_irqsave().
>
> [...]
>
> What happens if the 1588 timer block does not handle the TCSR write
> while the stop request is asserted? The same question applies if the
> 1588 timer clock is not running when the poll executes. In either
> case, TIE and TMODE would keep reading back as set.

Thanks for the review.

You are right that fec_ptp_disarm_tcsr() has no software iteration bound
and executes with tmreg_lock held and local interrupts disabled. The
readback sequence follows the existing FEC_TCSR loops in
fec_ptp_enable_pps() and fec_pps_interrupt().

During the v3 review, Wei explained that WoL stop mode does not itself
prevent ENET register accesses, and that TMODE readback is synchronized
to the 1588 clock domain and normally settles within a few cycles.

In v4, fec_ptp_clock_off() runs before clk_disable_unprepare(fep->clk_ptp),
so the driver has not yet gated the PTP clock when the readback occurs.
The fec_suspend() ordering remains unchanged.

Our QEMU MMIO tests cannot establish progress on physical hardware if
the 1588 clock domain unexpectedly stops responding. I would not add a
timeout-and-continue path without defining how a failed disarm should be
handled, since gating clk_ptp with TIE or TMODE still active could
introduce another problem.

If there is evidence of a supported i.MX clock-off or WoL path where
this readback cannot make progress, I will revisit the disarm ordering
and bounded polling together with error propagation. Otherwise, I
propose retaining v4 rather than adding speculative timeout recovery
code.

Thanks,
Yaohan
