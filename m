Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264365;
	b=J0U4zJo6fglYtBn+7vWo/LZwBPaEeRePE0Slw1sSW+PhdB9vckePSWhLnr1q3GzSWJoc
	 NJogsKfX1r/3hibKvrQym1z4UlCjyepCxD49gcPZoS7Yfi4yEFifX7c+XlbDdpkEYljrm
	 u1syuqWeGu/F8w4DvYI5ztGz8l2VWqMQcW3VPUjl+A4EjJp7S0BzIe76wRZXaJuesxKCm
	 EQYsZNw7utstqd0txQvUDWrYqUQpI+6iVj/T10AQ2ck+glD5GqyFOGOyAlzk0eh+t5H1u
	 CKg75jk0zGY4tgSpQU5mBGKVPPjS6b6x4KAEGBfeqaiftv2bRBdVBPb37Azd1rVhZnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=x+uCB36VQfZkAN4k9139NgKeRivFqr+77+M/1XQRFjY=;
	b=WJbD4A/M4ptbNReU6IhUfoQrQh2hXo1xP4IxVcatGNyj5i7IjcdfH76dn2JZL3XacWEY
	 QCPh/bcRrvh+9KBNKfMs7jKoqjgv92y7jzjyuj/LZ2fTW4BPycSQPrOzIPI5Hvq1ZCSh3
	 O+pQP2P6SqMzdOGnUswE8fvOj78XO0qGsx8kqsoj9cWBPE/9d1nI5YgO74upg6GtkN4s6
	 3RDK3I4DNICv/togYGsDAtjt4g3aT46FOZcefSABR1hM2q2C3zNc4lLKWEnLXyuJPJVhz
	 +TAKPpjorTXVOiRIhkszL7kjiWYlTfS9Cv63FE8qngSt86Ms0Z581CSC3kCLLTvRTWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=G7xqf0EV;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB585606A336
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 16:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB585606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=G7xqf0EV
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2efddf749e5so929485ad.1
        for <imx@lists.linux.dev>; Mon, 14 Dec 2026 08:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797264364; x=1797869164; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x+uCB36VQfZkAN4k9139NgKeRivFqr+77+M/1XQRFjY=;
        b=G7xqf0EVYt/it9/BpMsHvdt8Le57erwunUHIo++4xKQUVCisUzMdrjfgso8ele9AcP
         bvl8H/wskSF9oaGLUAbk88i1VWKsYBg0OneT8vtxuS+7bwsBZuVZBMuirukKb9UTT+SK
         OnmqWqPFDEkIBmENRms+dEU46r6Hx9flcQFlcfRPUKpXHMFwMYLxnpYjYV2XdpJYxxIi
         /k/+6tFXABWpytrgl4iAZSNPuQ4TxNutMpOXaSFg6ySMo7fWneHO9PgOIopW8azYiYeN
         AA856xLSEgJgIrjkTI8UAyXMtiNc7jhkJY9rMsOO8pDmGzhfs4TqLFZ7oaVD9Dbxw/94
         fFtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264364; x=1797869164;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+uCB36VQfZkAN4k9139NgKeRivFqr+77+M/1XQRFjY=;
        b=mQLHdOwkWFuTMHuIltwcy+mfScnA7IzQ6864q0DstcKBYSLXXAOSpfVjZYn5FHlWeS
         NLxWg8PYw9YV8KnZnFKrOh752yvn5JfJCCJ2F4zPLWrxkY66kVgCB3FCs0ZsxFc/Ccpd
         G08TVsgyQLoSSeU87enFJ9aTkBDIfzbINyAzpQXloFMc5h6XlAyjYHAQXuzt41yvAdks
         l8mDsJvYqZxW44g3q1QNOtF79tELXYxHfZBStBVGnSuSmPrrOg58JOSIDmu1Bz8qd/GA
         Xn9rrjtMJk03u80zkIWQ1LQEKyrUY19x6sQGZZTujVfPRHCw7d96ZuOjpfKpfV7H3PUT
         gGhQ==
X-Forwarded-Encrypted: i=1; AL+hErHLvs4oqdhxI5rAnRAJaQrnKUoYikn4dC2YakAfROPmS9rrpZ7AI1qiQRF1198zpCYyw5s=@lists.linux.dev
X-Gm-Message-State: AB4q+uHAQlnxm4OIhEG4miLxkiD5MRkFW0RrjmfuG4r05OyTKp9kVywb
	bOup6cj7ZRdd7ATKCWKBm7g0G5a4aRbr2WjfaMch8VGoelFif5VWVkYUNRPbsiPArc8=
