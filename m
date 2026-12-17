Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520459;
	b=J5ySYat6uFjWdYCKFh5gBmvKahs+n6M8raGHM4hoGkwWywZ2ZTPfhM+V04insfescn6N
	 UrbdmHGuEmhxccY7uc8TxDugOKZvkIV31MoAFItH6qzaiAIuMW70wtOF1F07AEoqTA8oa
	 0vokTSr2BQDQ5fBRNqxvySKVmShtcNJ7QMeyz9Qrfe0NKhsDVMYCWK+AJxdrQeExtUTaK
	 OLoMbtEE7d2Rye6yJuD/LEcOkoQri8cAhBYG7wy38StLWlBe9z/wzrzoEw1ptE692VWip
	 ZusQDvV5I0QcikrNBXFfh3I8FzM0NGgqv8wdxbqODCSO/J8Qj1SMqeUk0i0mwKMMWzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520459;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=qLvfDp6HRJi0elw0WuJojFXOzBGkAv06ZmZX+COzM18=;
	b=iJgZ8p1KK0uxhjADlWreOVATXVXN3FEBoslZ0pYJc8wvW4XTb3hvLo3Wen/3dOn9pFns
	 kncey/uvckm7Untfr1St4PInA3l3/cJBF23cw8ZAuzjdbFePwSK/aV/tp2Pmj4KC+Rx3a
	 e7VpJ/APod1jh/YUNguVvHjodsJGdTdBMTIpcI6MJnGokyetBZBmbC1HX0Fmk8yi+dpfW
	 l4JU+lU09gRRFzwb3ufWJYgVqqg7oEbhln3laDD4do2iMizcaoqcev7txDctXmBSwQMza
	 uRlgXkQdMy+SCtsAO98N3drHF176n9YZCEsEiyASPXcG1h96leB91Bsi6m502C8RSZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RcnWXLie;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6783D606A32D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 15:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6783D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RcnWXLie
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id BD4ACC072A5;
	Thu, 17 Dec 2026 15:14:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 280CF604ED;
	Thu, 17 Dec 2026 15:14:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A242103C1F35;
	Thu, 17 Dec 2026 16:14:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520452; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qLvfDp6HRJi0elw0WuJojFXOzBGkAv06ZmZX+COzM18=;
	b=RcnWXLieKM9GKmlD6y/z7hB/89bNe20la7hmHZalYxNn2PySpwubbI+eK6AOLMPr3FqbdJ
	mDFia2yX26uyZZPmkNNuz3EzDioOkeOaQVZ14CZ4ANuEj6PH/wM3kcVIpp5gLmVpf+Zi//
	aonm3i2xXEdPMyt0wrlZ9oBaXv/dv7tOcXwICpiXeUgmZTEskUGTqjDGv9aUnRVh93pYCR
	tWynDE3X+ryGkYSE9XLxCTG4mq+dW98E26V5gvFyoa898rAGoFraeOYsvXzaT0rmS3pXsn
	Zj6rTdkDJjlAyp/0gG0z7n8pvxIYXx/so8muse2/uGVFBKKVr1011Y89LD89SA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
Cc: Frank Li <Frank.li@oss.nxp.com>,  Abel Vesa <abelvesa@kernel.org>,  Peng
 Fan <peng.fan@nxp.com>,  Stephen Boyd <sboyd@kernel.org>,  Brian Masney
 <bmasney+clk@redhat.com>,  Jerome Brunet <jbrunet+clk@baylibre.com>,
  Frank Li <Frank.Li@nxp.com>,  Sascha Hauer <s.hauer@pengutronix.de>,
  Pengutronix Kernel Team <kernel@pengutronix.de>,  Fabio Estevam
 <festevam@gmail.com>,  stable@vger.kernel.org,  linux-clk@vger.kernel.org,
  imx@lists.linux.dev,  linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 1/3] clk: imx95-blk-ctl: Fix runtime PM and APB clock
 handling on probe errors
In-Reply-To: <ayPvw2ko3P6E4Ud5@vm> (Laurentiu Palcu's message of "Thu, 17 Dec
	2026 16:46:40 +0200")
References: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
	<20261216-imx95-blk-ctl-fixes-v2-1-18223aefa39f@oss.nxp.com>
	<ayLeYpNjaq0Qu3Zy@SMW015318> <ayPvw2ko3P6E4Ud5@vm>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 16:14:06 +0100
Message-ID: <87a4m4djnl.fsf@bootlin.com>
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

Hello Laurentiu,

> But, provided Miguel's reply on v1 2/2, it appears the deadlock issue
> will be fixed in the clock core.

Indeed, but not yet. I don't foresee this being fixed in the next weeks,
it's gonna take months. So up to you & the clock maintainers to continue
down this path.

Cheers,
Miqu=C3=A8l
