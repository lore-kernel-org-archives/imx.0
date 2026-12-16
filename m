Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445490;
	b=Oqtm9+jE/DDVtFRIY1CLls6Z4ubxwm1iSQuw2dS7JlBN0xwh035JRmbRL6Oxf1JIuWUR
	 SWPuAlfY3kbrn+LiILH4CIcitz88MNxn5M1oZFMSlwyKkUj0OB7yhPjlTPn8NMVYyRXmd
	 1djARkHqGRpevqgjNSOc4cVmSgsZ7h1I4dCaOVSInCnmMznc/T64wdsAqBm2R7bJt5IaJ
	 ix0mauJ+OXaun36es22a8Pu0pxkKuOly9rmaS2QQUS8tQz2ev99BSOsz+5vn9SsYXOrhP
	 qYXbM/SXhCRcWk6adOFgB0kdhotBJo5Md2Z1eUCiboxO9ZpCTQoI/CwA/KMEp1aIHEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445490;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:User-Agent:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding;
	bh=j8soU0r5mVMVZ50hJ32rzyPpEJd6bzOJiKyO5sh9H+U=;
	b=lGFvbApXm3YKn7KAmZ0q94H1V9nt1J6tQdaJnZdpi/5Ak3lrUAMvFM0iK7xMLeqYBjXM
	 VujSyY5A9+/Huc8xHCI49eavwgNVf27iGcMiM1S5N+G/uk5uRFnPBIhuHqD/1THEWUdK2
	 3qemdEfr7MunE3iYqeaBKBwdZGR2zGhu6+eTHzRS5vMOWtPNdo3K1VRUbX6Q93PQJq98E
	 4zETTA3CtBq6Olg+QQuEd0JMctQrStUgTxGO+ckWFGlv7o0RGAkF0nUMsUTx6bAAtdC7W
	 e6SYgQXswmHXUlFQ1hRLSL1ZunTPJrR8uh7MwP7MXtklLEdLLPhnczpJGHXqougwFFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lt3gyn0E;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0536F606A327
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 18:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0536F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lt3gyn0E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797445489;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=j8soU0r5mVMVZ50hJ32rzyPpEJd6bzOJiKyO5sh9H+U=;
	b=Lt3gyn0ET8UlSCPPUnpgI1jjPvVhX4tFhsxQJ6j3oDNI9YhOAy87RBP3c9SpvyBHgtUlJX
	o3EDWQVrMpsOY87WbgPdkhnMP85B9xaiG4QgFHWxY9MB+CHHf+IbLDIi/TABmWO/URLAmf
	8/IRf25IrNZtqfWoTATEV3zUQelNblE=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-622-EOF4N678O_a0-5r1XFGprw-1; Wed, 16 Dec 2026 18:24:47 +0000
X-MC-Unique: EOF4N678O_a0-5r1XFGprw-1
X-Mimecast-MFC-AGG-ID: EOF4N678O_a0-5r1XFGprw_1797445486
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so144755685a.3
        for <imx@lists.linux.dev>; Wed, 16 Dec 2026 10:24:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445486; x=1798050286;
        h=user-agent:in-reply-to:content-transfer-encoding
         :content-disposition:content-type:mime-version:references:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j8soU0r5mVMVZ50hJ32rzyPpEJd6bzOJiKyO5sh9H+U=;
        b=Aug76mJqlW9jqC0AWSHq1BO9/sueVWBtaZkk1xVaKB/52r8zn3xiJ6zN0RCKKBQH5F
         7MW0S3DJWhmftIDkyz7xCmC2fsBmW+3jUW0pdbdoah0C05kHbw42DlGdaOHKocz/X59o
         lp0UZJQ6D1Z4E0h4R97nEPwMbwu3JcGO8TpKeWGZhLc0V+xHlS5s1Y+AycfIftCO/Vvm
         rrctsbqdBuBTp59Kkr3PdiAM89EYnJJoOdh6byw0eUdUkyC32GAjHrkKnp6d9RIBCkCT
         MSpzHaogXkP8/Bc4wzwhK7WFW2OvJbAtifujtRILHMjynStX72a3RZzMtrGuoMmjUKUz
         HG9w==
X-Forwarded-Encrypted: i=1; AL+hErE4INTJ/tbI7ZIBqEMdt10CcMoQ5T8oYezNe4WkIvKWKR0D1cly39VDmr2iKuA05a6T4CY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGnSgUAB1DfiMcxX8XrXl/dS+4lvOyJH9PITzdfx2bWTrTb7FMN
	zS7K8Y+QG4tQ8nv1ngaUdCxKAHJcMVTn59e1Uz2/Ysz6xtKG+EjQyfEL7VYe798SKnhy9hiufEq
	rEwHwmHfOjdtGrToyHty9HuWcuzps+MfbMT5bio5HBqUNTyxta8m4Jw==
