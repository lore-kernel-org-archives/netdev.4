Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270341;
	b=KBVxXtm36SEs6JY3HTZQd7qsL591fHnsg/VccDnogZ6FDqbGmAqBZcEof5UjaJ4q86zC
	 WMf37zyNyGwc82og60q5cJW0NvjLoseyphgFTAGHQ8wmpyVRyp5DebCVd+przMYTjutdH
	 tMsmOoOsNFbWSt1Wh8hyJh/tRVxlDIyqufLd396Ow0+mblDUA61lnENSCAMGKmW7ZuZBp
	 lnVB7vihKGEWL84vPRIG6rUlaw+C4pq/uDucibkwP0EB/3kD0pJohAeVAIwZp4/Dn9iuM
	 sJhIHMS6BFbON+QEOka4H4rwrg7fTU/Kzqqq4G8VuI0stFMO3PmLR21/SLW283r9Hkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Pkg2LdJv7FcWs6MWbGopLBQkXtHcxc+SQ+DbC2K76WM=;
	b=z2Z/nU3eFHHEuzgtFTz9BzCniGStfkwzKzS6lAssQUK2F0fcWnhR18lC5iihflFp5+xI
	 UWsfRiZdTMwBAHeCDychcxMQlU8ONzF7DsuAKWSOP1hDmkgPoCLmhsLs0cFY0U+Ne/K+B
	 zkAAJ74w2CMiDRE6J+DKrpBnv0LWhNKfAzzOXJRhgW0tsGr29a1t3Iwx6Px4tcLC9Lhn3
	 pjSUtPJVJ+kIh/qhNLKl/4xqmqf8wd/U95wxj2KQFRwkYi7qcOTO855QwEn3f8w354pyL
	 p66dv71TxQ/WPTv1yn+rP2JI8IzWTh/3fyQeo/3hs36muBVGQfTm2HkfiOIjgnvXNTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzZ9uLQa;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40130606A330
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 03:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40130606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzZ9uLQa
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso9002574a91.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 19:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796270340; x=1796875140; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pkg2LdJv7FcWs6MWbGopLBQkXtHcxc+SQ+DbC2K76WM=;
        b=XzZ9uLQaLRfACJFrsU72ZbLyqRAuqEN9F72XZSrhBln0ynrE/dJSBUrJj7+k7vWss9
         QWzPH0s3z5zOVat11v7AWG7/aaMacFhs0Oi1SILqrZVUbrbo54iEWgaAE50XmcQSUJlr
         Gw5FeA9pgxLCkYhlw58NPiwt0iaUFwJHp8Gn/QCEW+40eTwPr/IEC40iwbP0aCgo4RrC
         AhoyFC7dHAIxF84/O7YBQAEI917BSGlesHq9ETE/AcL9h2XNrkWoH62oC+3YkDkAytcE
         Kz8xutvuYG5MWuOf0GkLXGJBrlmxf8vULPwKTwHIBjeM5lLRMl4F8IRtBcGwhFus5WzA
         +Row==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796270340; x=1796875140;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pkg2LdJv7FcWs6MWbGopLBQkXtHcxc+SQ+DbC2K76WM=;
        b=yIij4uh6KmGbfrIWwrjbtC+QU19a40XTAtyEIp0iLgAmfS3JbB9uWVmTpDT+qc0amm
         65QTHG6G3Jh6sqvEEC3PNhdogN/vG01xvA9QcqrEvzG0kkVq6JaNhpyC4h+IVwZW+N9d
         6SfXs8jFilIb5zxzCBbMthKjWGuu/ru8zmuYNPiT6MUfVxDLob03Y/VHUYdlwg76irGs
         Oh98ydCVs3iGGz+FjMP2ucYIuaJpyo0QWAfonw2/BXBHrFex8FhOnbvkB5j1VvCcenEV
         C1x2KAg3AMjON9bIH5SOOtBFyaxPPjC/sXXl4RPewX+WTPqILG1gIlkHcS2oNMD2/OpG
         F7Iw==
X-Gm-Message-State: APuU4Z/91a0Ntc+V7jzvaXh0WFb45gDBNFQLJAIkpZYmywGf2SnExu1o
	3SembiiKJpUSi3AHjDeC9kkRfE7c1EBDtWUC8eR5CSWLiQV7gfGfmYIS
