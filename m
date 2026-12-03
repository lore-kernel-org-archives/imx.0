Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307291;
	b=sjMq3gznvmBFFJA7ocnHXOgL9rmdkHtxvFh851JW34VNCD+nCOX+gfqj5IHHxdl9KLIh
	 Q25xPeu7DNn/La5EW1Ik6dpL3c4uIsXPmJJzpvObCDbVZazb/E2hvd6+hCTnKfTDOpg4+
	 lTopKHqhNY51Wlp2bZe/2dsxhzdSTf0Oy0F750JEULVcbR+0l1UCM1Y80dmqrwDMux+9m
	 huqlWhXOexmmnCbWcsEJF9sn+wwV0BI3KwVLxdW8RQIxP4s5862By7LIJTHkpsxPpVh3q
	 /mEm77GEB6J1Ch7bemlTvc69MsSo7ks4HD3QGfgMBmOLv7VpRhhes1dTVoFH+oRTL3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307291;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=igkmOKvGSZQdZuA/4izYb1wUZ7YOq1Ne8IabnMSKV8g=;
	b=l0DakAVpHXh6a3QNVe1bA/iI5dCEEzipzzBXFt1mrbLNPMYjgjYz5GRuXXTSC1TBKx0u
	 j+tfm5JC+jVqCVqD3pQt1ZN+vaTTy/ehVWr4+wKmiATE6G84wpteTvZTxZCRwak3bIOE4
	 wUUMP1jOUtWtMiEkuFVR59s1etL+jysF4mpge5KIWHdHCsG1G/yIa5o/+8Tbpbv9pMyds
	 3j6SB4eOCO4uB7gZs6Bo4TQlY5FDW2FXcrnpkDQeDOMsYPOTkMhMLos35TWhtBU1EZ1RS
	 SQk31nIImTE5B4mzMB5IPayj1Trx+NLTnRP1QvXGrl/vPwlZLPC5rSujStlXlJOUjrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qexj6nDi;
	arc=none smtp.remote-ip=91.218.175.68
Received: from mta0.migadu.com (out-68.mta0.migadu.com [91.218.175.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EFC60A2618
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 14:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EFC60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qexj6nDi
X-Envelope-To: imx@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=7114iyogNex2yvzPuyYGNvUFwkXNsfBSlH7/yHayufA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796307288; v=1; x=1796912088;
 b=qexj6nDi6pN8Ov3vJx3Ac8Fw/8N5RMNBxcxhs7dz0vVKGxHYcsDFBm5X7r1qCbDQYF0SgXaX
 o7l/7cFlZUoIBxVm5rWuNkaBmjPyk7GptDUEsTrIL5hQp5KoF6ZztjMaFeH+MkEpA3p+zW0L8uz
 cHl1tMtbIbzoJm6L0zoCoaTk=
X-Envelope-To: imx@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 085b3d489a78af4d;
	Thu, 03 Dec 2026 14:14:48 +0000
X-Mizu-Trace-ID: 085b3d489a78af4d
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 22:14:32 +0800
From: Peng Fan <peng.fan@linux.dev>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH v2 0/8] irqchip/imx-intmux: Fix and modernize resource
 management
Message-ID: <axF5SLiSMQkIRSMi@fedora>
References: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>

On Thu, Dec 03, 2026 at 05:29:12PM +0800, Peng Fan wrote:
>
>---
>Changes in v2:
>- Add a patch to avoid creating parent IRQ mappings while counting channels,
>  using of_irq_count() and lazy of_irq_get().
>- Rework the zero channel count check for of_irq_count().
>- Drain in-flight chained handlers before detaching them in the remove and
>  probe error paths.
>- Check pm_runtime_set_active() and enable the clock before runtime PM.
>- Reject malformed interrupt specifiers in xlate instead of WARNing.
>- Correct the devm IRQ domain lifetime description in the commit message.
>- Document that the teardown relies on fw_devlink=on/rpm consumer ordering.
>- Link to v1: https://lore.kernel.org/r/20261117-imx-intmux-v1-0-189e7e0ad98d@nxp.com

Sashiko reported some issues, I will fix in v3.
https://sashiko.dev/#/patchset/20261203-imx-intmux-v2-0-a6db1eed3b5f%40nxp.com

Thanks
Peng

>
>---
>Peng Fan (8):
>      irqchip/imx-intmux: Don't create parent mappings while counting channels
>      irqchip/imx-intmux: Dispose IRQ mappings on remove
>      irqchip/imx-intmux: Fix probe error path
>      irqchip/imx-intmux: Reject zero channel count
>      irqchip/imx-intmux: Mark input interrupts as level-triggered
>      irqchip/imx-intmux: Don't WARN on malformed interrupt specifiers
>      irqchip/imx-intmux: Use devm_irq_domain_create_linear()
>      irqchip/imx-intmux: Factor out imx_intmux_teardown_channel()
>
> drivers/irqchip/irq-imx-intmux.c | 70 ++++++++++++++++++++++++++++------------
> 1 file changed, 49 insertions(+), 21 deletions(-)
>---
>base-commit: 799dd936553182df5770dde7f38d94c8337df75a
>change-id: 20261116-imx-intmux-7bebdcb8c20b
>
>Best regards,
>-- 
>Peng Fan <peng.fan@nxp.com>
>
>
