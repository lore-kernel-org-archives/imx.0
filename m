Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796400057;
	b=dJuXRpLfobpXR1TUnULPlqboqhue+YQlit4O/KWTVpp5ct3rEMzGvGEsE/265Ck7iPS/
	 x6HhEL2dBl/CrjAygG73X8X6g0Rmxq7IwghHM6iwXChA/zMhDUwfbZK1yAzSVIvmDKzKa
	 0dXXl6OcvVf9OzxKdt4HimAK7/Tzf2nzJV4BfLatrs04M5Pce6OOBFrfyXtXlf/Fp05cY
	 Kam4MckyKPsauxLaF3L0pEbGbHjq84YR1K0zn7ZHGFtx8Hn9b6sGBXFq5SxG9aqm8zOoz
	 QGvFU5SQsoJHjVmLQ1f93pZaZAaYl3lX0b7C1PIR45hXJPJtNAeY48cpDRwwHxX6LNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7IUFGO/J3uQTMtnkF/ZrUBvIF/uow7FGdS7QdTDQ7QU=;
	b=4jiPSnxkmblMt2MzzO39PJyQ8OuBxnBRQLsfSg8MsVTCB/sRUYvcIbdpbg7wSLXcwoo8
	 kJMS2JZz22xcyJcugvycPJeRQZCM+nrYnR6+dBpdpnnGrVeQ/UI3TuSj+ZJtFbkVylash
	 F4eR58fnNYhpKSyLxFfUVtwUGiV34FLR+NyDM7+LDvjWjlRHJdn7uIPc/Z5MDTdkGhtYW
	 iZEC/eezN7DL+fbo7MT6s4JZls5oyBi7pi8xNj03c8EGswFUYmYxeBCp08v62K3L4YM98
	 qZndt0Z8pNYptxWQIA3rd1gDPvR0pNpCN7tkAqhiaxXWvBa1oqStTDkb66L0KrkpGIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=cykHXiZW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A89F606A32D
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 16:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A89F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=cykHXiZW
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67c246c0c60so1764451d50.0
        for <imx@lists.linux.dev>; Fri, 04 Dec 2026 08:00:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400056; cv=none;
        d=google.com; s=arc-20260327;
        b=Ssv/+Ts0AdaQcC5+tU4aKEpp77dl5EqiGHNPBxNZ/nec6/hqqzTyM2c+Lt0ri2zysK
         ZDn9H6z0O370ase9MoBAuFDddrXEO9Y5Kw6W2RXqzW32vq83V7a8Jbs1V5QPqAISyDA1
         DR11ETPrCvQISpPaUZcjfoek5lSf3d8JJBbn1y+eWuXjeth1bj51lQP7O1+ke6m2f1/0
         CWv2QYDWjV+M9+rjFXYUv41gmFICzqNJUFVxjS2AlyNKpG0FOlv0rrMe8IvUAG7vKvuO
         BJN2LxzehPCPf+Ajkk0ieSqSXB5PCku84GtDoEHMSGRi5bY/BfDwC6jwDpnT6aBYb1fM
         kZJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7IUFGO/J3uQTMtnkF/ZrUBvIF/uow7FGdS7QdTDQ7QU=;
        fh=BXft8DaxwdNfDhQ/iMtkUoy8P1mvGk6F3sN2REF1aZ0=;
        b=pzGrA9rbkdwNrLeXgSD3fyCf5sfhL3fl5lJSEawvLr4hJe1ypo0dl+gR5DlYUnAqli
         PjZARmRoRHW3X/NR6FGeURcIU9OM1ASX6fesVY0izwgUQ8kTTxvWj26aAN3p+XrBm/e1
         HZm9NGMUPdAS0HuX5zQXDLxF4Hz8jdY+IjBNVU19PJ//3ADVrFVh/Akq7gXpTwrAiXEe
         eZfe7UQJaMilztbKB4murBnCrLOdL6NAMkxgU5oIWDA0RdAVO+ruLsKSTrFrMUHgDfaW
         me9ceisPOZpAs2MGnW6EocbZrne+ib71/xWGvGF91B7NgGYbtLbKthhSU5sWWIOosbmZ
         f8mg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796400056; x=1797004856; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IUFGO/J3uQTMtnkF/ZrUBvIF/uow7FGdS7QdTDQ7QU=;
        b=cykHXiZW+3kyDwgA/chDo2Z/YjsyvRNUYcpwERdF3FqRBc4neOvw4ySmx3C5v/JJWe
         OZ15VbRt644Ud2hCz2ltB4/x8n3whRtJ/TiWjshqwM0rDWjJKkluLfTvyueUjknwYaa5
         aGWg2b46fnuo3DojdwiLs+n2tpHWhzSV4FFto=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400056; x=1797004856;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IUFGO/J3uQTMtnkF/ZrUBvIF/uow7FGdS7QdTDQ7QU=;
        b=w2dfXZjoHlzMrQQC5TfmOKkXpvSqF0YmWQYt/EaVwFxj3q4cbH19li+4z7H72bFWQE
         Fml2zulNYORJSouLGfwrQIU/t9jYtyRrtf/iyvlIgWesO9PsQ9NVwIZpQgAHMr8bTMLn
         2XlI/5op0UCe10BO8O98LeLiYjZuJGqDgPZFv1PJgkU7rDHC56IEsNrJnpXDt7C9hhYX
         esxuW4XGUgiO4t/1XkUyxajWeVF9wSClMERziuo9/1F7DZuXG2MZwjQyBRFGM0631mCm
         VrukyjWYj6SXnQMOnrJg27fGyJIf/xwLArDIbYcBYInjwyvBkKQMV6YkM9s1csBl1kWN
         Xj3g==
