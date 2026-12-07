Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640909;
	b=RP5jJv/3vfddBe11eOqJVqaZ0JqGKS5HBdXWhfkRZjmFnjfv2h4Rau+IhtDp2/WZee05
	 g34yE0fshvgZwCUQzUXV0DHPXMNpOYrp5RMmUyn2820tlSqfsK0LfePKY7rFf3TFlYH/p
	 SoVGyEUQFTygers/NHzPqrndlNYeDgQFqa46XqDmamttY1Y+tkQVYJESUB7WvqsEmueYZ
	 HjQn8vHH3kysm9vV6cxpwrYqif4z3SJa3plqbi3y7lr5N7p/mcwA6uE6x0CJ+TCwV70pT
	 +uXwl1q7XArny7xdG6JPUhk/DM0kQVQT7MOC2jCh6PZfqKUV/lNrVKisNf5BsaOIWcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=93l/p79YU3XfBywse6hOP36NJk2yVQswYwdG1AVaBUk=;
	b=wjD212vNQBoQN/JiEXmABmNEmH3xneT5ys4uK5IOLyot/Il7dUbAl9SXBQIkE22sT1F3
	 AIqimXk8RhL64V1cx2Y+vf8peOTSDH3eRjj3EYwNnus8TXdcKlFj8KA6k/zCr7ifgOz3M
	 FJSz1W5zG1uFnuovxgA9WEYD87n4cU7jVSkmW7/ery0BX1eVYf5LoufwSfY/QzjGWl/kP
	 Zou5B7/HKJYtYYvvR/OF2PZvBKeTlBbR961Dsqw2SaoLq0o6UATo1QAicwldmCH7XfaSl
	 FHVLb7DEpDGhElON0ZcXmWnXwzltv5i7q3wknB41+wQyJfcq1GUBcevYKvU+EC+tRug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sizJXvJW;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE998606A322
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 10:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE998606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sizJXvJW
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so931137b3a.0
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 02:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796640908; x=1797245708; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=93l/p79YU3XfBywse6hOP36NJk2yVQswYwdG1AVaBUk=;
        b=sizJXvJW4LlSi5KnlF1VrN4Ience1GSO+jkZZkBtyagsxppnxiTmyponMnjoh+6W/k
         LZ4bTXqrhrBf6D4cBjvmhBxFG7d+yUSckMZbQ1h7KtrcV/hJEVGpO4IIgF8PmH7Ho5CA
         xM9Irkru7PUtpOSYp0ifpGGOCbssLlkmDwAqM95vJx03pw9RzW7mXvsRD4xY7szxMWGR
         9HbBbOp0YmO/vkTJduKzU3jfX0nsfvvpXJDibE8gUHRKAtyO+q4FCjgVJMX8j4iyigrB
         wIcPzCFBq/fzo+SLGc7e8xMTYkj2rbrUDoRZQqYFS/kz7Jv8KLBNPPkVWajT9LKV9snw
         lcZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640908; x=1797245708;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=93l/p79YU3XfBywse6hOP36NJk2yVQswYwdG1AVaBUk=;
        b=HcnJpPH4tRYB1FGC85GyFVW2GZ4PFth+rqewrmRJI2ad3+6qNj97YD4UVD+tOncWei
         JJgAJ7kj/hI0FnKQwEk0fLG1FwSl/6d57kQ5AOx78kNM9i2suxWxN4jPAfBHHgpNcbOE
         CmUxaQfrNR9DSHP3FNUkalW793dXoquG3+zL9rZrTYLIPpbEjquu5FBe6yaXLevN76Bu
         UBFWuRSRzK3HAA+CvVL3wTfz1zyAwE/bOrCTh6oEAD2FpC/M27KmAugztTHYzcw1qh3k
         66r4OkLfOrJ5bhtmCEqXryJVfS7x+q8PyJ2/Y8gG0tBU++G8Q5F4VgkqNlAeUjDAwhl7
         uwHw==
X-Forwarded-Encrypted: i=1; AL+hErG32GHwV3EuS7MDDwJoTlqW874Cij2JexiNZ9EhChiP07lpipOeHfqo28KOmdoQmTAZfi8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGsf1FRy68WPfaK8WoAqOLHeAYx5TE9qZpZIADMAi55pW4munT2
	2GOqHO+zm1CY9Ydk58TqKGuiBmAOSzTZNUKsbPND7YoCDQYxcyaTOfMi
X-Gm-Gg: AZFdTZc1nocEfgV7ohAyQ79oSq6KMsA12XucTnPPeULU75JfcRM8zD3cbHYIcItw9Cp
	fLLK+7rLOqCQj22lM66UKATrAuO2fSlLhzRduBsz8kjNuDLJ753BmDYIru9uGqGnCHHK2cG5DZv
	Uq0hAwF4nlceAKM5+aFCPCgVnHCsuhD1f5p6UQPN1qzRLxRMsW4OD+w9IUjxFP3uugweBRnW0sD
	z/airaz4XLxtaMA00wF/mKOKBe1uUfS/wLa0sx+9VgGeKnP3uty0jqIEbMsYNFWn1XMsFuHvkkk
	K0nyLFUfOZAYB6cjEqNo6w8E6Ui5Ik6UjhnKzDZcRgOknSvKy3ZRzp4bP4ZmgRbbNpHnjWa3l6M
	ie25xV+1ZDecwtkNIDoqnmD7Sakqa1b7VowYllozBGRKCF4JJjubfkSD78IqigayM4n8KHbFMjE
	vahPv300JVwSqykzQbIt2q9FsfggPdgUfLkuxnDn9iG00S0wBCO4NOsFwerN3GSRSZ+BU9laQyB
	HMaBURqknLFhnRyj66koq9mhdG9sc3ufPVLqiG9hwOL815TOIot5hLwRlixOMLWKwTzvey4fCoI
	nhgwjhMMzG2BBzP7bVRh/vLcTF0G+UFqrjxKc4VQNap57cBjau8f5CNsIle91vXLxzpZ3bTDgBh
	9ZhrDElZdVRc9Tng0QzCS4vLf
X-Received: by 2002:a17:90b:380a:b0:3b5:aa21:c5d2 with SMTP id 98e67ed59e1d1-3b5e0672663mr9883546a91.54.1796640907885;
        Mon, 07 Dec 2026 02:55:07 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm16292869a91.14.2026.12.07.02.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:55:07 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Wei Fang <wei.fang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] net: fec: ptp: guard disabled PTP clock and
 preserve PEROUT reload_period
Date: Mon, 07 Dec 2026 18:55:01 +0800
Message-ID: <179664090134.2827242.12739381858639574713@gmail.com>
In-Reply-To: <179662729618.3307.14659914233958299434@kernel.org>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
 <179662729618.3307.14659914233958299434@kernel.org>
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

Hi,

The issues were identified through source-code inspection with AI-assisted
analysis, rather than through a production report or syzbot.

I subsequently verified the problematic behavior in QEMU using the FEC PTP
code with simulated MMIO registers and /dev/ptp0 ioctls. No physical i.MX
FEC hardware was available.

I have also included this discovery information in the prepared v2 cover
letter and commit messages.

Thanks,
Yaohan

