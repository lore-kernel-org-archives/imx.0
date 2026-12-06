Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594790;
	b=g0IR9oVCAnsG+S3CCv1cDUBPNFwGST39UTS/jCo/s1bnvdN+9crs8Y3+E+3/Enc117D0
	 H448vpbEOI9rHKXvi+XFlSSBNmyxN7oPsRbrMQBqJj9G4bmjGC+tCg1+D2P1BLElVftOr
	 lAlUWrm2gS0pP5AM6ca2nOTDZZDj2McTX5vuMohALtxyJlyuu/dtiG3dT2WW0826ZVDJ0
	 5wSCiRKUwLuwE0TIHDl9enCeEavO95v1lAmDKjPp5O95LgvM223zUqiDKIRtm/3kjpvNG
	 K1wzlB22UXFgMJfZZ20ldh80e8WxUo9zj4uBAbU/o45SS7EPJ36ipSK5Cf4XjxdQR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pmODhlxOy8lFIML62i2wPmWFsehjns5tXSke+kUlBbQ=;
	b=s+rjbtQtEhDVX6jm9SEgdfHvlOXpWhdEINmJdmihQDKK+ocsMGF+IodrDJyQoYPy8G3B
	 NOUe+PAiEh99ksbrq7/He4KcDOoAD9g1c++XDFZ6wkBGwK1f7IYyJi5ePvfD+zvyizrQa
	 EK95OM129B1HMkbOytsUv+EsvzayNHhPlJdCu+qDOH1mDfBggnXvkzKa+NA4N9QyqMaTY
	 XZOgtzAebsckyblSKTmRoLhLe9E2VTIOPhSzxVec9EwYXYRWBKpTrRaNeW6jDJoY3W8Mw
	 59ZRaAubnaRzjPgX9EuTqKwOcVD19TW4Woqq0Z8Sb8jG4rweh3B8Zptaa2pHlegUn/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyLdaH1J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F85F606A31F
	for <imx@lists.linux.dev>; Sun,  6 Dec 2026 22:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyLdaH1J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4AE1F0092B;
	Sun,  6 Dec 2026 22:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594790;
	bh=pmODhlxOy8lFIML62i2wPmWFsehjns5tXSke+kUlBbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kyLdaH1JackUUlGobbsWnMWhV+jGtroCZWPBC9N8JT8QAAi1nTNJf+15AuMYyPFMW
	 NdJpU6vL5Yn4mtbNXKl9o59TeXxk6zZYNNMDtgX0rA5hTN0/EmKODqevVqb+sxhunT
	 VT1uXArO+3GMbDchDTWAyutvRIJsw31YedrJ7C+tdTU97lUUErOg0NymziVd82Mm9p
	 HwkbAfb62L9izjwbpCwtQHgtffH7oHBmfd3vhk8u/9H8WuReo11FSNG2fmAPtO/QYG
	 5gYmvdgNQ1mF9dwgio45EAv/D/N4ESojWw8xoggs66witW1k1Nr2QfjbDRqz9V9E1o
	 3uh3GPQVXo4wQ==
Message-ID: <sashiko-outbox-252944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] irqchip/stm32mp-exti: Use
 devm_irq_domain_create_hierarchy()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Radu Rendec" <radu@rendec.net>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261206-irq-rm-mappings-v1-5-47f61a6ef487@rendec.net>
References: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
 <20261206-irq-rm-mappings-v1-5-47f61a6ef487@rendec.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:06:29 +0000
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
- [High] irqchip/stm32mp-exti: unsafe IRQ_DOMAIN_FLAG_RM_MAPPINGS on
  parent domain
- [Medium] genirq: irq_domain_remove() disposes mappings before
  unlinking domain
- [Medium] genirq/irqdomain: TOCTOU race in
  irq_domain_dispose_mappings()
- [Medium] irqchip/stm32mp-exti: UAF freeing active hierarchical IRQs on
  domain removal
--

commit 42b3692aff3ff11a59219961d92f4ffc160d1a9e
Author: Radu Rendec <radu@rendec.net>

irqchip/stm32mp-exti: Use devm_irq_domain_create_hierarchy()

This commit converts stm32mp_exti_probe() to
devm_irq_domain_create_hierarchy() and passes IRQ_DOMAIN_FLAG_RM_MAPPINGS
so mapped IRQs are disposed of automatically on domain removal.

> diff --git a/drivers/irqchip/irq-stm32mp-exti.c b/drivers/irqchip/irq-stm=
32mp-exti.c
> index a19e91fbd0100..9f50657780e64 100644
> --- a/drivers/irqchip/irq-stm32mp-exti.c
> +++ b/drivers/irqchip/irq-stm32mp-exti.c

[ ... ]

> @@ -681,17 +674,16 @@ static int stm32mp_exti_probe(struct platform_devic=
e *pdev)
>  		return -EINVAL;
>  	}
> =20
> -	domain =3D irq_domain_create_hierarchy(parent_domain, 0, drv_data->bank=
_nr * IRQS_PER_BANK,
> -					     dev_fwnode(dev), &stm32mp_exti_domain_ops, host_data);
> +	domain =3D devm_irq_domain_create_hierarchy(dev, parent_domain,
> +						  IRQ_DOMAIN_FLAG_RM_MAPPINGS,
> +						  drv_data->bank_nr * IRQS_PER_BANK,
> +						  dev_fwnode(dev), &stm32mp_exti_domain_ops,
> +						  host_data);

