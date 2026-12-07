Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644180;
	b=yWToL8ddUE5wicl+8siQ2WiV1o9BOvqaSsz+kMuby3FZM2IByzwkAismX5cmFKZMGS5o
	 bk2EXbfhXuhOvFYrZuZ6+uYsUt+n4hiPKXAuapihoJ7vknp9zJqckUddrjXn5NMCiW4nn
	 NLSOnPrvUVmneovR1q4FmWK9JbhXFG83TG3Ma/VgJ8auOO62wvdxBmhs6Hg0WThT7mtBO
	 vX+cWZfdieCz1l3PiiGfGbYG2b5APuSY6nd+Qphx2XFkzrLexxaTOvDMmXORNBnQwKoSt
	 20phcpFyYUSL/EGfiyLTDHBeamAneSH09dvE1Q+F8CENG97p3vlJ8TVm/rWWYAhqpsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=RU3sUy5Ouz1oYVCFjSMPK7gp816zJEJfMrYG0DVRf+A=;
	b=b904zybGuRA/6jB3Gi+3X7rFufJYLjp2U/DqvgI0tI1+2tOu+FzELjFTA23AW/yyd8RR
	 NPoGxscW3PoXHWuAKbSdLQFDM8orIpcFHI7je5QYVAbSs6rDutzxEXM4D5M2dr1hQjYo+
	 YYhdQaXnHoN2y3SneDNsBD+Trxu8dM3XqpGJEVHgNzRmu/Udq4z+pOsmOceYZhv0RBZrV
	 TxQ92wqzBB2UDPNeDTizADgWe2ZIyx6ClRmSuZLEjFrn0OBikQCka77Dp/M+d9k0QLrS3
	 NTNW/Knfqiyi+1kMUF/LWBtcYsU+ASAQLjCCL1v4KO3bASIvwnigV7Fn3Hwe5StgwGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaOVsLzo;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39658606A31F
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 11:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39658606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaOVsLzo
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2e9ae391a05so20804915ad.1
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 03:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644179; x=1797248979; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RU3sUy5Ouz1oYVCFjSMPK7gp816zJEJfMrYG0DVRf+A=;
        b=gaOVsLzoLgxJO4xAlnlnBr0hJaV07RgaKvw230a+G8ihTJYCiSePYw5tbvU6TQqvdS
         s96w7Jqd1DepZ/IRA6Y2DwKt60XBaYJGzse6ZWL/rUmG5ao8SFiElPNV2tz274Yo+ouz
         alOY/Lr3qYPXYW9A4JXMOC0q1YKNulGrRMeTJ/ykRkJhsTwuyIjNBeHYHk9hSfvkaA6U
         vQ05jfjJSF5rOM2KelL4VmIRVW4nM4cwiA2YmdSepSZ4g94p7rkO6jkYH9TF+/TZFgGI
         tdVPbdHUzJ4Fr/3L8sYHKztGC2BOE7o33tVrjaNCM46LP8BtgdBVOH7A8XaOwtG9RAhR
         HRuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644179; x=1797248979;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RU3sUy5Ouz1oYVCFjSMPK7gp816zJEJfMrYG0DVRf+A=;
        b=koL/Rb2/bKPUSOmfQdb8ArHCkDu05KsTlUHkyfcHee8049FTqlQ66emirOf4eU6tA6
         UPdXErKmu4ZDEq0tK97q7V1KMv+cCoeStxF2MsiHIJBKhKC6DluCbNByxOxtVqhJLJ1f
         mgpmXVV3MPUHLbUY245UOMSFUgJjw9jv8di5f4ChY1MK2veZqzl5SI7aGYFAhEVpR2Fb
         KbkOzJcotarix4Byf3sYffDtG0mQq5fh6OHdFqvKoBcAGkCcgDJxJaRXMJU8XTIj3tW2
         ePKp1f8Yt9//deMAqMNWqSHyzp8NTtghXlhPJ2XMK1ImM9Fs/UBASoUl6x3ioKyC2Vsu
         /dPQ==
