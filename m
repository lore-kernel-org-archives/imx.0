Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939527;
	b=f5J+j6JC3YvpGp/oxCyZ6KbKwBDT6xk3yT1VOPCHS28w5Cl70esNnwhbpUwLTJ6EDYV8
	 9g0+5xZxViU0li/wk4p56y24CtR/htxo7L3euHofl2nFNUt7y8VAGKOYiDzHm55TVrigb
	 PeuNpfxYMzdPS/uL499OAf8bHOr3oP7kbNQT5vE2/ZirnAoMJT+iCESyaymybFqEfdeVu
	 IbWB0MxRmguII+cC9eOceOpHLhOHx7tOU0jStMjFMkQviauznXS9wWsOSm9SLjeorVjv6
	 LHFu6LOryM/mlb1+WO4CHEgHIpe9b4LIi4ihN5YYu1FnO8HfuRMVsY3FWrqzp2dhp8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939527;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=hgLSFFW4x7HImF2JlDOaPhnoWn6G79V98W+choo6780=;
	b=IHWYF04ZUUhUHT31A006L+VhMecV//WbmsJ4ytUKEDkogzQfSV1WIQ0vUm5FwJ3Z0/Rc
	 kpSvylGISC1oUwoHghwijwiyXx8k0M+uGJcIpQHHiOEDo1Y8UHrMzJm+V+wZD9ScRR6FR
	 JWnMZrghMttg1s+XljL+7GLG2cblpJXsXI38HmtiZS9Csr5V9hrnlBY5/RWO5Z8e5drfR
	 ZRQOqPhU3Dxe3s5ttAFDj9Rwyz0bX2ZvWH5LFUJ0UyX8fTb5rofnep2ZYtpv5KP0Msk+g
	 IOjQ+8/uQX3QgTItUlqdOm51HfTO1x9lB2norOt4Y3vfQ7f9uJzTbjWO4q6lpg+RKZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F16606A69D
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 11:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F16606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so217272e0c.1
        for <imx@lists.linux.dev>; Tue, 22 Dec 2026 03:38:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939523; x=1798544323;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hgLSFFW4x7HImF2JlDOaPhnoWn6G79V98W+choo6780=;
        b=PvUidl/mska83pGh9pQGCqD0TiUthYg1rPXfY5NmbJmk2hoAsVf2EheYoRV0as6ic4
         qNogWuk82iB4dfclEz2SPTd61JAvQju63GtjYeUllZcc/0J27jV7Bh+QWDZKbrxhHgOr
         QShj18s28bMQNxxrdrSuu/coFV/yjqqzsNa+m4G99BdIEDkJNoZmdUe9wMIBXsOGiNht
         Ef0RxO7vFhC1pip0bd//8cjUqAj/6v3PxlP5kQBIElvhdVcDSPL6gvIjqiYcUlRKFMJ9
         qqDHM28VuT2yYwB4hklkF3VNbszJsTj0fIdsE/SD0trDPxhslTSe8TyNgCJbgNSTSEHn
         SbLg==
X-Forwarded-Encrypted: i=1; AL+hErE/bevlEOYuvcRQXMXH5kT8MsXLARnZ3Ruwe5CM8+FJ0cn7ubl9vcvET+2vg82vm+mm+P4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHK4o/a/hATOAqOlXOss9qGJim5pWWWKyiQlg9bC38+wRXO/xnf
	GB0y9M6llhcnZZZqHphy/4ARSh5VcTKAkKrKsOYIVmjsHX/9VncAO6AGwCO+650D
X-Gm-Gg: AZFdTZcTLsiTY77xC5kSTVxleuVNXRDsOYCb5r3O/+EHf1uPx6S2X2xIfgAC2x+/EAm
	/EpzHsGoKJH27vXwrPZkF253jHnAku63iEQu4TtHvCejv+yxF1coblwCRSCamcxAHAGXY+tm6NH
	EranaHHMEsNCqN+suSlDyMWy2gHOavwdmjlgry+bVF/MXeG+TC+U+ErF7dr4KKKsnv0hqTtuatd
	/ps15a6BFt7ngd1sGN329TJguRfspO0EKwtl4RcPz2o0CGV0b8AtF2r9BEH8O9mMQ1aPrxVigUP
	MfGyU68LORuA+QlKnzUm6xrDMF/cu27EbHcLVxZliHn61Cxc2fYK79cW9i0f+RJfaBk1H052cw4
	1S8gzJSHbsQYqPxvQLI/hB5J2bAJYSrMWsIuc7AD3JZSvARIh5xe2L4i7SueMkmLPNxdnsrHgmh
	7jQmEEJiYGyMqM8VkGrlcwuvPjPkO4kMjfMWf1CABuiNdIQ0H2r6UcpdBqOiEkpDcvFsh6UIRAg
	Vk3mzSu36rWdXL9vAwA3n/zSfEbmlmIARzq62MuaIltZzUs4z5P1DuIp4XZeDvfiUDqNF9urjlu
	CAqM26YuC0XcNQblXOUFpj5AxhYCeweTV+j1GneuaA+w7250L8BHNygJttxcmHxT8lwfjSy7JYr
	LN+WdQUN31yMF
