Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797460661;
	b=3jfeqPPrEmiTNTgMCTKDl3EVrHZyKaWPsXEhh9yzf5bKUdDOzr3JSIWd/Ma62fmsMQaK
	 HWiXOsIfM3jnTQWXEJkl4zm/a6qm8UjsD4XcVr7SDT+EfLhaDIpOdOAT/spqwmhNQwXTl
	 uAOYPE9vgHeNYh5uSxOibFJ0UBKqBiLzmOeaJY6KmDoOHVktXLaLD3r/pSBeWXYtfC/PO
	 QIonPcB1ImptO2lVCs/g9lhmr/3Fw1RY1Zdg6hYIwlM/fuzaqUnZXUJ85DNmYrPCvaWMa
	 2njIodFjf70T/MGk0lyzwucMTVv1GEuPcpBWrItMSi1Jvi55L+a/C8Us5CStBmfoAtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nryCK5/fd66p/Utl95/gyntdB8qnCLoakbnNhRwmWqQ=;
	b=PWdN7JGnf8trTgaQxA5LM6NKQdInq33I2RELtvGGaII2niSJabw8EwwsDT0dOp6sB/Tg
	 Zmyr8TB9ZTk4e6VvVHZcuvT+/d99yvp00kr0HL1zrNmJeCElTRL2hBoJGfO+wQFsGbvU+
	 dE2o9h1iJYRQ/R1co/Pr+2R156ZxBTAkKbpSHVuJOxNSaotKvcWadFnaSx2+PLSt/drtV
	 eyWnpx/nCF4KMJk6p/GeDIZ3a00buHdG6UDvADjsDqHi+Vq60naUCMOM4tA7AAfT2A5bl
	 jwK6HhBDdQ4PEOdkgLs9pVU7O152v0b/AH101P/wuirs+YDZEl4Xw7Llzzz9unIsXaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pszYt2E4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318BA606A320
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 22:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318BA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pszYt2E4
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso83915a12.1
        for <imx@lists.linux.dev>; Wed, 16 Dec 2026 14:37:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797460658; cv=none;
        d=google.com; s=arc-20260327;
        b=Y9PeeViKlvZ1QhZPFpMDm7S6OfJl1uidMTpMf5TVEMZzC3teAYAuPsVTwsyJNtadwn
         wAfaRmwZK0y+a8r2n9gRqkTRxrd7+oIQHyMIovfJU9SLHD7IKmt9jHlTyOMyX4FaXeyr
         SEz8CHLRDaTUOQsN75mq1+g4qj2QHU2m0CbwgVJyAZcAWtROLHOZQDuyeuIz/2b9+WjG
         sfUL4ZtYJaWkleyxQgpN5ipktKuNR9yeH3q2qWJrl43rIbxtyPsUgk0Q6iD3f3a+nxCj
         bNRzi1hv7aq7p9ON/ZNoWrmhd1kEEc0ESplfoRpkzvHSEFwx13HttkNkBhLbeJXg8lSV
         A5FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nryCK5/fd66p/Utl95/gyntdB8qnCLoakbnNhRwmWqQ=;
        fh=06bDt4pJRuc3nLe/I+6uW2EaC+tKRWyLjntp90lDjUg=;
        b=KQUg7MUkdEWi4HRy5rVZjXZHgwgt1QOSRG1phs12N595N8mcvsoe85ZEFG4pZRAajP
         jC9JanwJ+bVlRK/GOIx8SBLpvioyHTbS5sGAuAQA6folIFYiy2Yj/F8HjtMfPsEpRcLT
         ZXeoOvC17mTXikM6+9v7Gs5LIfd342f+jM/DXTMZtwiULFau9BGSX6rdKSx0PtpyDoiG
         2tMan8jGC61TfaEhptpE2aqxi0jVfGNuj8r62G7dO91fssT3cJZDyk7sDbqOQHcEYMej
         XdtFt8ktIx9APPLNsxbT6HibW5CHxpC9nYAk2AdhBFCDr0WxyeDZitZaBQRE4LgjTYhn
         UBfg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797460658; x=1798065458; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nryCK5/fd66p/Utl95/gyntdB8qnCLoakbnNhRwmWqQ=;
        b=pszYt2E4xtHNIMQkC35w8RDrVHv7vvnEUC1ujp5rohG7BN2h9J1WZJa4+nzoolJuEm
         1k5QndEQH+RFC11fDPILFtp9+slFHkBojOHaUK+D6PoRzlZ+WP7X359bv9dkKt0zWSpS
         vrTOrKo2L3y+8IyU0xyqTsyeUHLcCx/3f5e+IE++SZ3qpnGprtBc2XcM+x1YSzNpLkJc
         PrzfJXS3ipCaaykppoLCeDW+BKbM+wkYn8I0SHA5SU/OPsOM3cyMh7D0C2pL8VJt9wLc
         3UdglLMWc+qCukym2j9knEDjG7XpiHKWT8vV8rLRj41me18L39OBsuBe8X7v1Qj7OtxQ
         k1nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460658; x=1798065458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nryCK5/fd66p/Utl95/gyntdB8qnCLoakbnNhRwmWqQ=;
        b=Vd0FZ/fsc6wDSFanGnUyoJu1noo07W+CuUw4hshIiRPsuLjSA7YGNimUPa4OopRLPQ
         N+nfGFF3nURGHZ+9IC3AqWk7To3Aj+Fka/9AGSJnV3Md6bzdSzBTNXYRZpibircmpHPs
         Z6nFyQp1O2UCtl/q5y73k+wV4xbLDqfHyf/yOZiozqfMbak/hBrV17naAZsDFg0VMM9Q
         H13uvOQw2TO9nZzwu0WHwUcJzuh+dlc9IZoFbc3L549nRKKEQwjcJKpe5rFgyD/kt/Ig
         KQ4RZL7EgdFtMhku0A/4eTLrGgywglYK+i4PJ8SJIrmVwtdkgl7xXDODlOMviuf0rksi
         liUw==
