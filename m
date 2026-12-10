Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937222;
	b=XbZGJdf5YSi00ZSJte8udg7uWcHVnXXmrxgMJgP5Ab9xnuGcNwAmuk3w4FE7GdqQmDg/
	 nMwHHSyS9GBaZ3gZelwn/CWnhh+oyehjTVxCNxzXSE7fEcC02FUKmzJ71ZpbF5y/MeuWr
	 3IXe22pkDFVD0VGrrXEGJimTvYXk4ovUWPg83aKPyyIRTB7ce02paxi+Xg9zarDmOznSi
	 c1KPEYm6xCcr+/hmg5lm2HxNE2eVSqoS5wIRzu8WD4ZzQYk9hPvIW2yoVHX0DCA11e4DE
	 9SjaENFzqylp3myjiExlr9nW2/WRG4e69dlh8uQzw7iZFals0TSKJ4ya1zMsvHX7tLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=dMEnLp/FDm/2jzJHqa/rdOtSAZX0QqX6or5CT4QQ2UA=;
	b=gtihzmaCPlRc3S51BgHChTCCt64VRSRzxO+c9gZXgPWdy2im0BXWe8IQyp6fS8EXxrXw
	 hwIGOJO3ALjPdgvi87LACzBeFcIN4KAz9ZEngTxE0Zv+DwzujAeY/+0R4D66E+4z79bqe
	 LlB6kiS+x4rXB+ySuj3fphTJfa1JC86j6pVv0AgRcE248PjgFG8aw2rO9za/gmwyfGGgs
	 e2wyyjkbUHjsCVs7bvqhZzHtWbJqE1QH1L4nf4Zf9D6weslZvY7H4qhpQXNlqCAkj7G9k
	 ekDr6lWmcOH+dZxwO0QS6Y95W7R6WbkRpEsAVomswKPiLzI69FPO1P7XdsqBogx+Dag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7VXjGji;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8800A606A33B;
	Thu, 10 Dec 2026 21:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7VXjGji
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9846C1F0092B;
	Thu, 10 Dec 2026 21:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937222;
	bh=dMEnLp/FDm/2jzJHqa/rdOtSAZX0QqX6or5CT4QQ2UA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=b7VXjGjiOhpkpz526mClOWa3Nwjra1WZqbMmUDSlcHAUWlsgzHoq2pBT0n7HITjgn
	 vjzYcw+ffS9/MVEuCGmT6aIkLN+KQuO/bSqcG/YcWBANR4g/wFqWeMnVCL2mKtlMCC
	 lrC6bPWYlEGKGodO25/mRw3kO8S0jFSv5HoWctGmfeX0nHuaZ/CToNDxQq0qWvbdBF
	 ClPC0fGQ++XjlsdYVRShLxfiYg6eWDgtC62q9xNHXA0niR+JmBqYMVGgDxAYkgmnO+
	 uhwKzj1KhKwNnwfUpMjGQ7jY0BNtJlRKc9OECIoclbfsOgamvXa6rDMkZLULbHmo4s
	 fywe5sQ8dybuw==
From: Thomas Gleixner <tglx@kernel.org>
To: Ghennadi Procopciuc via B4 Relay
 <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, Frank Li
 <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, Sascha Hauer
 <s.hauer@pengutronix.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: echanude@redhat.com, aruizrui@redhat.com, Radu Rendec <radu@rendec.net>,
 ghennadi.procopciuc@oss.nxp.com, clizzi@redhat.com, NXP S32 Linux Team
 <s32@nxp.com>, linux-kernel@vger.kernel.org, Pengutronix Kernel Team
 <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
 linux-arm-kernel@lists.infradead.org, eballetb@redhat.com,
 devicetree@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH v2 3/7] irqchip: Add NXP S32N79 MRU MSI controller driver
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-3-1a6a67d990c8@oss.nxp.com>
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
 <20261210-b4-s32n79-mru-msi-v2-3-1a6a67d990c8@oss.nxp.com>
Date: Thu, 10 Dec 2026 22:13:39 +0100
Message-ID: <87ecbohm9o.ffs@fw13>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 10 2026 at 13:56, Ghennadi Procopciuc via wrote:
> +/* The hwirq numbering shown at the top of the file. */
> +static struct mru_frame *mru_hwirq_frame(struct mru_msi *msi,
> +					 irq_hw_number_t hwirq)