X-Received: by 2002:a05:6122:3293:b0:5f1:cb45:788e with SMTP id 71dfb90a1353d-5f1f4bd5257mr317006e0c.12.1797939523427;
        Tue, 22 Dec 2026 03:38:43 -0800 (PST)
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com. [209.85.217.54])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9029149sm2861838e0c.8.2026.12.22.03.38.42
        for <imx@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 03:38:42 -0800 (PST)
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7db1b2b94b7so137844137.1
        for <imx@lists.linux.dev>; Tue, 22 Dec 2026 03:38:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGlyrQE5ceqrvOfjSUDlSk2YPqIC8FuLvdZ3eJd3FoF1zmO6zMNqbhTotar13jHdvNrjvM=@lists.linux.dev
X-Received: by 2002:a05:6102:c91:b0:7a5:7282:1994 with SMTP id
 ada2fe7eead31-7ddc004cafdmr339535137.7.1797939522462; Tue, 22 Dec 2026
 03:38:42 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261103-async_tx_dma-v2-0-3afc7c59362c@nxp.com> <20261103-async_tx_dma-v2-7-3afc7c59362c@nxp.com>
In-Reply-To: <20261103-async_tx_dma-v2-7-3afc7c59362c@nxp.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 22 Dec 2026 12:38:31 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX=PpXyeDkY6Z2XtE856S37nnW-D6i4TiG0reCvQ39bKA@mail.gmail.com>
X-Gm-Features: Aa3M54pqL5jXAhHomzN4kPvi9mXp2oxHYdPm9AFeqs__nEQVXH6jmdkAFiZRYmE
Message-ID: <CAMuHMdX=PpXyeDkY6Z2XtE856S37nnW-D6i4TiG0reCvQ39bKA@mail.gmail.com>
Subject: Re: [PATCH v2 7/7] async_tx: Mark as Deprecated in Kconfig
To: Frank.Li@oss.nxp.com
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dmaengine@vger.kernel.org, imx@lists.linux.dev, vkoul@kernel.org, 
	Frank Li <Frank.Li@nxp.com>, Dave Jiang <dave.jiang@intel.com>, Arnd Bergmann <arnd@arndb.de>
Content-Type: text/plain; charset="UTF-8"

Hi Frank,

On Tue, 3 Nov 2026 at 20:57, <Frank.Li@oss.nxp.com> wrote:
> From: Frank Li <Frank.Li@nxp.com>
>
> The async_tx framework was introduced to support asynchronous RAID
> memory operations and DMA offload engines that were common at the time.
> Today, adoption is limited, most clients use DMAEngine interfaces
> directly, and the framework's dependency-chaining and software fallback
> features provide little value for new users.
>
> Maintaining async_tx adds an extra abstraction layer and ongoing
> maintenance burden while serving a shrinking set of users. Deprecate the
> framework and discourage new users in favor of direct DMAEngine APIs.
>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
> Signed-off-by: Frank Li <Frank.Li@nxp.com>

Thanks for your patch, which is now commit 05da8499983c6ec8 ("async_tx:
Mark as Deprecated in Kconfig") in dmaengine/next.

> --- a/crypto/async_tx/Kconfig
> +++ b/crypto/async_tx/Kconfig
> @@ -1,6 +1,6 @@
>  # SPDX-License-Identifier: GPL-2.0
>  config ASYNC_CORE
> -       tristate
> +       tristate "Async tx core (DEPRECATED)"

As already pointed out by Eric Biggers on v1, this makes the symbol
visible to everyone, so now everyone is asked about this deprecated
feature when configuring their kernel?

It looks like adding a dependency on its users

    depends on MD_RAID456 || DM_INTEGRITY || ASYNC_RAID6_TEST

instead seem to work, without complaints about depends/selects-cycles.

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
