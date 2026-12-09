Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.236.121.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800277;
	b=GjbfPRbIlIo2LcNJHcMW2ztmMz6xKK/Dv8iMKxIFB8INtSKiVFup1J5XWkR8u8cypdce
	 g88Tc9LU2HIqMR5wmNdRh3+w/2BAZf+FjKZI/xsjuL453TBlljEv8xfTV+kPmb37foXMb
	 mnmu2u7/tbcf3xYJHxJnpN6sSrORiED2UWiKZoJcNxD5n+EUj79vevjtgbuqG2LdSzd3S
	 cwaBNDE+IVVokNdClFAcrO9UEQYbw4YzlZZpLtLRBFg+6XsVjYXBdP3QUY51KY1HGKlek
	 CaK8P+2BBOqV5O2GGx82aiS4ou2QzrBIcZQ5eg+Zkg8+laCd1lHLgzkphMwRndyjNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800277;
	h=DMARC-Filter:Content-Type:Content-Transfer-Encoding:Message-ID:To:Cc:
	 Subject:X-Priority:X-Mailer:X-Originating-IP:In-Reply-To:References:
	 MIME-Version:Received:From:Date:X-HM-Tid:X-HM-MType:X-HM-NTES-SC:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=zBPvwpPD7O9SdVTHY16UYmlayPeoNPmGNSKj/gjvmWw=;
	b=fSNzul0CboidmTRWWKGy7kMhrD3praQG4jq7N39mEJpn8KVXLZp5exopkYRNe+RmC9LL
	 8skqa9MeV4GGwjQj0DABmNW3X9p5ngIlfnKn52sepAqivBppEzBm24RQwNKe+cxoKCQUA
	 BQE4yBhqOxBQCGTt1ydF1Ef36nECeqde+lzWDF9ZGnWhncbA9NJQcPcsKM1OwzHWy1hy7
	 83ODAzeG23y79GoV4g6X71MyR6x3MXxBug4rWvNzouy5aJwYbpI2N6SYFeXWK4P0Kqh4x
	 lDgT8RR9SxWYpNWNNGMkvDROfOiSElP6C9N+tn1xQ75ghS4Sr650qpEwIj4FXw3u1nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=D6LZty5n;
	arc=none smtp.remote-ip=115.236.121.142