[Severity: High]
Is IRQ_DOMAIN_FLAG_RM_MAPPINGS safe on stm32mp_exti when it serves as the
parent hierarchical domain for pinctrl-stm32?

stm32_gpiolib_register_bank() creates unmanaged child bank->domain
hierarchies on top of exti with devm-allocated bank as host_data, and
pinctrl-stm32 does not remove them on unbind.  When pinctrl-stm32 is
unbound before stm32mp_exti, device_unbind_cleanup() frees bank and clears
drvdata.  Unbinding stm32mp_exti then runs irq_domain_dispose_mappings()
-> irq_dispose_mapping(), which resolves the outermost bank->domain and
invokes stm32_gpio_domain_free():

drivers/pinctrl/stm32/pinctrl-stm32.c:stm32_gpio_domain_free() {
	struct stm32_gpio_bank *bank =3D d->host_data;
	struct stm32_pinctrl *pctl =3D dev_get_drvdata(bank->gpio_chip.parent);
	...
	spin_lock_irqsave(&pctl->irqmux_lock, flags);

That causes a slab use-after-free on bank and a NULL pointer dereference on
pctl (or a jump into unmapped module text if pinctrl-stm32 was unloaded).

If stm32mp_exti is unbound directly while pinctrl-stm32 and GPIO consumers
remain bound (since fw_devlink does not parse interrupt-parent or
st,syscfg), irq_domain_free_irqs() instead frees active irq_desc
descriptors underneath live handlers and leaves bank->domain->parent
dangling.

[Severity: Medium]
Can enabling IRQ_DOMAIN_FLAG_RM_MAPPINGS here race with concurrent domain
lookups because irq_domain_remove() disposes of mappings before unlinking
the domain?

In commit "genirq/irqdomain: Add flag to dispose of all irq mappings on
remove", irq_domain_remove() runs irq_domain_dispose_mappings() before
taking irq_domain_mutex and calling list_del(&domain->link).  Because
irq_domain_dispose_mappings() sleeps in synchronize_irq() per mapped
hierarchical IRQ while the domain is still published, a concurrent lookup
(for instance from pinctrl-stm32, which has no fw_devlink to exti) can
create a new mapping on an already-scanned hwirq right before
irq_domain_free() frees the domain:

CPU0                                  CPU1
irq_domain_remove()
  irq_domain_dispose_mappings()
    /* scans past hwirq 0, sleeps
     * in synchronize_irq() */
                                      of_irq_get()
                                        irq_find_matching_fwspec()
                                        /* finds domain on list */
                                        /* maps hwirq 0 -> domain */
  mutex_lock(&irq_domain_mutex)
  list_del(&domain->link)
  mutex_unlock(&irq_domain_mutex)
  irq_domain_free(domain)
                                      /* later IRQ op on hwirq 0 */
                                      irq_data->domain  <-- use-after-free

Unlinking the domain from irq_domain_list and resetting irq_default_domain
under irq_domain_mutex before calling irq_domain_dispose_mappings() would
close this window.

[Severity: Medium]
Does irq_domain_dispose_mappings() have a TOCTOU race with concurrent
irq_dispose_mapping() calls on hierarchical domains?

irq_domain_dispose_mappings() passes the unpinned virq returned by
irq_find_mapping() directly to irq_dispose_mapping() ->
irq_domain_free_irqs().  Because irq_domain_free_irqs() validates
irq_get_irq_data(virq) before locking domain->root->mutex and calls
irq_domain_free_irq_data() after unlocking it, a concurrent consumer
teardown (such as wilc_sdio_probe() error unwind on a GPIO IRQ, which is
not unbound by fw_devlink) can erase virq from sparse_irqs in between:

CPU0                                  CPU1
irq_domain_dispose_mappings()
  virq =3D irq_find_mapping(d, hwirq)
  irq_dispose_mapping(virq)
    irq_domain_free_irqs(virq, 1)
      data =3D irq_get_irq_data(virq)
      mutex_lock(&d->root->mutex)
      /* blocks */                    irq_dispose_mapping(virq)
                                        irq_domain_free_irqs(virq, 1)
                                          /* removes & frees desc */
      /* acquires & drops mutex */
      irq_domain_free_irq_data(virq)
        irq_data =3D irq_get_irq_data()
        irq_data->parent_data         <-- NULL pointer dereference

Depending on timing, this can also double-free the parent_data chain or
tear down an unrelated domain's newly reallocated virq.

[Severity: Medium]
Can freeing hierarchical mappings in irq_domain_dispose_mappings() cause a
use-after-free on struct irq_desc in active threaded IRQ handlers?

irq_domain_free_irqs() calls irq_free_descs() -> free_desc(), which deletes
virq from sparse_irqs and drops the sole reference to schedule RCU
kfree(desc) without checking desc->action or stopping action->thread.
irq_thread() caches a raw struct irq_desc pointer without holding a
reference, and synchronize_irq() only waits for desc->threads_active to
reach zero without stopping the kthread.

If stm32mp_exti is unbound while a threaded IRQ consumer is still active
(such as a gpiolib-cdev edge-event consumer or rtc-stm32 with
fw_devlink=3Doff), irq_thread() can dereference the freed desc in
wake_threads_waitq() or irq_thread_check_affinity(), while leaking
struct irqaction and leaving an orphaned kthread.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-irq-rm-map=
pings-v1-0-47f61a6ef487@rendec.net?part=3D5
