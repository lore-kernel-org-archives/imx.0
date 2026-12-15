Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347847;
	b=1CvSqqhceS7j8BTSgWzmLniXfkC1L8m9tjHmUywgXQbexckVo7jHJA0Nc+osKEOL4FuJ
	 vFyUq7k5wWs02c7v57OKGN5l14JXhaTlCyn2HbrFQ8xUqvIq2IApsqS+/ivzIzBMxDxop
	 HKZ4uBDqXCSx07GcJXz6D2ZmMtaJmSW7fNHijycDREx6ArQFVEXxkYV2wUf+crhGQSkOW
	 pTzhr4uiuVatTE6rvTnxiSogl8OnUNfXs+JBJJIz8lXq2m+OGPv+EMszwrCr7An7CiCLi
	 EiALGlmc6BAp64nGF9vfjeOl/AEPLzXbvZOxps4DTRAXbgZDZvlQskH+FYX3gRF3byw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
	b=B/icbKh70Dcn4UDl3VNZjJZu/T0FQxhPRQEqFU4TSCz1BOF++8gs9bRWOw6y2fNho08r
	 C5mZtH5AUhO4IJPLInZlF6vlocvBKN+q3ezU0ZWRbZh2sER5+4ZlNMk9FJIo3jv/laRM/
	 PB1Ri4/Ygq72P+n2yfQNKRww8MfZRIPpm+fBgeyZl2p+gCbS9Gryb8rGjASV4zU5gNy7g
	 oyPFLhQq+Tis3KZuPXMGYhjRVmU2FFlCzBmWcGugwP2URyT/xjWxTy+z5PFDw1ehDK0IA
	 x+kJU+ZEo+SE0GhDvUdzAJNDXJZnwxZib7bmdZ6TkMYqjdrmbO31e+Tu0zVK78Zdqdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=up39yP1a;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C937606A321
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 15:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C937606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=up39yP1a
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso8286565e9.1
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 07:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347846; x=1797952646; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
        b=up39yP1a97zZ7Kl2QDhrROzQlnEmg1420dveUGZhFu4vad40aWiUxLclla+oDV627q
         yu3jCcgQgJjFes93EMI1n+JvJf75Y5eFh6arbUNzyInIWlTyXqXr1tslKuvur6gV8Jzl
         +Xnezz0i0yZgfwbh16LGg6H2tKDWQP9Z2mdNfls5BrxabPhjHCaotwzaP+CbluCFJsjI
         W16X66ovHusXBwUoKB2sAfF11BQBFEjk4eIUtLTaZ6pcGBgkx4w2+qTC9JMAeHPyWgbe
         aEaiW0oF0071H0GKk9z2kBd6HOyW+j5XH0N6KuJwMXynONKb23SnUo3u3rNJxjkEB7jJ
         0vLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347846; x=1797952646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
        b=UPeyXZ104CQxsBRZx0up21WfnFKWeJ8Bknw/rosWq7zef3Omu5zAHBl2Y7VCPxdC6t
         kGzQz8iI+vbjrhYGwvcxD4BtI+HXDNaRaJIp1nn9nzGMFM6jcuQB+ioVP40uWkRsRkM9
         bSCFATrExRI3ZKJ/1y57CGtupFoG8J29jBshVAcb7cBF20hA6k8N14g5ebL0DAoGQprv
         iMrWDtslllAaNi91UkCz91uZJBBWXRe3C5UAFiax18h4T9CrdvpX76HyaHuFUkRJC+RI
         s9ztRwFhGOo1Z+YoPnYdFhpDRdPTU+QEguVLgUGQpGdQKfDYZ47zskxie2qwKjOQ/ysp
         67Xw==
X-Forwarded-Encrypted: i=1; AL+hErGuFWvnhGqztGE3qPu6iAOFvTR/ID469X8pXv3p/Fly0Vcp5R2AtVjZX1PaI6WBOb9Vnvw=@lists.linux.dev
X-Gm-Message-State: AB4q+uFS8GZKbJnNztU3/sUfjnV+wXIgLp/49bCo/mYgMxCCxw+i+lU0
	ZE3elyacbIfTtspw8/jCmiU8qbkUBj/EJj2Rc+8GVbQHHbz9XamRP8Mx
X-Gm-Gg: AZFdTZdRRyMwOS3jrQHPAxVYtzaDOeUHMpsYSSLv2put3V35b2Goywz3/BQtwntcadL
	b73nyOW5G/NJcAOpv8ergaQkLCjiH0EYsuIQSi9jmOtuX51AeHd73yVj8MPb4wEFcuFSdgNhfVf
	bAEHUjLUOzZi5GMqCNAvcyN4XWkBRs36IUwQ6EM3R9v0+PnwxEatyigfF+Co/5n2Qfu9cuM/BM/
	RXwnG/HDC4sXDgXAXJaByHGU96LPtwdZO6Qei29++yDRXSkJ5daRLhslxQiEGW/lx1Dlr0gaQuO
	OEupty4LbQkGV7Dpk2ed/ocksOJideCMJ9m2INp6/VvaaiRVi7P0FQwDS5nry7kHhpVwQhBuH2O
	KbnJCDDFTGW83BstV6P9SbP3UuLviSXt2HJfTGM5fMWuo+64BSHfyVqxh79myjzlYSFnpPP2Pth
	BbiQ3qVpdQrMCnQ5Q3BjDycxXnfDOxRZzypMfyqhCwgQPMvtXylxk7pWTRlGx0q2RBhAUE5ELIK
	J9hqnZd/Y0RW7+GEbV/ASBju+bNhs1RQ6aEJc7f2hp6HmPu4kCGx3K2nFtQuTQAyX2HUgp0OsZY
	I1bT+njjLDasPg4UhzzBOhKOZWEsMMItJYy6XTvYt+U/bfZ8tFiaB5P1
X-Received: by 2002:a05:600c:3e17:b0:4bc:316f:8cb4 with SMTP id 5b1f17b1804b1-4bd8c4fbc79mr44673645e9.30.1797347845637;
        Tue, 15 Dec 2026 07:17:25 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm4624770f8f.10.2026.12.15.07.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:17:25 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v4 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue, 15 Dec 2026 16:17:23 +0100
Message-ID: <20261215151724.2641702-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <ayCKnCdU0C2ftGDB@zenone.zhora.eu>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com> <ayCKnCdU0C2ftGDB@zenone.zhora.eu>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andi,

> Sashiko's review here looks legit. Can you please check it?

Yes, it is. v5 of this patch will make i2c_imx_stop() wait for a
pending interrupt with synchronize_irq().

Mehmet
