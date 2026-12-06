Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592480;
	b=3Lb+vk6xmzc/aajiX/r0iFpTFBKduI/JOy7bsME49R8NWJh6Y3DDjNJ9RdDj9etwVRG0
	 KgL79xAUgFTc33Cq/0S4Xz91zb1EMIFPZPuc30qrJoucWVtUM15w6fHd8ObLhcTVWTY+M
	 DdumLZQhSAuzrZ69u1TDo7Ukqm6d0bmRCpNQEplnWsh9xmh5o7Nfrua9xTr+gCWwBiTRO
	 I3IWXU3cbVx7VmuXOvQdVaoVmjYvdTA8+feemFbjh1ik7j1FTz2ODC4XvFZzJxQRXNtjB
	 litTdkL0SSqQV0NRJVDM1Lcl7oc5QFkIBqHRbRH2i4lbcDMzDMQLvLmHEztCt5BsVuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=JDo4nkjjZRpBkyUtF/SbmKj5+rxS8lv13rLut3MRsuU=;
	b=qhZEy+zqX8T9xjE+Xhd9ie0QA3Lr9yMi1fBf9OCwRGRU8wNhBj1I399xxjokOMMou954
	 7KEZ2gb9+s5jPz0Qf2y5nn29jUkxKHaOP6SEr5/PYCLo4/XaoCDKXfOceKNvtSs0Dt91x
	 QcsZ9AfpLj0wGIxIVq9nCPBOhs9h61sM3jya1X/YpF5OYcqT7omfPndubrblbR2WK/bJy
	 5sGLU5JIXAzMJrR2F2dvQViOba8PU8okbpltzy1XY+XD7Tshgyz7cCvKFhmqeOMK3Qg5E
	 AQRXD0BSRHXe9Sqyj+faFNWLXQG06PtIJ2WP3uZ9m/VZgrrIMqGVF4AmCjLM2SSWqmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZV5b71RK;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCBD606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 21:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCBD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZV5b71RK
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1722188a91.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 13:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796592479; x=1797197279; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JDo4nkjjZRpBkyUtF/SbmKj5+rxS8lv13rLut3MRsuU=;
        b=ZV5b71RKClT8H0qiLgkzdXqxW4CZGeudre+V20XXU25WWvw7Lc1JEPJVEzsQXR4pbE
         I1zARY+8V2tqCZXuCV7S7Jvh2A53gc+h6uJ8FWloexYU/EN5Y2cIZA7e9s03FOBDxUsY
         iG6E7vG+z1nJ7m+L7USJ4u40t+7+nFmUPH+vOd6Q4hamLhmpOcBJHA38Kv0o2yXkL4BM
         BQmp/8w9Lhqr6EypJRVdfd7phCWNROVmVa/3a3CXcfYmVntnBP7c89s4oSvsv4r9oGeL
         vK1/rl5ELCqVHE+rTXbh6OnCFqMIGLgGoTI1pOhXYb8suDHSf5ua/yhVm+AYixAnplXp
         qyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592479; x=1797197279;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JDo4nkjjZRpBkyUtF/SbmKj5+rxS8lv13rLut3MRsuU=;
        b=kU/aVX7gp5fpIY3kw2ygEMbMuB8ZUSxq7ZD8YTSHYuf+eaGr040a4PMg3+pqIDtGqx
         FIA325Ul0puxfcHIWGLhVuR2RoPs0YZVW2xmSKMsWg84Xi/YX7H8iEBDZO/ahy/cVDbB
         vpsgwHJM1UoU7iWPFSKQMUQuNnU5P1JKxzX7YU0qUxqNSclvSoRQ0X4Rmo5XAmJqxk8/
         YFyifwCKuJnMjP90xEvf94vy1AYMxezwIMrtvilydRlUTXtQAYxGZpzzvtjN7rMNwO0f
         lSHVTpzezYV1XjwbbiUM6C/qhenXuffrZFCY0QoH5bPJH6JFULWuJkURqDQ+NxAOohi1
         eWTQ==