Received: from mail-m121142.qiye.163.com (mail-m121142.qiye.163.com [115.236.121.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74F3606A31D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 07:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E74F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=D6LZty5n
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64
Message-ID: <AM*A6QCZLYkXJlSf8qK6xaq8.3.1796800265993.Hmail.202321181@mail.sdu.edu.cn>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>, abelvesa@kernel.org, 
	peng.fan@nxp.com, shengjiu.wang@nxp.com, mturquette@baylibre.com, 
	sboyd@kernel.org, linux-clk@vger.kernel.org, imx@lists.linux.dev
Subject: =?UTF-8?B?UmU6UmU6IFtQQVRDSCA2LjEyLnkgNi4xOC55XSBjbGs6IGlteDogYXVkaW9taXg6IFByZXZlbnQgYSBkb3VibGUgZnJlZSBvbiByZXNldCBkZXZpY2UgYWRkIGZhaWx1cmU=?=
X-Priority: 3
X-Mailer: HMail Webmail Server V2.0 Copyright (c) 2016-163.com web
In-Reply-To: <2026-12-08-1-daily-reply-0015@kernel.org>
References: <20261208084118.2613916-1-liguangshuo@mail.sdu.edu.cn> <2026-12-08-1-daily-reply-0015@kernel.org>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 202321181@mail.sdu.edu.cn( [101.76.249.61] ) by ajax-webmail ( [127.0.0.1] ) ; Wed, 9 Dec 2026 15:11:05 +0800 (GMT+08:00)
From: =?UTF-8?B?5p2O5bm/56GV?= <liguangshuo@mail.sdu.edu.cn>
Date: Wed, 9 Dec 2026 15:11:05 +0800 (GMT+08:00)
X-HM-Tid: 0aa259a38de6d0cdkusya332d0ba2ac1
X-HM-MType: 1
X-HM-NTES-SC: AL0_4z5B86Wr4Tz9jdMF+bhXMVHpP02bZAKsMEiErRSAekjx+ys+KNZNl0PLwl
	f2MeqR5lbiqKsoq8sm3hZVy9q3VZbEOMDFEZa4X+UkMOBlAr+n1bFFLM0Kg8ILeWXrRW/rGOUvqZ
	Eh7uCCMTC928ucgy+if+96ezVFUMzxZ2fMYm4=
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHUJJVkofTkMfTRofQ0tDGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0
	lITkNDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=D6LZty5n658ihslMgvIRTl/f5caqgvQ6Xvy2eMCc6/jSamY3Rg7wmG9BHfqp9UhbGfKst5a11K57Ud48705yBKJu9xWvVZt8LFqxP5eBoDeSKRQ9mKA/Wxdika7LaGSl6H61gDIJTV0Pj/qzlDcOv0EBp+rcQp1l7Auxc8dhDBo=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=zBPvwpPD7O9SdVTHY16UYmlayPeoNPmGNSKj/gjvmWw=;
	h=date:mime-version:subject:message-id:from;

SGkgU2FzaGEsCgpUaGFua3MgZm9yIHRoZSByZXZpZXcuCgpGcm9tOiBTYXNoYSBMZXZpbiA8c2Fz
aGFsQGtlcm5lbC5vcmc+CkRhdGU6IDIwMjYtMTItMDkgMDE6MDE6MTgKVG86ICBzdGFibGVAdmdl
ci5rZXJuZWwub3JnCkNjOiAgU2FzaGEgTGV2aW4gPHNhc2hhbEBrZXJuZWwub3JnPixhYmVsdmVz
YUBrZXJuZWwub3JnLHBlbmcuZmFuQG54cC5jb20sc2hlbmdqaXUud2FuZ0BueHAuY29tLG10dXJx
dWV0dGVAYmF5bGlicmUuY29tLHNib3lkQGtlcm5lbC5vcmcsbGludXgtY2xrQHZnZXIua2VybmVs
Lm9yZyxpbXhAbGlzdHMubGludXguZGV2LEd1YW5nc2h1byBMaSA8bGlndWFuZ3NodW9AbWFpbC5z
ZHUuZWR1LmNuPgpTdWJqZWN0OiBSZTogW1BBVENIIDYuMTIueSA2LjE4LnldIGNsazogaW14OiBh
dWRpb21peDogUHJldmVudCBhIGRvdWJsZSBmcmVlIG9uIHJlc2V0IGRldmljZSBhZGQgZmFpbHVy
ZT4+IFsgVXBzdHJlYW0gY29tbWl0IDlkOTdhMmZlNDhhZTc3OTc2YmFmZjQ0MWVkZDViMzBlYTRl
MTc5YzAgXQo+Cj5UaGlzIGlzIGEgb25lLWxpbmUgc3RhYmxlLW9ubHkgZml4LCBidXQgOWQ5N2Ey
ZmU0OGFlICgiY2xrOiBpbXg6Cj5pbXg4bXAtYXVkaW9taXg6IHVzZSBkZXZtX2F1eGlsaWFyeV9k
ZXZpY2VfY3JlYXRlKCkgdG8gc2ltcGxlIGNvZGUiKSBpcyBhCj5kaWZmZXJlbnQgYW5kIGxhcmdl
ciBjaGFuZ2UgdGhhdCBvbmx5IHJlbW92ZXMgdGhlIGJ1ZyBpbiBwYXNzaW5nLCBzbyB3aXRoIHRo
aXMKPnRhZyA2LjE4IGFuZCA2LjEyIHdvdWxkIHJlYWQgYXMgaGF2aW5nIGEgY29tbWl0IHRoZXkg
ZG9uJ3QgaGF2ZS4KPgo+Q291bGQgeW91IHJlc2VuZCBpdCBhcyBhIHN0YWJsZS1vbmx5IGZpeCB3
aXRob3V0IHRoYXQgdGFnLCBzYXlpbmcgd2h5Cj50aGUgdXBzdHJlYW0gY29tbWl0IGlzbid0IGJh
Y2twb3J0ZWQsIGFuZCBnZXQgYSBtYWludGFpbmVyIGFjaz8KPgo+LS0gCj5UaGFua3MsCj5TYXNo
YQo+CgpVcHN0cmVhbSBjb21taXQgOWQ5N2EyZmU0OGFlIGNvbnZlcnRzIHRoZSByZWdpc3RyYXRp
b24gY29kZSB0bwpkZXZtX2F1eGlsaWFyeV9kZXZpY2VfY3JlYXRlKCksIHdoaWNoIGlzIHVuYXZh
aWxhYmxlIGluIDYuMTIueS4KRm9yIGJvdGggc3RhYmxlIGJyYW5jaGVzLCB0aGUgZG91YmxlIGZy
ZWUgY2FuIGJlIGZpeGVkIHdpdGggYQpvbmUtbGluZSBjaGFuZ2Ugd2l0aG91dCBiYWNrcG9ydGlu
ZyB0aGUgbGFyZ2VyIGNvbnZlcnNpb24uCgpJJ2xsIHJlc2VuZCB0aGlzIGFzIGEgc3RhYmxlLW9u
bHkgZml4IHdpdGhvdXQgdGhlIHVwc3RyZWFtIGNvbW1pdAp0YWcgYW5kIGV4cGxhaW4gdGhpcyBp
biB0aGUgY29tbWl0IG1lc3NhZ2UuCgpUaGFua3MsCkd1YW5nc2h1bw==