X-Gm-Gg: AZFdTZeLEtreofvkz1aGVQ22i7sZ59KxPu/tQy+baus5cShnyx5rjx8fVDh+NxtyJMw
	y3NSpNvXl/tooSwGfh4pmoHSX66RwgJ706Y5mLetTMdfgZwXv7DDSYWRCeSmBxtZd4FX1uIS4Ue
	pZxKL1YwvCzzV5Hg3lWNi+l/IX8BWt1rvQ9S4k81szO5i5UHMy5LFcR8y2pQXqkJPRk5vhI1AkQ
	GgSfAEgNuo1cDR1SLf1edUwkWzltZJOwP9PrU5PGD4AJCgmyNuumQf/r6Cb8EvLdSwniroWUlG/
	h3Q9/4IlXU5rL23BKFwNztkcFte3paAnPg8r/EOH1AkFNZqFuvBko08OPfUKWS4KQLa8L2dy7qp
	d8NhdnJPaiT5R5OjEARVIUEMfkZi7qPzIWPOGETSwVE5YqJCuzfNJi4GCIwij/0PvsSMQjDBbxc
	Z+SOa373FDeA==
X-Received: by 2002:a05:620a:1a0c:b0:94c:8549:9a23 with SMTP id af79cd13be357-94d80327593mr573130185a.43.1797445486152;
        Wed, 16 Dec 2026 10:24:46 -0800 (PST)
X-Received: by 2002:a05:620a:1a0c:b0:94c:8549:9a23 with SMTP id af79cd13be357-94d80327593mr573120785a.43.1797445485428;
        Wed, 16 Dec 2026 10:24:45 -0800 (PST)
Received: from redhat.com ([23.25.77.22])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63bbasm234916185a.14.2026.12.16.10.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:24:44 -0800 (PST)
Date: Wed, 16 Dec 2026 13:24:43 -0500
From: Brian Masney <bmasney@redhat.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Ian Ray <ian.ray@gehealthcare.com>,
	=?iso-8859-1?Q?Herv=E9?= Codina <herve.codina@bootlin.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 0/5] clk: Use v2 rate calculation on i.MX8MP
Message-ID: <ayLXaz2iejHT8wZy@redhat.com>
References: <20261021-ge-clk-lcm-v1-0-246cc35b5ffb@bootlin.com>
 <atjIIHkoNwBVDO5b@redhat.com>
 <1jtsmch5id.fsf@starbuckisacylon.baylibre.com>
 <87h5icnzs9.fsf@bootlin.com>
 <1j8q3kkd8t.fsf@starbuckisacylon.baylibre.com>
 <87cxsvh6po.fsf@bootlin.com>
 <87sdzxbaeu.fsf@bootlin.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <87sdzxbaeu.fsf@bootlin.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: mnOLFVnai3nLe3wmysIBriaisk6sniQXHOl_nno36vE_1797445486
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Miquel,