X-Forwarded-Encrypted: i=1; AL+hErFiAeqt2+fVzRjiPxJJsX2E1MMP9FxcXpY/nQglzbn9CzTyY7pJaUY/4TEwy9HL0RqTLBw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHQD86kGGI9L4yl+3wGhSqMArgliGkquvZzQ5lpu2W4PIPKCzK7
	IVDtfRP+ZivjjP32UogIYAukHzfEHFhSC7X3xwVAx2JIclRUfzdVeCF1lPzAkoKOpRtjwTPQ4+b
	5telyahsU34pjbwGPErQSvCQje8CWtZvSuivdN0tghw==
X-Gm-Gg: AZFdTZdv/Rbsoy53wZB9225kMvlf8wjxWi6qP27L4ItZVaaM2xuNBg1KJaqjiyhhAp1
	yQpuy3cPD+Z5cdZ5NtABy0Tg4/kAVbbL5yx8KUTMUD38WSRLxJ2jYH6oYbqRMcixo4qxyKMTC2s
	k94rAyZLpFnuaWcJFmGioZUKv9tAe5aOqpJM/qpvy2UXoHyRTAxxP7fJkTgPBSz92+l6OJbG0pg
	RBdyPJq5gPgAvQKeqkYxJsv4/qz6zSlXECHTcpEwtYrBFoeZd94SZhqeLqEaNt7cC2yctPchhkW
	Zm5wN6eSJJhx2q4Rf9qaCDdP2C/OJDFaDdORuzPwYU/w+pAYm3RV0/zZizepV4tQTERcCEP+y9n
	yzJ+w7X14wbOuuIsr9sXBA1dlJ1aLQkCyrOqNJTW7D2JvTHMFGDp1V6sEZOeH4xkPOg==
X-Received: by 2002:a05:690e:4806:b0:67d:af5f:44aa with SMTP id
 956f58d0204a3-67f6eca24d4mr720344d50.42.1796400055862; Fri, 04 Dec 2026
 08:00:55 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261122205136.138173-1-dario.binacchi@amarulasolutions.com> <CAPx+jO9kioaEq14zdqVRp--eqvwS87MG7j6Ztg30Xs91wdOEHw@mail.gmail.com>
