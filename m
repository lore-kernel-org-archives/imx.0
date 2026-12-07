Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667614;
	b=T5Feb2N/nFma5i73p1NAiyrRWTUrkAc4cVFXpLCd9VjWVj0xx60QCBQV9OUyjDlqctZn
	 bJDiHgo0PSTubiI2PoeIPkrf3Sfq3Pg7fQlBV+0SOpQlMQ4Dt0SMl5aG2bRIIzMqSxabO
	 rGFmo26twobGUnhG9kcRz2eiKfbPHWHSmv0s3C1bzWR7Nv2OcbEEPf2ymUgm6IKkrCQq4
	 h34Un08hiDOhoSIp0xPRqQpo3rBRVeENjCBXAWWCT3lrNxrJ9dTcMXnXAYCBkQSdlZU8v
	 ey4+m5MeYaQPBrFBn2CGiUtg0xDEwdZs0vfodvndVx/UE3jTmBKRbwlUAh+X9JyY/Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0uNbLYzKK4HzCxaTIwvkHFuS4EE/Ti0KvfUCvvPDwPk=;
	b=MrQqwd5b5ciJumAKZ6aqT8EubXQaI5+4nKHfqYE7F8yTqbWocCUYrhJAqNXbRZItFA3p
	 FDBBlYh4JEP7qR+a6nFMmugDyQzZzClo1sQ+c3+bT3vR6yTLRqqvNe2DER8XWOJlOLvCX
	 +9vJH36gKy6bHEuFDP8aKG/Jta0netXc0gl3xRvevOuj3HohzkQosRZ1DWRnvcD0kG3C4
	 THaeDBLGm6V2QU8EMtlOB+tnCuR8m0mpH1UKZ20Wwy6wgA+hvS+hg/v/vvBuASdd9KkhL
	 C5TtGTx9D4DJzWAcSQYaDOFjzO/wjPakYiMz7nkrvWWCaTwKYMDpTnlsnwMgCnn2fFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q1VP7K3s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B84606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q1VP7K3s
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so1197239b3a.3
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 10:20:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796667613; cv=none;
        d=google.com; s=arc-20260327;
        b=PJ5j6zYSJwFBGmy8kTiACbJyHiW/SP0VtqL/CrohRiFuloHxKWUkKxpMon2i1wCirt
         qSZ2gn9W8GDK3bGLmwbbOv1DIwbLtZZgeQkSYdj0Vg+/5F1swHo82TbS+pQx0aAVzXsJ
         8d5Pp+YCFGcHSj8fs6yNvSSYbOF2YNdNunk6w0M3RDN35X9wDdMCZUAknRhR10Fn5/Kt
         mWh/e5PN8k047WVsiN0D4rzvrlBmz+1oAv3fgeKamAc1Q6OTSeTyUzsLAO9oAS3RLIUF
         5h4031PM+ZaIi5qKltfCn0ssThuTtGUvOEsMAm9WSiBSOyYbqny+jMmZxDr1YXW8KYs+
         Jl5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0uNbLYzKK4HzCxaTIwvkHFuS4EE/Ti0KvfUCvvPDwPk=;
        fh=4N1Cbi4sSeK+1zT0KtEC/j+5VRW8tYIKzB908zRS9R0=;
        b=VPNRIcp/x9UkSCSGLComtEJJzwOrYmgA5jTnhMxKSM9Pf/Dq3Lyo21gEl3pkq4bnrc
         HKV+bQnX2/pCxSipVfkbcEIIraRdGg7pMPmweBpesffZ/tAmQpx+rm28M8gQUAf4x3OX
         UhT/MkayXmHWn3sAlklQVa81OCUWtuDf3nxlQeKnc8bIaZ1jBRuq/GdGkutqYYaVMlJe
         x+JJrVGZoTbXUTUM8oNSpqu221r4e+H16jXNpy6K3F1KQAQxRwTAx//xikvSQxtINd7c
         EZmPodcpyHcXRzF33vn9xs39r0i8NhTPszmfnl+ULB09zxHOZwSRS6OXPrwDjnogDYAC
         T7aA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667613; x=1797272413; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0uNbLYzKK4HzCxaTIwvkHFuS4EE/Ti0KvfUCvvPDwPk=;
        b=q1VP7K3sus2YukMUEVmUN3rTsElPCHjlYBGlizxD3jPaT4vA9FkL6wGTkBl0oWdGJj
         eD5RVb6Gfan+hH3jagQzwNpPLMNAFbB9SQn1nmbFA73INnwM2hGlz6sGRW3X86MkqkJ/
         eEXmTmsNyDvv7NHhz8t71qQVltXT4lIed2CFc6Xev1eVXqJHLq1NTzBeu0GbPgOcSKs5
         Foiv6cWVeQGSXtN3xxE2vtXN3aBNPiBK4xOJx1JlzwYyTn9JILsGuCLJZ5ZggbGFDFk6
         2iQujt8u9sd+jAo0CkOoMazrfydm5cMs7ypJn/gtXIalmrzHC4e6rXDR0jg3wl4wO3Nk
         6KLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667613; x=1797272413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0uNbLYzKK4HzCxaTIwvkHFuS4EE/Ti0KvfUCvvPDwPk=;
        b=Gtr21DaYaste4PK3ds2lluwARyQ65Rjb2yPg/7SiwPJSo0egCc69tQ+nlnzoECmnl5
         p+jFDw4CG0J0GXGSChMOWfqoKEi0Jg7ib+XfKriK7c0QyszOxGsTmlSOxglqWOMfepie
         ttHhzGfK8wEGWcVO42W1PLDn5F/iVzLNnadipEShFOt1gWLBsfl1/FuAmIR1+PYIlB5Z
         0sv7H+CjvD3LGAMJyttacRasu6DslND0iAhghXFJDPArrg4OgSupcQJrirSur1lh4JcC
         LBgJYukpOkbcMl2aHsWPdqQaTcSo4LnS6nVwNKsF2lVqyTFiJJL7Mu9aDA5PGlD8tLgA
         XqnA==
