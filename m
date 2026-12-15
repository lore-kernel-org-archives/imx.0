Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336597;
	b=r55w2296xovt8CFk7CSew+vLuZseuitc/Q4QtT3gXakWacMeusSwc589c4y8PXT2sIyE
	 sWoKzeM4YHgSq8MxZ1rST+dAqoNaNi9VhrPYHzp6WdUKvfNMyHP4k02pWMusZLPsYqxj6
	 GCQz24HY9oi3B47wu4F9qfyXxAYxh6NAa/e9QdMaF0BdjV4YS7Ft+qaTFPMfVOwvHXBLI
	 euzUPi0KssHWfMhs7ROQzC+hIIvvTrUQqeBIAYNdRrp/sAgp2zah8uUTdT5OO1Xu1RyKN
	 A3os/ygtYglWuTQqorY6LcqDVlhxM1RCRIwEBj4Kv0mxDbR6FhqoNYGrKsUheV9oEnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4EXYrIpmCUHlqAocRTPDDTHwpX96XJc+B+fKM9nVLqw=;
	b=BB856PAbiuBYnemlTmrc2KlYyuLDQRLzM4P2vyVAqkF/hCIcCVku4IVOsgpVRgZW51f3
	 ofk1Ssfrw+dt4esRCq9TXdPELp9pBDr18oPauO2/f7Rj9MwhbPjrD/hnctQzzVD+b0EUV
	 IabvmblDNinP8xL99k1AT5/H7HKL+2OVdlpBxrKMRxtwv0mlF3icolWqGOu38aGtI61dv
	 3rEoyLPrxEjMBrfoj6dsW6dRruQACYTsWYZvi5fhmp8dNZuD05RdtHdZNerBTAUuRzKrj
	 zZiU+jf8bbT2ETYgdvtpKLbqfmYoTOI9DF16jQTm1K/8yuxdYV5wN25uNNQRutQ3l8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CR6LsGb7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8F4606A334;
	Tue, 15 Dec 2026 12:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CR6LsGb7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5036D1F01566;
	Tue, 15 Dec 2026 12:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336596;
	bh=4EXYrIpmCUHlqAocRTPDDTHwpX96XJc+B+fKM9nVLqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CR6LsGb71ti5vKrK6M3JYgNVAJZYU9/qni8PhtJUM9aOeX2uwP7/991Uu97BWZTkb
	 sLAbspFH09ocrPQEbKOHTyx6Nubrse5CkJoGLkyoTTR/TCRF8S9hrNH4gHrkXp5Znx
	 YJJaOWJ+vHfDcWGl/DozwP4lN1C8ubB6Mrnz/j8+DbNerFX+q3v+wc9ePbBl8ZkFGg
	 P9L6EkNHizzS0STTUQqBSWTL5MGJCuuzYFOqr7QvQsvHfXSjJ6zzDNEv5gF++CMW/4
	 x1j6CohHHZPyLXtpK9inNFqd7VVbkOR6mDG4fFvmfnSrXjAKuesTirWa9xL8UxnP1r
	 DdG787oDAIpmg==
Message-ID: <sashiko-outbox-270544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/7] irqchip: Add NXP S32N79 MRU MSI controller
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ghennadi Procopciuc" <ghennadi.procopciuc@oss.nxp.com>
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215-b4-s32n79-mru-msi-v3-3-6a6aa759cdff@oss.nxp.com>
References: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
 <20261215-b4-s32n79-mru-msi-v3-3-6a6aa759cdff@oss.nxp.com>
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
Date: Tue, 15 Dec 2026 12:09:55 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] irqchip: missing synchronize_irq() in mru_msi_domain_free()
- [Medium] irqchip: missing MMIO readback in mru_msi_update_cfg0()
- [Low] irqchip: redundant racy store to msi->domain in
  mru_msi_create_domain()
- [Low] irqchip: unconditional MMIO readl() for disabled channels in
  mru_msi_handler()
- [Low] irqchip: cross-CPU cacheline false sharing in struct mru_frame
  array
--

commit bc8ae2638511302053a9ecdee115fbe70efa1617
Author: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

