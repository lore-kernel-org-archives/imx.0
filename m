Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724996;
	b=cb8XGo+mnffMPuZGBMNuwoMAJ8tfNanqiH7SjBqbB5zxZlI9h5oYE+KhyIJC466jUPxd
	 MlwFaemDX/VsPWs3D/GCN7+tbvjI9B0TiEpkQaRPJPGnXvRF7S1Hx59cuUoB8wX2zJQa+
	 57JfMJUiywOrNqBDhahtSLqZIz8BpwFes21E8a6lFENtzwyGrlHv9E4Py27oq3RiBnK0g
	 GF6wWfKy+0xaxKn3BnNu95QciLZei5NRTVULo73gLaP7zSb0mgZikhSHx/4FoMMVrEq53
	 XzUtlcRVXFyxWH+i+G1OvFD/engDOkOGwKHCdX6EO0fSOmULvoLCQgyodufN4D64YXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724996;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PWjm1aTaZy+ryK4x2cwRQ7SWrBU7ECUvhbCprTXAEGs=;
	b=b/NO96AcRn9Syv+5t8G71gsZX75kTX2W7wzeRLJFGDJMVtzOVsPy8VBYWCZz8iTNggJU
	 nOLdQg7AgzegBtipqd1CgGMcCzFsdDxVgYDbfO7G9eX/RXSS+EN+iVK+yG9e0D32D8+1c
	 Vn2ZWj/VrxzJAL1y9LwMil3ynpIprKVjcmm/eUheuqoDPCJHh2lrMB65CBwDKCik/qC5q
	 j7faE69pBabuKKuQOXtp1IsO5U1ayifip6D4C1MMLd4CDJYiRh04WBF0atfcf6yRrLClC
	 C45+ZyJDaDsm3KiAS6sVIQpkjbXaFKUGCURKv7hbH9qqfCjHh0vGlJpX/9qDmHCTdCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=9YIEYkm4;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0952606A339
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 10:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0952606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=9YIEYkm4
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xasFG-00000004Q6S-2Ryv
	for imx@lists.linux.dev;
	Tue, 08 Dec 2026 11:16:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=PWjm1aTaZy+ryK4x2cwRQ7SWrBU7ECUvhbCprTXAEGs=; t=1796724986; x=1797934586; 
	b=9YIEYkm4/S/Wa3562NjIqBiUxOYHlnf/oKuNRjSrfJuDAiSbc5sCZmt9gfv2DxW19RoW//bJXur
	hwx9SdLCmk8zz4wrGJdI3iAsZa+yJ/iidDzMH8xUK1VaNvwzv7e6fYVPdlcyxcg2dQVO7Kk1Oiccf
	Tc62FmIZWl1rTBS7FZ3wxbHyv2+mfHU2X25lmj8yatDjLAblRW9afAYWY3GB73nyarnIdHS3WGmxt
	3ARo6LEledvbHD1e0tY2DF0p3dzxPh6Pup8c0kaOFS2mm4BLjn9QbXbvoBXfRuBVg6irP7IAL2ZFl
	seDcd+VCCBpr/n4/4HdtC7mz4nuyNAO/wnUw==;
Date: Tue, 8 Dec 2026 11:15:58 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team
 <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org,
 imx@lists.linux.dev, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux@yoavmoshe.com
Subject: Re: [PATCH v2 2/3] timer-imx-gpt: Allow 32K clock to be used as a
 clock source
Message-ID: <20261208111558.76b93876@kemnade.info>
In-Reply-To: <awhkwx0O9MPwJxdt@SMW015318>
References: <20261126-imx6-idlestop-v2-0-c6987e7a392f@kemnade.info>
	<20261126-imx6-idlestop-v2-2-c6987e7a392f@kemnade.info>
	<awhkwx0O9MPwJxdt@SMW015318>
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

On Thu, 26 Nov 2026 10:56:35 -0600
Frank Li <Frank.li@oss.nxp.com> wrote:

> On Thu, Nov 26, 2026 at 12:00:55PM +0100, Andreas Kemnade wrote:
> > To avoid depending on PLL infrastructure for timekeeping, prepare for
> > using the 32K clock by configuring the clock source accordingly.
> >
> > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> > ---
> >  drivers/clocksource/timer-imx-gpt.c | 17 ++++++++++++-----
> >  1 file changed, 12 insertions(+), 5 deletions(-)
> >
> > diff --git a/drivers/clocksource/timer-imx-gpt.c b/drivers/clocksource/timer-imx-gpt.c
> > index 8335bd7f8c6ce..85fd36fe1c760 100644
> > --- a/drivers/clocksource/timer-imx-gpt.c
> > +++ b/drivers/clocksource/timer-imx-gpt.c
> > @@ -50,8 +50,10 @@ enum imx_gpt_type {
> >
> >  /* MX31, MX35, MX25, MX5, MX6 */
> >  #define V2_TCTL_WAITEN		(1 << 3) /* Wait enable mode */
> > +#define V2_TCTL_STOPEN		(1 << 5) /* Stop enable mode */
> >  #define V2_TCTL_CLK_IPG		(1 << 6)
> >  #define V2_TCTL_CLK_PER		(2 << 6)
> > +#define V2_TCTL_CLK_32K		(4 << 6)
> >  #define V2_TCTL_CLK_OSC_DIV8	(5 << 6)
> >  #define V2_TCTL_FRR		(1 << 9)
> >  #define V2_TCTL_24MEN		(1 << 10)
> > @@ -271,6 +273,7 @@ static irqreturn_t mxc_timer_interrupt(int irq, void *dev_id)
> >  static int __init mxc_clockevent_init(struct imx_timer *imxtm)
> >  {
> >  	struct clock_event_device *ced = &imxtm->ced;
> > +	unsigned long rate = clk_get_rate(imxtm->clk_per);
> >
> >  	ced->name = "mxc_timer1";
> >  	ced->features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNIRQ;
> > @@ -281,8 +284,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
> >  	ced->rating = 200;
> >  	ced->cpumask = cpumask_of(0);
> >  	ced->irq = imxtm->irq;
> > -	clockevents_config_and_register(ced, clk_get_rate(imxtm->clk_per),
> > -					0xff, 0xfffffffe);
> > +	clockevents_config_and_register(ced, rate, rate == 32768 ? 3 : 0xff, 0xfffffffe);  
> 
> Check 32768 is not good enough, in case board use 32000 osc. Add optional
> clock osc? Or check clk_per is NULL?  OSC clk should always existing.
> 
set GPT_CR to 0x768. led triggered by timer stops blinking upon
entering that new deep idle. I will first send a verison using both 32000
and 1<<15. Probably this DIV8 thing here also needs some brush.

Regards,
Andreas
