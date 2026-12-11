Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796995821;
	b=0IsjaIgk/3CqD6dWNa0cTP6ST45nUQPM/4jmUIGwf1J1hJSjIAfir/xZ/4WQN/9kxlF3
	 Zt5DfBwql1vaZ9E9hdsIDDkyMa9HV70SQWEMg6JO/sXT3L7iTS7zjP+a1vDAzyVUKQSXw
	 6/shCLY+acdwhUi0w5BD89oQDaBdfSFnas7d/4CghiAC+3sxSJbOqAuhQLJ6dYbEEMIWT
	 mW/UWYdnLuOxKtxlJ2KxsBuZny0SVgRlMjujtQqZzC8usgkO4au/+FzacXxK2RRde+gdt
	 99aQ91KIkhc4Xa6RycCT/MEqnYhEmQpukJuWHw0mqzY7epVBLZFLzGNDncrr0CfnFEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995821;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=95sWzoe9RqMnST0kpUhxnmehdtTzA1TKw+xjv01irOo=;
	b=rIxRsVMfbL5W5788+VMRJh4TyXKBfVwatU3opedyiyge4GhzZtPSwSN6GO2p/h0dPa7j
	 JUHTn9S+EiiJyuJKPsJc5x7peZGzEkdXdLvZqvjeltfsnrMBMVJmR2YCLv+c6JdAsC6ba
	 X+jDjH5AWLuFmlH+vQ6iO7c+tclq0Dyeb+ZwJzZyDF6e/ZhSwSXhP+LRa/u+trpgy+ft4
	 KRBIwgHmg/5AckL1OVpvQRmQI2vb2bz0ho0Yzt6EKdBHSINGBWOsb5U/A5hxXj6YKR1Cw
	 wfe6mTZ/T2/vguqizHO253dsE9wI2pwpGY2MfBpSQdVEPO9u9+sqpOscoj2V8rxGv4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dqH7DW6h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39028606A325
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 13:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39028606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dqH7DW6h
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 286FC2021D5;
	Fri, 11 Dec 2026 14:30:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796995818;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=95sWzoe9RqMnST0kpUhxnmehdtTzA1TKw+xjv01irOo=;
	b=dqH7DW6h0SHmYV2Fckjj8HXImgg/xZLm2ihpZdx38S1Z2pjN1u7fhqWKRIJhK8GdcqASM0
	ikVtIhRMETe0j197Z6DfQzoiEUJc5A2DWeZJ2WCe9FC1mXR2UKKbuObGVvcZxOx/4v/FYk
	iQ981QvHVRmH1ZLmvjb4y/X9lqAZp2XmFw/EjKEMZ3btTwA9uT5YNQp6iXNn4IwRlRHbc2
	6Ybbf99f1RxbC7le31HL7+9u2ynNeRgf6JGUtTmpTcDY0jT3R2NKVWSBm4hPVNs0zlrIPx
	p4LLo4GNv6pUvnNV4nDGi54OEEJg62LHTIMoPHhK5yQCX1LqrH+gzjK8bprb5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796995818;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=95sWzoe9RqMnST0kpUhxnmehdtTzA1TKw+xjv01irOo=;
	b=cdF4dcAukj5e/KivF3iNtT++0PYFo1ASP7OZKfOrgOZ+4vMXQcPEN1pp+I534djQMba4wZ
	a2ok076eaNfAc6lo84JVGZesYmnnBbeZY/UQzu71T2HPHGaN98e+gPVGgvpiTj0mjQ1LLX
	7aQSGOI/g7ptavE0ibbJvKchy5KpRUllh8s1PKsnMpRgOXUsHnn/D8CLNgWfT/JoWS7Ojo
	z/A2Wl0/osnXoWmcVoZAxp6MJtPNfsCxN4kxH5ot+h74z4C8L9pNg37N342cO+OjLUYI4c
	w6mU2amX+VDc5jkpovoUWtQcDZN/j+QDjS6fRaUaoiRt50h0328o/j7ZZxifnA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796995818; a=rsa-sha256;
	cv=none;
	b=IIY42gdwhdFSNAcrAxP1HJAyKwU/+PqsdpBM9sRoLqXbMIxyUUzjsheLADcwlebzDr5tsa
	rnZddj92wAX5UDwipY7iTFcjJUHNErkVD53g6UzeeESfWF0/GmYt0gumZAGQKJ5jem1VwL
	DOZ0zKs5SeclrgyfpKX8VeLSNNH3y0NWw4gD16A3+9358vkfwTJcCHcfiHwBvxLDfM7Oqy
	NgDUKstD4OFgCTGS7CuxQfXCurBMrhZI/JhDbTIrvEtWbtiMOKToSt/pc/1OJz9A69tWJ0
	lwTFTjpslp93SNRYr1MF2I2QBoy8MnuzwbrKiNnSvKTpVqjAjRphTf8dvwT9yg==
Message-ID: <667fe7ade76b609f2c32d9ae7c60094fc528bb90.camel@pengutronix.de>
Subject: Re: [PATCH] media: imx-pxp: free the IRQ before releasing m2m_dev
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Hao Jiang <haojiang@stu.pku.edu.cn>, Mauro Carvalho Chehab	
 <mchehab@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer	
 <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-media@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 14:30:18 +0100
