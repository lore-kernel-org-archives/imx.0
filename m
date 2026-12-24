Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126485;
	b=fcIiVnJh3okZkdDwWUdIe0ch+w5aENhl21uhhO6bjcraumlVOC74tRhVQjESqJ+DUDkG
	 KeotorIW17DLFxVnu/dgVxVE/FeZu/V8jXc6fnPX4pLYLrYvY4jp9kwnwVmGm6lXyL4Z8
	 cvBkS4FQaAxE/GMt25pF894zdmJkUMGomiUwJURjb8VjwWWA1HWm5CWKPx/VLGjfF/Pjl
	 VZ7NLb+UlFxiAA2wmD4/+rL1IA1zuALufvGOaJ3B769Q2AkiRF+seA5KMLwAU0/Lg0AMB
	 67AFYy0Q4R8P+qyTSvxQTiCPL6fIZvne74xQB1sVIYNZZWkusfnQnbnc43SjX2wqRCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
	b=dgM5ZG3C45Em2Sem7scaXaZHhNNGA7s5E6KPmUdXfiHfRGF0ZDHeRUEu0h5FOSn6PE98
	 62rfz7yV862XA4C2fX/jfHW7eYaMWZw/V9m5RCjhPE1R7sn4EYastIO1vcc4xfIwiPiXo
	 OVHiJBqOWDAmyzvYbgLWfdYG0rWzrOvWcBZq9eiwM6lWQL7nM0gOh2KCgR2raQJ1HLVr9
	 1fhuTv524qHERYpKhQnlod7Cos6K9URlOvwhcfcuMsIVLFM/SDMG0iqJY9a9CMen8JvC2
	 J0I57VvoGICveofTsuPQ85yu+/Gdi4Vz2enVrP+1QAQUiewxGGcKaVtqgLYzaJpF7Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+KKeO7O;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBEB606A686
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 15:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBEB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+KKeO7O
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso2598861f8f.1
        for <imx@lists.linux.dev>; Thu, 24 Dec 2026 07:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126483; x=1798731283; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
        b=E+KKeO7Oz9XpPiHXD3m9VnEUBBWeOdXib53OSnjPX9Ug54ZRXi2Qh03bTKzPn43VJa
         xp48cnUgxGWwidtLB7piCdmXzrfp83Pn8uVRgH6Q9l6wCTm4AXI7wzvKvRhb9FvfCGzy
         zS3M+ia8rRaPyxoPZhJ4tD4K/PKhg9C9ShuRN7ktMy0hu9wUpLnuI87fQjTRqx2sHniz
         qiRuCxG3rpanMnMRijhk02L8Hw4Nlencmy+9G65bQaH7cWddhfc0L2dkA9CDs5X6aU6O
         LNcJlkxQZA54vhtDLyO05ynf31McOfAs0xiailWrDyrPAfmjjn+Rh3FpATF63TSPFx2y
         nCmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126483; x=1798731283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
        b=zNktA2PZzNgZ43bAwk++TJ1xb8SQ8NpsV0ZQqx/Z3qY83TgtvBvAOwRp4tWQ1UqFk/
         fuyEeK8skGXWwTMKsm6snTjdVNj9n8W3UHx2mp/JvCJ1+yUBKKVzzFLnCkyBxP7ka38H
         0T0ifPK+T7RwLQgwUBS1uhS8Rq9k2JOLgF6i1Eoy4+Jq8LJ6pxMqTyYG/OIWnqas6DCa
         BH6dvH+bb8SfYxFXdvhdI6z++HivqPzZMVw1Taf2prZgw96KsiRMC8RTdkmuByDclw9m
         ieGe4m/Cz3OdqHUopfHlIYAtVgzCx8DVXlhmY5dRNtE2BNh6O6FtWMI+RdCRh2WLJMTv
         6kBg==
X-Forwarded-Encrypted: i=1; AL+hErHeNcjHnkW7fYS0QE+Wg8q/QC5cHPhxdnoNbWc00xjXTM7cpKU2kn4bszNNjJCW6I5ZtKI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHdDgOwRKBM97uiLdZBR08nfkiGBsdzryiNY+BDhwJ6aT+VnuD4
	B7HCbYSOE/Lix/a6iuHvH7Yue3d5U29ct3c6LtiTCT77FM7qamwrZsqc
X-Gm-Gg: AZFdTZe8MM4TFAIuie2b+iVRV/OEeMu2gp4FWq4/BUHugqLOGCr8mBOpJAOexNnxGOL
	R6ue/GDZ7otrJ8A5jzFHqlBUqDubvsMe391v6Mn1cU2zNJQYMS3zf8PiYW0Voi6qhOmWZhw01Te
	TYapaRHk5BC0/vrFDsAqUHZiWHrHvWLrH3bf9/h2ifJyLU9DRnLyI/d9OmcGTEGH5BU23VpjidP
	8e77Fh/foJJmUYgYyv7Cq0jeQdDpvJmrlmch/a5ToKNBlgC1ocauVekITb/8Uqky7Lo4ZLN9hRK
	Qc/Xx+MADO0ccMhg299cB1B7uM9YUAGiP0168Q3bnJwL+fp6YxPstqfhAamVb5RbWeSYjZKVQUp
	8n2/iMI03lP4Q3On19yI8m/Ac0BC1mGAqt0gjBgUFfl/q4mz7qd4xAah9iip+vjcSCQ/3lgpzMe
	MnBOKuEyvUa9sDOOlqWCSXmWu1uADFlhSa4UbHXFRvfHSv3SPT9SKVXsM590HKhLVTBT5ajClT5
	1IKZ+ybMl5kv6irHOHAQ312do986s/DWGeh/AV0igwf17ph43MYSGA1hhin+Cg74a4qCkNwJ9Ty
	0adRYChRJeaQCSPtIh+Z1LWQGvskkM/8mfMag0z33AHrvFlTY0t37IeX
X-Received: by 2002:a5d:588d:0:b0:4ef:d915:b534 with SMTP id ffacd0b85a97d-4f00deeef8cmr17334067f8f.34.1798126483314;
        Thu, 24 Dec 2026 07:34:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:42 -0800 (PST)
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
Subject: Re: [PATCH v5 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Thu, 24 Dec 2026 16:34:38 +0100
Message-ID: <20261224153438.320788-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <aysH9KUSoq7pmCxs@zenone.zhora.eu>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <aysH9KUSoq7pmCxs@zenone.zhora.eu>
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

> Sashiko's review's still make some sense to me, can you please
> check them out or at least reply back?

They are right. I replied to both, v6 follows.

Mehmet
