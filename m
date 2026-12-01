Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166324;
	b=SXUDrsh1VGKyJaNERUmTMo+JOUH38nKwcDukkLva2Y5umDr+fNROp7WRiBd+FPm+wwC1
	 L7OAA5qxdi5JQF1iWx81+6cqoY13+TzY5JgbNH+RV5B5Yc1+b+uwjYWJGUuBa/HTZQPmS
	 3WHbSbg0UoRX+aSCBDC6CB6xXjF3s7sZ8T5oVGeiqXZvP6qW1h+BzWLQ1XgfrsxZ5m/Dq
	 gME031qWb+n3DVHKyrFfUV31UXGcArhXbc4190H3jVBy/YWiNoc6e6FCxroQVNveZNmZs
	 EoBM2+SEb5YpkYBV8kWHT3MsvjgU+KzWY4JKGl3Q3MyZmBDS/OU7Vh9rfk7gXJSufOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166324;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HcW/2K6kf1Z9SAeL6rJPV7kDwLsjjakNgi9gDupimks=;
	b=U9xMPXT0HuD2uNFN+NzJiY0McGmKCBHGvwfoLXWZC0JampP2c63zvvrWuyOw0NouUch+
	 7F4vStSBqMI6vZAAzoUzfIMrFD35qHvBcM1iX7SzE7FQSgt3pYJ1bDmX+jQOosNrIIFdV
	 J0U7LSIAXLXAphxB1iYaIuQl/EvgpBa6Go1pI9AWvPs4Kq5ii+N8K3uG/T9m1QfDR1RyI
	 Rnl6NTCbJmLcgLi67OuuRkuXwRSjqrG43UZJhQqBWB0mFntZ1WsxFwmJHg2ilcVVgKcxD
	 d+a4diE/R8GW8J0rH/KUYN2ocamPC6fyBpEO3hGYgNwIsLrtuA2Z8yhFnWaSmf25qBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Myr5JBc0;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49786606A31A
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 23:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49786606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Myr5JBc0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=HcW/
	2K6kf1Z9SAeL6rJPV7kDwLsjjakNgi9gDupimks=; b=Myr5JBc0Kk/mXD9F8WLA
	uA/uJAZdFnFNk2WHQ9v6K+iqqT1KLcP+pcc94VM/K/qw3IpI5HF0/uf9PmecKDjf
	dqRF9vr1MgEAGihg0VYD/cLtwjH5+XdgcOgKQNjjB0bdhDhE5YUp98urro8anPsD
	3/TNlJy4ErHUaE7MEEYCxND5J0pEgGlqmVmpPaDS4wLg27kjyTQaISo4oDE+5Rzg
	nyN+d/NGo95luViv1kOF/jt5A6n4vX5FqUPtaheyCGRjpCRTut1HSG0QJZwahVuy
	OWT+QRcNpXZExaaPiJ2EifJaJqeoVwVGrj2EkG9jSM8vKPgMYfOWasZHAqaetLJR
	Yg==
Received: (qmail 486242 invoked from network); 2 Dec 2026 00:05:20 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 00:05:20 +0100
X-UD-Smtp-Session: l3s3148p1@gel/j5phvqUujnuD
Date: Wed, 2 Dec 2026 00:05:20 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Joshua Crofts <crofts@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Chris Brandt <chris.brandt@renesas.com>,
	Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, imx@lists.linux.dev,
	linux-renesas-soc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH 0/6] i2c: remove redundant
 pm_runtime_dont_use_autosuspend() calls
Message-ID: <aw9SsF7wLtCAeOHH@shikoro>
References: <20261109-i2c-remove-dont-use-autosuspend-v1-0-49a08b8daf36@kernel.org>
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
In-Reply-To: <20261109-i2c-remove-dont-use-autosuspend-v1-0-49a08b8daf36@kernel.org>

On Mon, Nov 09, 2026 at 09:50:01PM +0100, Joshua Crofts wrote:
> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
> driver core is now responsible for undoing any
> pm_runtime_use_autosuspend() calls on driver exit.
> 
> Remove the redundant function calls.
> 
> NOTE: Some drivers in drivers/i2c/ still keep their calls because they either
> rely on pm_runtime_dont_use_autosuspend() before pm_runtime_disable() to flush
> pending autosuspend delays and trigger synchronous runtime suspension,
> or operate on a parent device rather than the platform device itself.
> 
> Signed-off-by: Joshua Crofts <crofts@kernel.org>

Applied to my for-andi branch, thanks!

