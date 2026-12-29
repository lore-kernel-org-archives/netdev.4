Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798578515;
	b=R1wFnseYLUJj2iVPvntYs0ir+s72kdNaesgf9RCoxQ8kL7YdJkWi0+oEj6qLJjSuw62d
	 a0G5XhJ0QcDXROhdTwCCOtq93qzqg0ddPsVD9fa54O3qRJclZiWq4v3GexrIdSN+IVNhZ
	 nzry5IFvXSWvkSWfdPB4o1H1aFsogUgGPFk1i8m36LCdVhhzGD/toHDXe+9O5ESccJKC5
	 4es4daFTrWbr+s/WZ9rJnCj7re/YOj4oZfBKF8tzw1Ph8DdGTAcrzqv6vSIrXhQ0MLfaI
	 mZzGYIFid3tKvSIKJm9vufqoBk2hu3bqJHRXVhWgxhCjSvVmaxeJ08FBQVccex6Cpdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=C8ZbFSkpZtHvjBduivkTnKBO6Fe9W39+3sNQrCGE+60=;
	b=2WpfpIhAiFbXWCSDeZjz10/j+6b0JA/yE4IkEIGqSOI77BPrZjxFCA1VvA+DkTQZzoxu
	 0Jze9doGdCp0oiC3PMiz9F4MCQo8Goq65U7P7jiDHEYsc253fZEVuKcmL0+xvu2RbWnic
	 RTp5XZ3es2cBbEdKItoNx77DPCkdbf4BgNvBTICgVitiq/gB4S1ID6WjjZG8yjq+es4Wa
	 Yx1By0axCoC5zrR4wn1CT2lBjwrruTIzQyb8dEnIXx6oGy7+gxn9A2tYiOlGU9ynGvJ93
	 UAR/XwO+HbkRIbBabRhIQXmDcyd5KrGWCv9MLJOWTHpgF5FtQA+SOK6JIRJURrdTXEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WetzQdBs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F192606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 21:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F192606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WetzQdBs
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8f7e93005so56859997b3.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 13:08:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798578514; cv=none;
        d=google.com; s=arc-20260327;
        b=VQOKz2MuAJ8FdZVYyRVR9K1a4MLYfxPQkCmEfUoRV6j0gHJFeEdiJM6t1lZCUCki+E
         3sx39P7FLUBHIoOLgJuijw9BkUhbe6+Mn/XzP776W2jmsdIQiIbi9Ppte3CBT+u3wRhR
         pp8rdDD+Rug85FYJuMFsiUH48qU5k2mR//lYj/iZ8hmBcow71thjMltKi7E/Mdl45gGt
         SWraMmM9xSNIghnRsC4Z8DrZMbjKvaPKiaC4i0m4hbadBmkOyZb7LnquGd1UejV8r2ZS
         rb6kIP+w8r/1+3bji8hGq5Axpmd8U7k5Zwla60cUMIbCGXkcRM803fziizaXIwYdIqtD
         Z+Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=C8ZbFSkpZtHvjBduivkTnKBO6Fe9W39+3sNQrCGE+60=;
        fh=K/w+DP1FcDBTJ1W2SpORRd1RZ42lMzHc8B/1ms8d8ik=;
        b=BPrbeRbMluX7K1fmvq6ylEeSZaAn9DnH/jsY6l9kTrEy9uJD2Gh2ismR6Q9en+Hocn
         oB6qonrVge5hWi+agvFtOUu794fn/uje5gqRVks3bfg0HvBXJ9cyKHj9w9g0JIZXmfsa
         EQQ7tDMx1CBaBTCsGf2E++t4/mW532u1B+2hzMHXAS2y2flEcGkrxOWVezqRBAFje7lc
         JAELcVaMg91aXSMn+P37lwqxT9rH0UiTRLqHSxgbvpciHyvOtU1djLWlof/9XM0Dgp0C
         mY1kgxubyL0ufAEB9Nhqvw7XkXAS3JOvokPG43rLnysaLdGa+0TlP89I2GxyK4Zql9t2
         5XVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798578514; x=1799183314; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C8ZbFSkpZtHvjBduivkTnKBO6Fe9W39+3sNQrCGE+60=;
        b=WetzQdBsc8JhUt/dE/zP9xplMcoZkS5hhrv0s4IVTKuMAyaiCG8k93GUHg4pmi2Xkv
         byauSjWE1fEMxBq6fKHrv7/0bf0bA6bcA8Ej4ZMwYowKR2Auf78yEhp1kx2Lq0qiz1fF
         a/SVflHZUDjkTofBGmMfZmraGKNfh+eV9MX0ZfFWV8AnhyzwagwfmRREwwCty2ILlylN
         6nNfKafMxbUltkt0l3/18ecL4v9tHDWb4dvS6JyN2+q6TJ5K3nWukM0Ke7AOTavFwYRo
         yf8TPNzebRU3dtcDKrXg5KA1hNaJNjMxSMR6s0TeYvj+W1NJaOJfc83GFtSIPxAnjnDq
         Lmmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578514; x=1799183314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C8ZbFSkpZtHvjBduivkTnKBO6Fe9W39+3sNQrCGE+60=;
        b=qmKwYoCEqme11uAxTliEJ9GmTfe9s76SqEtcUpvnLoN0MY/v5O2+Uu75Fno7D57BvB
         +PINB9X2ClaKSH1dkPnIDLgmkDxuxRk6lFKu2k0xedVbJHt6KsLeSgYBP6egFrTNQH0V
         JgExqC8rU4tJjzHUmJCGrWcP3pnupCga6+Pv5Sk0Rz3C2szNo9CPZB1bWqOH+zqf2MZB
         WbnbxqaT+ydcYsZPcqZ6i7fu5R8aCWIxjlaG2nDw40e8yH8Qir3wW8ZgzYnnD3rptrZI
         FRgImWLkL30x8BhdP/niDWjgxZOdHUMxNmmnU1AFzY8eRMNOoYAoWvLl3FW/D4Q645yC
         XJTA==