irqchip: Add NXP S32N79 MRU MSI controller driver

This commit adds an MSI parent irqchip driver for the NXP S32N79 Message
Receive Unit (MRU) blocks, mapping the first mailbox of each channel to an
MSI vector and demultiplexing the per-MRU SPIs.

> diff --git a/drivers/irqchip/irq-mru-msi.c b/drivers/irqchip/irq-mru-msi.c
> new file mode 100644
> index 0000000000000..0c3c2cfb25255
> --- /dev/null
> +++ b/drivers/irqchip/irq-mru-msi.c
> @@ -0,0 +1,525 @@

[ ... ]

> +struct mru_frame {
> +	struct mru_msi		*msi;
> +	void __iomem		*base;
> +	phys_addr_t		phys;
> +	const char		*name;
> +	unsigned int		index;
> +	int			irq;
> +	/* Protects @cfg0 and the CFG0 registers */
> +	raw_spinlock_t		lock;
> +	u32			cfg0[MRU_NUM_CHANS];
> +};
> +
> +struct mru_msi {
> +	struct irq_domain	*domain;
> +	struct device		*dev;
> +	unsigned long		*used;
> +	unsigned int		nvectors;
> +	unsigned int		nframes;
> +	struct mru_frame	frames[] __counted_by(nframes);
> +};

[Severity: Low]
Can adjacent entries in frames[] suffer from cross-CPU cacheline false
sharing?

On 64-bit arm64, struct mru_frame is 56 bytes and frames[] starts at offset
32 in struct mru_msi, so frames[i].lock and frames[i].cfg0 share a 64-byte
cacheline with the hot hardirq read fields of frames[i + 1].  Because
mru_msi_spread_irqs() pins adjacent frames' SPIs to different CPUs,
mru_msi_update_cfg0() on one frame bounces the cacheline read by the
neighboring frame's SPI handler.

Annotating struct mru_frame with ____cacheline_aligned_in_smp avoids this.

[ ... ]

> +static void mru_msi_update_cfg0(struct mru_msi *msi, irq_hw_number_t hwi=
rq, u32 clear, u32 set)
> +{
> +	struct mru_frame *frame =3D mru_hwirq_frame(msi, hwirq);
> +	unsigned int chan =3D mru_hwirq_chan(msi, hwirq);
> +	u32 cfg0;
> +
> +	guard(raw_spinlock_irqsave)(&frame->lock);
> +
> +	cfg0 =3D (frame->cfg0[chan] & ~clear) | set;
> +	WRITE_ONCE(frame->cfg0[chan], cfg0);
> +	writel(cfg0, frame->base + MRU_CH_CFG0(chan));
> +}

[Severity: Medium]
Should mru_msi_update_cfg0() read back MRU_CH_CFG0(chan) after writel()?

As mru_msi_clear() notes, writes to the MRU are posted.  When mru_msi_mask()
clears MRU_CFG0_IE from another CPU, frame->cfg0[chan] immediately shows IE
clear in RAM while the posted write may still be in flight, so
mru_msi_handler() on the SPI's CPU skips the still-asserted level-high SPI
and returns IRQ_NONE, and mru_msi_mask() returns before hardware masking has
taken effect.

Similarly, when mru_msi_domain_alloc() sets MRU_CFG0_MBE0, the posted write
is not flushed before the PCI endpoint is configured on a separate bus path.
Reading back MRU_CH_CFG0(chan) here ensures the update has reached the MRU.

[ ... ]

> +static void mru_msi_domain_free(struct irq_domain *domain, unsigned int =
virq, unsigned int nr_irqs)
> +{
> +	struct irq_data *d =3D irq_domain_get_irq_data(domain, virq);
> +	struct mru_msi *msi =3D domain->host_data;
> +
> +	lockdep_assert_held(&domain->root->mutex);
> +
> +	/*
> +	 * Stop storing messages, and drop one that came in before the shutdown=
, so that the next
> +	 * user of the channel does not see it.
> +	 */
> +	mru_msi_update_cfg0(msi, d->hwirq, MRU_CFG0_MBE0 | MRU_CFG0_IE, 0);
> +	mru_msi_clear(mru_hwirq_frame(msi, d->hwirq), mru_hwirq_chan(msi, d->hw=
irq));
> +	__clear_bit(d->hwirq, msi->used);
> +}

