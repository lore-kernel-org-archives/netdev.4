Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054666;
	b=RoxW4cmH9SVDGn+u7TpXLS48FpGs7BSrokZuBLMzk9b2KBWQF7NeRP78Bmi+JckOfJ+S
	 AB3etUB94Am4Cw91F1pvyw+UB74G8aPMvMr4yP3DqQilRnyKmf0iFkdhYlzulQWYJbcjN
	 rSLxm9mLkPDRwJhVAkfk2BPSkbq2BdEzevp5UzTgOvuPoOHY6CM7Xhj2zaedT5qzVXzIN
	 Oi8+rXlUP8WOLYXcsCca8hhdq0VZmllY/5uaXkjmHVFApaOj+R75xubEZinqLCvMv242U
	 a0Fa/gPr/lwAzPGRQL4umrAn9IULWbVYMuHCDpo+oE/DsGlM7oQEMyLQdb9++Fkg/9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4CXjrvxnvF2Io8TAKep10gEnTNORbYl7Yc9lR0reH8A=;
	b=mMYMIoPvbcYyn+eXAJ8p0D/6PpiiwbYHD7rAubkeK3P5a/f2Ghrz56zhmGZWu/AQLf3G
	 ngH9MBOxlDy9abRGVubyIJ9F+BQ3dmLnrq2EHtwGCg6t4xE1BP8msD1x/5J5iPDoT3fIi
	 okFzflmcfFXO9AI/WfOJb4LAKiBvSpjvA63U+sHSzNxXEceoYHTX2hqwi/kGOyZ598w7M
	 xzNPWszODLELSbQFZio9im9G5lb+8maEU9L9gV94mvziQkPm7Jjuo/SNXHFFePJTg5AVC
	 I7mgcdih6u3uJKWDTZRLSaeInGYDzQyTLR43dWcyLa6gNnIMXFBv2dPzdyc8jmZoNaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lp8oJLvP;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789A2606A334
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 789A2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lp8oJLvP
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c508bafaddfso815740766b.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054665; x=1796659465; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4CXjrvxnvF2Io8TAKep10gEnTNORbYl7Yc9lR0reH8A=;
        b=lp8oJLvPCDCTB6omvxJCxbY8Ti1tJmY+xnFqQeTZcZp7oA3yqTcHE+7Nk4ywLCelRn
         FP9NXFXMXmcg2ltf8snnoz9pupZHs9aahJaeQU1cjH6FJWCO2nGbEQWpMRElJj4Qash1
         eNAQoCZ1g5YD/FuVPj3+Fg/kvk9ytVsX2J8UDmz20cAZUrNageJ6MJd9nwNCuLkMlWf0
         6W3Y9opaX0hXUKDp/vhubGy/Jz1KvMsASzQeIMirIX2WCeZNcrdpxD18LL0mZUf9mHwr
         osJflLJ2krGp3uWvj6PDUub/nV3LqpMxc+nNJ6vSzO3dCYunYHSKiqJc8XDNNHngm4zM
         PnKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054665; x=1796659465;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CXjrvxnvF2Io8TAKep10gEnTNORbYl7Yc9lR0reH8A=;
        b=kfQYDsmNLOAVYEauxFg9HkhFHBtpYz60AARu0REv3gszoHfHSnZjQ7mWtnIflcpMDR
         mAWClF/mCw1Wss2AXXbzlxmEC57Cd6qIAoYA8qoEev0fm3dtgYFBQsy5XAyExeJSmWgu
         78aQZgj58iFw/WSvnYBgD3+lB/7IzWJb9WNlap7m+/6N1FS0aFJNQ7OIj5QCHhU5q8Op
         bKjpC2OxPJnXktiuLxV/Y7vZiaVoMXKG0Fpb+iZcjZ5xr6mK9YeYj6uPtTLb3ygxBN2K
         ZhYpjf6NeuBCZlR5+1tU+vqQBxPPi1eHt8+z4EkFAtnYBX0v4BOXA0pecl0I7exNKXrO
         4zxw==
X-Forwarded-Encrypted: i=1; AL+hErGNTwSFB5gf00sXa5uoAlVldyTG/ZfTRplhfuRR4pgK6Jc05PVJiTkm27xgCPZYfuTchSiZ9hc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NVkerr/WdlvRSZzc/vqUha0zNLI6FFE2khmHiRK6SLSkPq0X5
	JBdAoMRZq9/JLuN1HsU0kfNKwoZgYaetQyFmUs89RlZQCgzJxbsvXw9JbzFx6Jp0KPKOsK/++w=
	=
X-Received: from ejbdt10.prod.google.com ([2002:a17:906:b78a:b0:c50:5799:6e2f])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:9283:b0:c51:b3bf:14da
 with SMTP id a640c23a62f3a-c51b3bf1f93mr1369158966b.39.1796054664103; Mon, 30
 Nov 2026 08:04:24 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:23 +0100
In-Reply-To: <179582733273.3135.9459901181747092692@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261124180601.71719-1-dmnk@google.com> <179582733273.3135.9459901181747092692@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130160423.2648842-1-dmnk@google.com>
Subject: Re: [PATCH net v2] inet: reject multicast and broadcast bind
 addresses on SOCK_STREAM
From: Dominik Maier <dmnk@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: Dominik Maier <dmnk@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Simon Horman <horms@kernel.org>, Joanne Koong <joannelkoong@gmail.com>, netdev@vger.kernel.org, 
	dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, 28 Nov 2026 00:55:32 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] The fix leaves the bind-conflict bypass it targets reachable
>   through the missing-FIB-table RTN_BROADCAST fallback.
> - [Low] The commit message presents the IPV6_ADDR_MAPPED hunk in
>   __inet6_bind() as part of the bhash2 bind-conflict fix, but the=E2=80=
=A6

Thanks, both points hold. When __inet_dev_addr_type() hits the
missing-FIB-table RTN_BROADCAST fallback (or races with broadcast route
removal), __inet_bind() still cleared inet->inet_saddr while keeping the
bound inet->inet_rcv_saddr, leaving tcp_v4_connect() able to relink into
another unicast bhash2 bucket without a conflict check.

Sending v3 that rejects multicast and limited/subnet broadcast addresses on
SOCK_STREAM, never clears inet->inet_saddr on SOCK_STREAM, and drops the
unneeded __inet6_bind() hunk.

pw-bot: cr
