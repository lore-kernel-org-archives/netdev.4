Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188367;
	b=Yz/P02ZseN0bzCazA9xCL/pW4Kq++dSJKDzKhbm/wB0KjrUv4pP7yXEx1y2o5DEtPYV5
	 zCfbYkz+lagElLiHHMk584FSM/Qg57UFQo8yvu5Wh/EvqwP4DNup3fA4isaQwh4hTUt4t
	 I1YTVOC9ZXcs5MZs7tUPkaz3OY/51or8lzyim5+1Zan7LELrysVpTSwWroI/gqhzCdOVc
	 R7sY4M7IfJPupULUkaUl5Q/EbMGzmaGTpWcsS7alIxTBhWdda2H1AMDF4CIWYrf7PT8O3
	 nrjuHB9b9EwZNGhyqnbhMVvZB2c/xtxJ/0AaqZn9jz+hID/VAho1oB0oRSUMdZmc9IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=VmBIkZhAOJotC0vTkAfePJJSaZVGogOyWP3jWCtlQXQ=;
	b=DSdXcufod5sHJEPlDeJq2VbkEqc4wLaMBgGQOujAZImtdpJqrvXdGZTYpLL78aR7CqiT
	 H7R0gDGozAgh+MHVkbtN8TQyRyXu3R5DX+4zz7cVEb83l0zxSRXwKvxwPuqH7oZY5I1+t
	 OCRxnFtMaK4rIVVbQADxaoN4ktgAcaHQ4WW428j512lFE49XGtloWKnbQtyOHrhFEf4zX
	 3bN4G1YnaosHejSh/RcuM6+guGsudNqrZUKHmgrHFnMesyC6D9IXR2kEBJ8zAUyLWsVwH
	 IWkYm6JwYAQziLKTdKvGLna4H7KIuNoPlbsu53fWs8JCCugHtozByEGRPUJ8XycgnXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICLWDJBw;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E0D606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 18:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E0D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICLWDJBw
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so1427515e9.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188365; x=1797793165; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VmBIkZhAOJotC0vTkAfePJJSaZVGogOyWP3jWCtlQXQ=;
        b=ICLWDJBw39vE6mrV82zOD8YxCoPIAppw/MmZolR6vLtAhF7Is63HM/IsLZbG6gC20Q
         ZdZjCjw8RVyhE7+AdlJ0ED8pi4AMg2TsW+4bPJT5CE0yHBPRK7i+6TRwXDV1W5kxhiXH
         oVohLr/t8rOIOhmz+SBBtwj9nCPSuwHzqcMr94pf+oaZZWI3x4jnMHKiOb/mhU6VqwWy
         ARZJaZ6xs2F7AjjWUaZdWqPDIKvJbmznKSQNZ52ih4K3z2OxyfStId7+XHT5ujhZ2kNJ
         fToKeXOMHvXG9+EaTVGWpq+ixN7ITRgfpLOl0gkoXphFUruT1mDj15Rwr13hsRAreLGV
         bSNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188365; x=1797793165;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmBIkZhAOJotC0vTkAfePJJSaZVGogOyWP3jWCtlQXQ=;
        b=ItnbAZtBswloLp8zKwPGg1jaNb9nA3sz/VEgEL6qUgCZw0Qsaq0RqOyM70zAKYC3jX
         UE4m9E7AoNykK21J00u6X5w87OTBqWfUXRm1SDHdfM0Ot8dYiJpIyzjAK2by+aznn5Kf
         JxRC05DJEErtp02AhFFAmm8HJIc6aIcojNh1Wb4H4ajOjqeeVzZPVlsLzhyTHypq+Dop
         iCZ86bMcR4Nggoh7mBZeax81fY0WghAXfgVHBlWd3i5WGBBP7HVucuStdHaucTM00yXj
         UhkSAJ9CrXB2dO21mVnL+klwAd9Uy0HQF1FnHKTE14NkuZK4DTtsU8tETTckB0PMJu4+
         QaNg==
X-Forwarded-Encrypted: i=1; AL+hErHYTUTI4lBVLGFEoLm/UrKDMt3QVK5SGa/kM2IDmyxp+tSDnHQhqqVSukP2Y81U2IBTCtjAbGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RBWd8WYqym/7cXISx6kAaaT3Obwcd0Y7NphMujrCTaAGuGBix
	pfDoh/IOIgp9L4nAsRO4xO1WhaWZK7iNWr1FWAHYxdTK3CNU2Rmoa4Yw
X-Gm-Gg: AZFdTZcLQTnprApEq9LMTdc8jIHylLzI+ArEDse8YdU/4JttnKHAu8yRrlbvCzAldRL
	o2Cfqv2H7T0rZyqJvIKHyprr8prM7ijwzNvC9XvW9ehySaSL+fHqfoENJLgpCXKsf9ioXUnmVN1
	K3tRO7mSf80da723okxGsp3lUPquVr+rXWO1oV223hMEc2FBU3+aoE9kthLP9kYGdjFqAARt5z7
	9lhF2Yvjg+Pw4cTcrxq04FHhNRyj7d5KTQS5OVbIzuEFPrGUlvNHPfOgYWyoIp3ldoJtQRyW94t
	AHjKBLtxc2CrpCD9K5gmbFK6IDATqTtl1xuDlJIABj2DhlUtAaaJ5JpKxmxHz5MttE4kB+7mq2H
	mQhrO+OdVdZMoV0MXd6GbRx1e/ghkltsSqnlfVsQKOrDVfsdrlZDdRSizUsqyrQh81wV3/HLyHq
	amgUcjvf8EKMUhiKyfF78HIjtk5nzxYsyJ4lkBDF2SjJUZRZ4XuF22gnUsSmUWD+eV4ZhRAQ8En
	dD88c5cPaDjJGUmHDcdEDmVUsf1fQes6z8YZAKBx6nGL9CEQBgytQkk4++/CM5Yyd60VHnFzzVc
	Redn8k/b/8+eIB/+cpf5X6+GawPvipMYXnRQxJftWZTcrZc=
X-Received: by 2002:a05:600c:5494:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc34d523a0mr82272315e9.26.1797188365104;
        Sun, 13 Dec 2026 10:59:25 -0800 (PST)
Received: from [169.254.83.107] ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm205143825e9.2.2026.12.13.10.59.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:59:24 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net] ptp: Create debugfs root before registering posix clock
Date: Sun, 13 Dec 2026 21:59:23 +0300
Message-ID: <179718836385.57444.1913147376934859118@gmail.com>
In-Reply-To: <179717476572.3294.2178899359853760613@kernel.org>
References: <20261213150736.1791-1-kerem300yt@gmail.com>
 <179717476572.3294.2178899359853760613@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 13 Dec 2026 15:12:45 +0000, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

- Discovery: Found via LLM-assisted code inspection of
  drivers/ptp/ptp_clock.c while investigating syzbot bug
  8814eb62f4237492f201 (posix_clock_register).

- Runtime status: Theoretical (not reproduced as an open-vs-registration
  race at runtime). The fix itself was tested in QEMU/KVM on linux-next
  (CONFIG_PROVE_LOCKING=y, CONFIG_FAILSLAB=y, CONFIG_PTP_1588_CLOCK_KVM=y)
  to verify that per-reader debugfs directories are created under
  /sys/kernel/debug/ptpN/, removed on unregister, and cleaned up without
  leaks when virtual clock registration fails under failslab.

If a v2 is needed for other reasons, I will include this information in
the commit message.
