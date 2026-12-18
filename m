Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588628;
	b=dBkbs+TYrHSeb5+Xct2TmT9VsH9YjrzfvtbmFOHTFeiLam5r1kRyWxnf9lAraWAVZS89
	 wjK1NCRQwqmREcPFFBEmyTkPxIUcQ5CnrjiPs/JVgOS+TQb7ry6+CJzWStKMpfyP9DS2d
	 UEA/ZAYTImCaEC4Z4LRzU6Jn6POEl7+ZIInXrAstno5j3X0wKz0aHerJy5sHlSRk9Cpqf
	 RdxeoSfxxXEzUXPRnTnvr39Wh/BGQXfhVwsaBubvBPp97hZVSTbgdSFXt89E2JfkPtiOs
	 hPXrUK6qu+lATUgq42mLT9gJYsopvREm+JtZrEZJEqB87NvACDIcok9zG6ImkislqVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588628;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=IX2IVU5cAyc5UR+kd4D9W0s60PbI5+RVTVLiypLOkJg=;
	b=N82q8m67wmnqNOB1X5SVxJD3P9HFVmTqCViMogw3LGta7Y+w54K/zyLGy6Kgq6K3kCZs
	 ScGiffxRvQVTOjjFZ+zzQuwueoHWjhnhDvXCVHjm5W9GHPPquxdvVkPMWFuhXM6UaBKob
	 HxzzFyjzgoqYpF0G+BHNypgK0c9EVsUU3ffCqSIv9EzFAwq+ymbkP24EGJIDcZCUtNJ5Z
	 XfrfvZyO9pzRcOTbee2TUSZwrQrM+w9CGwXZgsyCMJm+jIm1K5YFun3/Rd4/cCALFRhaY
	 bbdH/VGeAr+CvajP5WSEEfShhy7ephGxU45cr5CQgZ230ggbFUxpezetgn0zkHd30QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="zOM7xuP/";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352BF606A32F
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 10:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352BF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zOM7xuP/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AB15E1A1B1B;
	Fri, 18 Dec 2026 10:10:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 76D266054E;
	Fri, 18 Dec 2026 10:10:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 87D9F103C1D10;
	Fri, 18 Dec 2026 11:10:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797588624; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IX2IVU5cAyc5UR+kd4D9W0s60PbI5+RVTVLiypLOkJg=;
	b=zOM7xuP/RlIKIgI6guCrE2HV7zawueUrSbp0r1OaEtPSASEhkv/+1oYMR5hpkBdwE9BC6R
	RdVvszd7qOCx6WsdcTzmcFFHAlHhurV/V74xmNoC8KXaMWVoiOrzPUOHJfA6k6kGRU58oE
	ibOSrqqrBnxBXMA2YYxRg+TeZzIAVH0JOTdGIZueCxhsmsc11A2zEGgPP6ZwmJ0xiBYf/S
	1D6htqiOkDrEj0OnNt2nXoViPCpW3YbBH0yJlg/oQVi6qv9SykwsbTyaMBmxBECJ0kDfOI
	Y+e8k+SJb8AL9LHAg73gju8MYU7glIx7cMrurtr2Ltps4OwIT9eLQDW1TOruvA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Michael Walle" <mwalle@kernel.org>