X-Gm-Gg: AZFdTZfY9VCJ712MW4TgPsByWvLNfTIV5wiKUdthCi2Mlr/0C8Y9KIFqPSkUkY6ewQw
	TMFZY5TG9dsGw5NaQrGD65WO4qevzzr8YDH9Cb0s9ZmN/+noNLAXSGBwqKkKMY+tNC/8h5o8vrv
	ffQpHHSJCpCokE/8ri4AC9Sq7uqKcBVVcrxnYNlW8j3UKQCDwKuG7Ljhwgm/xc/Tj50dMu7PKAC
	hnm+FYcGvMvktyxWRwuMmT2+Gxh6IulC7oGasLRS5S2wRewMJTa5Ro2sSh4inb40sK5ULhi3mMB
	KIiwB2ETg9pmGfJs0i7SE2XtmRrsaGrNiLaAKtIpB7LljIxoyuldqxUEog2HbCf3FqGHxq6B8LB
	P9uTgtiNVgvLzRO6kh4CnsqhCyi4SfqexnrWxEDIedpMO9DH0Z3+20bH2zjxglzaeP3zMDUt6Yk
	dfvV2+Byk0ejmKcPd9VBLrczOQ2R7/4Rvei6aTn14fNu0zG/K1O23fDzaq0ujpPwY7mE7T+K2BN
	WURX1JBJEcqAnLlGy/g1vi5rqZ5C7v45P2aThdwKZT2OsFFbQ6fkzyr9J1/SyeKV4VeZ0HX6Wel
	XS7lV8vHETIqSqgbOQehrQlq9W6svy3cbrNOrU5Rpe9kY9YiinPZ/nkuEBhZvaPXJxNYJcVv5M4
	91/cMK3jiDaDB8zWGYo0c9MScLndhPM9Ij66cEKG0u1eCLwKlZjnshCE=
X-Received: by 2002:a17:90b:2f8c:b0:3b4:10c3:c1b6 with SMTP id 98e67ed59e1d1-3b41c9286acmr44076364a91.25.1796270340115;
        Wed, 02 Dec 2026 19:59:00 -0800 (PST)
Received: from localhost ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm2146458a91.7.2026.12.02.19.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 19:58:59 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 03:58:59 +0000
Message-Id: <DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com>
Cc: <netdev@vger.kernel.org>, <daniel@iogearbox.net>,
 <martin.lau@linux.dev>, <john.fastabend@gmail.com>, <sdf@fomichev.me>
Subject: Re: [PATCH bpf] bpf: Check and set TCP congestion control from the
 same name
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Paul Moses" <p@1g4.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261130065659.621451-1-p@1g4.org>
References: <20261130065659.621451-1-p@1g4.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Nov 29, 2026 at 10:57 PM Paul Moses <p@1g4.org> wrote:
> BUG: KASAN: invalid-free in tcp_cdg_release+0x38/0xac

A route with "congctl cdg" gives the same splat without a race.
tcp_ca_dst_init() replaces icsk_ca_ops and keeps the state of the old cc:

		bpf_module_put(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner);
		icsk->icsk_ca_dst_locked = tcp_ca_dst_locked(dst);
		WRITE_ONCE(icsk->icsk_ca_ops, ca);

icsk_ca_priv[2] is ca->gradients in cdg.
With TCP_FASTOPEN_CONNECT and TCP_FASTOPEN_NO_COOKIE:

  connect()              TCP_SYN_SENT, tcp_connect() is deferred
  setsockopt("bpf_cc")   ->init() sets icsk_ca_priv[2] = X
                         icsk_ca_initialized = 1
  write()                tcp_ca_dst_init() sets icsk_ca_ops = cdg
  SYN-ACK                tcp_init_transfer() skips tcp_cdg_init()
  close()                tcp_cdg_release() does kfree(X)

tcp_ca_openreq_child() doesn't clear icsk_ca_priv either.
bpf_cc->set_state() can write it in tcp_disconnect() before listen().
The child gets a copy and tcp_cdg_init() doesn't reset ca->tail.
With tail == 255 tcp_cdg_grad() writes past the end of ca->gradients.

Both should reset icsk_ca_priv and icsk_ca_initialized like
tcp_reinit_congestion_control() does.

pw-bot: cr
