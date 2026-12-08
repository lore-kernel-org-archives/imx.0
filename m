Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.201.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727151;
	b=KawligOfDEcYpc6eKKC7AzFog25/ar6YVIEj+dYpkSM0Rdbffblpw9H0gzKNn8GufiZ0
	 8XtcltUCKyv7B042bCfE9GXIshggzFxCSD448ZBo74RgKFqRb+N4zsPSjlOfQez+gmOD9
	 med7iv/Sq7JAjCNGwJYSps7XD6dP/w41KUZsJIGcDG0cHyG9nE79pmnwv8mlyCe3r1AYY
	 lMQc74DO79LBMWY0b7FrLglSSUqaNSvfk/HbSojnyr5Uz3xj+y3FKoB+GLetnpg+PbmAv
	 p4wrzmW8RJrR4XIlQTOhpJm+p+idME6CyWKZK3gP0ayqPiAWGbz62p+TReSp1c/UJ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727151;
	h=DMARC-Filter:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=ZLMpGHuTghejLeuQ5qQ90xtPJTqT/pX4NONT+lU7FQM=;
	b=aOwdKin62mTkIkFl/GalX+7tRzDbT8n7doipRrP7oJ6S7sKNH1lulnqlg2ddoLZmHEA6
	 UrgANYUjrveH4DGv60jyq7oW6cBRHk5wkK1xiIq1ph+skEWnpzVyY7gvHJHJ5SM3+0mYx
	 ti87GsNQAf/wwVJuLggxLh1dcHw6K3S5BF7ttuM6m5zAgyHk/n3+RYZYH0fDzF98RmyKH
	 CbShMCec49tbtLvtMu4kMKOPM+1GEAsIyTvkcx2KOylVbKgC6qGo2IvZIMAwmdix/aaxm
	 x6npbVPBOzCV8GP39qbvoFQ5HYAw2JF+c9LBXGUHn9Q0NxvgaIMpteEdfnvI1NfFW6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=walle.cc;
	arc=none smtp.remote-ip=159.69.201.130
Received: from 0001.3ffe.de (0001.3ffe.de [159.69.201.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22391606A330
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 10:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22391606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=walle.cc
Received: from localhost (unknown [IPv6:2a02:810b:4320:1000:4685:ff:fe12:5967])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.3ffe.de (Postfix) with ESMTPSA id C8A8619F;
	Tue,  8 Dec 2026 11:52:22 +0100 (CET)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 11:52:22 +0100
Message-Id: <DNFAM6E6I98Z.151QOHTLHFT62@kernel.org>
Subject: Re: [PATCH 1/2] i2c: imx-lpi2c: fix SMBus block read with PEC
Cc: "Carlos Song" <carlos.song@nxp.com>, "Wolfram Sang"
 <wsa+renesas@sang-engineering.com>, <linux-i2c@vger.kernel.org>,
 <imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Michael Walle" <mwalle@kernel.org>, "Dong Aisheng"
 <aisheng.dong@nxp.com>, "Andi Shyti" <andi.shyti@kernel.org>, "Frank Li"
 <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>
X-Mailer: aerc 0.20.0
References: <20261104121108.659820-1-mwalle@kernel.org>
In-Reply-To: <20261104121108.659820-1-mwalle@kernel.org>

Hi,

On Wed Nov 4, 2026 at 1:10 PM CET, Michael Walle wrote:
> If PEC is enabled, the I2C core sets msgs->len to 2 instead of 1. The
> length calculation for the second receive command assumes it's always
> 1. This will lead to a short read and eventually a timeout because the
> PEC byte is never received.
>
> Take msgs->len into account when calculating the remaining bytes.
>
> This was tested on a board which uses an IPMI SSIF BMC.
>
> Fixes: efdc383d1cc2 ("i2c: imx-lpi2c: fix SMBus block read NACK after byt=
e count")
> Signed-off-by: Michael Walle <mwalle@kernel.org>

is there something missing for this series? Or is it just the lack
of time?

-michael