X-Forwarded-Encrypted: i=1; AL+hErGeBtu9zEgR8UfK0WigGtgGl7gtqg/a9lLVXbpIx6ZpKDsG8RaGMn1xTkgjmWOPTKoEhY8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEclsWOFvRnBTDKcJGRflbjo+FmrdiDqduIrMIpHB3lZkihU+KO
	qGE8zFwq6YPXoG++dtBSLzwQuGb2VbiQtMGSPVb6yQ4xs4jNqvlFBmGf36BLeTfT0wOpA5ahQwk
	1mZYvtYAy8UKiqv5HsZZqDd6YWUtvtcw=
X-Gm-Gg: AZFdTZcD0VC958qeLtFzMJp0/pNYUPdnKD3VFiqjpz0ayUyxiGDhQ9jbQXcgSA+GEJV
	HJRN+weSBtfeVPIJyhtNyycPKyw4m4p3/LEI9BfQPJvc6Bwe1cssF1EdO180BO+Fyt5lcs3+9ah
	8fT07ZyN1Gp/TmNh7544EDOcvVTvb8M0kBhV5eWfHhjQ5PhdkaH7UbIjppcFNT2mJHcun1sMA1E
	JQ2sLJzUUqjY5CWjcmcvDeTzwJ8+J5fnwYfZ8F4+jlqFIc8tmTL8LIEf6Y5LqowMQK6IJv7xRud
	+svW1b5gbcA7bR7phtYmR4gTt56YcsmnWd+E+qlQPnD2e4tCtALCSvdouM5sOwC+xnUYiiOt4AC
	/BVC/hroGos1D77Nt4zsy7sla5jRWUDEHFvHw97mRoBmxoiB86O4VuJs/tDARhYyL6VT93bIg24
	2Sx78sxBWgTSCBh+tVfYJeTmMTyZCa3c0C0lcHd51TAqtsLdsPy9COUXGdPof3rz8yinIqP8fTk
	Qiup2GtSTjTWDcS4uUoYqjc+1ffgtCWwET7NdkOXAmDlCOIXG9A+nX+vV4Ndh3KWolhbfp/fCy3
	wzdt8yUgs2uG1eI4nyRcTdqn4KsFbKk=