X-Forwarded-Encrypted: i=1; AL+hErGiPg8CzGUef/6oMSUYJMDWXPYq+dzmrdRRNsnRcdyzu4zIroJFtHcGmbVCL1y0b3Sj/qb8nFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uENdkzRGgETy/iXeMteN5/Ufzb4aK2HeQKCgut6VxBFBMLjJ9ke
	JcLy4QuUG0S31J6wskzyME++7M5NNObD8uUddjrVI1iQiB5UcmgVBB2E
X-Gm-Gg: AZFdTZeLeevXd5NIHXKGHVc+qeweivotDoDtqND0uHOGBjHQVdWVF1BNfzKkfZT5LP1
	/bgFMVtA6uvHVS6K7Y5EUOHDgc1vlzQ4qUdfUu9qg370zH/gWmf6LbzcFyuMrioQJD9uO8Mw4s2
	2E1X0Zp2NfUr61HoCd0jRToKLEpoam7nigutc7b9gl4+MLF9tMTGi0wOxrYurkYbK2l44oM/yuM
	nhCZfvCbR5qM8cDRJR2pnWdCDQ4JsU8fGD73H4dByurSkh8FNulTy/gIUlNxtHQMgqfebhv8AqG
	EgxdKDpp0sev9C/f9l+aRTQY7lVc/DrKt/r/R6M5CLXFBnDlAPOV08nS9fiDmVHFx301Ub/7nfd
	Kp/tR2AszkDwfzblUb7AZA2IS4XS9nMbSASRdke7IvJsYqi9onBifg1Rm+XOYUwPEOhYMAtmEWb
	O4OoGSWKx9k9wbePicY4ZZ63w8lEPUzpRBAnGBi6NDi7Lgae/jSLJDZvw44wUgTrYfiWyOP5dzE
	exJdO34hICRqLToYNAlql6oY9GhpdbaXgmRw7WQu0NHhWrYkO11uRl8mfuNSV9ZYjDp2Nof9+8u
	oyOkWIJWrl4Yg+EoyMQpXvbxKzyY3p0Zh6NRjkoFfntSRQFz9iLWEDlLPrMMC6a7to77Ran/498
	y+JObxGy59BqwZcntHIqw9qieoSkwD0e6VA==
X-Received: by 2002:a17:90b:4990:b0:3b1:4018:bfdd with SMTP id 98e67ed59e1d1-3b5e053a18amr6717109a91.7.1796592479181;
        Sun, 06 Dec 2026 13:27:59 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660719esm5805041a91.1.2026.12.06.13.27.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 13:27:58 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 21:27:58 +0000
Message-Id: <DNDYVQI3Z4Z1.AUFZATNHSSUN@gmail.com>
Cc: <bpf@vger.kernel.org>, <varunrmallya@gmail.com>, <kc@kcsrk.info>,
 <ngs@cse.iitm.ac.in>, <ast@kernel.org>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <eddyz87@gmail.com>, <yonghong.song@linux.dev>,
 <memxor@gmail.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: bpf: tail-call targets bypass max_ctx_offset checks (OOB read,
 KASAN splats)
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Pragyansh Chaturvedi" <r41k0u@ubuntu.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <axPUDKyHAFXUXdp_@x1c> <DNCZG0FYOXH5.QSJMLYZN0LS2@gmail.com>
 <CA+UVXwRFb=A5mKiEypZO=yy0hbY30Mo+v=_xUA1yozjj-sxkgA@mail.gmail.com>
In-Reply-To: <CA+UVXwRFb=A5mKiEypZO=yy0hbY30Mo+v=_xUA1yozjj-sxkgA@mail.gmail.com>

On Sun Dec 6, 2026 at 10:48 AM UTC, Pragyansh Chaturvedi wrote:
> Hi, yes. The attached files are not patches, they are the bug
> reproducers. The patches have been sent as replies to the first mail.
> Lore link: https://lore.kernel.org/bpf/axPUDKyHAFXUXdp_@x1c/T/#m9d34e66b8=
51bfcdc1510bd57f054b404089fd516

Pls do not top post.

rebase and resend properly.
