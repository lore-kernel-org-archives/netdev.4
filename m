Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613315;
	b=kmC/N37685Xx5zQliV/8+Nbz5wEytjdLQz0oizka+r2Ts2RrF+CmKqqa8XY07vQdZGnl
	 SUUeKZ42w9nAlqAzgFs3FrYQn5a4fgEu5iWqQ67OmWjoWJottqnHZCMnIAu8QjzzBykMp
	 h0w8QJ3H9bvhmvtP6A/iPskr2mkkvt3jWRFq4/x+tclQrLqKCAsgwxQXPJswrqLPz60nf
	 1msK3ttzz9ylZohYAckwnTsR2UHsjIldPvUcrXoodQ1+vpg7PoRPnU6LCiyyNpFL8Q3In
	 F569mUmzNAXxvvusSoq4dK0uv2Hxp69ay0tgnedmnf2+1rT3O+AAyxy7wG3ZF4NnCjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=bnSkCz6elcfVuwXCFqU9y5+eB8i1z0p/sSk4cmJX3Vo=;
	b=fTaeIhcghx0f4rhQ8hCmRMsrHJwe1mwSqERH4ELenXRND8LoxDlbiUgg1REfodwMYkaj
	 ZIvMDpptUI2tl8v3BwCZLnl+PQdO61gCdRqJbCEtHmtp7Bkkiy6SkLRQZXG1L+ncgfMMf
	 B62KJELQqLmRlBOshTSzKx8JXQArEjuepy7Nb821ehPjm0PJjkSjn5TVoL7m/lofnYZya
	 1sK0IVp4z6j8T+f1L3FY9XaE2nIC/JETHlbO5UJYlqkrp26uE8WnNkU3maz6sYVR7q1bA
	 9GmHWpuMmEqQiZXsJKYsul7+ENHow49owbD+DbZHKa2GUduQQM214WHHz6jZb8pU3EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONpIAMk7;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBD5606A33C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBD5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONpIAMk7
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b58410c467so3452837a91.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796613314; x=1797218114; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bnSkCz6elcfVuwXCFqU9y5+eB8i1z0p/sSk4cmJX3Vo=;
        b=ONpIAMk7a2Dj9qx7P3HzMBiBTiAALih18XeEBVfx4B9ogmT6fn6XERfu63kYqUdXzP
         dYELj7ppf4iYwrL4skj6QeXfN6HIWHeqzuzWw6F7cSexceg9JqoNj7LJwtNPpQe8GRe3
         a2JF6J3bPRJ9Y8y5KBUczYzBJfjZ/2isBAb/sLh/NY8t+rlueJ58W/XEdhv5cYnKHSIv
         U0COLG9PFMFPX1yUMsiquLIMKuxzQBhAN/Q2DuuJxlnGQ9R9e6WX9zjUjS7k4nnXl3Qj
         wyLCgDeDbHpRTNHkq76uYdnEcdvBIEsRMBd5pIvmTlLGM/FOqm9OSCcCBrKCZx7GoLWj
         3kDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613314; x=1797218114;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bnSkCz6elcfVuwXCFqU9y5+eB8i1z0p/sSk4cmJX3Vo=;
        b=a7RzfUTuP+Fum01leXefQMyfv0wH1h5UUekQp8vl4VTZK8GaUJZFbxqIxHY2sj5Oyd
         pBZd8dt5X04wRMk+JaWNFhql9dNkpefzb+LAXqcoZ+cU+wLgl0dGluALvToRQdx4qBkp
         ug1hjMhlFy3AT+hYq60tSuQAxlVo2LIWHs7CYTwI5A+h10Te3ZVqfnRa9U3ywwlZowqp
         uPcpknTRpVCI/TZPLPw3CbgroovV53qKL8cCP0y7M921GObgZSezxcHpQ/5MuaKOkdnN
         V82L3haeBTDK0ZmsDTAvTA+aI9Edgzy8h4/Q9e0q1aEsEp3nuxZ5L/G4uVyblzS05PPF
         4skQ==
X-Forwarded-Encrypted: i=1; AL+hErHzi+vmtNkiNoN989bL1RBqWk9WY93NoLi0d2LWSbgcqAEDTFKrqXIli4ovCd6zlZJbpKlk2dA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzVSqc8n3FF5yxZdDfz2Fn+RxZPtF5gwRlXl0KCOmsn5bIlZBq
	/3tDE1v2+UtZrA00OZXYacIskjfL4+jbvTFOw/8OE16wcidkb9XiNMVlmjInlh9vC3kdtlGj+tt
	IKG4G1Q==
X-Received: from pfbfd30.prod.google.com ([2002:a05:6a00:2e9e:b0:8e0:8a14:9758])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:58c6:b0:3a4:f75d:d194
 with SMTP id 98e67ed59e1d1-3b5e0690d22mr8195126a91.36.1796613314045; Sun, 06
 Dec 2026 19:15:14 -0800 (PST)
Date: Mon,  7 Dec 2026 12:14:38 +0900
In-Reply-To: <20261207031505.1813000-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207031505.1813000-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207031505.1813000-11-kuniyu@google.com>
Subject: [PATCH v2 net-next 10/10] selftest: net: Disable Generic PLB in ecmp_rehash.sh.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ecmp_rehash.sh uses unpaced socat over veth, where packet drops
or SMP reordering can trigger >= 5 Fast Recoveries.

With Generic PLB enabled by default, tcp_plb_check_rehash_loss()
can rehash the client socket, and the resulting IPv6 flow label
change can also trigger tcp_rcv_spurious_retrans() on the server
side.

This makes test_ecmp_dst_rebuild_consistency() and
test_ecmp_syncookie_path_consistency() flaky.

Let's disable Generic PLB in setup().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 tools/testing/selftests/net/ecmp_rehash.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/net/ecmp_rehash.sh b/tools/testing/selftests/net/ecmp_rehash.sh
index f05a6c8edd2a..a2b732cf2418 100755
--- a/tools/testing/selftests/net/ecmp_rehash.sh
+++ b/tools/testing/selftests/net/ecmp_rehash.sh
@@ -186,6 +186,7 @@ setup()
 		ip netns exec "$ns" sysctl -qw net.ipv6.conf.default.accept_dad=0
 		ip netns exec "$ns" sysctl -qw net.ipv6.conf.all.forwarding=1
 		ip netns exec "$ns" sysctl -qw net.core.txrehash=1
+		ip netns exec "$ns" sysctl -qw net.ipv4.tcp_plb_loss_rehash_prob=0
 	done
 
 	local i sub
-- 
2.56.1.915.g69d5ec7298-goog