X-Received: by 2002:a05:6402:1f16:b0:6bd:87f8:c757 with SMTP id
 4fb4d7f45d1cf-6c962184344mr2543686a12.38.1797460658397; Wed, 16 Dec 2026
 14:37:38 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216160022.1947312-1-Frank.Li@oss.nxp.com>
In-Reply-To: <20261216160022.1947312-1-Frank.Li@oss.nxp.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 16 Dec 2026 14:37:26 -0800
X-Gm-Features: Aa3M54otUXAQW46Dtwq9m3_Vb9U58boAzs1Hexss5eyj5qYiC3q_q6k8ycYBmJs
Message-ID: <CAKxU2N9XvuXpxd=-jhyos5cWMhFYY+SZXBKZO3-Aoy9TeYdu9A@mail.gmail.com>
Subject: Re: [PATCH 1/1] dmaengine: ppc4xx: fix build error by moving
 ../dmaengine.h include into adma.h
To: Frank.Li@oss.nxp.com
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Dave Jiang <dave.jiang@intel.com>, Peng Fan <peng.fan@nxp.com>, 
	"open list:DMA GENERIC OFFLOAD ENGINE SUBSYSTEM" <dmaengine@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>, 
	imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>, kernel test robot <lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:00=E2=80=AFAM <Frank.Li@oss.nxp.com> wrote:
>
> From: Frank Li <Frank.Li@nxp.com>
>
> The local header adma.h uses internal dmaengine data structures, so it
> needs to include ../dmaengine.h itself.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261216060804.13VrDEkO-lkp=
@intel.com/
> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---
> Sorry, I missed this problem. It was probably caused by a missing local
> patch on my side.
>
> Vinod:
>         please move this patch before or squash into the below patches
>
> commit e41543a4c5c7f3bd7877c46890f3677a3ae6ded8
> Author: Frank Li <Frank.Li@nxp.com>
> Date:   Thu Oct 15 11:56:14 2026 -0400
>
>     dmaengine: ppc4xx: adma: remove unused async_tx.h include
> ---
>  drivers/dma/ppc4xx/adma.c | 2 +-
>  drivers/dma/ppc4xx/adma.h | 1 +
>  2 files changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/ppc4xx/adma.c b/drivers/dma/ppc4xx/adma.c
> index 3a7350bed1f1d..87252c887c087 100644
> --- a/drivers/dma/ppc4xx/adma.c
> +++ b/drivers/dma/ppc4xx/adma.c
> @@ -30,8 +30,8 @@
>  #include <linux/platform_device.h>
>  #include <asm/dcr.h>
>  #include <asm/dcr-regs.h>
> +
>  #include "adma.h"
> -#include "../dmaengine.h"
>
>  enum ppc_adma_init_code {
>         PPC_ADMA_INIT_OK =3D 0,
> diff --git a/drivers/dma/ppc4xx/adma.h b/drivers/dma/ppc4xx/adma.h
> index f8a5d7c1fb400..c21b3d138ea0d 100644
> --- a/drivers/dma/ppc4xx/adma.h
> +++ b/drivers/dma/ppc4xx/adma.h
> @@ -11,6 +11,7 @@
>  #include <linux/types.h>
>  #include "dma.h"
>  #include "xor.h"
> +#include "../dmaengine.h"
#include <linux/dmaengine.h> is enough it seems.
>
>  #define to_ppc440spe_adma_chan(chan) \
>                 container_of(chan, struct ppc440spe_adma_chan, common)
> --
> 2.43.0
>
