Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685853;
	b=sANXX1mR1oLwss6nVvyRZCfw+tPDALgfBCBxcYQzb54Fnh328kiuC/vrIjQINZrUUwIC
	 10UavO6OKT9c8dVhw9f7651IL8rb99KC7x1b8w2GPHMG9kqsDHm1Nxd6BySjC2mEKOC18
	 hHsn5gpdALnwFLdSEK/uIgwNKqfvsjh9NFF1xZ0Aopqn2q9WS6IDaCNigQBsfEe+AaEBH
	 v5pvXKzThhATkXPnVC/proc3WO611tKsIGgLKGyOnFdEh0cpEcaDlBoDb4UsQkojC3kUV
	 S0Ghzi/WgrbTmY1Jv/cNUN9C1Lj+kvupEVkq2B88OrLZkD6BP/Ym33Ucod+oCmPcHzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=3NHz2K9eAO5+CgRLbjuAlJTV5KJb8Qx3/fzx9wWv4ic=;
	b=LG1+wOWokj0UUyX7+KHb1ztDz1oboJNFPnjmiG0eDBnxiiMf3K9uFl9bIK/lXVysRUPP
	 dVCZx6ckU4GaBmyi18a4LhXsvwiPoZDKem3X+odMNc+Cb/FpRj94iTZC1KWnnAqFf1U0L
	 H8V95Nv5eevM8LjT2zP9I80mLJDmmWVINpqOO68U3TgOYGh6xJRjZpGewzbl4AlGf4Put
	 jMd0M2IlcrcRLii6YWNxFSjANi91L8TgEzxVODy8AAt18CofnzWNxHlVV/zS+GaxWe7H4
	 LKUTD7jXgiFUpYJKmf6wCropgxf+jHklERxnd7vBVlLZqmNJWrsgBDhmcSqHxngH/LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3QqahF6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3574F606A31D;
	Mon,  7 Dec 2026 23:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3QqahF6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F20351F00936;
	Mon,  7 Dec 2026 23:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685852;
	bh=3NHz2K9eAO5+CgRLbjuAlJTV5KJb8Qx3/fzx9wWv4ic=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=T3QqahF6M+3TQAi/YwNy9jLLvuJuMAQdHxydeFQRABKrcHXvQE4BX63LLjG1HJOkc
	 /h1mNyvJZ5uyC1T4nGdfs/e19ID0gsmLiy5QPwfjLspCnt6La0zCVk3QVWrrWhZ53s
	 FD4LObcCW8zIhOuBbi+hlyzHAnP7QkRLr6j9ZffhbshzvUdqqoyeEQij4d6cllezty
	 dbHdW2+NTBcydjuII+aiP8otZY2oKljHgPUZXyZOvbu+KwXREY+IVHjIYWUIkzxP9G
	 0T/FxxaJAcftMRaetgkvJm2hsmpc09p3AinBdZwug0wy/EsZHr7jLhlEnNSpZqMRce
	 alZfI66SnR+9g==
From: Thomas Gleixner <tglx@kernel.org>
To: Radu Rendec <radu@rendec.net>, Frank Li <Frank.Li@nxp.com>, Zhipeng Wang
 <zhipeng.wang_1@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam
 <festevam@gmail.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Fabien Dessenne
 <fabien.dessenne@st.com>, Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 linux-stm32@st-md-mailman.stormreply.com, Radu Rendec <radu@rendec.net>
Subject: Re: [PATCH 1/5] genirq/irqdomain: Add flag to dispose of all irq
 mappings on remove
In-Reply-To: <20261206-irq-rm-mappings-v1-1-47f61a6ef487@rendec.net>
References: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
 <20261206-irq-rm-mappings-v1-1-47f61a6ef487@rendec.net>
Date: Tue, 08 Dec 2026 00:24:09 +0100
Message-ID: <87cxrck73a.ffs@fw13>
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

On Sun, Dec 06 2026 at 16:43, Radu Rendec wrote:
> +/*
> + * Remove all irq mappings in the domain.
> + *
> + * Currently this is supported only for linear domains. Iterating over a tree
> + * domain's irq mappings is not trivial because RCU read locking is not enough
> + * for radix tree iterators; proper synchronization would require locking
> + * domain->root->mutex, but it's already locked inside irq_dispose_mapping().

I'm not convinced that this is the right approach and I think it starts
at the wrong end by tackling a seemingly easy to address issue without
actually solving it.

There is a whole pile of life time problems:

   1) Interdomain

      Nothing prevents that a parent domain is removed before all child
      domain depending on it have been torn down.

   2) Mappings

      Nothing prevents that a domain is removed before all mappings have
      been torn down.

   3) Interrupts

      Nothing prevents that a mapping is removed before a requested
      interrupt has been torn down or a "reference" on the interrupt
      number have been discarded.

There exist some workarounds all over the tree, but none of them covers
everything and they are pretty much ad-hoc and just scratching the itch
of the day. Just grep for 'try_module_get()' in interrupt domain
providing drivers.

#1) We made a big mistake when we implemented hierarchical interrupt
    domains that we didn't mandate a 'owner' field which the core code
    uses to take a reference on the parent.

    That can be mostly mitigated by adding a 'owner' field to struct
    irq_domain and:

      - Taking a reference in irq_domain_instantiate()

      - Adding '.owner = THIS_MODULE' to the inline wrappers which call
        irq_domain_instantiate()

      - Adding '.owner = THIS_MODULE' to the few places which call
        irq_domain_instantiate() directly with a parent:
           
           drivers/gpio/gpio-axiado-sgpio.c
           drivers/gpio/gpio-rtd1625.c
           drivers/irqchip/irq-lan966x-oic.c

    Mostly, because it does not cover:

      - irq_domain_create_simple() and irq_domain_create_legacy()

        Which is a trivial problem to solve

      - The gpio interrupt domains cannot be covered without touching a
        boat load of code, but there is for sure a solution for that.

    But that needs to be solved to be able to enforce sanity checks.

#2) Nobody thought about removable interrupt domains back in the days :)

    Though with #1 solved this becomes feasible at least for a lot of
    code. Legacy code which does manual association instead of going
    through the more modern allocation interfaces is not going to be
    covered by that.

    Though that might cause a boat load of imbalance problems down the
    road.

    To solve that we might have to think about disabling legacy
    interfaces for architectures which use modern allocation schemes and
    then leave the lazy architectures behind and let them keep the
    pieces when a domain with active mappings is removed.

    That's not trivial as there are legacy users even on modernized
    architectures, but I think that's not a huge problem space.

#3 That's the worst problem of all

   There are just too many ways to "acquire" an interrupt number and
   keep a "reference" on it.

   But the main and modern interfaces should be sane enough to enforce a
   map()/unmap() operation.

   Interrupt descriptors have a owner field, but that's pretty useless
   too if you look at the callers of __irq_alloc_descs().

   Especially irq_domain_alloc_descs() makes exactly zero sense...

I have no idea yet how we get there, but starting with #1 gives us at
least something to work with.

Thanks for looking into this!

       tglx



           
