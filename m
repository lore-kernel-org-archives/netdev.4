Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785676;
	b=znuZLTd/hzvq67yGib/Jol+atpCpecgwHMhWqkg1+/aT6EkXEIZxxWg9AWvdQFYPZZbu
	 W23u96uVsobNSOiEz29bk+iPOctm35MJe9wPFN8sQG4rpl3vbBXVK07BrcgKrRqnrugpY
	 OEFPKDUxKkKfQg5lf1LFfgjOBmZR5Ijc96TvWKYsJuRsokGPhTOqP+eDNxTxoqHTu44PR
	 liEXu85MR/faAvSiSGdQKZdpDNuT8dHX5Uw30++KI8A+JANvioXqPOLVn8FQjE8kbUDIh
	 dX+ugV0ffc9FC8atbFPvRLH2wn1gazZ6FNGoy2PWKorESXybAAWYqkXaZzSlQy6YOrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=R/J0SlEpJbYzFF86XHeHMsoJwX95KMKasgV+MaTMIrs=;
	b=chJBFpfntHitakXsjNk2jNXguM+epjbVYrnAwepKVHwCweXk5dQyb0hsEn20VgOcGXVz
	 vfxEZTndJlaLzy7pbPcACBNHdQvTFrzZvC+iw0OWDD50DzxQon8Wis2UBM7WUoqY6jdC+
	 ZCrKArrsRpUGigs5dFDCykpHqW/DLJqR1GGoOcKHOVXgf2C72SJIxkVJVs4DJJA/FTf26
	 Yl6NrRQBOH5BBU9whH/yZg9z5lCUOm9Pq/3et80dtc888bkR/0G6I5OskVlhsQLUyOVcw
	 uxrKYeMpZ89lEZMH40OlaU6QKoyq0yScaKoXJRBOGu67pP838U/CVL8MyXwcvGhe7NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UjFMI1yn;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9B9606A68C
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9B9606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UjFMI1yn
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso418556a91.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785675; x=1797390475; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R/J0SlEpJbYzFF86XHeHMsoJwX95KMKasgV+MaTMIrs=;
        b=UjFMI1ynJjY2qwxWrNL+Ld+hknlvVcda9j1JZ3ujDgxME1Gg9swluqrVmrPnh5ofPY
         OXr2mA+oFIAIQ0lsnUhlHrQ2xUrlNHRxTPHoHEFrSA+DQa/A6iLSneryBu9ogfjjpOg2
         s2SubJq+Dd+TGaGC/flYvlOsVu+cVkrg31R6v9WerQ6UTHyniad865UBrB3yZH+eDpZA
         4DEm1XDYx7BO8SeJuda3jtuIJT1MqDsx4uFTpmNmjFSjXbeiAjKPQdgw1pvXJoV4YbqU
         m/Vg6u7ztVAF4sqxvfDoBPH11AcKvvYfy/u5Jf0dT7ySJoBaLRYV9Df+uf0kEHPp1Y4X
         DN+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785675; x=1797390475;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/J0SlEpJbYzFF86XHeHMsoJwX95KMKasgV+MaTMIrs=;
        b=boIRSeNeaH6vpM4avN2IdIOMErdU0n/8ax4w3zhxJuJXmO3msqLg/yWSQeTpBwJfwf
         H4wJtSUnJ9M8SLlSqJ9/VqWYQCzoXY81XUDBGfgs+CrBmUq4WgTrg55m9zgJs9xkB+j8
         MXKAfOcaQkwE/2d/kSI/t0PZzTTJVqK2JgfySPTlN0Du+m2EYtZGMFyYNR5QaEVcpF3z
         Da9K2dYakxR38Kg6cg+YvyJk8r6ZRvXH8WrFeIp2Lta86CEQSd9rcLECPP4wO57ZZuG3
         dg/We3eYDStWf7eT403p6WonCppJQT0Ur91ssZmzE3Waa5cunZGPjWDc9mzOFwM2TR/c
         sx/w==
X-Forwarded-Encrypted: i=1; AL+hErF4Ws9sWt/82A3JI47KC5c70SqA6hT3REGqzm6Pn/Efw7uVAtJ18SPRtuWzS7nbXyELQzhtEYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uECKw9yqrhJ8QwJR6GUpxaQEFH5Xw+PrfEce/9Wkc7vvt1uKh4F
	bwfTEv9xL22bXHkHVdmJ9Skt+lhVvqfET+oonLI3lruS19c1bKo/ghms86Ih5Vb/VvMXx65l9hH
	WxHODGQ==
X-Received: from pfbcm5.prod.google.com ([2002:a05:6a00:3385:b0:8e3:1205:d3de])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2f08:b0:3a4:9dd7:296f
 with SMTP id 98e67ed59e1d1-3b86f6db88cmr1624418a91.40.1796785674971; Tue, 08
 Dec 2026 19:07:54 -0800 (PST)
Date: Wed,  9 Dec 2026 12:07:25 +0900
In-Reply-To: <20261209030745.2198852-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209030745.2198852-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209030745.2198852-11-kuniyu@google.com>
Subject: [PATCH v3 net-next 10/10] selftest: net: Disable Generic PLB in ecmp_rehash.sh.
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
2.56.1.987.g2ec0ab4260-goog

