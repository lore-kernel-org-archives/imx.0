Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526978;
	b=WPYebCY7SbEQZokYqgpkHyhfU15IGJGK6vEnnWPMNOrNF/oAno/t0pZ5mGrsUdXXNw7k
	 o/XyDjgShRhjMY4h907S8XCiuq5XxVi+0KOJP9j9uRqLsblMIhfQxWhqtViLONTiL2kze
	 SpaybE9T9Xk8L+svR6hcprVhFSOwsacmiymQP3VCF6vG+FY2i8McXx44fVt5wptaEXC/j
	 17ep4BMBW7PN05RaRFzQ39LFZbPYN4UhM/wFdYx28KJEluCWTHWjg8v8Bj5GDG/4bB2Vo
	 BX7WWjCkH0eYdyVmvMjZ8S9ZG9Q2rtL79U6VVY1LXoONVfX6OFgpLaFXgE+fXOApMCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526978;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vsDBeZbgT5RIbuy4+ylOXbyuJHKBh2ZXrjS3uYtbmzc=;
	b=vvuFcFSolf0QOESP3lYBu+ahYmDd2A0xIXXuZ3oas9CrpkioAUjG34jeHN+rSAmqizto
	 l12P2rJKMsKbbxP3dedJmQ0z7WRPaOFUkJnS9Qrd+3b5d/0jvcPAZ8FZz4wRtIs/K1mxj
	 ZhCaNC45+0TdomkwC6CcUk9hiYsS/uGCFCveSJDVTiexBEqWJMkNGZRlZ43t4eYWfBuR0
	 r2mtsXO+JHdrG59s4H2RqvqmiUlqcYUecXWmljYrhG47aTPO1Yh51eZDHlm+TeFYWcJWi
	 AybuQ4/YtjIzLKZSaYcDOWYkqZXvIzRw8kurRa2/sxFBus8A/+2FsZolDEZzDUQBetg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gfxrskox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59291606A31D;
	Thu, 17 Dec 2026 17:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gfxrskox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D24A1F000D9;
	Thu, 17 Dec 2026 17:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526977;
	bh=vsDBeZbgT5RIbuy4+ylOXbyuJHKBh2ZXrjS3uYtbmzc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GfxrskoxsgyhEFC8tAOfQGKHy+83St4SzR7kDccD7XA6xAndDD2+7mO/aTCdGWvWE
	 Ovg8mJvbksklfa03GmeJULhi1CmZOGo4Qz4/w0xIKQnETaWqM0KSkcOJBpEGafYDCK
	 5dKowbOwDm5L05RnCfgSOkhxmbm94suVht6PXcXzY9YZf+mI9kUiBLGTHV4RhRG6u3
	 CNqn1/A3Ga/2ASTcVBU7GrAOfm6AM0goeaIuXkMt3P+kqgHFPlY7E/oq41JK369B9V
	 VmFdppNVO3UAVL2VS6U9Gvk1OwN4a6JkTjIH0YastWkxWODmhaRGKEfE3qBPXgykQ2
	 L64xcuMflHw1Q==
Subject:
 Re: [PATCH net v4 1/3] net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
From: netdev-bot+sashiko@kernel.org
To: shunsheng1218@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, wei.fang@nxp.com, frank.li@nxp.com,
 shenwei.wang@nxp.com, richardcochran@gmail.com, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 17:02:56 +0000
Message-ID: <179752697685.3147.13408338784936807296@kernel.org>
In-Reply-To: <20261215050030.1809001-2-shunsheng1218@gmail.com>
References: <20261215050030.1809001-2-shunsheng1218@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch tries again a conversion that was merged and then
  reverted, and the commit message says nothing about that history.

--

net: fec: ptp: replace ptp_clk_mutex with tmreg_lock

This patch removes fep->ptp_clk_mutex and guards fep->ptp_clk_on with
fep->tmreg_lock. The lock is now initialized in fec_probe() instead of
fec_ptp_init(). The clk_ptp prepare/unprepare calls in
fec_enet_clk_enable() stay outside the spinlock, and the patch is tagged
for stable as a prerequisite for a later fix.

> Remove fep->ptp_clk_mutex and protect fep->ptp_clk_on with
> fep->tmreg_lock instead, initializing fep->tmreg_lock in fec_probe()
> before fec_enet_clk_enable() runs.

[Severity: Low]
This isn't a bug, but should the commit message mention the earlier
attempt at this conversion?

Commit b353b241f1eb also replaced ptp_clk_mutex with tmreg_lock to guard
fep->ptp_clk_on. Commit 01b825f997ac reverted it, saying:

    this is creating multiple issues, just not ready to be merged yet.

The revert links two lore threads:

  https://lore.kernel.org/all/CAHk-=wj1obPoTu1AHj9Bd_BGYjdjDyPP+vT5WMj8eheb3A9WHw@mail.gmail.com/
  https://lore.kernel.org/all/20220907143915.5w65kainpykfobte@pengutronix.de/

In the first, Linus reported clk_prepare_enable() being called under the
spinlock. In the second, Marc Kleine-Budde reported tmreg_lock being used
before fec_ptp_init() had initialized it.

This version appears to fix both:

  - spin_lock_init(&fep->tmreg_lock) now runs in fec_probe() before the
    first fec_enet_clk_enable(ndev, true).
  - The clk_prepare_enable() and clk_disable_unprepare() calls on clk_ptp
    in fec_enet_clk_enable() stay outside the lock.

This patch is tagged Cc: stable. Could the message cite b353b241f1eb and
01b825f997ac and say how this attempt differs? For example:

    This revisits b353b241f1eb, reverted in 01b825f997ac. Unlike that
    attempt, the lock is initialized before first use and the clock
    prepare/unprepare calls stay outside the spinlock.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215050030.1809001-1-shunsheng1218%40gmail.com
