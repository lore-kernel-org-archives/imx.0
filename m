Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800878;
	b=UHmgFeq2+87JhNJVFh0k5u9QLZ3QPxRP7tXOK0n86Mrgv0fYrgaNsREGdiYZPnRsByvq
	 Ij4U6fo6udmmSnC0TWBJFDguqpQi8t5yqgpH4yYVHSGgpcYtA2TFthxuiiir2HMWyvr1U
	 6b62pu4ttgGMNvnNUTVwPUUgUpebmFEAyZOQRQlvdRc44JQUS/tNtpZbTpRsdGXZSVIZI
	 rBHcOPwAScDExXyRycX34yhljq1BI2KK0toC/forO2ILoHANvN5Zv6XSntYhZfKmy+TBQ
	 BtFMVMupRJasEcLZuBEJj8Z5/HZxfnUVJpFts5iL+cpgvhK9gl1Onon6Y31+Bg6v8mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800878;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ttW2QwNfFx1kaPzuvLSIDjaniBW2Q0n1JSFHuWULA5k=;
	b=RsD9iKhhwGp4qPLSVjX574q1F1scp9kUeaSZOXUNSF2KC2JmtczaaY0K+LxiM+f3PAvl
	 WARg4J7YdpBKtkV/+4wes9986qVzNlj8pRuBJy+Hi8Gd8jPEMe5F1f3fhArWWWfkXP2qe
	 t8U8OGzUNb0mX23Kpex0fympkZ9s51oluiMzRcAPhBi/Sgeh/WTxCDXcfgyFwdElh+cTB
	 pKJeJYd76eo8RwdGv4Vi0T2tibRwh1O+05c92SymifIZHR9kfgdpFfyq+Vw0UIQWHPQ8w
	 hZGxwepz3zMYhvuDzTPFIVKlKz3nZOF3RlrIrw7j00WVZW3e87zQzvZ/mb8+Pe7KT/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=ThZXhWNy;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4463F606A32D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 07:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4463F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=ThZXhWNy
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xbBzI-00000004TPa-0fVD
	for imx@lists.linux.dev;
	Wed, 09 Dec 2026 08:21:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=ttW2QwNfFx1kaPzuvLSIDjaniBW2Q0n1JSFHuWULA5k=; t=1796800876; x=1798010476; 
	b=ThZXhWNyN6z27iM6IG0UG+oQcRUL5XpWtbC0/R81Fywf8e0ODA7uvpt/wzkisvlt3YklF1/vBNd
	sPqLTiLv/1Um7AIalSETtrCW1Ekp6fXn3lQeau3pP+A0GiyJLcEBOYqN5F3rBYeqH9TwQofGCryNd
	tT3weKuRpuzovQ5HwP+qStq++KsTcAXO/6FBf4hdDhm0ncXU3k4s0svOkyj46MXg86/Oo/tpuW4SC
	5yK0yX5IpiqobD8C3teOQ6tZwJuRaPGsegQo0cXnCgQtu3lIRkBvkN+i1eB7wN1C25nLkTFMDfJft
	q1SIaJQo50NhfdRBdINU407IOnVXIdImY5dw==;
Date: Wed, 9 Dec 2026 08:19:58 +0100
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
Message-ID: <20261209081958.06897036@kemnade.info>
In-Reply-To: <axgdDs6cxojUyuM2@SMW015318>
References: <20261126-imx6-idlestop-v2-0-c6987e7a392f@kemnade.info>
	<20261126-imx6-idlestop-v2-2-c6987e7a392f@kemnade.info>
	<awhkwx0O9MPwJxdt@SMW015318>
	<20261208111558.76b93876@kemnade.info>
	<axgdDs6cxojUyuM2@SMW015318>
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

On Tue, 8 Dec 2026 09:06:54 -0600
Frank Li <Frank.li@oss.nxp.com> wrote:

> On Tue, Dec 08, 2026 at 11:15:58AM +0100, Andreas Kemnade wrote:
> > On Thu, 26 Nov 2026 10:56:35 -0600
> > Frank Li <Frank.li@oss.nxp.com> wrote:
> >  
> > > On Thu, Nov 26, 2026 at 12:00:55PM +0100, Andreas Kemnade wrote:  
> > > > To avoid depending on PLL infrastructure for timekeeping, prepare for
> > > > using the 32K clock by configuring the clock source accordingly.
> > > >
> > > > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> > > > ---
> > > >  drivers/clocksource/timer-imx-gpt.c | 17 ++++++++++++-----
> > > >  1 file changed, 12 insertions(+), 5 deletions(-)
> > > >
> > > > diff --git a/drivers/clocksource/timer-imx-gpt.c b/drivers/clocksource/timer-imx-gpt.c
> > > > index 8335bd7f8c6ce..85fd36fe1c760 100644
> > > > --- a/drivers/clocksource/timer-imx-gpt.c
> > > > +++ b/drivers/clocksource/timer-imx-gpt.c
> > > > @@ -50,8 +50,10 @@ enum imx_gpt_type {
> > > >
> > > >  /* MX31, MX35, MX25, MX5, MX6 */
> > > >  #define V2_TCTL_WAITEN		(1 << 3) /* Wait enable mode */
> > > > +#define V2_TCTL_STOPEN		(1 << 5) /* Stop enable mode */
> > > >  #define V2_TCTL_CLK_IPG		(1 << 6)
> > > >  #define V2_TCTL_CLK_PER		(2 << 6)
> > > > +#define V2_TCTL_CLK_32K		(4 << 6)
> > > >  #define V2_TCTL_CLK_OSC_DIV8	(5 << 6)
> > > >  #define V2_TCTL_FRR		(1 << 9)
> > > >  #define V2_TCTL_24MEN		(1 << 10)
> > > > @@ -271,6 +273,7 @@ static irqreturn_t mxc_timer_interrupt(int irq, void *dev_id)
> > > >  static int __init mxc_clockevent_init(struct imx_timer *imxtm)
> > > >  {
> > > >  	struct clock_event_device *ced = &imxtm->ced;
> > > > +	unsigned long rate = clk_get_rate(imxtm->clk_per);
> > > >
> > > >  	ced->name = "mxc_timer1";
> > > >  	ced->features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNIRQ;
> > > > @@ -281,8 +284,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
> > > >  	ced->rating = 200;
> > > >  	ced->cpumask = cpumask_of(0);
> > > >  	ced->irq = imxtm->irq;
> > > > -	clockevents_config_and_register(ced, clk_get_rate(imxtm->clk_per),
> > > > -					0xff, 0xfffffffe);
> > > > +	clockevents_config_and_register(ced, rate, rate == 32768 ? 3 : 0xff, 0xfffffffe);  
> > >
> > > Check 32768 is not good enough, in case board use 32000 osc. Add optional
> > > clock osc? Or check clk_per is NULL?  OSC clk should always existing.
> > >  
> > set GPT_CR to 0x768. led triggered by timer stops blinking upon
> > entering that new deep idle. I will first send a verison using both 32000
> > and 1<<15. Probably this DIV8 thing here also needs some brush.  
> 
> My means it is not good to check if it is osc by frequency. Need other
> explicit method, such as clock-names in dts.
> 
ok, so you mean extending the list by allowing more names besides per in the binding
doc. and then do things like of_clk_get_by_name(np, "32k") and depeding on that
set TCTL?
Sounds sane.

Regards,
Andreas