Cc: "Mark Brown" <broonie@kernel.org>,  "Liang Yang"
 <liang.yang@amlogic.com>,  "Feng Chen" <feng.chen@amlogic.com>,  "Xianwei
 Zhao" <xianwei.zhao@amlogic.com>,  "Han Xu" <han.xu@nxp.com>,  "Conor
 Dooley" <conor.dooley@microchip.com>,  "Valentina Fernandez"
 <valentina.fernandezalanis@microchip.com>,  "Daire McNamara"
 <daire.mcnamara@microchip.com>,  "Haibo Chen" <haibo.chen@nxp.com>,  "Jyan
 Chou" <jyanchou@realtek.com>,  "Yu-Chun Lin" <eleanor.lin@realtek.com>,
  "Maxime Coquelin" <mcoquelin.stm32@gmail.com>,  "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>,  "Pratyush Yadav" <pratyush@kernel.org>,
  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,  "Richard Weinberger"
 <richard@nod.at>,  "Vignesh Raghavendra" <vigneshr@ti.com>,  "Tudor
 Ambarus" <tudor.ambarus@linaro.org>,  "Steven Rostedt"
 <rostedt@goodmis.org>,  "Masami Hiramatsu" <mhiramat@kernel.org>,
  "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,  "Nicolas Ferre"
 <nicolas.ferre@microchip.com>,  "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>,  "Claudiu Beznea"
 <claudiu.beznea@tuxon.dev>,  "Matthias Brugger" <matthias.bgg@gmail.com>,
  "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
  "Yogesh Gaur" <yogeshgaur.83@gmail.com>,  "Chris Packham"
 <chris.packham@alliedtelesis.co.nz>,  Jonathan =?utf-8?Q?Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>,  "Michal Simek" <michal.simek@amd.com>,  "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,  "Alvin Zhou"
 <alvinzhou@mxic.com.tw>,  "Cheng Ming Lin" <chengminglin@mxic.com.tw>,
  <linux-spi@vger.kernel.org>,  <linux-kernel@vger.kernel.org>,
  <linux-amlogic@lists.infradead.org>,  <imx@lists.linux.dev>,
  <linux-riscv@lists.infradead.org>,
  <linux-stm32@st-md-mailman.stormreply.com>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-mtd@lists.infradead.org>,
  <linux-trace-kernel@vger.kernel.org>,
  <linux-mediatek@lists.infradead.org>,  <openbmc@lists.ozlabs.org>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> (Michael Walle's message
	of "Fri, 18 Dec 2026 10:56:53 +0100")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
	<DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 11:10:06 +0100
Message-ID: <87ld5mc329.fsf@bootlin.com>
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

On 18/12/2026 at 10:56:53 +01, "Michael Walle" <mwalle@kernel.org> wrote:

> On Fri Dec 18, 2026 at 10:26 AM CET, Miquel Raynal wrote:
>>> That being said, there is another angle to this: mode bits. At the
>>> moment, spi-nor just conflate both phases into the dummy phase,
>>> assuming they are only used for xip, which we don't support or ever
>>> intent to support. *But* the jedec standard says the controller
>>> shall tristate their output during dummy cycles, so they are not
>>> just wait states but also a turnaround time for bidirectional signal
>>> lines (so you don't have two drivers on one signal line). So if a
>>> controller will tristate it's output the (conflated) mode bits might
>>> sample as random values. Thus I think we must not conflate the mode
>>> cycles and the dummy cycles. During mode cycles the controller has
>>> to drive a known value on the bus; that is also what the standard
>>> says. If you prepare such a large series, I think it makes sense to
>>> then have both a ncycles for dummy and ncycles for the mode. For
>>> both, buswidth and dtr should be ignored. If I read the standard
>>> correct, it assumes the mode bit width follows the bit width of the
>>> address phase.
>>
>> There are no users of those mode bits, so I didn't plan to describe use
>> them. But if we ever have such a need, the conversion will be much
>> easier than today. I am also not aware of any mode bits in SPI NAND at
>> this stage.
>
> Even if there are no users of the mode bits, they actively has to be
> driven as either 0 or 1. While during the dummy cycles the IO lines
> has to be tristate. Yes, we probably don't do this today either -
> maybe some controllers do some magic - but that doesn't mean it is
> correct. Thus we need do distinguish between the dummy cycles and
> the mode cycles.

Yes, but maybe not now? I honestly don't think controllers today make
any use of it, because it is too easy to just turn the lines tristate
sometimes during the dummy phase. If we ever need this, we can add a
spi-mem capability 'mode-bits' and add a second field 'nmodes' next to
'ncycles' in the dummy structure and fill those fields based on SPI NOR
SFDP data.

But at this stage I would like to spare myself the need to think about
those other possible use cases. It's already quite complex to stop using
bytes, bus width and DTR information everywhere without breaking all
those controller drivers. Let's not extend this 70-patch series with a
feature nobody uses today?

Thanks,
Miqu=C3=A8l