On Wed, Dec 16, 2026 at 02:52:09PM +0100, Miquel Raynal wrote:
> On 27/10/2026 at 09:45:55 +01, Miquel Raynal <miquel.raynal@bootlin.com> wrote:
> >>>> For rate negotiation, my suggestion would be to reuse what the
> >>>> framework already has: clock ranges, and re-running .determine_rate()
> >>>> on the children being dragged along, with the common ancestor's rate
> >>>> pinned. When that rate does not suit a sibling's range, other ancestor
> >>>> rates can be tried within the constraints, rather than giving up.
> >>>>
> >>>> clk_set_rate() is a best effort function. It tries to get as close to
> >>>> the request as possible, honoring the ranges of every clock along the
> >>>> path, and it is up to the consumer to decide whether the result is
> >>>> good enough. That decision is lost if the framework recomputes the
> >>>> rates of a sibling branch on its own. Ranges could help it decide:
> >>>> either "I'm fine with the new rate", or -EBUSY.
> >>>
> >>> I see an upside with this approach: we could keep one single rate
> >>> negotiation logic. But it still requires modifications to be done on a
> >>> per user basis to be enabled (but that is needed from your perspective).
> >>>
> >>> While I fully understand all the concerns expressed above, there has
> >>> been one minor point that arose while working on your series: it's
> >>> very hard to determine the tolerance beyond which the clock rate shall
> >>> be refused. Expect bikeshedding on a per driver basis.
> >>
> >> This is my point exactly. Each consumer is going to need to do its own
> >> thing and it is why I would prefer if the decision was not a core or
> >> a provider thing.
> >>
> >> A decision must be made somewhere. I don't really see where else it
> >> could be made than with the consumer. It is the only one which has
> >> any idea what it is trying acheive.
> >
> > I agree, the consumer must make that choice. But I just wanted to warn
> > against the risk of endless discussions about what this tolerance should
> > be in each and every user. Myself, I didn't know what tolerance would be
> > fine for my own case. 1% seems ok, it leaves enough room for the CCF to
> > find a working set of dividers without risking a breaking choice, but
> > maybe some day someone will come with a panel that cannot be supported
> > with this limit, and maybe 1.5 or 2% would have been okay for
> > them. Since that's a very empirical limit, expect some back and forth on
> > those. "Back and forth" also means "more load on clk maintainers".
> >
> >> If the range is about HW capability (from the clock side I mean),
> >> a range can be set from the provider. Some already do that and I
> >> think it is fine for that purpose. In the experiment I've provided,
> >> I did not enable the propagation logic in that case, on purpose.
> >> It could constrain the clock tree for clock that are actually
> >> unused. It still participate in the decision logic if a consumer
> >> enable it however.
> >>
> >>>
> >>>> What I'm suggesting is to treat any clock with a range as one that
> >>>> needs updating. Its consumer cared enough to tell us what it can and
> >>>> cannot cope with. That removes the need for a specific flag, and puts
> >>>> the rate policy in the consumer, which is where I'd prefer use case
> >>>> choices to live, rather than in the provider or the core. It would
> >>>> also fix clocks being dragged out of their range during an update.
> >>>> Presumably, a clock without a range does not care enough to give us a
> >>>> decider, so the framework has no basis to act on its behalf and keeps
> >>>> today's behavior. I think this behavior will keep on being good enough
> >>>> for the vast majority clocks out there and it is a lot lighter
> >>>> on the math side (which is already quite severe as it is)
> >>>
> >>> Well, yeah, I see we share conclusions :-)
> >>>
> >>>> I've been checking whether the idea is remotely feasible. It involves
> >>>> multiple planning stages and multiple tops. It is still very rough,
> >>>> but there is the beginning of something:
> >>>>
> >>>> https://github.com/jbrun3t/linux/commits/clk/clk-rate-range-update/
> >>>>
> >>>> Miquel, if you fancy trying it, please let me know whether it works
> >>>> for you. All you should need is to set a range on the clocks you care
> >>>> about.
> >>>
> >>> I managed to pull most of the clock patches in your branch and apply
> >>> them to my 7.2 branch (with a couple of tweaks). I then made the changes
> >>> to request a tolerance as you hinted (available below) in the two
> >>> relevant drivers: it worked as expected!
> >>>
> >>> While doing so, I realized the whole operation (set rate, set rate
> >>> range, get rate and verify) needs to be repeated almost identically in
> >>> every user of the "tolerance composition" logic, which probably
> >>> indicates that a core helper would be relevant instead. I had in mind
> >>> something like ~clk_set_rate_and_tolerance() which would do the
> >>> equivalent of my fsl_ldb_link_rate_set() and lcdif_pixel_rate_set()
> >>> helpers.
> >>
> >> Indeed, I suppose an helper could be introduced for that if we don't
> >> already have one. It does not even depend on the experiment presented
> >> here. As long as there is a user for it, it would be fine IMO.
> >>
> >> Maybe something that takes a rate and a ratio, like the duty cycle API
> >> ?
> >
> > Definitely.
> >
> >>>> Sorry for this rather long explanation.
> >>>>
> >>>> Brian, your series is what got this discussion going, I know a lot of
> >>>> efforts have gone into it already. I'd be glad to work on this together.
> >>>
> >>> In case that is relevant, here is below the code snippet which I used to
> >>> get my panels working after removing the assigned rates from the DTS on
> >>> i.MX8MP.
> >
> > I'll let you two discuss about the direction you prefer taking. From my
> > point of view there are good and bad sides on both, but they also both
> > work in my case.
> >
> > Let me know once settled and I will post an adapted patch series on top
> > of it to adopt the selected solution in the LDB and LCDIF cases (+ the
> > core helper discussed above, if relevant).
> 
> Any news on this front?
> 
> I don't want to intervene too much in this final decision, both
> solutions work and have downsides, yet it would be very nice to have
> these changes merged.
> 
> Brian's approach requires enabling on a per-clock basis (manual work)
> the users of the new approach, unless we allow ourselves to go for a
> brutal transition (I'm fine with this :) ).
> Link: https://lore.kernel.org/all/atjBBPgt72Pug6IY@redhat.com/
> 
> Jérôme's approach applies a bit more "by default" but there is still
> some kind of opt-in logic because drivers shall input a tolerance, which
> may lead to some bikeshedding on what is the correct tolerance in each
> case.
> 
> At least this is my current understanding, don't hesitate to correct me
> if I'm wrong, but I'd definitely like to see this moving so we can then
> tackle the other "big" problem, the prepare lock.

I'm currently in the process of cleaning up a sync_state series that I
posted that Sashiko ripped apart (as it does):

https://lore.kernel.org/linux-clk/20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com/

I'm focusing on getting this cleaned up, and to get a new version
posted. I'm taking some time off at the end of the year, so I know we'll
probably come back to a large backlog of patches to review.

Once I get caught back up on reviews, I want to spend some time to see
what can be done to address Jerome's concerns on this series.

Brian
