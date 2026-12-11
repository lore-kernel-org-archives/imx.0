Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017754;
	b=n2DkvQg/levEGrXbuv8BQ2fIGHIimQzVqAhsXKjounIXUlgqdkUeJ3r9PZNvf8QikZKz
	 mqXc3J/uCJ1fPMb5MH2km/n7wMxFtzYnuxXbUf6Dv9RQNC3GMOlskLk5W+nMJD9W479bi
	 AqKXEnYdgbkva8Dm6lpNU7X+NL1OaY9srb0hVOpmfQBYfVbF2E8gRjkStTHm2Wbm4Mfx2
	 O2yAohGfcxP72FAlaX6iiNflM6L1UipHAKcEP+mAAuMa+uKrbPA91S6Q+9AGJsH/mbDPk
	 GbQnnd3UZC2XT6WgK5YxWfIAd1e04x1xvK3GLFPp0L4s8r/f/bx8lKse9TX0S/Ozs3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PXwQJfd09eufPfWhesFEaNP61RkCMd5NePVbmhNfFIs=;
	b=Jy1s5jxcZPc3N1AeAAmSqKn6u7F4U+WW3puzjxnJcKqo7hdhvb3BVkiNpPDOkrhTTnhY
	 gmLfzrjZZZocoS8Q7M78pOuD8TRTXtvWfojw5Nl+8c0pfEuXCZUkoXprF0NBIkX6FFiYb
	 dlt3KW7aY/7HH3sPqB4vKV6pGmRqZ4X6JBqgA/55W7tfv7IhNXkEOAPS1P5Al441P0Hr+
	 nv99m7t1oQotXWHWDMBYHNG3u5Tzo5H4givZsWgthzilhclsxdtodJ7wWPou0G+lnMY5W
	 KIOMQMMbrMqC2eHCjmIZ8yTcUENTXoakEXyrwxmo9EjU0mF03cNagEdFD1fkCKZa2Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwYjo0HV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72799606A325
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 19:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72799606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwYjo0HV
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b2069b8551so11504671fa.1
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 11:35:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017753; cv=none;
        d=google.com; s=arc-20260327;
        b=ryzWL0OQT3Yo91jacu+dzEqIKSUc/CFE3l0GpPezmfd6H/RtUx+fabRUsv/vZ91g/b
         mFjvpey2Rvc25j42iNFGI3RQOQ8HkgdqJ8DK8F2oJ4WajyPuKXpOu1xxjT0JlsLiGkJC
         1NCO5S4LcjHUOfGvujgVh8R1As9akltJHZVAj8SkYra3uL3XdfJvSJ0+Vg0ma+SeEGxF
         P3BBMQfUluoUPVv5MBrQQof9ryxms0Wt/BgyOcmQNFhWX/y7ENcbQhyz2A7F4L96qaxr
         lWI6HKr7RNleHBMjS9IiCkp8jXrDk+iCiO3QwydwR5mwPMXw8iaZnhRaG9e7DFWjYFum
         m32g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PXwQJfd09eufPfWhesFEaNP61RkCMd5NePVbmhNfFIs=;
        fh=PxrNaLgKkwYlXZHATDdPcRxVn9DP9RalAmOgsE7+r6M=;
        b=qCtmnuP/b3hNSdlm940cM592mVnSp7XV6GRWtXcE8+xaoYLN7e2+PaGmZN7D6JIDIX
         mnoMtYRxcHcJD6hEkz6yvQ0kbJTKxqitKNUdQ6EC8MlBkLdm1m1DgMzCnpaeb0TP7o8N
         gDsPqO2WX5m8UHT4jdqB7eZ+dxRFiZnWEjfKgK30ZeJkrcJeIJErREILatelTcPizGOX
         quH99mr5nx8kepRwXtoqWvsoHebN2eAez+Cbq6+J8Az17a4N6CXnLvg0R01CDjSnGS9+
         ARirx+kOHWRk4Y5JIzEej/d4mmFXlUaiTwEvswHVdRo62zO7knZqdymlZLTSthMbek6/
         nC0Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017753; x=1797622553; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PXwQJfd09eufPfWhesFEaNP61RkCMd5NePVbmhNfFIs=;
        b=BwYjo0HVB/VIhK6ge0Y7/q93HqsUC0vLHrHjk5k5zV92QrxaJqdnlYo1uMbPdPiYVw
         ZLQCf5CKsswvBr62xfy8WyGWwP1um6BdgJQpzgyDz8F/jgP9r8cLJxJjPsiz1MRpCk54
         PW5ZeKx9HgamDkyETTNkHp/SWYTre+Ko2jH+mUtRdl/voHam8R56nQmi3RU3H69l28BN
         U7Sp2PXOXzqUKdUBacqEROUMgFpDxizlfLZR9WfXd8SvOFTijReZTz45g7SzAY7HcCS1
         lHcBdj2MJE+YcKPWPbp6ewm6Lg9nFh/BAJvxHyfzgZ87CyFHt6k/xN/rxKh5+TDP2yci
         9Fiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017753; x=1797622553;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PXwQJfd09eufPfWhesFEaNP61RkCMd5NePVbmhNfFIs=;
        b=YdAFTceBvz+Po805vH41u4wlZ1GPcRC7yqJYi6kxQ1u+/mDiL7afuRZH+MxG1TP96O
         blNAy1sAzeJpCueoBOOyVxMdNoR4/SmXDm5DsN0fcm49RH/fLXqwJdopnvLQLD28cNpq
         0UwMB9MME34NOvVOwwa7pN0N2ymsbAwMnSDB62ZSBp2KqJaFUc4YXv/Nj5wSU1OiRwwI
         TEJBO14kPT6knL+2KHXirXisyPAgcPfpWMFdSjHIc+ZHakOYUbmQXQU/DjPfW1kjL2Sc
         Dp9XZBWNQvWkfwhi8eydPFh+5ktY829dQkZkXbU9X5cMWT8+W5QRYyDI/PEtsTuZEiSI
         1ITg==
