Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892937;
	b=SDEVEyKnNyvsciruBKWejRc/U2/Kip/xbKdNdf45vKBqZi2LOp5obHPACHLv7bm+DT0L
	 QIGiO7y+cU41+3VzRGIbnuyvW04kVQUoEbtYsxUu2BVboYMIxPv1yrQ5pJ+mzmmAI6hM6
	 B3jn0NtAGp39EQoD03lsXSmp/LwdHpjwY4b4jlRC4ZLrobtdwfnVO5lWcH55FuEU76B9i
	 jTL77B5mACyiEGwbQniR1iXRTT8N6L9k8tAT5SsCnY2/UNG25T9CmJX0yWhDNpbcm4SnT
	 uZJeuTqk2+RhfmKupu6FZNVvm8X7JC+K0H0xYvh2V5gBKIFUCo5NFpZ7d5eK+DQ7KKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892937;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=JqVucHWzh31BbLCHUp5N2moXb6RslyPMhoAOz6d0hZc=;
	b=JHmRGPKh4WPKAjV4llTyf2Wf5oDMqULHO1r7yPbs7PwAVQBxhY4W5aOWAgVcbgN5W60j
	 nigYyWIypBp5jYs2fSJQE/WZG+PgbRcPLLWg4/aDsgmEnGhXJ52jhFhQqTflUz6F89+SX
	 jLfzV1tVbWZh1g9o57sbm4xXj4ZoJE7a0pBOAC7hCkFvGJBtutUBbBZGm5WoInllPW/vv
	 kdd5nwhqxKO82uCxU+BwoGXCIBy3owSpSABKhTQSAvob1yKS4298lF9YXVGLSJna2blbr
	 FulHjbnznUPMezlasnveNPACW5lcGzvDRJICSF7yKyTDbtpuWbT0eXiv5jN2D7yDCrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=oizgC5Jh;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=V47cLirH;
	arc=none smtp.remote-ip=23.251.234.100
Received: from e234-100.smtp-out.ap-northeast-1.amazonses.com (e234-100.smtp-out.ap-northeast-1.amazonses.com [23.251.234.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A3F606A69F
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 08:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A3F606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=oizgC5Jh;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=V47cLirH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796892935;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=JqVucHWzh31BbLCHUp5N2moXb6RslyPMhoAOz6d0hZc=;
	b=oizgC5JhXUaHrCoB7CSy8rveOr8MDUlzR0fzMfkwZm3nUoFSQSIHpZ3QPJZGtRho
	oNd4zPA3ioqQxHe5F7H8yUDFMTK2Q26dBjS67rbW7MiWODzngwcHf2v5GXhJ8R0et8R
	VAXu/nCWHmuZG9++yTT92hdzOXg5sB25d32sQeUq9HKN7MbuaxtE/JxTCjhqajt7+DP
	aeTtdPT22p+0BreBgp/hiLAml6nzjne5bbnJyHj6ELoNynHlHT+A7WE5dMJCgMTnIC4
	DHDlOWtXyFWJzmj6ws6j4Yd/SigSeLKTXirjMCwnMi9Usn0FU3NhjhfX6LED5Rtq1Z8
	VJ6Mk8RIeA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796892935;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=JqVucHWzh31BbLCHUp5N2moXb6RslyPMhoAOz6d0hZc=;
	b=V47cLirHs4oR8IxVQ6Fz2AyhvEG+3i5BgRpSVvW960z/f9AOxCCVhCszAGpS76bh
	lfDaqunDAb1gxjMjtfUv3glfMdTMWCnqfdmvDj9YvShYCp8tafaYSbVCyMlgaSsU5tH
	JLRXrME1CH0RbdYINfJpV3VrxEYk2vS4So4/ydOU=
From: Customer Care <care@chinamailservice.com>
To: imx@lists.linux.dev
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8C?=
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
Message-ID: <010601a25f2a4601-41220420-13fd-4aee-9f8a-9a6b1e6b7d5e-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:55:35 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.100

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8C=E2=80=8D
