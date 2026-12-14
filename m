Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237763;
	b=2q6LocntS2+8MYGWfcu7Aa23fks0PipYZDQ/zJTR1wwnImI7/WJKh5egRwRyq5yYU4Vj
	 Ib2lNsqtO+Q9k2NWzRG8MJ9CDpBqi5bI9P46yZ0lWbhYn/UlYkpsBF494p1KDNNRiygiv
	 64I8XWKoG1UeX+QVBxfze/uNnvVv/ZIkMJp8EIALTYCd34QMEbp4esg+73K9OWgSOnRve
	 AI+HRmJcJ9dTlYGLG86YjBCFzf7149W9VM1+Q9ZNwCFmoXYigFtkD6g8ssFK0IPz9JI7k
	 GXxPi+Q1KRXhooSfncnUCvFrVfpuRG6XIDF1y3ImgPjwhkXyiJfNoSvt/b7J8X7aKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237763;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u+eISYQ7oFfYf7EqTIAH8UwLE/ok0j5LU4vAhwvZMWw=;
	b=Vd3jK37B+9niob+9JV8oAN4SjFr++aZtniaEjMEif+maG72PbLsU/rx80mBGjORjvyFv
	 YhTKa0puVOrLLb05qA4CbYJK3qmfe82w6NETLjbcf6Wsfgwi31YTej/6JNbwLoFIs8DNe
	 R6sR1LxS22TnHUl3KHcCRalGZkPnNFD2BMkS+CUSe75awYAU/X6GT7oLAmx5pf8+YIL/V
	 6qWu6EBLTnPqWJzOk4TmJRhnPP2Dg6elIe9QPsb/geuTGDq+TOzaswetKN/Fjbdt9KxJQ
	 mpf/wN0lpJafAWVOCCpb5041ZZhV1wprJQgCxkKPfWcCoS6hLs38MJtd2GJt4FyGD4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBQx23ab;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38E2606A690
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 08:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBQx23ab
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216C31F0157D;
	Mon, 14 Dec 2026 08:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237763;
	bh=u+eISYQ7oFfYf7EqTIAH8UwLE/ok0j5LU4vAhwvZMWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HBQx23ab2vjZmAVGSKFYjS/mwra93ygE4ystIJfIYYfcb/zX9ghw6MK612iy7Q9I9
	 uDk/LPU+KwxTzcoS/KPNLySF7EW/JwRNWgT/3QmeczFhtIjL/wXJMuAGllBZbYcg6g
	 XzPvaId5rqNFKB9gXyI0x+k9ihOC+ghWZEsYZjhO2DEqH45NLTRvMjYxxgjsOMci/M
	 4Wp09C7UtsfkHCzqOTZvuWDyaNCSdX3diemJF1Y8+W8SLrzi/AsQOKAUP4NOpMIEUm
	 D061+Vyv4M4NIDwq4SRkgYr/grl+hUJ56SEuCgvMOWy3rh2xfUoHuLH4h5dRkO45ST
	 SbuBZC/10ydKA==
Message-ID: <sashiko-outbox-268139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] i3c: master: svc: initialize locks before requesting
 the IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-i3c@lists.infradead.org
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261214082936.2497467-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082936.2497467-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Mon, 14 Dec 2026 08:42:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] i3c: svc: devm_request_irq() precedes svc_i3c_master_reset()
  in probe
--

commit 8563ce9c64abd62f5ed3f3e337c26c1ec7e83bb0
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

i3c: master: svc: initialize locks before requesting the IRQ

This commit moves devm_request_irq() in svc_i3c_master_probe() after
initializing master->xferqueue.lock, master->ibi.lock, and the IBI slot
table.

> diff --git a/drivers/i3c/master/svc-i3c-master.c b/drivers/i3c/master/svc=
-i3c-master.c
> index 365969fbbd926..99440781e5243 100644
> --- a/drivers/i3c/master/svc-i3c-master.c
> +++ b/drivers/i3c/master/svc-i3c-master.c

[ ... ]

> @@ -2129,6 +2124,11 @@ static int svc_i3c_master_probe(struct platform_de=
vice *pdev)
>  		goto err_disable_clks;
>  	}
> =20
> +	ret =3D devm_request_irq(dev, master->irq, svc_i3c_master_irq_handler,
> +			       IRQF_NO_SUSPEND, "svc-i3c-irq", master);
> +	if (ret)
> +		goto err_disable_clks;

[Severity: Medium]
Should svc_i3c_master_reset() run before devm_request_irq()?

svc_i3c_master_probe() still calls svc_i3c_master_reset() later, so
controller interrupts remain unmasked when the IRQ is requested.  A
leftover SLVSTART interrupt from the bootloader can fire in that window
and enter svc_i3c_master_ibi_isr() on an unreset controller.

svc_i3c_master_ibi_isr() then writes SVC_I3C_MCTRL while probe continues
through svc_i3c_master_reset() and svc_i3c_master_bus_init() without
holding master->xferqueue.lock or calling synchronize_irq().

If the bootloader instead left a non-SLVSTART interrupt enabled and
pending, svc_i3c_master_irq_handler() returns IRQ_NONE without masking
it, risking an interrupt storm before svc_i3c_master_reset() runs.

Since clocks are already enabled and svc_i3c_master_reset() only touches
master->regs, calling it before devm_request_irq() would quiesce
hardware interrupts before arming the handler.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082936.2497=
467-1-yuanfuxie@stu.pku.edu.cn?part=3D1
