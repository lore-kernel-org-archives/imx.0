Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796984969;
	b=yBCtkF4RxpE9fstqqvLVLKWAFYYwWadJE5YJ56AJBxXpD9T/yKf+610J+f2iiiQlHVod
	 w2c0kRwmJZBG6l1n2Db8dHUzDdAo9JWYDpXGncRdvNbQG1I2o/loeazUiFHfaTZ4Umm1m
	 icJ0jMIx6xqOxyu7srvf0637kAxIfGoRO13PwAGoNW1nXFs1Ui5aoKC6UbUW2TmyqZgu+
	 kwEL21wI6MvJQ354vhq3FZ30l/4ORBM0/VSg0qoh+PGsN92nMV6W6XRnUITDMruO6ZNR/
	 lhNHyFflWvXPdtuLnRHZaGa4afi+B/0nvluoPlI/rO2ttJhTzV/8oCflREUd8+hhLjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k5b1GcGwGvdAwJ3UszNrhhv/QY6qaYoEGS7ze7kBaZs=;
	b=4WBMsZAH1u7qkX1mPR4hxCvg5PdBiRF70k8nHUl8e4HlqDDxWjL9OjVP8JlIS/t5EqJn
	 MtveV/WE0EU2aWMtt+Fv074sBLEYFEwDTAveTRba/rA840duf41i+YkWb5JqkZ17Qxfyj
	 Goc/RB1vUzmnQPG4eHmKN9pptwPxUAsLORm3q8xJTZkMEZSPEtSIc3IKVocxCM/oQqCOQ
	 YVoCe95QKDKZlonQDnfOZ3Wu4blFwjKil01h1Ret/BlhkB058ZDunDQQeu3o5o9a0wjPN
	 2OyftPd96U25r54Gx9mLSg5vsjs97uAiW4p5YRIag1CmBqv/VbGun4LmBrPuu+Ma7kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W600iSZf;
	arc=fail smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B0C606A327
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 10:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B0C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W600iSZf
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f046b0adc0so3608055ad.1
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 02:29:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796984968; cv=none;
        d=google.com; s=arc-20260327;
        b=nKCOrRuCeLdehzL8od6hTj+X9JAEf3hknqgDbi1un/91vWclOGUIPPwib+OYHrTvjU
         S3I1FWs9RsGGlDmhaq73VGqqIukfeHFkp5lD20lEs5JAWFnOGySFJqaVqKiQB6n73iLN
         QMzv9T4Vj/GTkhstKWTKqcugtyAaAJeF/XONkNGdxoV2kDYkWr5oanhmVgA/VwEmvBU+
         ARsE25TxR4DIfQf2tR/hafCYUu0950CrHTdM+3kdKh3RZlAocbCkLUJ3WQtXUeJo0qMu
         pFPOWaP7oQPTtHcpOZM9+of7gsDrTpwbWJZVq/YR/pSvMhQAan2N+4u97CLnVNI/cpNh
         pjEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5b1GcGwGvdAwJ3UszNrhhv/QY6qaYoEGS7ze7kBaZs=;
        fh=lqxl+nRYoDact0HTj7xKqRweP7/pRJA1vVo/1PpRZsg=;
        b=hcC0tl4XScYgAtYHh/CCOORVzpVtUYbwUSNHwdbLBKTawpSe0lOi99lKSevAvido48
         8K74IYdAR6SJ+F00TfUDdYfaxTRBMvwNfTqVHFoANVxB4eAv1fpVq/5utEVaPizBXvl3
         hftUJSC6pNYNaUGQpUkoQc/y0xMsZeyZMbOX8WyhzBVsCdwBo5ZbFJahYcwXoqXzH1Ef
         +rZT5t8oDHnqIjvguP/+QRLvX/gdUvaTH4FUJFLK0OCwrsCXHExAiFijYGVk96744XNZ
         tfKoB7g6ApAmmaxbUTwsn3+FZCLojbzMr9cn7u09lqH+jlVUeMrmhKF+V7Ea7MfdGMBT
         K9OQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796984968; x=1797589768; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5b1GcGwGvdAwJ3UszNrhhv/QY6qaYoEGS7ze7kBaZs=;
        b=W600iSZfc+o35ZlsFBWX9gA/uSEoFQGsyNGrJS7s+x/CU4i7XlEUx5L7hsQJEOfQ4Z
         EOPPhOF0MQwHiS/LjeirfWlX5rNlzbp/t7+Mev2Hjsl8Evla7LmKbnc8M+bt32BAJYWU
         BlAMr9si3h2oz+3sU2rLG1wDnz3YWWf8AQyPaFwPyT7xj2WhfPtJ+GeKaTLlxZvpZ6l3
         e/7arYzMvmFfouxA2IbMEMSyV574MXmL+R6L6BbxQWhvrsPN0NZa5/VxuLSAoYjbYOYy
         Y2eXrKNrtpJPNyQWlnk/0RMqSa1dscEqXguDImY9utZJFm1SlEsY34MbAxXS014zJUlu
         HnMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984968; x=1797589768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5b1GcGwGvdAwJ3UszNrhhv/QY6qaYoEGS7ze7kBaZs=;
        b=IMQiBstv7xrRPgmd1/c4js7w43hTFMiFeY2aODkfHBg0QLPPGB64eAVRbcPwyZRZXs
         47EUOwVYqriCUBQ9c57muF83m/224KiWxY2OZzLa1bPVIlxKbnDONMyR13ipHTOAwyzz
         uIHKpfkdARG+GwciUytK/B7HQTUj2DDoXkrYputGwZy2A4Vv4zjyjPLluvbLAFLYjuQt
         T0ypRRFVNj2tHTh+zQ8v8UBqS9mL9QWZmnAMV6ogPGhA4LCXF5rURZEIQ7wckvZuPOW9
         JunaNHOXI5M7Ytu++7gZ7oG+48IxJWJRQo53CvNpQKPf2dO9tbylTFzay2wv9OWYWsa8
         qE4Q==
