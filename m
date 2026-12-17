Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527896;
	b=DehaxYPe01BpxIl2u7iLHhRykWAEW5vFgnoMpsznDL/TQJlcCN0GXesCCEoDN14b1tax
	 g5dEDvYR02mkO9/h7NAW6HXGqEDNaojK3w3eVsMsXw6Jhh/gzxUqriYzEbavmXIjuMSsa
	 PGNnzuD6IxSYqEpdBUmzOQLjosqSLA9IQQ+f0SRdUYPPwGJwqmySNs/PFliH8s77QV5lc
	 hpOS+/U04pvbLmjhjQSnLKKWywK64+1fR/KHUfEDqP2hAMwArilRd0jct4MqcPQIyGdjN
	 byV+JeKxWjsdM8js+q67Y7xg2spTEife+uxxeThrIylJ1sOnzFThuvsYyTg0YOZsP2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527896;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=neK8ykxN0CLE3iDwU2OPLdqbUPb2ZoIcC4Mee9l4oxc=;
	b=kMgT/nBSK5yjAcWHBepLy94OD81slzJDMTjxmdDxA9bPbCQ9D8qXpJZzvM4thmzlUa7h
	 3eooP7k81WitYHIXWrrXkD6YzlfrYppIwz1wuDnHg0dQQSxZwy3x6E7xhpe8VLGSOasG1
	 eybLuo2ZKLEwkqJMG56ZB2wq1Su4KyZccO5qYlkxoMQGedfGUnhobtfoFyiTUYlQz/wUq
	 x9ebvhH+EcbxmS4qcp4bvEg/h+a9DNWNX8k8XwSOzSLpjsngb2SwyiII3a0m8CmmEHGx/
	 qH2NXuPo4nm9TMIDW0j587zohP5IB6W9exlKAUUs+Okzeoovz4YgoTbOZEY6HZNjMxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tI57Pyrr;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C61C606A32C
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 17:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C61C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tI57Pyrr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E1D5EC072BA;
	Thu, 17 Dec 2026 17:18:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 176E860439;
	Thu, 17 Dec 2026 17:18:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 71883103C11C7;
	Thu, 17 Dec 2026 18:17:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797527886; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=neK8ykxN0CLE3iDwU2OPLdqbUPb2ZoIcC4Mee9l4oxc=;
	b=tI57PyrrDeYpkhO+JsvD19plbiIJSjSygiSHwv+Yu/JF6iyZpEzCT8KMPa0H3TyFF4hqto
	fo0ocbHjoBr7TbSsHSEi3JG19vx7IT0EZFYmYGito1eB/wfI/KkvXgLH5osuEJPSTw2tZH
	yO8ia3JjO02gpPZXODcsXZzYed2NTD9k3sJgl7ZnIJ76tSgVfY8R0FdVmsfWNYfV+w4nb4
	h2l5RMwMzuh8Rp0EcyKdq13Lchy1YAiJEH5FLp/sDN0G2CMWB7Kgl9dURgPYLO5fn3/TBE
	wpzyJUJtRBcM7cNajco5q4uM0x4fQDqOV4FvpaLtHgnCpnVsN+ngD0Kbf0f2oQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liang Yang <liang.yang@amlogic.com>,  Feng Chen <feng.chen@amlogic.com>,
  Xianwei Zhao <xianwei.zhao@amlogic.com>,  Han Xu <han.xu@nxp.com>,  Conor
 Dooley <conor.dooley@microchip.com>,  Valentina Fernandez
 <valentina.fernandezalanis@microchip.com>,  Daire McNamara
 <daire.mcnamara@microchip.com>,  Haibo Chen <haibo.chen@nxp.com>,  Jyan
 Chou <jyanchou@realtek.com>,  Yu-Chun Lin <eleanor.lin@realtek.com>,
  Maxime Coquelin <mcoquelin.stm32@gmail.com>,  Alexandre Torgue
 <alexandre.torgue@foss.st.com>,  Pratyush Yadav <pratyush@kernel.org>,
  Michael Walle <mwalle@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Tudor Ambarus
 <tudor.ambarus@linaro.org>,  Steven Rostedt <rostedt@goodmis.org>,  Masami
 Hiramatsu <mhiramat@kernel.org>,  Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>,  Nicolas Ferre
 <nicolas.ferre@microchip.com>,  Alexandre Belloni
 <alexandre.belloni@bootlin.com>,  Claudiu Beznea
 <claudiu.beznea@tuxon.dev>,  Matthias Brugger <matthias.bgg@gmail.com>,
  AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
  Yogesh Gaur <yogeshgaur.83@gmail.com>,  Chris Packham
 <chris.packham@alliedtelesis.co.nz>,  Jonathan =?utf-8?Q?Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>,  Michal Simek <michal.simek@amd.com>,  Thomas
 Petazzoni <thomas.petazzoni@bootlin.com>,  Alvin Zhou
 <alvinzhou@mxic.com.tw>,  Cheng Ming Lin <chengminglin@mxic.com.tw>,
  linux-spi@vger.kernel.org,  linux-kernel@vger.kernel.org,
  linux-amlogic@lists.infradead.org,  imx@lists.linux.dev,
  linux-riscv@lists.infradead.org,
  linux-stm32@st-md-mailman.stormreply.com,
  linux-arm-kernel@lists.infradead.org,  linux-mtd@lists.infradead.org,
  linux-trace-kernel@vger.kernel.org,  linux-mediatek@lists.infradead.org,
  openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk> (Mark
	Brown's message of "Fri, 27 Nov 2026 15:03:39 +0000")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 18:17:48 +0100
Message-ID: <878q1nddxf.fsf@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hi Mark,

> Please do not stack serieses on top of of each other like this,
> especially not enormous ones like this.  It makes it far too difficult
> to track what is going on.

These were marked RFC, I didn't thought you would try to apply them, I
instead wanted to show off what was going on since it is a pretty
impacting series.

The series is now independent and has no more dependencies.

Based on the feedback I received, I decided to go a little bit further
and I would like to completely get rid of the notion of 'dummy byte'
which is a real pain and is mostly incorrect due to the concepts of
buswidth and DTR which are imprecise during those dummy cycles. Instead
of doing a partial transition like in the v2 of the RFC, I am now
preparing a complete transition. This means, each and every controller
driver that implements spi-mem operations is impacted.

At this stage the series is like this:
- 6 spi-mem changes to adapt the core to the concept of dummy cycle
- 66 convertion patches to use dummy cycles in all relevant spi-mem
  controller drivers
- 3 patches to convert SPI NOR and SPI NAND to producing dummy cycles
- 1 last patch entirely dropping support for dummy bytes

The series is big, but except the core changes (about 10 patches) which
are a bit thicker, the others are not so complex. I kind of dislike
partial transitions that last indefinitely, so I am more in favor of
keeping these patches grouped, but I know the feeling when receiving
'patch bombs' like that. So let me know how you think this should be
handled.

Thanks,
Miqu=C3=A8l
