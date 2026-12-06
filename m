Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593429;
	b=dDjsIFtVRdWmPsT3HYmIOpkcA+VE2sb/tz3x8vJ7Bdd7uCGhGxlXhpnr6XIYoWOAF4VV
	 FGCFt+QZwo/ogfbTTJmzJx2w99ZkQhQUIW3/W2cFly1LJx/jc+0JVD1320Dbb4HoIuN7a
	 VMXXi/w4aJBHil3r0X5ym86hRvpAw3xCtqZL1T4+XaFg6xYxHadTShNzKcwovAcnwEyNI
	 DRsifRRT0fg0FmtKF1Mpp06F4cYZIpUEpUSVqcdQoTD3JO3xCJxAhWEGddHp9NNv8/cs0
	 HJJ7SLzmp8rD0pl5UyDfhn514SyWX0s9aYt0Cwj2M82WrwxG56+h0zYOTdr28vdu4og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593429;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=/t3O5/K43oObZelaitUriwgQWkzq8MRhP0IrgBp2bBk=;
	b=sdKL8tpXwtd5UJldWms2gr6SH8z91awb5HqsiGU4ahaCPrUIs9VCPQI/06tlaGDfhU74
	 y2fuiOVDY1v9Ej2mpANzp5kcKlD+ATmcwGdwM40i5dy7yOH95Q+q4kSLta1bkT9roKWb6
	 GnbPoIPA0ggBr/kpcDSRM41DUgFUKPAU79W/jkeFU90AZWouB1NLXnpEYr1w+GRrEUf5O
	 Na60wdUp4auu9Z+6KwYDTTwDZcxFLa2KbaaVd+7Brmv7hk2l/2YARc+48wif4Vt6A5C4J
	 m+bgi3h9WqQ9gdiuPHBPDc4UNvtZm6DGrPNINBhu8iUBYgdEc/AV/2Sjc34wzIDwQRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=iDAMs2xZ;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AFB606A31F
	for <imx@lists.linux.dev>; Sun,  6 Dec 2026 21:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87AFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=iDAMs2xZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796593426;
	bh=daEwzpy7pE4YiIfoxRl7AMRWW3nI94PPeqFPjIlHIZY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=iDAMs2xZIaHzvY/bDMYdix696iMReMnqk0XmV4DKIMyrMlQFcgAPbCiQnm47Prr/K
	 J+iBJeM6WRG1R4JPyyLnTwW+MFZvEYDPTkUIQpv1WPKmpji6k94+xB8szimAj2Kfjr
	 XkElFZSxuB2gjndl6Pjb+hUhFeemxCBBHmiO193T65rtzeQtooe9JSPNRSIE7Ykmzi
	 hiC438oTf0AnR9dncxRHcrj1jaAPW59cudb0cVfgQa+1waLn2+ivkV4QQbW3+4NA8h
	 0EewYEesm/TB2t8LQXbCnkN39hEzQpLVGmOIIPQ/HVTOhhqIqor1+IILGRemBvj5Or
	 du3fipj1v2tnQ==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id D9BEF1C03EC;
	Sun, 06 Dec 2026 23:43:44 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Sun, 06 Dec 2026 16:43:03 -0500
Subject: [PATCH 1/5] genirq/irqdomain: Add flag to dispose of all irq
 mappings on remove
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-irq-rm-mappings-v1-1-47f61a6ef487@rendec.net>
References: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
In-Reply-To: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
To: Thomas Gleixner <tglx@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Zhipeng Wang <zhipeng.wang_1@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Fabien Dessenne <fabien.dessenne@st.com>, Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2

A call to irq_domain_remove() is not safe unless the caller ensures all
irq mappings to that domain have been disposed of. Because no checks are
done internally before the domain is removed, a mapping that's left
behind will very likely trigger a use-after-free on the dangling pointer
to the removed domain.

Since currently there is no way to block domain removal on active irq
mappings, multiple drivers dispose of the active irq mappings explicitly
in their remove() function; that's not ideal but better than crashing
the kernel.

The remove() code typically iterates through all possible hwirqs in the
domain and calls irq_dispose_mapping() for each of them. To avoid
open-coding that, add a new irq domain flag and dispose of the irq
mappings automatically at the top of irq_domain_remove() if the flag is
set for the domain.

This currently works only for linear domains. Because RCU read lock is
not sufficient for safely iterating over the valid nodes of a radix
tree, implementing this correctly for tree domains requires locking
domain->root->mutex to synchronize with concurrent radix tree mutations;
however, the mutex is already locked downstream of irq_dispose_mapping()
and locking it outside would require a lot of code refactoring.

