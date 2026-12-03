Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354653;
	b=UG/16SpIQS5px/bmwHbGeBiOhS88+RXaIeJ/ib95fWAWe04kCWwEXfYIHqG3B1JoUfgD
	 fFDeXtvbRQN7Jp9BCZ9hm86V6rzFGiUrsW+pVq794cuA1YRKoTxokPMm/p6Ii2/4AmN/D
	 cy0hBzrhxR3rvissa+rSmxNZj6FdjKxnHjIxbi/+OGwGAxKOb5pLIwZX8pJ09MiY0b2kS
	 9XDGadvTBevGaRrU+ih9YtasQxohFq2d5fMp7IcS1C3ZIoD9mW+LA7QZsrknMVywIWdj9
	 DY67JUFByxEARTHqOHn0OV+HNqaVfMJNJpAETLwSKjgDlbkP5nP3aBorUkk6ixCVVqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354653;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nupf5llkfVMcMLfCxwXprnLzSTRLVRLDYHCRMB/I64Y=;
	b=eNCUeTyqCeMKtZAZ9qiKux2HWyGpi7qlhlOmZsPhygHIXfouqIDDxTbDYicRG/F4kqEL
	 0RrlfNfp6b4kA+EXu4iAyBWiW9en/pRW2JOSpllhCkzrCbqWxLBlJbB6y8/52DL1Fi8q1
	 7ONtjRcBDZfUfcMhC4xXF3B4awrO1rVX2nDAkooLIs5FvHK072jv5Zl1Ycear2epJ8gVf
	 MMS4I6EZw1+jb/eKhCsCV6vRsab5rm1f1qFHhyCD09pa9SleMFt68nLq3LrU9VCoaW263
	 BBYSUjrmUhUXB+7dH25P+xp1XHNC9wCa0ewf9FNjAzk/H983fjbcEgk0Od86mcZs7vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rB+KtRMV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A86C606A32D;
	Fri,  4 Dec 2026 03:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rB+KtRMV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C46111F0092C;
	Fri,  4 Dec 2026 03:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796354653;
	bh=nupf5llkfVMcMLfCxwXprnLzSTRLVRLDYHCRMB/I64Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=rB+KtRMV6pNI5TX+4Aeh5BTJxYuaw2AX0xNX3GrbqXetsoRcVnjLkr1R9rY5aTCf+
	 BQdGEylw9mBTiX7XTBuY3XcH6ozjG3GkU+tmHclsliDEXph3QmEIwNeSr+GGwZ3qbI
	 GGtHcL3dtXljPPohF9M6YswObXzaBKQ8t6wEBYg4=
Date: Thu, 3 Dec 2026 19:12:29 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, jun.li@nxp.com,
	heikki.krogerus@linux.intel.com
Subject: Re: [PATCH] usb: typec: pd: mark usb_power_delivery sysfs devices as
 PM not required
Message-ID: <2026120311-contented-eatable-009f@gregkh>
References: <20260914093923.1910484-1-xu.yang_2@oss.nxp.com>
 <t2d3kgswrf3btizsiid2mglzyl5i3ckhvmvu2vzsnerdovp3sa@dgtzw6ty5fbd>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <t2d3kgswrf3btizsiid2mglzyl5i3ckhvmvu2vzsnerdovp3sa@dgtzw6ty5fbd>

On Fri, Nov 06, 2026 at 11:04:48AM +0800, Xu Yang wrote:
> Hi Greg,
> 
> Can you pick this patch?
> It's reviewed and pending for a long time.

Sorry for the delay, am trying to dig out of the 2000+ pending patch
review queue for usb stuff right now...