X-Forwarded-Encrypted: i=1; AL+hErGdIZUIDMgpbrP3h5/5Firsg6XK+WqaRkp/IrOOgRJcpiNRG5oxl5IwSqcUPeYn9XTj17s=@lists.linux.dev
X-Gm-Message-State: AB4q+uH6W/FXOOlQjb7h0LURVQaKmNllRmTBsxrOX47emUbWN7UjLrPu
	QI0jhwHQitbZXkMtuOaVds68DcC3hMs7yUaMYG44x1mVHchxpiMjYBkYWiF35K/RKgP/0MFK5qw
	bPDhhAz4XBQOadSJaecuUwYY7t9xB1QY=
X-Gm-Gg: AZFdTZe9fw+AxJmNfU/qGc0n/DNxHsiPnZeLFmRxCTqbkqrd+3OZIyo1iMrisDGHRcF
	MehSGC1c83IputhIxWaQ0VLS5f2bvfk0kCYX7kF8UU3GmADpvhXdD8WsWN1vqUJlw+SmCo82fnH
	9rTrAUUaWjp/owcgLlDGxiaheE9D3HQvOZOtySJnszEUrDEpqkN+AqeHP5wDaS9htdIeUjkAYhF
	HCvjWsg/YsmiIMb3/ZJaf99nsNmK4lB1Nkcze0oRuMpMI3+M9bX1mzcWZ7ju/cM7Kj82zRU1dKJ
	SsIEU5MhhB+1aBkwWWO79/eCazDg5u2HWgEaqhsravd41tVVXcpwE4xpDlCwUpHn8PIZAZXntyH
	/bIap0GTb47DBPYjDA1fwbuE5TEbvWwUbvUYNAq7HET+dGRcdsE7JfPKO+/WI3QzF/yvF+VZSEy
	Sh270wH0/VEQ9kuTmPrfBJ4o0YxPdCtLeZAb4zfSXkXY5vOfE=
X-Received: by 2002:a05:651c:a183:b0:3ab:1639:9a75 with SMTP id
 38308e7fff4ca-3b2ac9ce9d5mr8621291fa.11.1797017752401; Fri, 11 Dec 2026
 11:35:52 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211155536.916824-1-festevam@gmail.com> <axw0mJn6rK93onna@SMW015318>
 <CAOMZO5Cfsbj5YvSMNoaGxV0LnXJpan+iOPrzwn2vQeWVX2xSog@mail.gmail.com> <axxOOgt85PIwkN9n@SMW015318>
In-Reply-To: <axxOOgt85PIwkN9n@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Fri, 11 Dec 2026 16:35:38 -0300
X-Gm-Features: Aa3M54rnq24s6m3J-74OnSAjMLIKJZmgr8mox0XKmqQS0cQM3_jRgkDYYuoV_C0
Message-ID: <CAOMZO5AKXzefz9sfgrtg0NXdDiw7QYwZ5sR328fv7BMQBLvOsg@mail.gmail.com>
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank.Li@nxp.com, gary.bisson@boundarydevices.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:25=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:

> If remove phy-handle firstly, which should not impact because only one
> ethernet-phy node.

I disagree.

I'd still prefer to keep both changes in one DTS patch, just like
Russell's commit that I pointed out.

We're replacing one addressless PHY node with four candidate nodes for
the same physical PHY.

Dropping phy-handle is part of that replacement because it lets FEC
attach to whichever candidate responds. The intermediate patch would
leave both schema warnings in place.

A patch that only removes phy-handle would leave the dt-schema
warnings in place. I think the DTS patch should make the complete
change in one commit.
