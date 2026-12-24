Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105944;
	b=4Pxpw67nWowoZe9fsIT+pDx29VMItrTzS/eKLs6CRKGsC3GxgRhVjb1UAvGMKm0fqyCP
	 hjZ17FszZIKYQ7u3MWnXwIgsNSvrw6iz4DOFLqa4Mp226TQzngBe8a3bOzpTIvfnnje6G
	 XkDzIBRBmAnrXvJzcQB8kmGfUgLslAqz4somboG8SXRxP6aD7WjMIw9AsQggQyFc55j0/
	 idzdXQGIOGoB7+gzbyhk+k+8+fYEFEGuetyIDbQ+qr+aEzppld6WZAp/4hn2xq/Ca9Ybo
	 Lw3C3WJRcN3TTSS2f7Pahm76ThBSNqUbMy9jpSOPktE16mfCgQasuXd3qeeK1svjKnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Mhz0kNGjlnqTATyLyZYmzAI6KinYTl4AzNcao2kAz68=;
	b=i2n5MxAuGOM+n0lpgnXQrV1kd3UGMbbsvFNgof8QB6BnywuMwOnR1aDB9enbXcz8cX0n
	 mRD94J9VMAbU+vDJubxFG4GBKJ+9CoJijWOZZFG93LCcX8rFNoZNHAxUw2ZRnrj12f7rq
	 cHskypw9dVfr8G513aErTzcZW1DrMA1/hGgp5QBSeFyWxz6Pssk9CbkB/vcNfsdrJNeMh
	 +8mNDrLDfQJIt1DW/lSmsBFZoc1SQAN6udfV5rhrh1U+oKhsHL8UXBdW7U94WS3RoS9Jr
	 qQXwly+b67W4YLmkj/NuIudC3wN4+hVtsOdznUMJzcJO3yAboKXVX++wnB9/nam4L/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtewLjIY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B13606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 09:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18B13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtewLjIY
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-681e81eb8d5so2307343d50.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:52:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105943; cv=none;
        d=google.com; s=arc-20260327;
        b=T4uMSN5fC1xdYiOw6T1rOkwXwfBW76fkPiATxZ/952DO/aZZw7Hfczs2X3Z34vqgfE
         cd7HhxlG9fc7JKsDOPPme3s+LnL516qoe3sJ8JG6dTjCXu5l2aREqx+cRo+rQlSVorEc
         XZIWdiW2mT5A+RaguhJvenUFIQ1z078JIpdAfiJ3QSegSxNR+zLL+2Rd12CUhg/ET1ac
         vTdPG/xhi/YPoqGnBwaF07DvDDk0waODUk7rwIxjQrnRpFeA/kp2oStOK3o9UcPHhQ6L
         2cdT15w9+6dMGcWvq785e4o3VonKfCEQvu/9DU3eIFaZ9P1A7+6LoW7A888F+Bc4Hl1J
         s/KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Mhz0kNGjlnqTATyLyZYmzAI6KinYTl4AzNcao2kAz68=;
        fh=Tiq8oTMgxntUPodMZcUKOCBC59dC+/CMdo/U9CI+ieI=;
        b=suFdfgTF6nhGU1aEh+/gdfMxlx50LGhF4ms66zFvfUKWIILokq/x34YX1QJnGY+8XX
         hHrC3kRUXC8uZSyYfm7sAIC1lUHIPFbkGo46DUCwf61x8MyoHhhN6Eak3Ld6E2jCPNmF
         L154Ob9A3pSkgY+ufKf4/Rnl61wC9uk0oEc1SHjp4CrDxB0m5E9DL1V7RcnyG0MrPZit
         6v26W0fN4lbNXbp5OBMhP9bvjazWN/guCU0ymu26gdmu6KLEH3HvBj1aDKozBRRK03cj
         7D5bRYxIN+1sVVGmyoAL1O3cZhUDQR+kYf/x33WBaNvbB5NEZOljV20rOrIR2eVNR0mf
         /pcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105943; x=1798710743; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mhz0kNGjlnqTATyLyZYmzAI6KinYTl4AzNcao2kAz68=;
        b=dtewLjIYdr2ptCvKX1/h3q8vdCYkXBRLyaCVg7v63gVakPzVqJzNGj8Cw8zKtpbmR9
         lIoRmb64tKxIekncZsG6aYAu15iGRBaVb3HGddoHTyEaC3LYbWdIbYPMdM6Az4OFxiDH
         NtGQDb686XZFiTgdybqnjSJa/uaW428KH9qkuAGh6e4bOgi+pyir9mSKuMUefIhduzV3
         36OX2luVyAOeC6gyR4JMkwHrpYjMul263KMcEK1ohNA7LrWWK2EKUSfF2uhv3ekG9W0w
         VVmtlC5uIOuaBipj3wiotmjhL8L5qn9zEYWnDHUFgH+xCTdg5Uxq24as3m4YnLLitdVW
         KF2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105943; x=1798710743;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Mhz0kNGjlnqTATyLyZYmzAI6KinYTl4AzNcao2kAz68=;
        b=yj93H/enFjc/ZUGkJ2dd1uSCa5qDa7DnZGziMDG5RaqyLiB12EZ9+y8nov42IxBotD
         Q6Zh+3EUtRV6tWXpABwUoIf3N1/ZnWQtRdCKOiPhQhx4J9mnlvzR+rXHLZpnv3QfwV1q
         ZOEnBcjcyy71j+RcOSOrMRKkW6evWw8B8lyzZjSYcGVom5hhGGJ3kTNUXyWlqsjmAqRX
         +C/ccweKyMTGw8bOI6wNKriuZIKVL9zQOLr7Xv6e+fUUBVvLItvYDEPiEvCsBRJ4hTje
         8n/+LB3INnc8A/2Z8QKwogqpRODv2UNHB8k+o6EpqXL2aNS1eMLh1HJWf5L/PqRu5q/M
         nZNA==
