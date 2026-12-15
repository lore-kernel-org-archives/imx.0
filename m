Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.79.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315589;
	b=gSiS5vbYQ0yGxa9/s8aNybIYgsprLYJZcXJZVgbnwg+7rD2mNoyl1xJJKhdSmjWNqt+z
	 EHmkwUFqfI6vsN1aQPE8IISq1UnZVA8CvL0RPLz3XnmsUxEWOJL3y+VDAurmzA3gbMBPz
	 drCXan6hiYJNASM7GopJCNN1AERGHsxkB32HskWYF2QpUP9pT1/25VbAWXgYFmy2FTmqf
	 n8Vf5ODq7x4KIOy96zEOUryBXojKtfW5o0+OTGEj20urvjmxAPSmnyBcCm9ul/zSunad0
	 ev0tomh3NXi9WWiThCHyAbB8SdD4/EtQf8PlcHKtYxrey8/NeqOAAof6EBjCo7wSJSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-Id:References:In-Reply-To:Mime-Version:X-Mailer:
	 Content-Type:Content-Transfer-Encoding;
	bh=xlUedzOyxQIPY/F/txKU5vaUoBUo71nnpnWDYjcefUk=;
	b=fnKaidvGMckvk5PjilBFibVXocHXjRkXFl2EKcBIzCjDUNQl7bVNhpSP//ZiXJY1KcEJ
	 IpK7NlclHZiB1H7L5mcla67GbI1e1yVz19zczbE/bbeMhzxkO4o39v7jCrmZWrBnFg0th
	 i5uRTeLcDX9I9uQWse/o0J6rpCirSy1KYWoZRTZ8VIa31iKs0ACTcv/4oE9KwZOP9zevy
	 aqDkGSf332zi6MjY6gjVoET6Lcjiu/XlbGjCavvZyG3aYUrAoPYNThPlnhmjRmFqT3iiC
	 rhYxQh9OPdDh3Oca2LtLQFt60s9bbPVzrR2aPk9yXs1aVPHXMG/1JVUO0yd3Ejkejtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=cbnNrqM3;
	arc=none smtp.remote-ip=77.75.79.23
Received: from mxc.seznam.cz (mxc.seznam.cz [77.75.79.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84440606A31D
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 06:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84440606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=cbnNrqM3
Received: from email.seznam.cz
	by smtpc-mxc-5dccc5fb47-7wzzc
	(smtpc-mxc-5dccc5fb47-7wzzc [2a02:598:128:8a00::1000:98e])
	id 1a3923afe4cd91051ab7adb7;
	Tue, 15 Dec 2026 07:19:28 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797315568; bh=xlUedzOyxQIPY/F/txKU5vaUoBUo71nnpnWDYjcefUk=;
	h=From:To:Cc:Subject:Date:Message-Id:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=cbnNrqM3WG+xAEPuMKXUOBVr5+s2AaCqQbKHNx9KY8nXEa/v5z2e9YanPJ4FVmQSJ
	 c204MKDWHLxfKXoPXYoaZnxGe/zPRwvZfJnLOGyMCnIe2bfVQ8cpZD5g96Ccm6J4QE
	 VRbdL8jMWQe4vQw7ENKnAGwR0Ew+8MPclZjyxgs2QiOpCTPmV3rpfbdHmoOpgdKmuW
	 4H6RAcN+tKwMyjGSySvx4cM/LvlODqz2NZFfUgDFiamWIT951ElCwb57CoLC/j2fNR
	 LECkm0V92ZTCPlN35ozGwCtyXVbIxgbI5Gm1wXDD7GqkmcnfXRsTUO+qxDT1+V6qKw
	 s08Cw95bt/42Q==
Received: from 184-143.ktuo.cz (184-143.ktuo.cz [82.144.143.184])
	by email.seznam.cz (szn-email-ebox-5.1.42) with HTTP;
	Tue, 15 Dec 2026 07:19:24 +0100 (CET)
From: "Tomas Paukrt" <tomaspaukrt@email.cz>
To: "Frank Li" <Frank.li@oss.nxp.com>
Cc: "Herbert Xu" <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Frank Li" <Frank.Li@nxp.com>,
	"Sascha Hauer" <s.hauer@pengutronix.de>,
	"Pengutronix Kernel Team" <kernel@pengutronix.de>,
	"Fabio Estevam" <festevam@gmail.com>,
	"Radu Solea" <radu.solea@nxp.com>,
	"Franck LENORMAND" <franck.lenormand@nxp.com>,
	"Leonard Crestez" <cdleonard@gmail.com>,
	<linux-crypto@vger.kernel.org>,
	<imx@lists.linux.dev>,
	<linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: =?utf-8?q?Re=3A_=5BPATCH_4/6=5D_crypto=3A_mxs-dcp_-_Process_AES_r?=
	=?utf-8?q?equests_without_a_kernel_thread?=
Date: Tue, 15 Dec 2026 07:19:24 +0100 (CET)
Message-Id: <Wk.ZrLB.2SxQyOeFODK.1h8Dli@seznam.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
	<20261213231310.397182-5-tomaspaukrt@email.cz>
	<ayApTbzJoreVfEJD@SMW015318>
In-Reply-To: <ayApTbzJoreVfEJD@SMW015318>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (szn-mime-2.2.27)
X-Mailer: szn-email-ebox-5.1.42
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

> > +/* Number of transfers prepared in advance for each channel. */
> > +#define DCP_NR_SLOTS 2
>
> why 2 here, I remember dcp support dymatic append new request.

Yes, the hardware can chain descriptors, but I did not see a gain from it.=
 The next transfer is started right after the previous one has finished, b=
efore its result is processed, so two prepared transfers keep the hardware=
 busy. The bottleneck is the copying to the bounce buffers. And patch 5 sa=
ves and loads the hash state of the channel between the transfers, so the =
hash channel has to stop after each of them anyway.

I measured it on i.MX6ULL with 8 requests in flight (MB/s):

  slots   AES-CBC 1424 B   AES-CBC 4096 B   SHA-256 1424 B   SHA-256 4096 =
B
  1       34.3             39.8             56.0             69.7
  2       39.6             44.6             62.3             76.6
  3       38.4             43.2             61.9             76.2
  4       38.4             43.3             61.9             76.2

> > +
> > +#define DCP_TIMEOUT msecs_to_jiffies(1000)
> > +
>
> Need unit for macro
>
> Frank

Will rename it to DCP_TIMEOUT_MS in v2.

Tomas
