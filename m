Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613756;
	b=BvwSQ8oVYa5yrSVLoHr+TDOahdF48XhszmhiySURpqu7zLTefT6uTA0UlVjk9WqkD4gq
	 Eu23llpfS4JiDkEInwOjHeCXc1bO/INpB1jnsO/8ww9vONEChF7I55MzAN88HmS4+RuoP
	 Wtls1XWHZTgFwX7wJWuCNYXqJ+VHFg6B5a0gZZfwh9yWFop9yBJXU/KIgjt6I4Ykv7nUA
	 g3QD8grxEvm/Zzq8wGs5eEWA6tXkvR9g4waHUqhM683sd48YeJ024eSrwz4fg/YvpDWOY
	 aq1F1N729jx6A6501u4uyvx24e0t5uDEfMgCxGEdpg3mGdc9OCgm5YQk9HxScxy6lwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
	b=NVCcFkVYLnHo8hEf95HrE6heELmIwS79RssX5GYMxMh6EY0bZk/xuwoizkSQMrs2E5oO
	 31K/PmRM6jiSdYYU8k0bhKfvymi7c7jACk1vVWR2vgR6Yc1r9vNAPNsJhpBOCGRjZmtho
	 YXzXJ8nBUcn7n+hXfIKDwBAahht1gUj1LzvfTPyF/Dj/7Av2e/UnsD/PMqO36yDzfOY0c
	 gUz1XmZOZCZ6iLociuLiYzlAt0LtcCwwJX2L4xxotV97TVR+kUOlpYxXWJfVVgT0eQkcM
	 2HsKHGUizV0UpjOgot1o9g1l1rwsAq6rFx20oo3CT5uqqQFspO0JMT+MCIC390cDypg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azJopWkZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A51606A332
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 17:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A51606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azJopWkZ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f5298ef30cso19605475ad.1
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 09:09:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613755; cv=none;
        d=google.com; s=arc-20260327;
        b=KqFr6XJ0249E5LPiTL0MbObhVkRkpaK5y9t7XudZyE64wAi+dqLz/OmFZtyH6fDGnc
         4kw1ayrEA6et+Yq9K8sT9NgM9ydoDpjKOW8m0wJtOdOeNrr365xCe3T+zJCUTQXFxQEj
         +E6J5/xp0vxbUJK7kJzH0qKSXdEHTkQY6xlV4QzlVQ7yWnCUSUfvGqt0Hzlx3dB78guY
         RSL5t7/BV4PfixdAIhzffnLYVMu/cm+N0Ae+VTR9X/fsu1fYDZHEu0nn1SL57dneTVDo
         FqQO84oTWgKE/8f6R6uNXXlCt+SFoRi2ItmytSXsqzaJxJ7yUQWO/+2LoZnilQftR8+p
         UJOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
        fh=tS+j8uo17m+xKBQMMHM2w4fMbAr8v/99A7COxy49LfM=;
        b=OI2MkPyYpnRVmLN5hh2XehAsn43aUvryOxy2FR5Xn1v1Xoqq4JEYCu7W/ULHtp3RO3
         NYgx2kC0Rk3V2tDptn/LYY03XHuWDvq7vy5WKRu8oLNJ/i7uB7vRBiocxeN6V2tJVWzl
         QlpfN4CTT8RRqBuWBLvJDuEOvniKxaY/j0o0Gpjy7qDiF5OdeWIGDgOcEOQ99tgPKyf3
         7Nq8dysiq908AmXTAx81mqb5zewwOVN9YFPora6ppiTKAfnXFrFOuwydH7AUJKQvP98W
         XvPL+SByvl2svQ5ydUDhkwV0+/tASo1uGZ/J6pSvakodRURRkOZG49csRkCi93IKmWBL
         T9Ug==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613755; x=1798218555; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
        b=azJopWkZxJaD2cgulpC88JAnJ3jqISy3d08mBMrJA3AKAGgvaQDUAZx/lWcp4Ynojo
         +bkYFHX0mWiXzOB01OZiU8dyJsaxCNWv2oaqz+xjOiyZltgC8NTJUWOM5qgjGxN5zLBB
         q9eUNI1yngNsaJoK5QEJeqaBmPwwN8lKoy8rM24iPQnV9wK5EyPSmj11+mDzsGZSaXE1
         frpSHMh987/6Gm42ZIhq9ari1ak0/oJ/Y3zvpB1jC7JHe2KVdrt4+49LyPois5kxHagA
         yj+URRuPbaDeWglnR7zw+zKl01vgUftUKy7qkfpgG5W3Nusml920PIzjYK4rAEbPqhYC
         qQjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613755; x=1798218555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
        b=pqkZtGRxY4sFdp0XguG47K3LAuPeDK2NyC0GeUz4DglCRYYFF4e+ARWzoMWkPDLANY
         B+CzBXRoz3XHiUwspTFRCWlKMj2c2WdHmn4+M4aV47mwMe8REH/BMdzsF7rEcrLXTZEj
         AuNA/GHdHXc8ImDua6vxpvfU6dAoBtunKVSEu5N5FDP6LziuHLuGT+TZCamYwuIEUE/l
         /00xVxLJnYm0MyThYuD9RFSQ/N/wPfSb+pCcgZdut4hfXnJjc2mxJneqRajzv27X86Um
         ShMhbozmEGQvjDA9Rmrc15M98o/1+bW29j4zLZLMOPHUhOma8n6VlcSi3q30F7ljAomr
         qbvg==
