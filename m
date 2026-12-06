Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593436;
	b=JL0RIOaEnF4+prbD8MY2SCpKWdALW2is17E38CDsbXPrEy9an14xZ7n1xfbhrruLnvPb
	 PkYhpVsVNCU9LnTrvopkRfyth3UJ0VJXF5iFrz+1lT5tkN7dzsDsUoMh0fU5s8047TWH3
	 v6FQsmcnecz+3fpUfOF+ce7cJ72Szu2oyIE0tvgDbmOKfYJyyx1zr2M0JxB8NgdlwP3Ik
	 GGZJYuB4zeZb94/DhPajK4wzMyFf9JSBulXW50cgbWCNPzQsyfQQuOrrhWCdAWVcJ2rbc
	 CYWRRXqQyVr7Oxexq8wJ/djXx/JsZy9pWEiuxoOwAwTPGtMUGvEcwhxe+E+AWYXV2Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593436;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=RYtSxadwLD3EGnBgAY/gh7sbUubes0/ac/AhwoGRH5Q=;
	b=rqJd2TspiqWm4WsX801GvUovCM2OBZmrykJIsRSKZzqjUeZmKjXXin7ds1FY9ia2DBn9
	 vTtrrd1xP7C+1tdApzDC0G0VKx/Y24uvsFDaxBr5AVSEfNhcJuJlYE8ybOjW/kQo9cLQl
	 Zi0v3wvVMvu93VQgA50cD0Xdw8byfUcMZlh8H5vgWhgzW+bDvugVdT2xS1LpGlLw0bmhX
	 nu+ttlV4/pyKLbNbGimGqCQOFioOxhRLR97ni4tywtU7SO0gVyLiQVGtkuBQPocrTcX9u
	 4OBAlDXPEVvZTJoXDaFZY7tffru1EvLu28ao2n7eTPVrQB3LIlJoc4lx1aY+rgjbXSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=pKItp0cU;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2227606A68C
	for <imx@lists.linux.dev>; Sun,  6 Dec 2026 21:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2227606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=pKItp0cU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796593434;
	bh=52+r98OoknYtl6iBxkUOoJlgtq6G8sxxbO0+lsS9TBk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=pKItp0cUacI1a35/SQppNvBVwxbmJYihev1Fk7rQ5EWHg3sdkzNzH9WwS5RdHAgdE
	 IHkUrupBYqLx0FboPLiVyDiJAKWr4sujqTHy/mixCsA5jEQMsZC3BlIImY4IQupjIM
	 YCVkgt+hZvbMga3g0vzR5avIcjcxEgFZ3n658zjmErG2Mcxy+10zJ/GHAs+HWnnRHe
	 D2RsGUIpDqET7hMQHVKIAQtu7eYLmyzOJAMrUsVZI2SnzjCzCsmwfZUsEIJhj5ZhWC
	 6bifh5jvfyOiqek4hEtKbwdYDwKriaAmiQjT7T0An7kPujGl7VRbOL4tRewOB/QjMH
	 HFRTcAzb9xj/w==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 108ED1C00FA;
	Sun, 06 Dec 2026 23:43:51 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Sun, 06 Dec 2026 16:43:06 -0500
Subject: [PATCH 4/5] genirq/irqdomain: Add
 devm_irq_domain_create_hierarchy()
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
Message-Id: <20261206-irq-rm-mappings-v1-4-47f61a6ef487@rendec.net>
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

irq_domain_create_hierarchy() has no devres-managed counterpart, so a
driver that wants a hierarchical domain tied to the device lifetime has
to open-code an irq_domain_info and call devm_irq_domain_instantiate()
directly or use devm_add_action_or_reset() and implement a callback.

Add devm_irq_domain_create_hierarchy() as the devres-managed sibling of
irq_domain_create_hierarchy(): it builds the same hierarchical
irq_domain_info and hands it to devm_irq_domain_instantiate(), so the
domain is removed when the owning device is unbound. The return
convention matches irq_domain_create_hierarchy() (NULL on failure).

Signed-off-by: Radu Rendec <radu@rendec.net>
---
 include/linux/irqdomain.h | 41 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/include/linux/irqdomain.h b/include/linux/irqdomain.h
index 6774a8d542b0fa50201cf7f5582667e5a25042c3..290f76352b985ff789f2ae7f7421087252b48110 100644
--- a/include/linux/irqdomain.h
+++ b/include/linux/irqdomain.h
@@ -638,6 +638,47 @@ static inline struct irq_domain *irq_domain_create_hierarchy(struct irq_domain *
 	return IS_ERR(d) ? NULL : d;
 }
 
+/**
+ * devm_irq_domain_create_hierarchy - Add a irqdomain into the hierarchy
+ *                                    and tie it to a device lifetime.
+ * @dev:	Device that owns the domain. The domain is removed via devres
+ *		when the device is unbound.
+ * @parent:	Parent irq domain to associate with the new domain
+ * @flags:	Irq domain flags associated to the domain
+ * @size:	Size of the domain. See below
+ * @fwnode:	Optional fwnode of the interrupt controller
+ * @ops:	Pointer to the interrupt domain callbacks
+ * @host_data:	Controller private data pointer
+ *
+ * If @size is 0 a tree domain is created, otherwise a linear domain.
+ *
+ * If successful the parent is associated to the new domain and the
+ * domain flags are set.
+ *
+ * Returns: A pointer to IRQ domain, or %NULL on failure.
+ */
+static inline struct irq_domain *devm_irq_domain_create_hierarchy(struct device *dev,
+								  struct irq_domain *parent,
+								  unsigned int flags,
+								  unsigned int size,
+								  struct fwnode_handle *fwnode,
+								  const struct irq_domain_ops *ops,
+								  void *host_data)
+{
+	const struct irq_domain_info info = {
+		.fwnode		= fwnode,
+		.size		= size,
+		.hwirq_max	= size ? : ~0U,
+		.ops		= ops,
+		.host_data	= host_data,
+		.domain_flags	= flags,
+		.parent		= parent,
+	};
+	struct irq_domain *d = devm_irq_domain_instantiate(dev, &info);
+
+	return IS_ERR(d) ? NULL : d;
+}
+
 int __irq_domain_alloc_irqs(struct irq_domain *domain, int irq_base, unsigned int nr_irqs,
 			    int node, void *arg, bool realloc,
 			    const struct irq_affinity_desc *affinity);

-- 
2.47.3