In-Reply-To: <CAPx+jO9kioaEq14zdqVRp--eqvwS87MG7j6Ztg30Xs91wdOEHw@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 4 Dec 2026 17:00:43 +0100
X-Gm-Features: Aa3M54r2BX2og24K0bBiYWOIP9bRqAGP_cqkM05agIE9TfXRppLFkKwjoaBBZ9U
Message-ID: <CABGWkvqv3HEL+=-bd7XkWvW=05JjNmK7sZqt5vMtyPD-iUXYug@mail.gmail.com>
Subject: Re: [PATCH v4 0/4] pmdomain: imx: Keep the domains left on by the bootloader
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Lucas Stach <l.stach@pengutronix.de>, 
	linux-amarula@amarulasolutions.com, michael@amarulasolutions.com, 
	Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Jacky Bai <ping.bai@nxp.com>, Kees Cook <kees+treewide@kernel.org>, Marek Vasut <marex@denx.de>, 
	Ming Qian <ming.qian@oss.nxp.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Shawn Guo <shawnguo@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Xu Yang <xu.yang_2@nxp.com>, bui duc phuc <phucduc.bui@gmail.com>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ulf,

On Thu, Nov 26, 2026 at 2:32=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Sun, Nov 22, 2026 at 9:51=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
> >
> > The i.MX8M power domain drivers register all their domains as off.
> > A domain left on by the bootloader, e.g. to show a splash screen, is
> > then powered up again by its first consumer, which on the i.MX8MN
> > turns the display off and hangs the system.
> >
> > This series reads the state of the domains from the hardware, so that
> > the ones left on are kept on until their consumers have probed.
> >
> > The first patch fixes an error path of the blk-ctrl probe. The clocks
> > held by the last patch are released at sync_state, so they stay on
> > until all the consumers of the blk-ctrl have probed.
> >
> > Tested on i.MX8MN (BSH SMM S2 PRO).
> >
> > Changes in v4:
> > - Register the power notifier before powering up the bus domain
> >
> > Changes in v3:
> > - Add Reported-by and Closes tags
> > - Drop the runtime PM reference synchronously in the probe error path
> > - Keep the bus domain on while the state of the domains is read
> > - Remove the domains before releasing their boot-on references
> >
> > Changes in v2:
> > - New patch
> > - Release the resources of the domains left on when the driver is
> >   removed
> > - Take the references once the probe can no longer be deferred
> > - Clear the boot-on state when the domain is powered off
> > - Release the references when the driver is removed
> > - Rebase on the changes of the previous patch
> >
> > Dario Binacchi (4):
> >   pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure
> >   pmdomain: imx: gpcv2: Keep the domains left on by the bootloader
> >   pmdomain: imx8m-blk-ctrl: Keep the domains left on by the bootloader
> >   pmdomain: imx8m-blk-ctrl: Hold boot-on domain clocks until sync_state
> >
> >  drivers/pmdomain/imx/gpcv2.c          |  77 ++++++++++++-
> >  drivers/pmdomain/imx/imx8m-blk-ctrl.c | 156 ++++++++++++++++++++++++--
> >  2 files changed, 223 insertions(+), 10 deletions(-)
> >
> > ---
> > base-commit: d0f871bfb831705d9f55479f5b2b40f636ea7b16
> > branch: imx-pmdomain-boot-on-v4
> >
> > --
> > 2.43.0
> >
>
> I started by applying patch1 for fixes and by adding a stable tag for
> it. Deferring the remaining three to conclude on the reviews.

Peng has now reviewed the remaining three patches too. Can they be
picked up, or do you prefer a v5 with the collected tags?

Thanks and regards,
Dario

>
> Kind regards
> Uffe



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