X-Forwarded-Encrypted: i=1; AL+hErFpZoytOZ610vqro/Sm8RjYTG2skFLLvmO5CUAqfhl1NKJLW1HU94vCJzxcnoOb1ecAHLk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGYMc5vndNGMkXdoRzvp8UXNDjm3FDiAtNmWSlgM6FDPLCX1app
	x4uMbXxt+pLe2gKLIDDYsE0tJmSWN7fIKtsRQA2TeM/8bU20nZujpZusLfgoFwlthwkc6uMF6SN
	iODmeCC+YZjtRXKMhP9nzwnmqDwiFNWU=
X-Gm-Gg: AZFdTZfSPRGpqdJOPioDIYWsdrb7LPR+dZPs7qLR42y0lWpY+LQAM7NEyhHw3QLeqYV
	rLLMZal3YOQxCKWUiTt+1oaGB0s6Fw290AX4dlhA7pCFeOSp49arkwIP02tvqgFoopY4eRnMkk9
	5M0t3RP+KJC0eSmRGkYF4Mtbdzm/pHk8Vp4qs0466genxHF/S+YOQEwOoTEnDvs8gvQlgv7GGHj
	waqkQctYeUoa5yYmeuqcxh+ZFAF6PAhgzC+nJsW6G48FNfi3WkiHjp+fpX3e25KZRlww0Qn1Nl3
	o3OCKwVOnYFsKhZqlyPu7GFoerLNhMok7AUSRc1iAee+l0d5AN401ozVSUEn2h1BZPjYHTnRar6
	dP/pa4VfiALKt+7C2B4N0pjSu2IzGzdJVxSgWZrx38jZe/7iw77SD8ylz6UfRZ5iPR13dN3lxD1
	PR3Fnnft6AbyAchtJs1Kxtr2xZk/o+Y+GIrQevLNkaasbU4KABSsKTzFBy5KjLMOsiUy0C2Cw=
X-Received: by 2002:a17:903:2a8e:b0:2f0:45a7:5d10 with SMTP id
 d9443c01a7336-2f548897a44mr54228685ad.8.1797613755399; Fri, 18 Dec 2026
 09:09:15 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218100350.1485761-1-stefano.r@variscite.com> <ayVVE-caCJdOhiLk@SMW015318>
In-Reply-To: <ayVVE-caCJdOhiLk@SMW015318>
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
Date: Fri, 18 Dec 2026 18:08:58 +0100
X-Gm-Features: Aa3M54oNpRpOsTz5wFpQxjir3dWqkHBzpm6AZDG-LBfhBmEY9q2JnEa6F9Y8ZdM
Message-ID: <CAK+owogFSL_JbW=-YuEfF+XWbALa8EV+XbUOfOyRL-595cQwZA@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] arm64: dts: imx95-var-dart-sonata: Fix TPM reset
 GPIO polarity
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	natasha.k@variscite.com, Stefano Radaelli <stefano.r@variscite.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:45=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:

>
> Is it critical for v7.5?
>
> Frank
>

Hi Frank,

Yes, please. This fixes a regression introduced in v7.4 by
commit 95ae1ad34565 ("tpm: tis_i2c: Deassert optional reset line
before probing").

Without this fix, the TPM is held in reset and fails to probe,
making it completely unusable on the DART-MX95 with the Sonata
carrier board.

Thanks,
Stefano
