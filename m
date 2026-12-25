Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.77.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201960;
	b=Mre7cafV7Zejn40TTYWyk5a48JpiamcucMi+vURoDDPE7LPUA0A6VfB7nck2h6J/5PTC
	 A5v2rUBlgHfeNprP5rvY5zI5Mb2Q5LWN5YCo4TtrHCEk7wjaLxoA9zxsSPpAT1pzY8V5S
	 gP1xKC5FuNCiYpG2EY3zfAuQ/CqhbOOsr2PCNHNolMRArCOkm+FS8w299NdHyhbTpSLuv
	 YtXcrlNsLSPyZV2QUXsy/voo8dVQWK5piyRhYdHNK47YSW0EUfdvabO1zEpWm9Ve4VgrE
	 C6dAj7EvFiPF/zxiC0ePmm/4bS22sWExgMP/B82O282jHBg3LlFR7TWmuZVD9Ml2vVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-Id:References:In-Reply-To:Mime-Version:X-Mailer:
	 Content-Type:Content-Transfer-Encoding;
	bh=44AVK5uaj2Lagxtz/vG8xA7EKV/05mmaEJ1KJCI8llY=;
	b=VVPRSCwSdszYedrWWji11Xi9w4br/1xBStFw3v35sLAARYVuGsr0/i7qh/FSR1GknRmQ
	 eYl4rd9ZdnPMmUVqNliyiwWNMSOJzYXQ1v1jYbhfEbwSQJBlkMLOziduOxz6UOx0x6Z/8
	 99bFnLXg8SCpnpco5zkfsfRxUxRIHLUh7PvP0o8PTyiqw+IQbgCKTyjj28zLaGelVkz/Y
	 OyE3UEy56XX3t/NK3MmYs9kDDlED6d2O/tGPRHgsqNWxLuaKYqQd4ivT0vxpMWRIJWYyk
	 5PtqNVaiYy/Gvsp+mNTcAGq0/ysD94dfHhM4h4wYe7QAhz4fv2vmUc+F4Cjo6drEBLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=d0BuBwuU;
	arc=none smtp.remote-ip=77.75.77.23
Received: from mxc.seznam.cz (mxc.seznam.cz [77.75.77.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EAE606A31F
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 12:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73EAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=d0BuBwuU
Received: from email.seznam.cz
	by smtpc-mxc-6cd498db94-s8jmp
	(smtpc-mxc-6cd498db94-s8jmp [2a02:598:96:8a00::1200:597])
	id 4e51b29ab0a500304edf3c82;
	Fri, 25 Dec 2026 13:31:47 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798201907; bh=44AVK5uaj2Lagxtz/vG8xA7EKV/05mmaEJ1KJCI8llY=;
	h=From:To:Cc:Subject:Date:Message-Id:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=d0BuBwuUkifUYse3nx0wNaQEeRVA/LwLcXZ/+QCGsjZuDN3Mdt5ln4egpVl1KK5CV
	 3PdGo5TuYtdwC4DG+EhJ3zZylDf3sS+dh/WGU0Hjegfl8z/7dm+cqp796v7DkfAMvE
	 K9NzKEmSsAaEK8W1zNvnortLTZfak37K1w3uID1jeRh6gFLOgg57OpHfI74dSnjNrC
	 j9OAzaFa+kapQUXaU78ilT4b1H1LnRQ4huYMdT79Itd5uqI7pP0PDsNofWGGO+8h9C
	 YYPpbMNpOCjCwFYGlihmvtU93QcwIfNuBYLJIjWoM8FZk7N4hP2AmL1+j7EZWnbVWT
	 l4BpYWS41MFJQ==
Received: from 184-143.ktuo.cz (184-143.ktuo.cz [82.144.143.184])
	by email.seznam.cz (szn-email-ebox-5.1.48) with HTTP;
	Fri, 25 Dec 2026 13:31:31 +0100 (CET)
From: "Tomas Paukrt" <tomaspaukrt@email.cz>
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: "Herbert Xu" <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Frank Li" <Frank.Li@nxp.com>,
	"Sascha Hauer" <s.hauer@pengutronix.de>,
	"Pengutronix Kernel Team" <kernel@pengutronix.de>,
	"Fabio Estevam" <festevam@gmail.com>,
	"Radu Solea" <radu.solea@nxp.com>,
	"Franck LENORMAND" <franck.lenormand@nxp.com>,
	"Leonard Crestez" <cdleonard@gmail.com>,
	"Marek Vasut" <marex@denx.de>,
	<linux-crypto@vger.kernel.org>,
	<imx@lists.linux.dev>,
	<linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: =?utf-8?q?Re=3A_=5BPATCH_v2_6/7=5D_crypto=3A_mxs-dcp_-_Keep_the_s?=
	=?utf-8?q?tate_of_a_hash_in_the_request?=
Date: Fri, 25 Dec 2026 13:31:30 +0100 (CET)
Message-Id: <}j.Zswl.10M0COO36{J.1hBc8Y@seznam.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
	<20261220190011.313877-7-tomaspaukrt@email.cz>
	<20261220194742.GA6798@quark>
	<1L5.Zr0R.1Vp80ygTzAJ.1hABmf@seznam.cz>
	<20261222211847.GC1103432@google.com>
In-Reply-To: <20261222211847.GC1103432@google.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (szn-mime-2.2.28)
X-Mailer: szn-email-ebox-5.1.48
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Eric,

You are right, and I was wrong about digest(). I had only tested it from=

one thread. When a thread and a timer in softirq context both call
digest() on the same tfm, about 1 % of the digests on my i.MX6ULL board
are wrong, and all of the calls return 0. The mutex in atomic context
and the broken export() / import() are real as well.

So the first patch of v3 will remove the current hashes, with Cc stable.=


I would still like to add them back with a new implementation, as the
last patch of the series, so it can be left out if it is not wanted. It
keeps the state of a hash in the request, has no mutex, and
export() / import() work. The same test gives no wrong digests with it.

It can also speed up IPsec, although it is not used there by default.
With AES and HMAC in hardware, my board receives about 70 Mbit/s. With
only AES in hardware it is 53, and with everything in software 47. When
sending, the gain is smaller.

Tomas