In-Reply-To: <20261211090902.2074639-1-haojiang@stu.pku.edu.cn>
References: <20261211090902.2074639-1-haojiang@stu.pku.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Fr, 2026-12-11 at 17:09 +0800, Hao Jiang wrote:
> pxp_remove() frees dev->m2m_dev with v4l2_m2m_release() while the
> interrupt handler registered by pxp_probe() is still installed.  Probe
> requests the IRQ with devm_request_irq() before the clock and the m2m
> device are set up, so the action is only removed by devres_release_all()
> after pxp_remove() returns; the remove path never calls devm_free_irq().
> An interrupt delivered in that window enters pxp_irq_handler(), which
> calls pxp_job_finish() and then v4l2_m2m_get_curr_priv(); the latter take=
s
> job_spinlock in the m2m_dev that v4l2_m2m_release() has already freed.
> The window is short in normal operation, which is why it has not been
> seen without widening it in the test environment.

Also the PXP is put into reset and the clock disabled at this point, so
this would have to be delayed processing of a previous interrupt. I
can't imagine how that could actually happen on a single core system.

> On 7.4-rc6 (292ac9b693fa) and on current mainline (07aa4b02beee) with the
> unmodified imx-pxp module, unbinding the driver while an interrupt is
> pending gives the KASAN report below: slab-use-after-free in
> _raw_spin_lock_irqsave(), reading the lockdep map inside job_spinlock of
> the m2m_dev that v4l2_m2m_init() allocated in pxp_probe() and
> v4l2_m2m_release() freed in pxp_remove().  An excerpt is included below
> the --- line.
>=20
> Free the interrupt before the object it uses: call devm_free_irq() in
> pxp_remove() before clk_disable_unprepare() and v4l2_m2m_release(), and
> add the same call to the probe error path at err_clk.  devm_free_irq()
> matches the same device, irq and dev_id that devm_request_irq() installed=
,
> and free_irq() waits for a running handler to finish, so pxp_irq_handler(=
)
> cannot run or be delivered after it returns.  It also drops the devres
> entry, so the later devres_release_all() does not free the IRQ a second
> time.  The change is one call in each path and takes no lock that the
> driver holds at this point.
>=20
> Fixes: 51abcf7fdb70 ("media: imx-pxp: add i.MX Pixel Pipeline driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=3Dy, CONFIG_DEBUG_SHIRQ=3Dy) wi=
th the
> unmodified imx-pxp module and a stub platform device that supplies MMIO, =
a
> fake virq, a fake OF node and a fake clock; only the test environment was
> modified.  The remove() window was widened with a kretprobe in the test
> environment only; the driver source and the module under test were not
> changed.  Unbinding the driver produces the report below in 3 of 3 boots
> without this patch.  With the patch applied the same unbind gives no KASA=
N
> report and no warning in 2 of 2 boots, while the window was still widened
> and the fake interrupt was still injected.  A reproducer is available
> privately on request.
>=20
> [   10.885267] kprobe_widen: [1] widening window after v4l2_m2m_release()=
 by 2000 ms on CPU 0
> [   10.885363] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+=
0x3b/0x60
> [   10.885385] Read of size 1 at addr ffff88800c2ae230 by task sh/93
> [   10.885450]  <IRQ>
> [   10.885697]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [   10.885742]  pxp_irq_handler+0xdc/0x2f0 [imx_pxp]
> [   10.885959]  </IRQ>
> [   10.886694] Allocated by task 81:
> [   10.886748]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [   10.886790]  pxp_probe+0x55e/0x7d0 [imx_pxp]
> [   10.886989] Freed by task 93:
> [   10.887040]  kfree+0x31f/0x500
> [   10.887051]  pxp_remove+0xda/0xf0 [imx_pxp]
> [   10.887163]  which belongs to the cache kmalloc-1k of size 1024
> [   10.887172]  freed 1024-byte region [ffff88800c2ae000, ffff88800c2ae40=
0)
>=20
>  drivers/media/platform/nxp/imx-pxp.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/media/platform/nxp/imx-pxp.c b/drivers/media/platfor=
m/nxp/imx-pxp.c
> index abad39d74..9d03311f1 100644
> --- a/drivers/media/platform/nxp/imx-pxp.c
> +++ b/drivers/media/platform/nxp/imx-pxp.c
> @@ -1891,6 +1891,7 @@ static int pxp_probe(struct platform_device *pdev)
>  err_v4l2:
>  	v4l2_device_unregister(&dev->v4l2_dev);
>  err_clk:
> +	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), dev);

This defeats the purpose of using devm_request_irq() in the first
place.

>  	clk_disable_unprepare(dev->clk);
> =20
>  	return ret;
> @@ -1903,6 +1904,7 @@ static void pxp_remove(struct platform_device *pdev=
)
>  	pxp_write(dev, HW_PXP_CTRL_SET, BM_PXP_CTRL_CLKGATE);
>  	pxp_write(dev, HW_PXP_CTRL_SET, BM_PXP_CTRL_SFTRST);
> =20
> +	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), dev);

I think it would be better to either call v4l2_m2m_init() before
devm_reqest_irq() and register a call to v4l2_m2m_release() via
devm_add_action_or_reset(), or clear the dev->m2m_dev pointer when
m2m_dev is freed, with a NULL pointer check added to the interrupt
handler.

regards
Philipp