X-Gm-Gg: AZFdTZfQFLx0CIR7oByr1wn2LPjHJXpexfPInAOvzWvH2gfKhmlvxqaI7T9/jUrNFLG
	lwTTftU2M34MzzpQPrzJVartKuK+u5q4eU2jML4c2Ky2xxbGo44+2pFJbbrHWbqRYxk7528Up0Q
	qgYDOJ9Q8AbkiKxlfu8kk4u8s9nbKXhQ/TY9wvhQ/SmxVuu+3l/ydBXaXhHv45Vf9iPmL8ciQFw
	y0W9AYhIIW2fmiln+ueUPN2oWO7gqqZyN4NCxmFYgbBDk9Qhc+Bc+FHusQ3Qnoo5Kz2p6uX+0if
	hFfmF0xZX4D14j38QXv3wBFGq2bCR2ag0mTuBzAeDdSstHlcl76/NLzmLGTZ+4NJ3ql1JwuDjop
	SOlwkbR1GHgOAifg/8rPPxUBo/ZfxsXmkCYiO0bIikX+HXZLl484ljtweyfUWrfzsIzKW9YjJU+
	U+4bE6KneJonpb0EvatqxnKJlW+BIQzPPxAayjNRUqp23U8nMJVCqWGN29iGcJ3mwrXjelnU3dU
	qPG4Wo40TTv41YTcKSHmMTr3Gzk2NdCx8S44D/d3Pidw24I2R1L1h8tSZUS5RXGdGS7ZwrKVhHk
	+Mbkb27a7LoB4mkBQTJ+sCIZn2V12494
X-Received: by 2002:a17:903:3b8b:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f4faf02ae7mr4433725ad.9.1797264364062;
        Mon, 14 Dec 2026 08:06:04 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:6523:4b9e:279c:9993])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b2e7asm49295575ad.28.2026.12.14.08.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:06:03 -0800 (PST)
Date: Mon, 14 Dec 2026 10:06:01 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Richard Leitner <richard.leitner@linux.dev>
Cc: Peng Fan <peng.fan@oss.nxp.com>, Bjorn Andersson <andersson@kernel.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
	linux-remoteproc@vger.kernel.org, Lee Jones <lee@kernel.org>,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, weinshec@holodeck2.de,
	stable@vger.kernel.org
Subject: Re: [PATCH] remoteproc: imx_rproc: revert channel freeing order in
 imx_rproc_free_mbox
Message-ID: <ayAT6R38EzWzJ0kk@p14s>
References: <20261110-imx-rproc-free-mbox-v1-1-3e33ff98570d@linux.dev>
 <avMgJNyGez2Eyr3a@nxa18884-linux-1.ap.freescale.net>
 <awPmc_4VFkcpW0C_@bombadil>
 <CANLsYkx=M_TXN10qAcQC0be065TYnzfOae6E8ss-9DTj9MzogA@mail.gmail.com>
 <awaAMLAk8HJz9T7W@bombadil>
 <ax-xZk8uih_LITbm@bombadil>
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
In-Reply-To: <ax-xZk8uih_LITbm@bombadil>

On Mon, Dec 14, 2026 at 10:07:56AM +0100, Richard Leitner wrote:
> Hi
> 
> Just a friendly reminder for this fix. Maybe we could still fit it in the 7.4
> release?
> 
> Or is there something still blocking this to get merged?

I missed your reply from November 25th and was still waiting on a V2.

I have applied your patch.

Thanks,
Mathieu

