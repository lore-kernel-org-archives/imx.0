Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594806;
	b=g/OmwiHUjhXfkGDo4TxGA/QXB7lD5yOHvTpuCt2CChZwY38YTFRaRaXLOc6ecI0ZwjI+
	 YHoBklYI249QxzDzgcz/M+jxUnQCgoTm3qzZfmB+tQFlK68WjeP+AQgtTkgfA55qo4UdJ
	 qOj11dYiK8AZzgBNWWi0nTPkMS0pNR613nYCRjtrK16g1UWlEg+7Wk0U0jRbnEjOQAsph
	 +lfynI0nV4OCnT5xJwwN4lOQgIXmOYmucfg9SHTNJcEIlODybyQAhwX3bgWvvbRcDTRAQ
	 0ffzk2DhYd+I8ghDi9Gk72cdyZzwXHBbf5gw9A9UPOQndwhpjKupes7xDXyv9NRgsHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594806;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=L5FfRyiZxQfI+Xi44Rp1cWjCSUirrtGjcWrrQhcSz/w=;
	b=r4hvTDqKQ0Rwf7rTIGNXae65TrPJkZxmpwKzxVKepCCzNbZbUwTduUS6QljnghoOldzf
	 fa2suPMQroXJfPmZ6iHLdudcpRaW7O2VoaVY8UaM/HRjBP4FRLBHw7Cb0AqkLD0Vj5Rv1
	 xISQf484ZkPQb2ABsuLruXgAqq0wjh4FD8oR+7d6e0gV+T/1lYqwJhmDqM5XrJrGLhjZc
	 2CoM9lGvjdEGf9QzqzUAuo+MA6Ri2/xhvldu4BcFFV5sexmcM4mRynlfhzvttM7lHKRcQ
	 fO+Ne/Di1RXl8jmWWU09NXkRa0cU9hCOdpaFq6CXAYQ3MUccjRJYVk2DhTLMnE5Rz6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EQ8/EhtK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6C1606A31F
	for <imx@lists.linux.dev>; Sun,  6 Dec 2026 22:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQ8/EhtK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EF771F0093B;
	Sun,  6 Dec 2026 22:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594805;
	bh=L5FfRyiZxQfI+Xi44Rp1cWjCSUirrtGjcWrrQhcSz/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EQ8/EhtKDikNl2kBaXCtgd9v8Uvf+G8lgwLTiTeJXkEM8WyA3UqtMhxE8UUA4cEu0
	 aPBGZM42CkBT9FL86PB9U/mi8v5CWF3khhO6UNDXnqMfDS6V0H75p2dxzC1bRpZ1G9
	 qpGfF6ktWM2PbCFnteXWBpL8a0V+JV31Afy/IrCs7iHg3nzf68XFI+LzeVVtVeb/hx
	 ZHDHBf91US5bx7WEOtouqN9I3CdXNgixAGFkfQPg/ykmUKHhm2ODcnGHicPiEFV18I
	 q9SjKJAAotq5iRNlI3wR4nYVu2nWvay1vNLRDtb4yhk411qwCeGFXlYrRQUrEo0bti
	 UOnNSmqbf2/MQ==
Message-ID: <sashiko-outbox-252945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] genirq/irqdomain: Add flag to dispose of all irq
 mappings on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Radu Rendec" <radu@rendec.net>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261206-irq-rm-mappings-v1-1-47f61a6ef487@rendec.net>
References: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
 <20261206-irq-rm-mappings-v1-1-47f61a6ef487@rendec.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:06:45 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] genirq/irqdomain: irq_domain_remove() disposes mappings
  before domain->exit()
- [Medium] genirq/irqdomain: irq_domain_remove() disposes mappings
  before unpublishing
- [Medium] genirq/irqdomain: TOCTOU race in
  irq_domain_dispose_mappings() lookup/dispose
- [Low] genirq: missing IRQ_DOMAIN_FLAG_RM_MAPPINGS entry in
  irqdomain_flags[]
--

commit 697b1f57114dc7b254f29040eefc91b7195fff36
Author: Radu Rendec <radu@rendec.net>

genirq/irqdomain: Add flag to dispose of all irq mappings on remove

This commit introduces the IRQ_DOMAIN_FLAG_RM_MAPPINGS domain flag and
disposes of all linear domain IRQ mappings at the start of
irq_domain_remove() when the flag is set.