X-Gm-Message-State: AB4q+uFZKs3iluTpciy1WhrSfV7SUwmMUuHauH1qzzgXxyWlMo/RntxE
	FVppELynVuQUzEiMCfbHvnr3K2ZgFyjS5Wj8GZsrZOWCT0B+RoU26dFylm6JhNpZd8bH0B8T7vz
	wIAT58Ta+aw8OaIatpLBkDGOgUjZbZNE7KqdGLddl
X-Gm-Gg: AZFdTZeW9T2lFScZj9vme8VUNdHCgGc2MA+iVoKfkvP/CYhm2GfP5kz/37MJdMrnjoh
	ef2P1YUsK89eoBQHw0PoCjvvO8qRC4KedyMrL2T5vH7/OfUd0cd2Wde6+wVCK5+UHhvDxI2JgVV
	nJTG62n4YRTWWflmpaV2yd3njnrYhjBxIfS+tdioAs2MnwzhhmI3V/WQLdQA/ZeTX+X7Vm5AOU0
	NT83tGVvXeIrVvTDSt/w1wrsuoXzv9gB5AexeTlCwCWY2E4I1cM/WM3G04+KRLe87nC20rHAuUk
	J4PXO2VInZ/mj/3GEunEXKWsIe7Mf4HlTXInl2I74WH6rjjjuOjIxY2cuydYucJ5RyDDwyaKu1r
	KUD+6n+9LQ44QOCd+xH0EsWSiUVtAD00odWBxZZEXwOiwZGrGu+bKmbuDgXR6c2OhfV3YvDxTAH
	SpKRo5bjxuVCpi9+uXXyKZNeoeiJxczpiKLyH3IFsmUyK46tPfr4zWQfGz8ZY+Eff+9M0yTwmV/
	GstSiwjVNEESrl/jEvuHkLbSDteAZC3XZl9MfkcY9m4weX3gwlhiyQOb9STjkWhx98jUdfPbX/6
	6f0+3WLLswx+O/naeNPucJzq3EY41ZeEH1yMWQp7uhfM3w/sEBUzzN1QYxD57YwSgVbk6BCvElY
	bdCAEnYgZr9sTVDYQKKQ=
X-Received: by 2002:a05:690c:f05:b0:8b9:74eb:6b2f with SMTP id
 00721157ae682-8b974eb6e3emr17378397b3.51.1798578513984; Tue, 29 Dec 2026
 13:08:33 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218102241.3268842-1-julius@bairaktaris.de> <179857740754.3055600.1532059384588519377.git-patchwork-notify@kernel.org>
In-Reply-To: <179857740754.3055600.1532059384588519377.git-patchwork-notify@kernel.org>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Tue, 29 Dec 2026 22:07:55 +0100
X-Gm-Features: Aa3M54qF5ZGxs3x-0x2_qZF7f_xIt2JQTaWyggYnCnk7DuEhzfFzI8ONUu5a1l0
Message-ID: <CAC1t37JZ1JbH5vb7nwW7EBMNDsyZHmrHb5DQ6r+zPm_Qw3TNXg@mail.gmail.com>
Subject: Re: [PATCH net-next v8 0/3] net: keep the TCP fixed-ID flags on the
 header they describe
To: willemb@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	alexei.starovoitov@gmail.com, ast@kernel.org, daniel@iogearbox.net, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Willem,

thanks for applying this. The Sashiko reviews of v8 found regressions
that I had fixed for a v9 and held back while net-next is closed.

Two put wrong IDs on the wire:
- geneve with GRO hints: the nested IPv4 header of a decapsulated TCP
packet repeats its ID also when DF is clear.
- bpf_skb_adjust_room() with BPF_ADJ_ROOM_NET: when the program keeps the
old header in front, the fixed-ID flag applies to the new header behind
it.

The others only cost time: a second expansion of the head in
xfrm_output() for a device with needed_tailroom, and software
segmentation of some packets that the device could segment.

I will send fixes on top of net. No revert is needed.

Julius