> 
> Thanks & regards;rl
> 
> On Wed, Nov 25, 2026 at 07:32:58AM +0100, Richard Leitner wrote:
> > On Mon, Nov 23, 2026 at 08:11:04AM -0600, Mathieu Poirier wrote:
> > > On Mon, 23 Nov 2026 at 01:09, Richard Leitner <richard.leitner@linux.dev> wrote:
> > > >
> > > > On Tue, Nov 10, 2026 at 09:46:12PM +0800, Peng Fan wrote:
> > > > > On Tue, Nov 10, 2026 at 01:29:08PM +0100, Richard Leitner wrote:
> > > > > >The imx_rproc driver is affected by a race condition in the shutdown
> > > > > >ordering in imx_rproc_free_mbox(). A received message might cause a
> > > > > >virtqueue_kick resulting in tx_ch access. When imx_rproc_free_mbox() is
> > > > > >triggered between the if (!priv->tx_ch) check and the mbox_send_message()
> > > > > >call in the imx_rproc_kick() function the mbox_send_message() then tries
> > > > > >to dereference a NULL pointer on the tx_ch (as seen in the call trace
> > > > > >below).
> > > > > >
> > > > > >Therefore fix this behaviour by first freeing the rx channel, so no new
> > > > > >messages are received and therefore no kicking on tx_ch can happen.
> > > > > >Afterwards release the tx channel.
> > > > > >
> > > > > >This problem was encountered on a fleet of i.MX8MP devices on about 1 in
> > > > > >500 system shutdowns, resulting in Oops below. This Oops was recorded
> > > > > >from a v7.3.0 kernel before the work-queue removal.
> > > > > >
> > > > > >    remoteproc remoteproc0: stopped remote processor imx8mp-cm7
> > > > > >    Unable to handle kernel NULL pointer dereference at virtual address 0000000000000008
> > > > > >    Internal error: Oops: 0000000096000004 [#1]  SMP
> > > > > >    CPU: 0 UID: 0 PID: 32710 Comm: kworker/0:1 Not tainted 7.3.0-XXX #1 PREEMPT
> > > > > >    Hardware name: XXX (DT)
> > > > > >    Workqueue: imx8mp-cm7 imx_rproc_vq_work [imx_rproc]
> > > > > >    pstate: 40000005 (nZcv daif -PAN -UAO -TCO -DIT -SSBS BTYPE=--)
> > > > > >    pc : mbox_send_message+0x8c/0x178
> > > > > >    lr : mbox_send_message+0x88/0x178
> > > > > >    sp : ffff8000897f3b70
> > > > > >    x29: ffff8000897f3b70 x28: ffff80007a07b248 x27: ffff0000d90e1a20
> > > > > >    x26: ffff80007a07b328 x25: ffff0000c1d31300 x24: ffff0000d90e1a40
> > > > > >    x23: 0000000000000001 x22: 0000000000000005 x21: ffff8000897f3ba4
> > > > > >    x20: 000000000000000b x19: ffff0000c1b24240 x18: 0000000000000000
> > > > > >    x17: ffff80006a453000 x16: ffff800081ac8000 x15: 0000000000000000
> > > > > >    x14: 0000000000000040 x13: 0000000000000228 x12: ffff0000c115a3e8
> > > > > >    x11: 0000000000000000 x10: 0000000000000001 x9 : ffff800080cd6570
> > > > > >    x8 : ffff8000897f3ba0 x7 : 0000000000000002 x6 : 0000000000000000
> > > > > >    x5 : 000000000000000c x4 : 0000000004400000 x3 : 0000000000000000
> > > > > >    x2 : 0000000000000000 x1 : ffff0000cb268000 x0 : 0000000000000000
> > > > > >    Call trace:
> > > > > >     mbox_send_message+0x8c/0x178 (P)
> > > > > >     imx_rproc_kick+0x50/0xc0 [imx_rproc]
> > > > > >     rproc_virtio_notify+0x3c/0xa0
> > > > > >     virtqueue_kick+0x4c/0x68
> > > > > >     rpmsg_recv_done+0x224/0x658 [virtio_rpmsg_bus]
> > > > > >     vring_interrupt+0xbc/0x158
> > > > > >     rproc_vq_interrupt+0x40/0xb0
> > > > > >     imx_rproc_notified_idr_cb+0x20/0x40 [imx_rproc]
> > > > > >     idr_for_each+0x74/0x100
> > > > > >     imx_rproc_vq_work+0x2c/0x40 [imx_rproc]
> > > > > >     process_one_work+0x194/0x520
> > > > > >     worker_thread+0x19c/0x320
> > > > > >     kthread+0x134/0x148
> > > > > >     ret_from_fork+0x10/0x20
> > > > > >    Code: 37f80574 aa1303e0 97ffff39 f9400a60 (39402001)
> > > > > >
> > > > > >Fixes: 99b142cf7191 ("remoteproc: imx_rproc: Request mbox channel later")
> > > > > >Cc: stable@vger.kernel.org
> > > > > >Signed-off-by: Richard Leitner <richard.leitner@linux.dev>
> > > > >
> > > > > LGTM:
> > > > >
> > > > > Reviewed-by: Peng Fan <peng.fan@nxp.com>
> > > > >
> > > > > BTW: would you plan to fix the other issue that sashiko reported
> > > > > regarding imx_rproc_xtr_mbox_init()?
> > > >
> > > > Thanks for the review and sorry for the late reply.
> > > >
> > > > Sure. Should this be a separate patch or added to a v2 of this series?
> > > >
> > > 
> > > Please send another revision with the fix.
> > 
> > As Peng pointed out, the sashiko finding is handled by a series from Lee.
> > 
> > See: https://lore.kernel.org/lkml/20261123172140.3547896-6-lee@kernel.org/
> > 
> > Therefore I will not send a v2 of this one. Please pick this patch (v1),
> > ideally as a fix for the next 7.4-rc. Thanks! :-)
> > 
> > regards;rl
> > 
> > > 
> > > > regards;rl
> > > >
> > > > >
> > > > > Regards
> > > > > Peng
