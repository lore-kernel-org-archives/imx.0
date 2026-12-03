Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322916;
	b=FW5G/yslFTGwm8ZTMy2rxslDWBhAQ6s2iP9twr/yoImzw30XGJT7SC2Ohy9BtbLH+kjP
	 L1ygG5Rt8EDr364z9ZwQ+4Ltc3qsOhtm8scjYP+R/LNvFF1Yy8n+3FdAdLojvt12B1sqk
	 t4Mh4bYCed1JG2flOK5oHZSVSK89ESXZb789M61zeMu3r+Tensvq4h8go7arLMcbV5iQI
	 ZCkk/UgRpM89n4wj7qdRtYUomBctZ7XYV1LuUJN59P/Y+/L0keIDplLwiXFnouEGcSvmY
	 4B34gZqPSS2MoUgs3GS/wRhQU5zTZGUB9bKO/tCWhKLkj/Zl45QQgwGMX2W0m5kw1GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
	b=0r64Pa7C1E4QlTEAlp1Q+2hHs/32WImFjpSxaLm9Lc8JlFbiaHayLA/9SBFF+oCcOV+l
	 ESQ57nHE1YVeDymmtY7YANZsEgGVcVMEX4sdcIDLmSNXVFYIZ5adTbWs4Jz+SjW4R8f0z
	 ifqk5wIC+LV1H0PsOiOMr5IEgukM6HSaD54uW2KPeM+lXRiqCfczH5ThQ7RMHZswJvKL5
	 DGCjW2XVs3u5TiOtWGSw13f3/5DP025CaIMU1MrPZFRidrTUEDc8CSD8IbXANKkN64aHL
	 /WtBspdgA6yNXIHMB1G7VTdHf0bKLlKNWFZU3keEC0j9tWWYRRqNFK1H5OYPiSOWj5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRJzj5FK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1642A606A32D
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1642A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRJzj5FK
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5be4fea434bso1182917e87.1
        for <imx@lists.linux.dev>; Thu, 03 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322914; cv=none;
        d=google.com; s=arc-20260327;
        b=pBEXmpE1eIWOGfRWrwskQ8j1TsE91fypq3rPQQ3oMxJeCvyTOdtlR/CqwEvVTZA33s
         4rvVM2/YU5O8X0qRBRpEqc6TAxYthEC6whjMP6vU/gXaDSOHasSTVPXIPEUREwa+jXXR
         CXQB4JDqHxS34c1Ncnp1R6jEpqSzkIVNZnQK73AeT2xPeMYC3tFm/dS9EAnShDrMScU6
         AfyjZqfr7TUac2i9zlQ+vwxRuEkVj0VP3mjI3e4R75G4Fl8GsP7f418aKHAq2244soti
         yyx1UHIjz3pB0HVa1AWsBCxoFUuUIWyhciMb5gKRR8c3f5beMOUwEqPaS4XBU0G00nWO
         6VSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        fh=81L6iS5yCe8NtZDpa5E0U8il3LdQiRY/plPdzjNVaaM=;
        b=AGSIRKT28sWGdGyc5neadcQbfSM6gadSi9De/4o9r8xwTI9a/CyGY+6NpozQzMIYVI
         vBeaevT+bpabf0jo5X4uU+pK0mKY5uo1fGMBm9bqShjZgl6oGeUYeeJot9ZxmTTNXz3x
         UUXaoaxDUukwUkXDRzaLqIYj7MrTzlmCCD18zJ5aIyrv/QhXvxI6AyIcjU6D67xo+4g1
         fvZ2Nc3xvWqATlM/pi2BzqZECcHX4rrfzk7F0huduK68HLNpur6U1pY5yxyXd6iK+XKH
         ZL7vBjKk/l9fftsrV4dowISJ58s/unPwo5B2lbvtkbr4uGr+6fJHJtlzz/ui7/nTemo3
         stSg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322914; x=1796927714; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        b=DRJzj5FKijoFthdRz8UueyLbkIQUkO01dVrtwD8Mb9Ua6aHPFhSNL2DPPVmj+UgjHd
         6pv/FsptNogWoNlcnpNe8qG+YCZLEjErn9XmN4jO4BxdoD21uuG1r65VKgK3IDHSplTR
         Mj66j48IECeZNuDUyTd8TamxkDdtUf6yQVxee5t4xe8D35rduyEZYVedBXhq0snauPWd
         cBXpZAPHYeQxc87QwUJ1VtrbOukZ1Qxn4zBXB2fwJ4LkMa8cQSBmQyjxQwa8l5juhhJf
         3wbZMQfb3TBY/23TSA4zSFxkrNyEEfxOirNLUn4ZLfu44aBxVdDZp4ioK7/Z9arrxZee
         FcRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322914; x=1796927714;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        b=EojsM/XrPgiIkvezP0Rc/RNjlHo/rzrhaBaNrUzRjaBrsjjJOIZ1GZgMPisud8Ty9C
         3P833mcylTpzboarkjFWCEwQJo97j0UOob4vdWt0HQM1Tfdwmco6SeNM9JH7Lr/56b9U
         dDOXb5LZT/K2irAEPGfNrQKPYbIARR/cL4f0BJ7VV4UPnOPC0cNhaQsty22IT34rZpWe
         SqdnB5uqQqR8skl3RQSoci+X7eaulJ5IM9mnwmDxoPuNaaEKemvY3hit/6sdkXSmSq+u
         7AuJiWh8y66HUZofyx0KLbEPe3VFNNgUj4lZ8DcuwZRQMopMrx7Egv8UusQPmdPPZ4ko
         430Q==
