Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908630;
	b=AyNb9hkh329tbhjMngLJdHf0CDWbU0XRKHva2fwJQf3jx+LxAp6Y8rGbqeeShL3iM7XW
	 crriKVNIRLzuKlvQyvr4gSz77L/yoCNCC/4ONcnbRY76CS43hCoMVucb35K17+Hfmhwg9
	 TTmda+vDPA1A7bBnC2jcgQBn34xFrzVw1ms51JoiJLUm9NAEXI6vF2ItCQvta1dBNQ80r
	 JMzNB2AZJK5CRj/V5m2dUEyr8saPIxZDxV2UT868QS+f9VrC0FaJdas9ozSPEIU6oZ2Bq
	 8Y0buQEd1xAni0bw1MWnjHfWGyx/0YPY1BKQIRXq0nbDdXOv15JXnDkWi4MjalOR+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908630;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MGGtCIcwN29BqX9av7BVsgb+twmzDEs7909JQ7nmmpc=;
	b=G21/gzh64GEB2IdxRmtKb2PzKK8DnTtuF3OT1PHCWA9Mc6Iz99kihEVYJHlb3eFxGM/+
	 RVRfBonxk/I4s+24eHk3+cFPmvC1bfHYVGwDvA1MlhF9fxxGEQCS21w9692QbTgE6lgSX
	 4Jdn6UQvMlGKrPcFpLsbW16lbmnKnfoWgGi7j1VtQBKIKCVPU5L0867YghWq2Mjjr6X4y
	 N2IA0+1H/nJDZPwO852ofc1EtZCZwu4kb5/Pb0ELjPxKzFznqdaiXmjfaMp9ZInkocEHn
	 h54dfQmZTzGoYCwCmfTDT3obw/pzeHhZ7u1oubeqZNlkGQnXDxyWzIakyVA7zFecrkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=FJaGE98x;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105F8606A31A;
	Thu, 10 Dec 2026 13:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 105F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=FJaGE98x
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xbe1D-00000004Z38-3n2j;
	Thu, 10 Dec 2026 14:17:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=MGGtCIcwN29BqX9av7BVsgb+twmzDEs7909JQ7nmmpc=; t=1796908627; x=1798118227; 
	b=FJaGE98xm9sNTvVwXYjGY3QcKQMoF2cfTzx4fLdK9yMWozRvSEsxBOeVqJKhq837ceOJyuN5a8P
	nJUaBIYoUQoGWtutn7dPsJDDV2uDGclu7cf7JN84tO7AXd6+f8aaYYCbWglleoVrew98DnmAmQyKu
	1JjhYL4di7YZ9yJh6CbGIKDD4lhiUFBtI3zl6bBJqeHt8eVGDrXiW1hj0qz4Wk01AV+QCYYR+Vq72
	5mwQr0XnazUZdDz3M8bigmPqaSly3R8efnmu9S6NRpOBfKT6a4svyN/b6dAi8M/DhqF0w7aad/gQg
	jHrRpzJKJwg/RwfAybwM5U6cZ1iP4EineMWQ==;
Date: Thu, 10 Dec 2026 14:16:51 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, imx@lists.linux.dev,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org
Subject: Re: [PATCH v3 3/5] dt-bindings: timer: fsl,imxgpt: allow to use 32K
 clock input
Message-ID: <20261210141651.0425ec7f@kemnade.info>
In-Reply-To: <sashiko-outbox-259679@kernel.org>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
	<20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
	<sashiko-outbox-259679@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 09 Dec 2026 21:01:14 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: timer: fsl,imxgpt: mutually exclusive per/32k
>   breaks DT ABI
> --
> 
> commit 0f79b9b4644f56016fc1863eb440b09bfbd1bd8b
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> dt-bindings: timer: fsl,imxgpt: allow to use 32K clock input
> 
> This commit updates the i.MX GPT binding so the second clock entry can be
> named either "per" or "32k" instead of always being "per".
> 
> > diff --git a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> > index 6d41fb1203793..df4e28c27f531 100644
> > --- a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> > +++ b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> > @@ -53,14 +53,16 @@ properties:
> >      minItems: 2
> >      items:
> >        - description: SoC GPT ipg clock
> > -      - description: SoC GPT per clock
> > +      - description: SoC GPT per or 32k clock
> >        - description: SoC GPT osc per clock
> >  
> >    clock-names:
> >      minItems: 2
> >      items:
> >        - const: ipg
> > -      - const: per
> > +      - enum:
> > +          - per
> > +          - 32k
> >        - const: osc_per
> >  
> >  required:  
> 
> [Severity: Medium]
> Does replacing "const: per" with an enum of "per" or "32k" break DT ABI
> backwards compatibility?
> 
> mxc_timer_init_dt() in drivers/clocksource/timer-imx-gpt.c looks up
> "osc_per" and falls back strictly to "per", and _mxc_timer_init() aborts
> timer initialization when that lookup fails.  Any DTB that omits "per" in
> favor of "32k" will fail to initialize the GPT timer on existing kernels.
> 
> The peripheral clock and 32 kHz clock are also separate physical inputs
> wired to the timer block simultaneously, so making them mutually exclusive
> prevents describing both in DT and encodes clock-selection policy in the
> binding.

That is all a bit corner-case here. It is not describing the timer hardware.
But it is a property of the hardware that such an usage makes sense.

But what about doing the selection via kernel commandline. For doing it in
userspace it must be done too early.
That would also be an opt-in and do not need CPUIDLE_FLAG_OFF.

Do we need to specify the 32khz clock here at all? It is always there, and the
last one alive. Or do we need it here to have 32000 vs 32768 distinction?
A lot of other devices just assume this clock is there without
specifying it in devicetree.

Regards,
Andreas
