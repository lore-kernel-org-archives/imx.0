Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.77.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831785;
	b=ATd796fmTgtqZgVxDqH+G7uF6BM86OFsMFXch3+blAc9MhXkza1nsvsopoB0hyEO6UjT
	 pTmtyMolPCUQXdZjyBgyqz7PrOxU76uHUpNWIDTw+78Zjiu/1/9vdm9/PN3C+fRfl8m/j
	 69ae22u1CLskxujh2LN+zzyZlHb1plwdOOELwhbKmrSZwgagJuk/UpOfK6XBqmffJJrsy
	 omI1NkAfizhrk+swsBNYNxZz16Z4jT/XESfCPAmMx2FArSqYBIUdMxc11Lg9muONQRrNY
	 kRklneHXD5gylqcgPS1Cq61ejwci1hM6irzzff+EVB+tFxbRmeLQvcPAXtL2MjmY/+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-Id:References:In-Reply-To:Mime-Version:X-Mailer:
	 Content-Type:Content-Transfer-Encoding;
	bh=N4gFQ8OP8Kqz+SN+1O7qKzjzUY40wdywyq7+H6uBoaM=;
	b=2STzeZXzToXQxQeEHBLMuIrV/Cgt+NmIpAZj73VTnIixdo8dz/0LNyBQfNx3caKHT2qt
	 jpM0xHwDGIVYOdVHfq3oZO4agJ788WMB/U0S0hAfBpC7Lfgdd/MsTE7SvTTTtENHQUmKm
	 9cV5fXcOdBcfAhPJV0B44ba2DDLDnTOA8ymsMgETLqZEFNZwixH1YAosCqu6jUl1iaXsR
	 qyAOTF41PMWLxLsvCh2BPQJt9h2cVMM5xeV9V0e/ectBF3g1/zYQ3uFK5s7V+WdNclUOE
	 aoYqzc29J4SbVgE7jTqYgyQxIQxYpQv5syCUHLfdeRSBRJW0hJyErBDAzozP5sWs7qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=fpbeDzM4;
	arc=none smtp.remote-ip=77.75.77.23
Received: from mxc.seznam.cz (mxc.seznam.cz [77.75.77.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2172F606A31A
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 05:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2172F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=fpbeDzM4
Received: from email.seznam.cz
	by smtpc-mxc-76cf4df758-qtvbn
	(smtpc-mxc-76cf4df758-qtvbn [2a02:598:128:8a00::1000:990])
	id 3775f187c981432d37fb7f9f;
	Mon, 21 Dec 2026 06:42:17 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797831737; bh=N4gFQ8OP8Kqz+SN+1O7qKzjzUY40wdywyq7+H6uBoaM=;
	h=From:To:Cc:Subject:Date:Message-Id:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=fpbeDzM4GRVsvu/0SvmA4qrjvwu16etAVlK9hr1VjtI4q05X+eTOAocRoucmXwdmy
	 oibs3nd6bHF0xaWJl4Ggx5DEuDScxGY+QcxmdqnnlU9qsBYqPd7mQ2aBYg7vbnIhA8
	 BlSXhEXEQuNo8hZd0+MbyQlwJpDFgIJvwS6A1Ve6QiOerL1w/hqCA7yXMAUha4Fd+A
	 lreS7e/jxSqBK9QkS4u5ESk9GwmRTNJo6TlVARaFeAH/N+PkEy1W3TrvE5EZxni4gB
	 UvzMjEv9Yc0SBRiMVlskzNl7E4kB41elZmosVvQiE/d+xXnZBzIOav172KQ9jtpWpq
	 xlsRjl1g0QVZw==
Received: from unknown ([82.144.143.184])
	by email.seznam.cz (szn-email-ebox-5.1.46) with HTTP;
	Mon, 21 Dec 2026 06:42:02 +0100 (CET)
From: "Tomas Paukrt" <tomaspaukrt@email.cz>
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: "Herbert Xu" <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Frank Li" <Frank.Li@nxp.com>,
	"Sascha Hauer" <s.hauer@pengutronix.de>,
	"Pengutronix Kernel Team" <kernel@pengutronix.de>,
	"Fabio Estevam" <festevam@gmail.com>,
	"Radu Solea" <radu.solea@nxp.com>,
	"Franck LENORMAND" <franck.lenormand@nxp.com>,
	"Leonard Crestez" <cdleonard@gmail.com>,
	"Marek Vasut" <marex@denx.de>,
	<linux-crypto@vger.kernel.org>,
	<imx@lists.linux.dev>,
	<linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: =?utf-8?q?Re=3A_=5BPATCH_v2_6/7=5D_crypto=3A_mxs-dcp_-_Keep_the_s?=
	=?utf-8?q?tate_of_a_hash_in_the_request?=
Date: Mon, 21 Dec 2026 06:42:01 +0100 (CET)
Message-Id: <1L5.Zr0R.1Vp80ygTzAJ.1hABmf@seznam.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
	<20261220190011.313877-7-tomaspaukrt@email.cz>
	<20261220194742.GA6798@quark>
In-Reply-To: <20261220194742.GA6798@quark>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (szn-mime-2.2.28)
X-Mailer: szn-email-ebox-5.1.46
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Eric,

> This sounds quite critical!  How were these bugs not noticed before, and=

> why doesn't this commit have Fixes and 'Cc stable'?  And why isn't this=

> driver already marked BROKEN?

It needs a fairly specific situation to show up. You only get wrong digest=
s when two or more hashes run at the same time and they are done step by s=
tep with init/update/final. The driver keeps the state between the steps i=
n the hardware and in the tfm, so the hashes overwrite each other. A one-s=
hot digest() is fine, and so is a single init/update/final sequence runnin=
g alone, which is why the self-tests don't catch it. I only noticed it bec=
ause I wrote a test module that runs several hashes in parallel and checks=
 the results against the library.

Honestly, I don't think many people use the hashes from this driver. It's =
slower than software for small requests and for IPsec too. On my i.MX6ULL =
board I get about 24 Mbit/s with cbc-aes-dcp against 30 Mbit/s with cbc-ae=
s-neonbs when sending, and 25 against 46 Mbit/s when receiving. That's wha=
t I'm trying to improve with this series.

There is no Fixes or Cc stable because I don't see how it could be backpor=
ted. The patch rewrites the whole hash path and it needs the earlier patch=
es from the series.

As for BROKEN, the AES part works fine, and paes with the hardware-bound k=
eys is used by the trusted keys, so there are people who need the driver.=


Tomas
