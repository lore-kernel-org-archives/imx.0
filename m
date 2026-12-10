Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906058;
	b=jtfK7SgRQkGtAtEJ1ESHKTpf0Uh9/ENWkwmxOtSLPJrMILJTGKY6LkC11m7evHElL+nj
	 9aC/XvLJdMkQFOh+oEtD3kwJLy3ClgWSEXCRSNyDLTb6mZTGSyILPzUccmgerrDogiVTo
	 xsWfacndKs0cokdKor1TQjkS0LFDcgrmVH3dnqz0Hcfg00W9voDTfpXQYVQ2xzGCYK1MJ
	 4rShB9eRToqIkWXWhnWMuXE7Cp0pRsV1mq0iwakYDXumzgLGqFs1OaswhpM2xxFMbEc11
	 CKjvXnZRvGXAjJV3DGET/7dA9R9Ge3cVvMswzeArGkHXr59GN3t4bOxOQVfEzYRbBmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906058;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qkGVn9inugPCU9TrIZn6dAWMP9r7qRxwZ+YxDDt33Kg=;
	b=u6xNd6MikGD9YAoZpNOmn02DOr8jpDE2DXAobJJHYFz2O6uJicxnJ050N6MoZDNJbas7
	 kNDuucBtrl9boFZYiKMB4GOB4Wp3s2GnzMC+F+twgPZqlqd9/F2QNuz6j9B66fo7fN9Ez
	 iUJStZWEzpmzYHSI66UPA2LEWTMRWnId6x+7Wp9dM9rLJ/TdNCkYIjNLGudSvtv1mMPo+
	 X1k2h6Aiz/lEGG4NGNylW1BEciUyohrmWYdmUwfh+ssYwNnyV/NToqHhXzUf8C2655CBN
	 b/ITQ8CuL28iz0XVLj42Xzi78a+ZnrKGt9vcahrLlPT+m5GBIzcIApm+FuVYF6/iI7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifVWbNXJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B43606A31A;
	Thu, 10 Dec 2026 12:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifVWbNXJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 023841F0092B;
	Thu, 10 Dec 2026 12:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906058;
	bh=qkGVn9inugPCU9TrIZn6dAWMP9r7qRxwZ+YxDDt33Kg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ifVWbNXJjnKRDLfi6w1n0uHeCF0cL2ClQtRlclYrS7CAL2X6in7nVND7jO+NUiUWv
	 +mRuDvwqlOd9T5OvNa5J8xvZbzNCcJPzgcU/hjhN5nPS+d3067DK7HkZ6p7mWDJ9hb
	 xO7GLrxVuOavuwE932Qy8HJ3ksPqHj1GbbqkA2P0b1rdmtm+VBrbMfL+gQNr7otvX/
	 ca9LBSzK4mrpREGQ9d3fDIds3vv+SXz/cxfEoL7kdKAAFebVo/Jlvm7z/ZyHnFt/dp
	 aDH+Qd+FJ27Up1QzwFXx9BSNHoaqEGwRY+aPfubibHO/dUMSavL6jmi1WSw960Dmjz
	 dflYYV1QVsv1A==
Message-ID: <sashiko-outbox-261051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/7] irqchip: Add NXP S32N79 MRU MSI controller
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ghennadi Procopciuc" <ghennadi.procopciuc@oss.nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-3-1a6a67d990c8@oss.nxp.com>
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
 <20261210-b4-s32n79-mru-msi-v2-3-1a6a67d990c8@oss.nxp.com>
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
Date: Thu, 10 Dec 2026 12:34:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] irqchip/mru-msi: leak of_irq_get() mappings on probe failure
- [Medium] irqchip/mru-msi: posted status clear not flushed before
  vector dispatch
- [Medium] irqchip: unlocked cpumask_local_spread() in mru_msi_probe()
--

commit 74b665bb70601a0fb86cc89acadcf4e64d71af1c
Author: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

irqchip: Add NXP S32N79 MRU MSI controller driver

This commit adds an MSI parent irqchip driver for the NXP S32N79 Message
Receive Unit (MRU) blocks, demultiplexing each MRU's channel interrupts
from a chained SPI handler.

> diff --git a/drivers/irqchip/irq-mru-msi.c b/drivers/irqchip/irq-mru-msi.c
> new file mode 100644
> index 0000000000000..94498caabdb9a
> --- /dev/null
> +++ b/drivers/irqchip/irq-mru-msi.c

