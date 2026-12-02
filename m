Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212479;
	b=hylCISvzMA4z+4QKfWqiz+WUdRi/lcdlcGIBsxeDVyjTvwB7I2FFht6HWoLGAPGwAx0b
	 uGvYbXZv/LwLf7j79nZJIdKSXupwsZDz5IhSyG8OnrZ+jyesquXjbWFPYwXqlw+4ZUi5k
	 hqoJVnIC4usPbRzWaN+mFzGncSQkAco99DtuncT4LLtZf3eOGgbh7EbyG3CfUmMN9sPUL
	 EXY6mQlZRd7KpSIz5F6bXH6x6ohRForoRqGikKVMjCVfkrc1/H4SKs2IU3cKkrnYjHtsY
	 gIy762q1cq0gDBS/UNQJ0qUctB9VMQPTCbye4LRkFhKCI8zT1wgmnEtBDLurqT0QTmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212479;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=aJAATmRqAEyZC5JjGORjzIlMfd297oGDtM8IdC5AIHc=;
	b=J3wq8yuuQa+JEn1kBK/x50Io7pEcAovo98rWMUg1H6DdGOhkJ9t5CEp1wUXKKm6fvUvv
	 7KuBV3Vvn8x+Ythdp9zg8w5Tl/Zd9fr58TeSZNJhkLUO+jAQpiQiB8BE/7/zKxlHSd5F/
	 6rq5iV+hVyLykVdTzQjQR51+IKMTebKGaeIYey5YmSi4xMcEQaN6xVNcp6tqcmoun42W5
	 s6ntC8wwNIsxXabSnpOwFw3pvKxEduBYaOwOhqCDb2KjjsUp3ZZ/uxSCd0/ShPeYd4ofF
	 gcB6DC7s0vpcYC0Xd+ZPW7FcSVRqyv/AqS5nWEFRoBWc2vtlZ6bCGr5PWRqG3TvCBOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EGg0uI7;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB74606A31A
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 11:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EGg0uI7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 31D6B1A18D4;
	Wed,  2 Dec 2026 11:54:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F10D56075F;
	Wed,  2 Dec 2026 11:54:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6807311EA1797;
	Wed, 02 Dec 2026 12:54:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796212469; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aJAATmRqAEyZC5JjGORjzIlMfd297oGDtM8IdC5AIHc=;
	b=1EGg0uI7bGYnpgYIMFYCN2Ik+wsHkCuMRboGfmAcMtmThBlKPoQhdnzwz4ThZVj7ARZshP
	JcRNkXA29RGBJUvuygLp4TP8AlB0Tc1PMNcEEp/shA/LTrtk0tqmV4+mVtEd6Od7r/zFyY
	lE9N7sfswBqBO0FmHOl3DZv7/y5wMcWyK5mkL8+pNZHYYnnSV9bLxucCxne84ijND20Y2z
	iBTJC0Su4chistChIhxuokJo/JGpR6wTAnfiJeamUWtZAzbQPYshgH02rvQTtleMQh1NWy
	NZgdYCvjVY4CWhWuZnfH4HgySSq4eb92vyy1BY/1uvx06IKFOKLU1yTPeK6J4Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Bough Chen <haibo.chen@oss.nxp.com>
Cc: Mark Brown <broonie@kernel.org>,  Liang Yang <liang.yang@amlogic.com>,
  Feng Chen <feng.chen@amlogic.com>,  Xianwei Zhao
 <xianwei.zhao@amlogic.com>,  Han Xu <han.xu@nxp.com>,  Conor Dooley
 <conor.dooley@microchip.com>,  Valentina Fernandez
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
Subject: Re: [PATCH RFC v2 15/35] spi: fsl-qspi: Consume dummy cycles directly
In-Reply-To: <20261130112408.koedt4v4jkh5gyh2@shlinux89> (Bough Chen's message
	of "Mon, 30 Nov 2026 19:24:08 +0800")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<20261127-macronix-upstreaming-spi-mem-cycles-v2-15-5c93f5e5d630@bootlin.com>
	<20261130112408.koedt4v4jkh5gyh2@shlinux89>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 02 Dec 2026 12:54:10 +0100
Message-ID: <87v75bnbj1.fsf@bootlin.com>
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

On 30/11/2026 at 19:24:08 +08, Bough Chen <haibo.chen@oss.nxp.com> wrote:

> On Fri, Nov 27, 2026 at 03:22:37PM +0100, Miquel Raynal wrote:
>> The controller programs the dummy phase in clock cycles, but the driver
>> converts the legacy dummy byte count into cycles. Advertise the
>> dummy_cycles capability and use op->dummy.ncycles directly.
>>=20
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>
> Test on imx6ull-14x14 evk board with one 4 bit spi-nor with the following=
 params:
> So:=20
> Reviewed-and-Tested-by: Haibo Chen <haibo.chen@nxp.com>

Nice! Thank you very much for testing (and reviewing)!

I'm not sure this double tag exists. I will instead pick-up:
Reviewed-by: Haibo Chen <haibo.chen@nxp.com>
Tested-by: Haibo Chen <haibo.chen@nxp.com>

Thanks,
Miqu=C3=A8l
