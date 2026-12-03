Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286621;
	b=CdwK9lY3wCdutswikrcVUd8ILWVm8QyAYaU5Ed7NaWUcimATEHJu/0SBfCkHgIE7tuul
	 IHv4kFpPUb0wtFwWcfjPrHzDaSs1AGPJoZ8igmMutDC5S3KsSIF4Ezs6kd7FvlLttZFEZ
	 fQs8IbVIqV/DaLmUfN63oci2nz8c+GnNlYqSGCg04dBCrF2+0yUUFVXQQrHWO9ykJiSHt
	 DD38tSQ0BG2Xj89tphZ98ChYNKlbCidLPi5ehTs74bc0WiG/QJAi3o+XfwcmNleVxd1wM
	 ZE3uYig8RwfVz2F1jIbPCk6SmwEBYXe6Jufg+6zzKiop3YZKH01tZEyy55RSISEYuVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286621;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jyihEOSZLGe5IYe44QVhEolsYLsqFldS7A3eX2FxQEI=;
	b=Bgl21nIfO0fZxokBaA0hfIsV72SDYaDb3YrQul2OPjUyN2/TRQ2zxL5s+TjAFS/e1y1O
	 wm2G+bgHSA6iaQChRwQnp4J0NtSC6zQEx0RY9D5LYICK57zd695daFTGTEec10Q1ElFJm
	 ZTAwnKCJRlvfBWEk6IZLbBKiwHEQRN43teSxzRcPhEYDJjWCKaLH3kTYtP1mF1wCZ+XU2
	 q1fwaX6TdIBWFSTKDgV+2+S5474u8pZqNEkEGkuCn8vnRRVSnkshMqkyqe57Nc4qE1fnN
	 VUsk0OqbrKnpsukO+AoUWA+ESrGjL/doZP00vNM8X11wZneifiQeVSvbjH2tVIcmZJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b="mX4ROOi/";
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE081606A32D
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 08:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE081606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=mX4ROOi/
Received: from L30177.local (unknown [78.242.1.252])
	(Authenticated sender: vjardin@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 8D53F6013A;
	Thu,  3 Dec 2026 09:29:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796286612;
	bh=PIJloDIlsFkmlGVGpCOMHr8FE5n/02aqpdz6Oxzr1cs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=mX4ROOi/DCRTRzuZwqipAcjHsbeOhVuHHrB9bIjytCDNYaVxFzRnmsTXbcqiaLDsG
	 uWwFdB13AhMJ6nORBZ7vGQ15HMe8FTIfB6fuwXvFDD6U6Y6GyypWKseEMtZ888+bLb
	 lgO5i2r11ncbpfgr4KGdWqDglkHU6O0DcPHvI6LWGNzbiSOxMOHh3ApOuuhL8VebIs
	 jsT9t4n2zz+whmd7aQg7bqMIEIMv5vwhfrjB0oJgIX9Kz/3P0TOtIyifiPela0ZQQK
	 F+h3Xzd0StD5eQknqYgolBUaeltgdiLGsPY9/DxDZ+xA+Q8hU6g0oGuV1YwtFKy655
	 P/QkJzBzy/Zow==
Date: Thu, 3 Dec 2026 09:29:46 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Linus Walleij <linusw@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev, Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>
Subject: Re: [PATCH v8 0/6] lx2160a: change the pad muxes through the RCW
 override
Message-ID: <axEoev0-d17JT5VY@L30177.local>
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
 <CAD++jLnRWZrLfyBGGOikx_eeYXirahuB7E7yuDhB6KoSAQoA5w@mail.gmail.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAD++jLnRWZrLfyBGGOikx_eeYXirahuB7E7yuDhB6KoSAQoA5w@mail.gmail.com>

Hi Linus,

On Thu, Nov 26, 2026 at 01:53:00PM +0100, Linus Walleij wrote:
> Once the review is complete, can I merge all patches except the DTSI
> patch through the pin control tree, i.e. does it have the right ACKs?

1/6 now has Rob's Reviewed-by:
  https://lore.kernel.org/all/179615294580.2975946.1139966437623174144.robh@kernel.org/

so 1/6 to 4/6 have their review tags for the pin control tree, can you
merge them ?

5/6 and 6/6, the DTSI, for Frank.

Thank you,
  Vincent