[Severity: Medium]
Is a synchronize_irq(frame->irq) missing in mru_msi_domain_free()?

During PCI MSI teardown, free_irq() and irq_domain_remove_irq() only
synchronize on the child virq, not on the parent MRU SPI.  Because
irq_domain_free_irqs() calls irq_domain_free_irq_data() right after
mru_msi_domain_free() returns, the heap-allocated parent struct irq_data is
freed without waiting for an RCU grace period or for in-flight
mru_msi_handler() calls:

CPU0 (frame->irq hardirq)         CPU1 (MSI teardown)
mru_msi_handler()
  __irq_resolve_mapping()
    data =3D rcu_dereference(...)
                                  irq_domain_free_irqs()
                                    irq_domain_remove_irq()
                                    mru_msi_domain_free()
                                    irq_domain_free_irq_data()
                                      kfree(data)
    irq_data_to_desc(data)
      <-- use-after-free

In addition, an in-flight mru_msi_handler() that gets false from
generic_handle_demux_domain_irq() can run mru_msi_clear() after the channel
has already been reallocated to another device, silently dropping its MSI.

Calling synchronize_irq(frame->irq) after clearing MRU_CFG0_MBE0 and
MRU_CFG0_IE (with a CFG0 readback) drains in-flight handlers before
mru_msi_clear(), __clear_bit(), and irq_domain_free_irq_data().

[ ... ]

> +static irqreturn_t mru_msi_handler(int irq, void *data)
> +{
> +	struct mru_frame *frame =3D data;
> +	irqreturn_t ret =3D IRQ_NONE;
> +	unsigned int chan;
> +
> +	for (chan =3D 0; chan < MRU_NUM_CHANS; chan++) {
> +		u32 stat =3D readl(frame->base + MRU_CH_MBSTAT(chan));
> +
> +		/*
> +		 * IE is set only while a vector is unmasked. A masked vector keeps it=
s message
> +		 * until it is unmasked, and a channel without a vector has IE and MBE=
0 clear.
> +		 */
> +		if (!(stat & MRU_MBSTAT_MBS0) || !(READ_ONCE(frame->cfg0[chan]) & MRU_=
CFG0_IE))
> +			continue;

[Severity: Low]
Can mru_msi_handler() check READ_ONCE(frame->cfg0[chan]) & MRU_CFG0_IE
before reading MRU_CH_MBSTAT(chan)?

Because vectors are allocated channel-index first across all MRUs, frames
commonly have fewer than all three channels unmasked.  Checking the cached
cfg0 shadow first avoids one or two unnecessary uncached MMIO reads and
arm64 read barriers on every hardirq.

[ ... ]

> +static int mru_msi_create_domain(struct mru_msi *msi)
> +{
> +	struct irq_domain_info info =3D {
> +		.fwnode		=3D dev_fwnode(msi->dev),
> +		.size		=3D msi->nvectors,
> +		.ops		=3D &mru_msi_domain_ops,
> +		.host_data	=3D msi,
> +		.init		=3D mru_msi_domain_init,
> +	};
> +
> +	msi->domain =3D msi_create_parent_irq_domain(&info, &mru_msi_parent_ops=
);
> +	if (!msi->domain)
> +		return dev_err_probe(msi->dev, -ENOMEM, "failed to create the MSI pare=
nt domain\n");
> +
> +	return 0;
> +}

[Severity: Low]
Does assigning msi->domain here introduce a data race with
mru_msi_handler()?

mru_msi_domain_init() already sets msi->domain and requests the SPIs before
msi_create_parent_irq_domain() publishes the domain.  A concurrently probing
PCI device can allocate and trigger an MSI as soon as the domain is
published, causing mru_msi_handler() to read frame->msi->domain while
mru_msi_create_domain() redundantly writes it.

Checking the return value of msi_create_parent_irq_domain() in a local
variable avoids the duplicate store.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-s32n79-=
mru-msi-v3-0-6a6aa759cdff@oss.nxp.com?part=3D3
