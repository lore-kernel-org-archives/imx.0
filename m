Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508510;
	b=gzfD44R1oSj8odfgXhYCjOWvG5xZJmvwLuMwrtgNHRO0eLKM6RA7tJS24wNaZm/lwYdF
	 wBNm0m6crZ898hFvwcT+h58VN94hCh6Z6Loy/rhxWmqe27pDtckEqfqRKUVSiYfxAjkL/
	 tRaQkrCUkupJUV8JdLbNJ8hGJ3hWJzkPu9WG66CCgMsXRbEkiDb7le+52y1rCBvC5Z3OC
	 BxwazptppEZ7vtz5PRi4eiAP971UuInLVLkNQXf+T0AkVQO6q3Fm+OlsGQY1JLr6r4dPp
	 QXOzIbqm6xloDWEKWle/uZAPS7CIgUFuem+AX4cdm0Vz2pck1kamPXa8U4JeTCb+MxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508510;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=tZ8AoxSGhpchYWz/2PYYrJ6NyWQh9W4+dBSqa/fnTDs=;
	b=US2Y4e2pkV+o2NGviiZfEAV1/CYOq1nFECWF+1Yn5ALrtu/0FrmqSmPGpX3ZtCGxjW9O
	 pVy0Fy0Pb3/mBJwikTzhbOipzlvZBZUBzNoKg9ZEMITnRc+72MNa3nf1lreU118+oes5D
	 Utw5i7SbX2eue8WLaH7E3+VI12+4AG1RxFnNzW+AcbUYesDb2syVOLOy6CVrkVM+V6ZAf
	 naczvD4+FySoNDWFlUNWjt0PsD7I+Nk6y/gK/aFj7MSWiluZ+TiKnFa8wb5I6SVaThjTg
	 WXUVp7jX163Fj7gMw0EHoX2SU6mpg5xQRvONV+bnBMRak7938ZmvWCQN2eMH/4fuigQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I3up0WK+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5282A606A329
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 11:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5282A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I3up0WK+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797508509;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tZ8AoxSGhpchYWz/2PYYrJ6NyWQh9W4+dBSqa/fnTDs=;
	b=I3up0WK+cX5dn/RQBw1HCWNdFzMfnehC7X8771cIqnAiCR0JnkqySEvD8spoIfzMuhQHap
	EwG7UcxjDYJiH8/w28Rj2004P19R+0Vt1mMknOFMV+u7RxTTVT+1VOfpMSBr8HHPnrD9FY
	d1Ay0kb6nppS31dtj4UkHo6zLGHi6BI=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-494-3ZBSPLfVO8GvSIXNShIRcQ-1; Thu, 17 Dec 2026 11:55:07 +0000
X-MC-Unique: 3ZBSPLfVO8GvSIXNShIRcQ-1
X-Mimecast-MFC-AGG-ID: 3ZBSPLfVO8GvSIXNShIRcQ_1797508506
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a589b28bddso343667f8f.0
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 03:55:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508506; x=1798113306;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZ8AoxSGhpchYWz/2PYYrJ6NyWQh9W4+dBSqa/fnTDs=;
        b=JteSMm+WHMcPXWzfGyLBZTSf2l5JKcKS78ZhvaCR5CA2XJhZX5ZadcN2iePN/wmOBq
         lWdh1Ig/FvOlNp5X9wyQWU3s90/uSgWtIZvBatqCgNBcoa7c1ch7dAuQPj26NaVV742i
         /psjBcxh96qkY9uqxKOqj4hYUrGrpa+hca6zmx/31BEB2lW5kUDBGPxK7WJAcqbprKg9
         RltSwmM+lueApWZBmOdmKjKwR4WedZ7UuvmERhuYGywBfMjHjY1IVVpIEtie2jkwKGca
         IKAScB6mfFGPy0zCIqV07jTEYQA7wEz5+EpBtxheFzjMCH5G03npO3ddBIWIb0LLlBto
         vv+w==
X-Gm-Message-State: AB4q+uHi49F8nfeRam7ipdOjlt5sfRHRKly2Nd9YZFzYnNEWbsH2emQn
	p2vU+n8EV5hcki3qWQrIuGk81/KNspWTWt2tWd9n2XguL1/pqIiqleLur6HKtqzt4Y7IIKJO6ZI
	BCAWyyycurG5/dGQMY94LJ3XZerimA40Kr97wkhymxS8qseH1CG9vdA==
X-Gm-Gg: AZFdTZfNqN/Dwq++XAQ5Km7E2nNy5tHovZ0v4eRjnDF/FtbbPLwPaiacthqhPKx2QQm
	rz1ahdm5x843ekciqI5fppbok3ZrF4IqiPA5yxiSHx/cexluBmg2ijguvktbglOGeu9EGe6bxX3
	gcM5vp1qvH7bpve6edTjknI+qBxRJIgW0LNWs9CrDJfnDUitdsRF/eiTDqKbUDVvcsK6Nc52bb/
	uikUx5+2OIkhk1dp4uZ5JlenuIDFpBRd1JhCECVVEj/Exu2z8Fow/U7sBdZ+MldFF4p5bKFXzba
	r6RyRnh2iLgDOsiE7yJPmqFCiAA4iuyqOokro6ddKCo1Q2XM4M8gSiBjM+aXbdcoFs+TxlRZBsO
	VkbL8YbP9D6bRPwh561ib+qxyldUWuepWtJRj9PwfpwL9tIZqYdDIxCUV7LLoP1lnLHuCi19sK8
	OIP5J14eV0/LhN/ARdM+IM8xk9+dtaJsFUL5Tjn05VyZCnAVS2V2ZUHEw=
X-Received: by 2002:a5d:5c89:0:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4ec1f2a116cmr2744028f8f.37.1797508505949;
        Thu, 17 Dec 2026 03:55:05 -0800 (PST)
X-Received: by 2002:a5d:5c89:0:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4ec1f2a116cmr2743963f8f.37.1797508505322;
        Thu, 17 Dec 2026 03:55:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm11578021f8f.43.2026.12.17.03.55.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:55:04 -0800 (PST)
Message-ID: <a306cde5-ef77-45ae-90d2-cfbf9deb9365@redhat.com>
Date: Thu, 17 Dec 2026 12:55:03 +0100
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: dsa: netc: Hide multicast entries from FDB dump
To: Alex Guo <alexguo1023@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 Clark Wang <xiaoning.wang@nxp.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179707892888.2591688.1855358136182186576@gmail.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179707892888.2591688.1855358136182186576@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: D3boo6iMuUanQijpQTV6cgVjRRoCnyrkrO97YsDQLHA_1797508506
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 13:35, Alex Guo wrote:
> The NETC switch keeps FDB and MDB entries in the same hardware FDB
> table: netc_port_mdb_add() simply calls netc_port_fdb_add().
> netc_port_fdb_dump() walks the table for the port and reports every
> entry it finds to the DSA dump callback, so groups added with "bridge
> mdb add" (or by snooping) show up in "bridge fdb show" as static FDB
> entries of the port.
> 
> Skip multicast addresses in the dump, as done for sja1105 and in commit
> d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").
> The skipped entries still count against the loop limit.
> 
> Fixes: 46d6407692c8 ("net: dsa: netc: add FDB, STP, MTU, port setup and host flooding support")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
@nxp: could you please TAL here?

In any case this looks like net-next material as this point of the cycle.

/P