X-Forwarded-Encrypted: i=1; AL+hErEd8hyThctSt/C7Eh56JHyHGpqCFWFOz8XU2fmPRTGxCEz9SS1yv0BQ2x7wn8e2in9MYT8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8yb9Ku8vEXd4G/FwbjcGx/aSOONN6TohaXhXCzZo9QgGCpA9Q8
	CgJ8gMpPSxEMMiHb7pctghg7zXeeOWvnhEUCo2KkEqcvnWQXzjq6ZtfU/bz4tCSG7ib1NHhlWid
	0zj1/dEpEMEd+P7f89PZAWrnII3E4/zo=
X-Gm-Gg: AZFdTZcyVRHUUX0n0rwEBJFekmnHHDxH3iB/rSrqM0SlwYL4Dgl7sYDTYtms9HpzKJr
	NKuteKk0gGvHeRnzLHQGSNKjeBVDpHKCD3PObkOOiQ5WBftOG8ljE25PKGsgGGeS6JAOYsLwzkE
	PmPDcjOb+hqH1gqJ3DnF+vt++QHrvQ4JkuCsDbiXeiss7sP9lgGQNsvgkPGm1Tx3p2x1Bk6UOfS
	j7t4ApNnK1RBM1/JhVLnmDcK5V4fay51OyuNYWN3XyUa2G8JtuUvWbK3dkAv6b4u0A+tZIRc21P
	BEByiSUXZ1qij4OkJZBl19rWaDRxn8zzhP7hxG7qMonxmBuRK8W8pVY4SkJTMmoKVaUK4tvQbbs
	/11JDjfIqZ7w+oFMYvI68CnwjyYDVWQZzwRMZe52DyDAg7dXWSlClnqYGKrLMuzbv6+g+VKtQnK
	z+K4vO4VIITGmBnPDqRBrYArGdsQ==
X-Received: by 2002:a05:6512:3f04:b0:5c1:a96d:911e with SMTP id
 2adb3069b0e04-5c37988e932mr784130e87.5.1796322914022; Thu, 03 Dec 2026
 10:35:14 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261119134041.16611-1-festevam@gmail.com> <20261121231726.71aa1aba@jic23-hlaptop>
 <CAOMZO5Dp6KYkd6=hsK366x_83ji9tdumq9k5tWXJGvW0EeRpDg@mail.gmail.com> <20261129005010.6379977d@jic23-hlaptop>
In-Reply-To: <20261129005010.6379977d@jic23-hlaptop>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 3 Dec 2026 15:35:00 -0300
X-Gm-Features: Aa3M54qV4dbWWHugSoHGlnql49uy19Y8K8ix-0R2q97zouy9puTPj1fF76xlJ4A
Message-ID: <CAOMZO5BZqPFPStRwC2TpnjKjoj1s-svhr0Uaxh7hh2RiEWGTJQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/4] dt-bindings: mfd: mxs-lradc: Fix interrupt order
To: Jonathan Cameron <jic23@kernel.org>
Cc: lee@kernel.org, maz@kernel.org, andy@kernel.org, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, mfd@lists.linux.dev, linux-iio@vger.kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, crofts@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jonathan,

On Sat, Nov 28, 2026 at 9:50=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:

> I'm assuming there will be a v6 given other feedback.

I sent v6 with only the two mfd patches (3/4 and 4/4 on v5).

Patch 3/4 failed to apply against the latest codebase, so I rebased it
against linux-next, and now it applies successfully.