> diff --git a/include/linux/irqdomain.h b/include/linux/irqdomain.h
> index d8caafcecceba..6774a8d542b0f 100644
> --- a/include/linux/irqdomain.h
> +++ b/include/linux/irqdomain.h
> @@ -236,6 +236,9 @@ enum {
>  	/* IRQ domain requires parent fwnode matching */
>  	IRQ_DOMAIN_FLAG_FWNODE_PARENT	=3D (1 << 12),
> =20
> +	/* Irq domain must dispose of all irq mappings when removed */
> +	IRQ_DOMAIN_FLAG_RM_MAPPINGS	=3D (1 << 13),
> +
>  	/*
>  	 * Flags starting from IRQ_DOMAIN_FLAG_NONCORE are reserved
>  	 * for implementation specific purposes and ignored by the

[Severity: Low]
Should IRQ_DOMAIN_FLAG_RM_MAPPINGS also be added to irqdomain_flags[] in
kernel/irq/irqdomain.c?  Without it, irq_domain_debug_show_one() only
shows bit 13 in the hex mask under /sys/kernel/debug/irq/domains/<name>
instead of decoding the flag name.

> diff --git a/kernel/irq/irqdomain.c b/kernel/irq/irqdomain.c
> index 4fdcb6df53065..7b5e36296c129 100644
> --- a/kernel/irq/irqdomain.c
> +++ b/kernel/irq/irqdomain.c
> @@ -390,16 +390,51 @@ struct irq_domain *irq_domain_instantiate(const str=
uct irq_domain_info *info)

[ ... ]

> +static void irq_domain_dispose_mappings(struct irq_domain *domain)
> +{

[ ... ]

> +	if (WARN_ON(!domain->revmap_size || domain->hwirq_max >=3D ~0U))
> +		return;
> +
> +	for (irq_hw_number_t hwirq =3D 0; hwirq < domain->hwirq_max; hwirq++)
> +		irq_dispose_mapping(irq_find_mapping(domain, hwirq));
> +}

[Severity: Medium]
Can this unlocked lookup and disposal race with a consumer calling
irq_dispose_mapping() on the same virq?

irq_find_mapping() drops rcu_read_lock() before returning virq, and
irq_dispose_mapping() reads irq_data->domain before taking
domain->root->mutex:

CPU0                                  CPU1
irq_domain_dispose_mappings()
  virq =3D irq_find_mapping(...)
  irq_dispose_mapping(virq)
    irq_data =3D irq_get_irq_data(virq)
                                      irq_dispose_mapping(virq)
                                        irq_domain_disassociate(...)
                                        irq_free_desc(virq)
    irq_domain_disassociate(...)
      /* warns and returns early */
    irq_free_desc(virq)
      free_desc(virq)
        desc =3D irq_to_desc(virq)      /* NULL */
        irq_remove_debugfs_entry(desc)  <-- NULL pointer dereference

If virq is freed and reallocated to an unrelated domain before CPU0 enters
irq_dispose_mapping(), CPU0 will instead tear down that unrelated domain's
mapping.  Doing the lookup and disassociation under domain->root->mutex
and freeing virq only when this domain still owns the mapping would avoid
both races.

[ ... ]

>  void irq_domain_remove(struct irq_domain *domain)
>  {
> +	if (domain->flags & IRQ_DOMAIN_FLAG_RM_MAPPINGS)
> +		irq_domain_dispose_mappings(domain);
> +
>  	if (domain->exit)
>  		domain->exit(domain);

[Severity: Medium]
Should domain->exit() run before irq_domain_dispose_mappings()?

Drivers using devm_irq_domain_instantiate() such as lan966x-oic and
qe_ports_ic detach their parent chained handler in domain->exit().
Disposing child mappings first calls irq_set_chip_and_handler(irq, NULL,
NULL), which sets desc->irq_data.chip to &no_irq_chip before
__irq_do_set_handler() runs, causing mask_ack_irq() to be skipped.

Active child interrupts are left unmasked while the parent chained handler
is still attached, so an asserted level-triggered line can storm and
livelock the CPU before domain->exit() runs.  Calling domain->exit() first
reverses __irq_domain_instantiate() and quiesces the parent interrupt.

[Severity: Medium]
Can concurrent callers create new mappings on domain while
irq_domain_dispose_mappings() is running, leaving a dangling
irq_data->domain pointer?

irq_domain_remove() disposes mappings before taking irq_domain_mutex to
unlink domain from irq_domain_list and clear irq_default_domain:

CPU0                                  CPU1
irq_domain_remove()
  irq_domain_dispose_mappings()
    /* visits hwirq 0 */
                                      irq_create_fwspec_mapping()
                                        domain =3D fwspec_to_domain(...)
                                        /* maps hwirq 0 on domain */
  mutex_lock(&irq_domain_mutex)
  list_del(&domain->link)
  mutex_unlock(&irq_domain_mutex)
  irq_domain_free(domain)             /* frees domain */
                                      irq_dispose_mapping(virq)
                                        irq_data->domain  <-- use-after-free

Unpublishing domain from debugfs, irq_domain_list, and irq_default_domain
under irq_domain_mutex before disposing mappings closes this lookup window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-irq-rm-map=
pings-v1-0-47f61a6ef487@rendec.net?part=3D1