X-Forwarded-Encrypted: i=1; AL+hErEV2ioRfYFdja5Txe/+Ob4tSu2wHHohaopwj8NinKSh0WZ8RfXlbSmOcOS3CEjGqvCdqys=@lists.linux.dev
X-Gm-Message-State: AB4q+uFWgJbo1uj/Y/+vFngy+1qlXwlpXUrCeU+0IIDS98M1CDF3bLlO
	cP2ue8EHPA67vyAF/A6nhQMzi0dsAbDmVXelLjeI9iCj+cZSVPLVnMx3
X-Gm-Gg: AZFdTZfuq9X8Ebb3QTk0kUextJQB3u86s6H5ETV0/E6bXwHEo4coDeCbJ58fD6dsgAY
	Y7Os5aw1VVr0F7DichegAyDFAFrria1uYn5MplwaMWGCk0EYlPN79klucjla4R7eMs7lTUYWjB4
	zkY3+iQJY5dSHK+zgPQeGMs57oY8O759PTFn+3SdKCEEKPly++QIaiYyOn62fi1DAae7ZZsoSgD
	4333v6NUzjIhxmhuTvVlRfAYyHdzc7yYFWywjrAA4EXRo1ZPbuaCl2QmNT/j+iPjf0hYzkFDbM8
	ds5iV91KwmwFCGjHY20TVEY2Lv5n857w1YH2zJXclI28e+mZfDMLEeeScTm3Ty/2bkxziAabxOK
	HFwbcFpMrVpM2hr1CA/IYt5yH6DNvjakVf3oGuKOTGeBolFhUd2gROXyZmUU+MTmdtTbPOEIYVa
	XOKAGd45rQ5ooR/Wu64o4cg3BBWNoA9c8/UvZmnYFMPFLefSErE9YWbK3eqWuoEjOZHh9DyyE1P
	PT5Tko5XWveqrHLtm4kNiadUTepUrPx30RH/3U+80oEqp5YITO26heqBHUqEy1DnM3UQlls8DwB
	vruDVpawT6IhCETGcDq6Uf1QRGSVwsIIXz5KkW1RTw9vphLrxPA+i/4Xl2wU/GdDY4uyRZldtYv
	OyNJcPCjrrUQEwKgOVrMY5PIQXw==
X-Received: by 2002:a17:903:1246:b0:2ef:f2e0:db0 with SMTP id d9443c01a7336-2f1ba24f2a4mr73292045ad.10.1796644179281;
        Mon, 07 Dec 2026 03:49:39 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f92b3sm49880335ad.21.2026.12.07.03.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:38 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/2] net: fec: ptp: guard PPS enable and adjfine when
 PTP clock is disabled
Date: Mon, 07 Dec 2026 19:49:32 +0800
Message-ID: <179664417251.2893787.1132038851093112975@gmail.com>
In-Reply-To: =?utf-8?q?=3CAS4PR04MB9338FA575C86EB22B071D85588572=40AS4PR04MB?=
 =?utf-8?q?9338=2Eeurprd04=2Eprod=2Eoutlook=2Ecom=3E?=
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
 <20261207070110.2593457-2-shunsheng1218@gmail.com> =?utf-8?q?=3CAS4PR04MB93?=
 =?utf-8?q?38FA575C86EB22B071D85588572=40AS4PR04MB9338=2Eeurprd04=2Eprod=2Eo?=
 =?utf-8?q?utlook=2Ecom=3E?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Wei,

Thank you for the review and for pointing out the additional clock-gated
accesses in fec_pps_interrupt() and fec_ptp_pps_perout().

I've sent v2 using tmreg_lock to synchronize the PTP clock state, while
keeping the sleeping clock operations outside the spinlock. It also
guards the PEROUT disable path and prevents it from clearing the shared
channel while PPS is active.

The revised series is available here:

https://lore.kernel.org/all/20261207114906.2893788-1-shunsheng1218@gmail.com/

Thanks,
Yaohan

