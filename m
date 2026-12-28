Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482883;
	b=juDXTlxnYuxmveARWLU2t9Z1KTvaNEM6HeNg+ikX1D9WVQ9ToBHqkTRE/Jkcd78KB4Ji
	 DBUUP9xf5nb4ymxFZQ4P+UARut6fwqJjWEfQ4kDxUrrAVnicsoCLpRpvy4qc24oK876W+
	 n14VxZY5gPUQSLCxuAQC8dySENwi+0euilzVGIi6g9T7FtCtEkDjMnXN/lZ6swLyXwApi
	 CTXIarpYhVukD4VZvsyPBEJ1zjSfQIVkV2vUqAet/GUiyrcu4eK+zRAXs5FmcgwY+9r3O
	 jntQl91GPzlp5DpzCfMkjqj9Qe6prpdAWwNq2RLMwHEQMAhScaslL3qUEOX9I17wmjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=32SLJz7UmD528+hpuVqdayK+aV80Ue2037u1qPXUjvg=;
	b=nxoDru4KDTMD+/Vg7THDGZONvCIxQCR4a/7Czy+2lIKq/9lSwuAz5VdIMtdlYm4V+0nB
	 JEnm53FmUxXbtZmzjhmJ45Vb2y/yV6CbtdzBJWGASck1oBnCgOXyiK/89adMKC+xtI2lX
	 Tlg05eCey5hnYQ7KbSxrnDwQXFk7UzgBGZuTlzLDftAgIXuTzceRdVyg2PrR4GZgh79em
	 JOdWkHjjhRS5cxgwXQbuuuAu3ZoneNMtf9Tli/dxthMbSFdmD/cDUTjPVhPMf7J1L5nr8
	 ua2fU/iw6iQV6vJ6f9SIOi91tYc5A2BdZ/L9zbk+ubJb9PUuXe6tNi8LSIwAvPv/Jnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y5UWQTQf;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E54606A68C
	for <imx@lists.linux.dev>; Mon, 28 Dec 2026 18:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E54606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y5UWQTQf
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7c862f4e7so23462685ad.1
        for <imx@lists.linux.dev>; Mon, 28 Dec 2026 10:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798482882; x=1799087682; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=32SLJz7UmD528+hpuVqdayK+aV80Ue2037u1qPXUjvg=;
        b=Y5UWQTQfqnCE+mkCIkQnujenFxi2g3b3cgZPrT35YvI0xpCCG+LkcPT7PfJd0VXFIQ
         8pVM5uTaKhYGw1eLTv9hluuFBol7nwx4RpsbCATVhdpO2E+qJQPoh8bCx7x2sALf81kv
         haMLVzTTkLBavwS9PWCA4QvDhLkOfnCjuBGf/L1uiBmtCKintwa7Nk1AgjoJBrVpet9p
         zmGGh1Hsijp4GUCApjb7BHr4qmSTKRHVL12MSPMD+mf38Qabet1rXX4TeAQ+rUqd55h5
         3S3dJKqNd3yt1GG7C5VLWK2wiid0OUnroGmS5pR/eAX0NAG7FTWjok1e6VY6b/lj9dIT
         2New==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482882; x=1799087682;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=32SLJz7UmD528+hpuVqdayK+aV80Ue2037u1qPXUjvg=;
        b=V3zCeufvgXt8Bj1MNBY3F2Il/VNaVNgysyA0C3DB4+Kk2T5Fkwn8cuhuDHJlLT/IKX
         UsxiZXfJhl/EDdP5h1d+Llewvd4zP48LrBLXatOR4SBY4FoAhHglVLUlbvK3zzKtlyLP
         OT8kf8IoqEDSFgpt44KmbDBZut6S2Cq2V0o1PXV8bwJXM/vZ7WfPEwUB4barlqLn/W4h
         PTgyzLbHqysf2Z6TEXU4Qge6wPHJrdTY+v4aNHXaoV272DrDLRrrmXEMUSWddrFycYuk
         8SQYvPEBHOXhWQJIk36gNQinkoJ/k1t3fPK7teUDcwmG9w/zu1pcDNVSkzeEUTRvdr9P
         uJLA==
X-Forwarded-Encrypted: i=1; AL+hErEhRyP5Vj3Ub7rQhdtpL4dcrqZUBrRlHgw0e9uDF93gZ/IiOMiSDCPIFf9PKBU0ybDoI44=@lists.linux.dev
X-Gm-Message-State: AB4q+uEvRDF7JqogmY/+rUX6/qV7Wa2RYbajQFEA5P9cQ5mOwWLTuibp
	b8p929pYK6jHEkkqbr+RoiuJ73SA3XbRFq1tDVv5+BadRzbHj/PHy//n0LlsB7AD4akPKQ0I/o7
	XWLqYDMT2WNwoGeUmaKb+HQvt9Cy/dKCufw==
X-Received: from plbjw5.prod.google.com ([2002:a17:903:2785:b0:2f7:c861:242e])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:94b:b0:2f7:1819:109d with SMTP id d9443c01a7336-2f7722fd2dfmr159300645ad.28.1798482881559;
 Mon, 28 Dec 2026 10:34:41 -0800 (PST)
Date: Mon, 28 Dec 2026 18:34:40 +0000
In-Reply-To: <20261224-pci_wake-v2-1-9f7f9d86029a@nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261224-pci_wake-v2-1-9f7f9d86029a@nxp.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228183441.3158737-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI: Release the WAKE# GPIO if wake IRQ setup fails
From: Priyank Rathod <rathodpriyank@google.com>
To: Sherry Sun <sherry.sun@oss.nxp.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>, 
	linux-pci@vger.kernel.org, imx@lists.linux.dev, frank.li@nxp.com, 
	hongxing.zhu@nxp.com, Sherry Sun <sherry.sun@nxp.com>
Content-Type: text/plain; charset="UTF-8"

Hey Sherry,

Looks good, thanks for addressing the cleanup path and splitting this out.

Note as a minor follow-up: the pre-existing `if (!dn && !dev->wake)` check
in pci_configure_of_wake_gpio() looks like it wants `||` (`!dn || dev->wake`),
though pci_device_add() only calls it once today.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
