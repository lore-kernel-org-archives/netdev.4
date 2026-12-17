Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471196;
	b=QkwkA9ZA4zwjKBkn9MBNp0+P0wwDpLix8yykg2RSt/3JU7Nm7FnaDqOeqy4QGoLuTg9x
	 QCieoJUI5ULU2NKPwzohMxxADNP5ngcmWmQXH/wgrZFtJKpJNlqXnjVKLA68SdZWAgcg2
	 d1/xyecx++2Mdh0wJK4w/nNDkFmxUCtNON/yQlHhuHvOZe7VvzvSCpJk/0lONURWs2ojQ
	 hUUGzOdv96No+gcLWr8oC2oHyV2OmJTjGITUf0qS6vouBxRPLgWeAiBikDb6Z2l6CjxFW
	 j2ZS9z7LZoAf9pgPAxggq+5ZqvIj00KoPs127YY810uKe/Va1LNisifSNKg8QXetVlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wyXSAOzmUxjlUOltNAu3auFIBnmjzwNsHRTH8Ry4O+k=;
	b=ir7kdo0rcIes1rzEC7fSw8AuFMDLbhvQDChlpDESDIL1KtpKHDwZnlngppO5SNusYn3S
	 JqboUx79mTvEIo+sacUCduWzIXTQHHqHNftf88AsL3o+6Gvh5Mkq/j8nUhHrSlOfRL2DQ
	 tHHdMvTQ/tHjX6K/40nYvikf0CXaJ6EPQHxdEF86BVsr3GbaJ2CxIvLBvh2QV7N6RejPJ
	 XlkNtnqi9cLVHo0TsByko8BLbyCNqdzVVByBHJYKMPGwhem951iR8EfW7FRv2qYPfkmt7
	 8M2DHbcQoktSETW2q6UYlqEc+bRsi0QAelsqbOnj1UsLQBq4eqc8f0DlWRk75WLCY3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kSS+hy5a;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB401606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB401606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kSS+hy5a
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602d358163so3656801cf.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797471195; x=1798075995; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wyXSAOzmUxjlUOltNAu3auFIBnmjzwNsHRTH8Ry4O+k=;
        b=kSS+hy5aPUZVHJP2ljSbpxjbZHh2WSaKtxz+q1HiK98t50M25gFMImMR0mlhMh3TVI
         rYNN2BPId3Q6VlxjWVuISJSsqD7XAAUdktEkwLwxY81sQLkztSS8WMnmNDovOmBqFJUI
         JziFTk3GztxTx1FAYmW396dnCUhKOjcpPqA4HzxoXb/sBUDSjZen0vEJu3hgwKHspY1t
         heFK5z6238fjNhQXBmxftotTG6WqIolb79tUa6PBOlyZakbqJLAVIvIb49vDvklvbQb1
         Nvnkwr1yzXTd0iEbY7qY5qOGnpplNYfL9A/Yh7pFMNAMjnof9Ou/M6G0tSFVPiaQOfzK
         gz0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471195; x=1798075995;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wyXSAOzmUxjlUOltNAu3auFIBnmjzwNsHRTH8Ry4O+k=;
        b=m/42d0S333b40svXKPiM81ezql0tT9BgsZNn3PpuD2HsaUmdXqMHzBQwyCXInZfqw8
         iCq4kI/3zWT7T4LhVHXoyp+TS9eGuZgvLg7sURybJ/u9NB0fnU4E2CTbAPlthTvo4yM2
         IIMn3aIOT4PKpXpD1AbSmdcKb4CYuH6b4mBq3+BRKc+iksity07Rv7k8kcZg2UWgVOrm
         mHDaDY/cw1sMSRZvBS95GXwJqBvtm0otaczbr6dIbqSDixOZWAZTAtPnXzE790FZcoJW
         hWyMza1SMtMG17q7FW949CPSFqCSZidEMWXh1RvnSofZvulVnGxCGvSx2ILEayvO4hYG
         37XQ==
X-Forwarded-Encrypted: i=1; AL+hErHOLJ2nG74MmtRqiWwUY+/EZHDBoylHgdW+DdNdUVVqjaIGTGVQM/oBmIQqXKvwVtP4M07TObc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdvuZ6z5T9UhD9ZhJDQwCeI2VKToUOVqbbFmf5h7uEB9u/P7Jl
	Z0ysnlBM3rESsDb7NtGe+I61+AGCO2ZEZM3CdO7PrlUlZCCgIh+XH/U5ejK6a2c8i/2/36+3H8R
	KYXh5j409Ug==
X-Received: from qtbli28-n1.prod.google.com ([2002:a05:622a:845c:10b0:560:25fd:3f9d])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5a0e:0:b0:55e:a8dd:5d01
 with SMTP id d75a77b69052e-56050aa0baemr1443861cf.14.1797471194503; Wed, 16
 Dec 2026 17:33:14 -0800 (PST)
Date: Wed, 16 Dec 2026 20:33:13 -0500
In-Reply-To: <0f3c6a488ce748599cf2724ac1d3d3e7@kernelpatch.local>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <0f3c6a488ce748599cf2724ac1d3d3e7@kernelpatch.local>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217013313.619624-1-willemb@google.com>
Subject: Re: [PATCH net v3] net: ipv4: reject invalid fragment ranges
From: Willem de Bruijn <willemb@google.com>
To: zhuorao yang <alex000young@gmail.com>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 08:29:08 +0000, zhuorao yang wrote:
> From e4e7d000e505b69fb3da4aa69bdd54fc579793b9 Mon Sep 17 00:00:00 2001
> From: zhuorao yang <alex000young@gmail.com>
> Date: Thu, 10 Dec 2026 15:55:58 +0800
> Subject: [PATCH net v3] net: ipv4: reject invalid fragment ranges
>
> inet_frag_queue_insert() assumes offset is smaller than end when it
> inserts a fragment into the interval tree. nf_ct_frag6_queue() can
> violate that assumption for an unclipped IPv6 skb.
>
> The shared helper now rejects end <= offset before insertion. However,
> pskb_trim_rcsum() does not fail when an skb holds less data than the
> claimed fragment range, so a short skb can still be queued while its
> metadata describes bytes that are not present.
>
> Validate the fragment range and the length remaining after pulling the
> fragment header before adding the skb to the defrag queue.
>
> Fixes: c23f35d19db3 ("net: IP defrag: encapsulate rbtree defrag code into callable functions")
> Signed-off-by: zhuorao yang <alex000young@gmail.com>

This patch does not apply cleanly to the current net tree. As a result,
the NIPA checks could not run. Please rebase onto the latest net and
resend as v4.

-- 
pw-bot: cr