X-Forwarded-Encrypted: i=1; AL+hErFatj7tBI0z0gksLOdb2Ot7FQ2sEwVUNj7nln0nFD8xZJ+I/BFHPeLwYM8DS0ocU8ecTlo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGYDPrK8mK+QH7qKz257m5zTC6vppRXxAqLtcDEf8WmUj89yRxk
	QJUnu17apMOGb0H6zV+xcIq5oVmhyrEsWmlwZuCL+pJthtIFhVEpjkf6UHATRTHVk9VVrZPaCli
	RcQaabU65CKrXaAzmN1NZEQBJ6Toz9fo=
X-Gm-Gg: AZFdTZfBWs2096JbeGfbMFzIBa9IYY3gRhStNaE2w4013+/lKE4K2EdJCK32RSTIQ1t
	FMqeDwbAN+cw2JDHVYE7T1hIOnhSifzQz9BjNZLzJOC1YaNAdx6UglJzlGQHyndb80V6t3fnt2G
	XuBsyyxWsp0DEz+zILgHUOdyrCqOuQptNEE7xHCkvsSWTlzc8vXhnE7efLVjN02+XxwyqR/JLDg
	lD+sls0v8hm4nC/aWLWbWGZeggiFHHpj1ikAqMyNZ9k4BiprjWy8A8vQk15wwFI4sjF5EZYjUaa
	wGlRYMMDOjJ0n4n/dA+Jf6T6ZXbs2DAlIxZ0Vntys4Cr+UujSO45hJ4ZvA38gz96oO9DntjTnB4
	aPLHi3WdSrZUAP7hJGJ5NWlGGaz4EpPsxv6/RTVj+lrtyhYFDADHwDponrAqND5Z+YoqYkElIu8
	Lz2qxYllcLvlj6
X-Received: by 2002:a17:902:e546:b0:2f1:8f60:3b7f with SMTP id
 d9443c01a7336-2f47b585027mr20417225ad.7.1796984968032; Fri, 11 Dec 2026
 02:29:28 -0800 (PST)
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
 <20261205014712.44844-1-pmazzini@gmail.com> <axbUCFv0t5ZMbYgb@SMW015318>
In-Reply-To: <axbUCFv0t5ZMbYgb@SMW015318>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Fri, 11 Dec 2026 10:29:19 +0000
X-Gm-Features: Aa3M54qAH1Hf4mwCmVC9qh-o6NPkBJRoilzyV3XWODu27TBN2wH1lLwDr3er6Rk
Message-ID: <CAAxh=jsHongg21DzdZ=7w2QzUwvzRvb52p6=dPeS_kMGUk_exg@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Mark Brown <broonie@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Alistair Francis <alistair@alistair23.me>, 
	Andreas Kemnade <andreas@kemnade.info>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 03:43:00PM +0000, Frank Li wrote:
> supposed imx_v6_v7_defconfig have not dependence with other patches. afte=
r
> other patch picked by maintainer, I can pick config one.

Both are now in the regulator tree for 7.5: 5f828ac25ef9 and
2be9dd043c0f.

Thanks,
Pablo

On Mon, Dec 7, 2026 at 3:43=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wrot=
e:
>
> On Sat, Dec 05, 2026 at 01:47:12AM +0000, Pablo Mazzini wrote:
> > On Sun, Nov 29, 2026 at 11:42:07PM +0000, Pablo Mazzini wrote:
> > > The SY7636A is no longer bound through an MFD.
> >
> > Hi Frank,
> >
> > Could you ack this, so Mark can take both patches? 1/2 is acked by
> > Guenter, and both depend on 5f828ac25ef9 in regulator for-7.5.
>
> supposed imx_v6_v7_defconfig have not dependence with other patches. afte=
r
> other patch picked by maintainer, I can pick config one.
>
> Frank
>
> >
> > Thanks,
> > Pablo
> >