X-Forwarded-Encrypted: i=1; AL+hErEdyWlp3yeGDpeCvvtOpG7EQLLNs6XXoJixE237U6LxgbYvRYNFu3guBUtmjdbLkSohFzM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEHgaGU65pgqlatvC+Jhy8Rd7ncM/XjbU6qb5DpcX3DylKCoyNl
	jxAurAvhDr6Erp71gAh6W7Yfi4C8tXsqlUAszCBrexdwkiZUtt0c8oIeqUNlOTwT0AekA3mUusn
	Ur5CHoKEsreFfwCYXzl0mr9G7lYL/p1Y=
X-Gm-Gg: AZFdTZcm++OvpYG0yS9XStjvkcg73Xw11mdChqttQT4v2uy+zuthiXu67VojKUmVuqK
	10moVlCWvVLxTNXFNnJANTlLESItz6nwos+hS6xzUkB/BI7lozoShMkKfMZvuEhsELIFaIVuWkh
	b9wxxE6ZY7u9ci4wtJc6WytBKuDGdCSAl3exJKKemYjWbWZFvW2Oanp3rJlq6++NKpX60SVDu7i
	JbXFyifHu7pRxQFpJuz8qmpUyHwFixADv2POGgL5i/2tWQ8SGJ/Ib/9N5Z70pPV4+deApw66sgB
	/HxMWeocY2oR9nUfK34FoUYUn/IHaWYXsoEO4R3mVVPUQhuLFNwxI8Jxuq8ravsbh/90WfNMIEd
	OM80Gkhrwm39PXoY/oh7nTP73/5jM0QyS+P5OWmGAXh5mR43dp/fD6lC3hCnnBudSMEomBndeXC
	hTTPEKjWijL7WM
X-Received: by 2002:a17:90b:4c4b:b0:3b5:7d1d:8847 with SMTP id
 98e67ed59e1d1-3b5e0699794mr9924827a91.52.1796667613379; Mon, 07 Dec 2026
 10:20:13 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129234207.138115-1-pmazzini@gmail.com> <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com> <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
 <CAAxh=juJdDXqv+Ta5yWTEyoZOsu23RPQm-zVSZn8NHEE2rUfBA@mail.gmail.com> <2fd9baf3-af58-4c9d-b904-55307b74f767@sirena.org.uk>
In-Reply-To: <2fd9baf3-af58-4c9d-b904-55307b74f767@sirena.org.uk>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Mon, 7 Dec 2026 18:20:02 +0000
X-Gm-Features: Aa3M54qc-ORreFIpUUrvgZMRr9NUvb5_Neql7B79VkjwEACVejePhMJjPnWGy4M
Message-ID: <CAAxh=ju9S4J_1DJgOBuk7yX4_M1vbV2XayLixb2p9=vsDk7xYQ@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Alistair Francis <alistair@alistair23.me>, Andreas Kemnade <andreas@kemnade.info>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 02:10:31PM +0000, Mark Brown wrote:
> That's
>
>    hwmon: sy7636a: read the temperature only while the rails are on
>
> Why would I take a hwmon patch?  I have no idea why I'm even CCed on
> this series.

It depends on 5f828ac25ef9 ("regulator: sy7636a: bind to the I2C
device directly") in your for-7.5, so Guenter acked it for your tree.
Otherwise I'll send it to Guenter after 7.5-rc1.

On Mon, Dec 7, 2026 at 2:10=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> On Mon, Dec 07, 2026 at 01:23:43PM +0000, Pablo Mazzini wrote:
> > On Mon, Dec 07, 2026 at 12:15:54PM +0000, Mark Brown wrote:
> > > defconfig updates generally go through the SoC tree.
>
> > Ok, I'll resend 2/2 for the i.MX tree after 7.5-rc1. Could you take
> > 1/2?
>
> That's
>
>    hwmon: sy7636a: read the temperature only while the rails are on
>
> Why would I take a hwmon patch?  I have no idea why I'm even CCed on
> this series.