Last but not least, the automatic irq mappings disposal is implemented
in irq_domain_remove() and using a flag because there are multiple paths
that end up calling irq_domain_remove() - most notably the devm variants
of the various domain allocation helpers. Creating new variants of all
those helpers (that automatically dispose of the irq mappings) would be
impractical and bloat the code even more instead of cleaning it up.

Signed-off-by: Radu Rendec <radu@rendec.net>
---
 include/linux/irqdomain.h |  3 +++
 kernel/irq/irqdomain.c    | 41 ++++++++++++++++++++++++++++++++++++++---
 2 files changed, 41 insertions(+), 3 deletions(-)

diff --git a/include/linux/irqdomain.h b/include/linux/irqdomain.h
index d8caafceccebab7f253ed0ede40c4ae1613ad8bf..6774a8d542b0fa50201cf7f5582667e5a25042c3 100644
--- a/include/linux/irqdomain.h
+++ b/include/linux/irqdomain.h
@@ -236,6 +236,9 @@ enum {
 	/* IRQ domain requires parent fwnode matching */
 	IRQ_DOMAIN_FLAG_FWNODE_PARENT	= (1 << 12),
 
+	/* Irq domain must dispose of all irq mappings when removed */
+	IRQ_DOMAIN_FLAG_RM_MAPPINGS	= (1 << 13),
+
 	/*
 	 * Flags starting from IRQ_DOMAIN_FLAG_NONCORE are reserved
 	 * for implementation specific purposes and ignored by the
diff --git a/kernel/irq/irqdomain.c b/kernel/irq/irqdomain.c
index 4fdcb6df53065e596b4c39b97a4d0592e889057c..7b5e36296c1291bf1ba2b5e232a64371583e717e 100644
--- a/kernel/irq/irqdomain.c
+++ b/kernel/irq/irqdomain.c
@@ -390,16 +390,51 @@ struct irq_domain *irq_domain_instantiate(const struct irq_domain_info *info)
 }
 EXPORT_SYMBOL_GPL(irq_domain_instantiate);
 
+/*
+ * Remove all irq mappings in the domain.
+ *
+ * Currently this is supported only for linear domains. Iterating over a tree
+ * domain's irq mappings is not trivial because RCU read locking is not enough
+ * for radix tree iterators; proper synchronization would require locking
+ * domain->root->mutex, but it's already locked inside irq_dispose_mapping().
+ */
+static void irq_domain_dispose_mappings(struct irq_domain *domain)
+{
+	/*
+	 * See __irq_domain_create() and the irq_domain_create_* helpers for the
+	 * logic below. The size and direct_max fields of struct irq_domain_info
+	 * are mutually exclusive. A nomap domain is created with direct_max != 0,
+	 * which implies that size == 0; regular tree domains are also created
+	 * with size == 0, so a check against size (copied to revmap_size) is
+	 * sufficient to exclude both. Separately, hwirq_max can have a huge value
+	 * such as ~0U or ~0 (sign-extended on 64-bit) only when size == 0 - see
+	 * irq_domain_create_tree() and irq_domain_create_hierarchy(); so, in
+	 * theory it's validated indirectly by the check against revmap_size. But
+	 * irq_domain_instantiate() can be called directly, so it doesn't hurt
+	 * checking anyway.
+	 */
+	if (WARN_ON(!domain->revmap_size || domain->hwirq_max >= ~0U))
+		return;
+
+	for (irq_hw_number_t hwirq = 0; hwirq < domain->hwirq_max; hwirq++)
+		irq_dispose_mapping(irq_find_mapping(domain, hwirq));
+}
+
 /**
  * irq_domain_remove() - Remove an irq domain.
  * @domain: domain to remove
  *
- * This routine is used to remove an irq domain. The caller must ensure
- * that all mappings within the domain have been disposed of prior to
- * use, depending on the revmap type.
+ * This routine is used to remove an irq domain. The caller must either ensure
+ * that all mappings within the domain have been disposed of prior to use or
+ * the domain must have the IRQ_DOMAIN_FLAG_RM_MAPPINGS flag set, in which
+ * case the mappings are disposed of automatically; however, the latter only
+ * works for linear domains.
  */
 void irq_domain_remove(struct irq_domain *domain)
 {
+	if (domain->flags & IRQ_DOMAIN_FLAG_RM_MAPPINGS)
+		irq_domain_dispose_mappings(domain);
+
 	if (domain->exit)
 		domain->exit(domain);
 

-- 
2.47.3