X-Gm-Message-State: AB4q+uF0m6OtShs9FIjs2DTIPR/iWOgiXh4/fTCKgHEjyGodxsj4e7HO
	M6GelwT3C6fxebtAVO/IbjXPz9kj9A5HCCsQQ+HJ6dh3d8FGSHtnZk/luo6l3bft/ceZ8dRMb/p
	nHXCSUerzeGPzThwty+x9XESXkzmhqnI=
X-Gm-Gg: AZFdTZc7bKe4SO2wNEq2a/7HrDDHT3Ty3eeIoS6U/6J3LXaoVlu/2oG4VJk4LTFllwc
	CqXd/rPtKMbZq/iIrQ25YzpARi9unnIWdoHK/JZW74OhAwcc5kzCX43tpYF05Ce2dUjsduCe49v
	Fa5d1I4OxU/j8JKyBORt/9Fu3M5g4mkjS8jWYvsfqSTCR9cge0uWpb797Jll91oNr7xC2HHGOMO
	xm8jGvm/MerXN/d2PCntsJnJeSxRtG2woXq474et1aO0vlH/16XMm4mWJYABpoPXayzj0Q2V5GQ
	+/TI6eEgu3HXDm3DkhUKIOam185s30k5XViVLBdAU6hMiWO4M5gJbegEiO7EAqUr2lJPurv17S5
	NHp2HCBfvuCSeda2NMC+Msfg5NaVroet1PA3UhqxuCGVjTvDizYbmwaALezOEI7g9TT08+5zxhj
	JhyYelZpopbUSoepJMh0lAlzTa1YVHevEeB4qQuDYEEZx/uTO4YHDPF1xT7GehRLu7SteoOTh1k
	6DkTLvmHz0f1Ro7ZxFgN4OC0DBhN1IiG3EyyEPNpRbTwBKdoLp65ehHaEkZxRWzVTBV+sUVlw==
X-Received: by 2002:a05:690e:b88:b0:680:a868:925c with SMTP id
 956f58d0204a3-6820e999253mr2970464d50.6.1798105943137; Thu, 24 Dec 2026
 01:52:23 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayx9Xleg8a1r-CaI@fedora> <20261224065001.652-1-goodmandqp@gmail.com>
 <ayzgm8O3v1Dr4KZn@fedora>
In-Reply-To: <ayzgm8O3v1Dr4KZn@fedora>
From: qipeng ding <goodmandqp@gmail.com>
Date: Thu, 24 Dec 2026 18:52:11 +0900
X-Gm-Features: Aa3M54qUXxRM_9YoSjAVtmgNEEWuYBmIAeNVaxJSIv-dGfk0hJK8e8PEuiawDRw
Message-ID: <CABgadCsBr0j7agu0NhYUuxBubp2uioK9xDffN-goWhhqSPLJuQ@mail.gmail.com>
Subject: Re: [PATCH net v2] selftests: net: propagate arp/ndisc test failures
To: hangbin.liu@linux.dev
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 24, 2026 at 05:06:35PM +0800, Hangbin Liu wrote:
> Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>

Thank you for the review, Hangbin.

I also looked into the two medium-severity findings in Sashiko's
review of v1. I reproduced both on v2 using the actual test script
with mocked namespace setup and external commands:

- With -t 'arp help', the script can return 0 after a verifier failure.
- A later setup abort returning 4 (SKIP) or 2 (XFAIL) can mask an
  earlier failure.

v2 fixes the original false pass when the test cases complete
normally. A candidate EXIT trap preserving an already-recorded
ksft_fail produced the expected exit statuses in seven isolated
checks. I have not run live namespace tests.

I also checked the v6.1 and v6.6 release tags. Their versions of the
script lack the lib.sh prerequisites, so a backport would need
adaptation.

Since v2 already has your Reviewed-by, I would prefer to address
these remaining exit-status edge cases in a separate follow-up,
unless you would prefer a v3.

Thanks,
Qipeng Ding