[ ... ]

> +static void mru_msi_handler(struct irq_desc *desc)
> +{

[ ... ]

> +		pending =3D true;
> +		generic_handle_demux_domain_irq(msi->domain,
> +						mru_hwirq(frame, chan));
> +	}
> +
> +	/*
> +	 * The status clears are posted writes. Read back so that they reach
> +	 * the MRU before the SPI is deactivated, otherwise the SPI is taken
> +	 * again.
> +	 */
> +	if (pending)
> +		readl(frame->base + MRU_CH_MBSTAT(0));

[Severity: Medium]
Can the posted status clear in mru_msi_clear() race with a newly arriving
MSI?

generic_handle_demux_domain_irq() calls mru_msi_ack() -> mru_msi_clear()
and dispatches the vector handler (or queues remote irq_work) before the
trailing readl() runs.

Because frame->base is mapped as Device-nGnRE on arm64, the handler can
re-arm the endpoint and raise a new MSI before the buffered clear reaches
the MRU.  The delayed write then clears the new MBS0 bit and drops the
interrupt.

Reading back MRU_CH_MBSTAT(chan) inside mru_msi_clear() would flush the
clear before dispatch as well as before chained_irq_exit(), removing the
need for pending and the trailing readl().

[ ... ]

> +static int mru_msi_init_frame(struct mru_msi *msi, struct mru_frame *fra=
me,
> +			      struct device_node *np)
> +{

[ ... ]

> +	frame->irq =3D of_irq_get(np, 0);
> +	if (frame->irq <=3D 0)
> +		return dev_err_probe(dev, frame->irq ?: -ENXIO,
> +				     "%pOF: cannot get the interrupt\n", np);
> +
> +	ret =3D of_address_to_resource(np, 0, &res);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "%pOF: no register space\n", np);

[Severity: Medium]
Does this leak the IRQ mapping created by of_irq_get() on probe failure?

of_irq_get() creates a non-devm mapping via irq_create_of_mapping().  If a
later step in mru_msi_init_frame() fails, or if mru_msi_probe() fails on a
subsequent child or in mru_msi_create_domain(), the mapped IRQ descriptors
are never released with irq_dispose_mapping().

Registering a devm_add_action_or_reset() callback for irq_dispose_mapping()
right after of_irq_get() would cover all error paths.

[ ... ]

> +	/* The handlers use the domain, so they are installed last. */
> +	for (i =3D 0; i < nframes; i++) {
> +		struct mru_frame *frame =3D &msi->frames[i];
> +		unsigned int cpu;
> +
> +		irq_set_chained_handler_and_data(frame->irq, mru_msi_handler,
> +						 frame);
> +
> +		if (IS_ENABLED(CONFIG_SMP)) {
> +			cpu =3D cpumask_local_spread(i, NUMA_NO_NODE);
> +			ret =3D irq_set_affinity(frame->irq, cpumask_of(cpu));
> +			if (ret)
> +				dev_warn(dev, "MRU%u: cannot set the SPI affinity: %d\n",
> +					 i, ret);
> +		}
> +	}

[Severity: Medium]
Can cpumask_local_spread() and irq_set_affinity() race with CPU hotplug
here?

devm_get_clk_from_child() can defer probe, so mru_msi_probe() can run from
deferred_probe_work_func() while CPU hotplug is active.  Without
cpus_read_lock(), a CPU going offline inside cpumask_local_spread() can
leave no matching online CPU:

kworker (deferred probe)          CPU hotplug
mru_msi_probe()
  cpumask_local_spread(i, ...)
    i %=3D num_online_cpus()
                                  cpu_down()
                                    set_cpu_online(x, false)
    sched_numa_find_nth_cpu(...)
    WARN_ON(cpu >=3D nr_cpu_ids)    <-- splat
  irq_set_affinity(...)           <-- -EINVAL

When i equals the previous online count minus one, cpumask_local_spread()
triggers WARN_ON(cpu >=3D nr_cpu_ids), and even if a valid CPU is returned =
it
can go offline before irq_set_affinity() runs, failing with -EINVAL and
leaving the SPI unspread.

Holding cpus_read_lock() across cpumask_local_spread() and
irq_set_affinity() would prevent both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-s32n79-=
mru-msi-v2-0-1a6a67d990c8@oss.nxp.com?part=3D3