You have 100 characters as I told you before. So please get rid of
unnecessary line breaks.

Not that I care much, but making these tiny helpers static instead of at
least static inline encourages certain compilers to keep them out of line.

> +/*
> + * Every vector has a channel of its own, so the interrupt enable of the
> + * channel masks the vector. Unlike the mailbox enable, it does not stop the

Confused: Interrupt enable masks the vector?

> +static void mru_msi_handler(struct irq_desc *desc)
> +{
> +	struct mru_frame *frame = irq_desc_get_handler_data(desc);
> +	struct irq_chip *chip = irq_desc_get_chip(desc);
> +	struct mru_msi *msi = frame->msi;
> +	bool pending = false;
> +	unsigned int chan;
> +
> +	chained_irq_enter(chip, desc);

As I said before:  guard_chained_irq()

If at all. Carefully read:

    https://lore.kernel.org/lkml/87bj6ti456.ffs@fw13/

> +static int mru_msi_init_frame(struct mru_msi *msi, struct mru_frame *frame,
> +			      struct device_node *np)
> +{
> +	struct device *dev = msi->dev;
> +	void __iomem *base;
> +	struct resource res;

I gave you a link to the coding style document. 

> +	unsigned int chan;
> +	struct clk *clk;
> +	int ret;
> +
> +	frame->irq = of_irq_get(np, 0);
> +	if (frame->irq <= 0)
> +		return dev_err_probe(dev, frame->irq ?: -ENXIO,
> +				     "%pOF: cannot get the interrupt\n", np);

No?

> +static int mru_msi_create_domain(struct mru_msi *msi)
> +{
> +	struct irq_domain_info info = {
> +		.fwnode		= dev_fwnode(msi->dev),
> +		.size		= msi->nvectors,
> +		.ops		= &mru_msi_domain_ops,
> +		.host_data	= msi,
> +	};
> +
> +	msi->domain = msi_create_parent_irq_domain(&info, &mru_msi_parent_ops);
> +	if (!msi->domain)
> +		return dev_err_probe(msi->dev, -ENOMEM,
> +				     "failed to create the MSI parent domain\n");
> +
> +	return 0;
> +}
> +
> +static int mru_msi_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	unsigned int nframes, i = 0;
> +	struct mru_msi *msi;
> +	int ret;
> +
> +	nframes = of_get_available_child_count(dev->of_node);
> +	if (!nframes)
> +		return dev_err_probe(dev, -ENODEV, "no MRU instance\n");
> +
> +	msi = devm_kzalloc_flex(dev, *msi, frames, nframes);
> +	if (!msi)
> +		return -ENOMEM;
> +
> +	msi->dev = dev;
> +	msi->nframes = nframes;
> +	msi->nvectors = nframes * MRU_NUM_CHANS;
> +
> +	msi->used = devm_bitmap_zalloc(dev, msi->nvectors, GFP_KERNEL);
> +	if (!msi->used)
> +		return -ENOMEM;
> +
> +	for_each_available_child_of_node_scoped(dev->of_node, child) {
> +		msi->frames[i].index = i;
> +		ret = mru_msi_init_frame(msi, &msi->frames[i], child);
> +		if (ret)
> +			return ret;
> +
> +		i++;
> +	}
> +
> +	ret = mru_msi_create_domain(msi);
> +	if (ret)
> +		return ret;
> +
> +	/* The handlers use the domain, so they are installed last. */
> +	for (i = 0; i < nframes; i++) {
> +		struct mru_frame *frame = &msi->frames[i];
> +		unsigned int cpu;
> +
> +		irq_set_chained_handler_and_data(frame->irq, mru_msi_handler,
> +						 frame);
> +
> +		if (IS_ENABLED(CONFIG_SMP)) {
> +			cpu = cpumask_local_spread(i, NUMA_NO_NODE);
> +			ret = irq_set_affinity(frame->irq, cpumask_of(cpu));
> +			if (ret)
> +				dev_warn(dev, "MRU%u: cannot set the SPI affinity: %d\n",
> +					 i, ret);
> +		}
> +	}

This ordering is broken. The domain is published and interrupts can be
requested and enabled _before_ you establish the demux handler. So an
edge interrupt in the underlying frame->interrupt can be lost.


