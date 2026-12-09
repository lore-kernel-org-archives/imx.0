Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809999;
	b=ioucJ+sZlu0WCNreZ7qJccKGz2Q1xANIx5uKIn9eHJttR1m0Kj/c1dNMAAceerLDg5H2
	 F0Cgm20YC49CA1svor846GN6X0sqUYPkIRnPUaOuvXBcjbkQmy8bRg5QvsMqhhz3ZXtfF
	 m5dab3vpeVxCSUV18vM2JkzbOGtBTsXrF63iDl5pEyEYCe4nrW4xfLpVgaC2wVIMmULe0
	 UfdsEnOXQX9LdyukAZZ6HBC5BnPGrcHOUCdDlxXXFV1sPKYKOvriTv0lsNkLs8zsT7yfb
	 3sw11GUk2epWAdi6EbQ9YEpzfmuem+YDB2BgP83m0f9sItkPkietNl5rtER9a41RKtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809999;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=t1fRT+kcrY4nmQo9RJbXKF5fDRuK6JKwD3lIKLK1pFOLTIxWz9e2OXLB6vXcU364JwlI
	 XwKfpCaFvyWD9TFt4RQtj1xLxd2ImY6WIK9Gd0RoiVsrUXVxWSmsWVTDFH868j3EpG2Fv
	 vEuL+RekIGJxpg4+xo27bV0hprN6fjdE/tz54boQiWqjchv8ar1/8qYreVvxzBCVW58Of
	 Bk7TvNSS9uS5uxs4ZPz5zNRImhfLHZ7yRrqCrWiidRJ7V6aPZ7848HEvQ6wKWN/tv5RBX
	 N30Uuv0ftB4l4i99Bk8m0idlZyGd5QnuYF89AJc2lmMNOxbZKxYzScrRkkmRLZ4E6AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b="I4T/peQg";
	arc=none smtp.remote-ip=54.240.8.200
Received: from a8-200.smtp-out.amazonses.com (a8-200.smtp-out.amazonses.com [54.240.8.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06C3606A31D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 09:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E06C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=I4T/peQg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796809997;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=I4T/peQgdF49473xewJVMNKXxnleZL8zPJlX58yyy4cvs89JTsAqmpakrUdnmKZI
	qCuWHkUoF5d+o1U2LLktVc0pAZcwiJ87hlag0u/RAurrYfd+RFalGXCfp4yjx/HIX0v
	0NHR9Zs8by8XizBHymR8ExBOGrIE+NugD4bCsUAo=
From: Customer Billing <support@mslogicmx.net>
To: imx@lists.linux.dev
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8D?=
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a38bd83-b2472a21-11ba-4f66-8e30-0c546acaecfe-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:53:17 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.200

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8C
