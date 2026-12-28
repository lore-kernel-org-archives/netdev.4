Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490446;
	b=EnOCWSazp5uqapcouoCQIWKpbKWlYuk0EJooL8m/wev0vUpHVId+eJNZJVoEXehROsz/
	 oE35Q7YkFT9yTba3JyjVuMug5m7RrWQsD8mKWKmL56Dc8u8byiykPiBkpAPgxiQhcSloP
	 UgHrpnH2jQUXWhz1fI7AdhHFIypHBtKGMlOG153HTlWkLFCt4Jb1uHlOb10K+o2xyixsn
	 TF3hlS8mOl1nC93s+SW/U873hS5jLSjE6FmPTG4G51GKUePy2AnjjcwDbGTpxf3DKj4f4
	 5mnHbEgjSvtQ6Uh2y0Dlw7HUEFPPsnhjgcBZl3Oe/iuEYNy9ftfCDfHkcQl1PlDyWZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JDz1q2UayWSrEjnIEaVPUBqHFpGyBS4ezJBlhkkHCO4=;
	b=P1HjAAXe/5Q/na5isCqEPwFOUwx3rQX0c6Hp4SB+tu8Tgw3sl0PCQEt5eGLpSopp2rEz
	 XwpZJ/sEzHTvMjj/E5A0G1W7VpHRkoLVXwBF22MVDBJ5kcROSPEO2l4NH2HlclIALKTSi
	 D9fUxx2ux1AyDZvS+L5G5LPvTlb9MK8HsVRCrQknhy5axcY4ragtTBbTXV2o1WZCxx7dO
	 cEneJBZHmOHYXmu/YEKvdQbbwvAtV7M8ZDggIbOyrA55Gl6MTe5JeesiOxgJBIWgBtE71
	 11l4jmgouH9OAqxeq8HKrM+JpRkRx/RJrXkCbAPVo8Ucfx2AqjA7g9ZeNxhRvB9V3yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZVH8ZJh;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF42606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 20:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZVH8ZJh
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b9694f4fa1so11692447b3.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 12:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798490445; x=1799095245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JDz1q2UayWSrEjnIEaVPUBqHFpGyBS4ezJBlhkkHCO4=;
        b=kZVH8ZJhxo0lSyN+HJbnStxoQ4WMIFktovCYrL6OZjPxlmnTrCAsfEXrhaaj2g6dUs
         zoHVrjJUWtev7/IZ8rsKF40q3FVh8TfmCR5sVqBw7YerRtUcCbqyvQCmGhDQ89l5Xxry
         vHz3kZVD0QkLR3sMpTVPHS91yZcg4bS+1a4gcat5vppT0GzZxt6FKqYb5zTNc+arJhc5
         +6ygSg2GbaENRtpJOmYM8P0klMLiflclo6bZZQVKzapspLeFtlcIv6oSFazGn+CNTTFb
         Q48dKGDVepN2F37/nG9ZuHb6iV61CiCKbzKojhUhmUbqKDC4AaMRcmS8tiWvBh7+jwGO
         7khQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798490445; x=1799095245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JDz1q2UayWSrEjnIEaVPUBqHFpGyBS4ezJBlhkkHCO4=;
        b=U6C4FWRHfxBphZNhUXrU+vRJhjqcjSHDn+Uz1K5Jooss2P9pVZDgjcgQSrJhppRYJW
         2HEj722/f9dGJQrU35Bh60Z4HOvwmVqJ01tJyRTXrR1tUnCaRxCgj/g7SiYpjIlbi1AA
         Vlsu8grqRDnJGAMW73D6uIyA91AqAKW1SjBZKe/oeXw6ys50F92AY/KSnpwuPMXwIXSs
         qtV9ulyPzvXnt7CeohfJQvKOpL04bFWTzpvLK59Rwu8MXGNTFtRfAQ1KTlqs7aV9sfFI
         UHEXkZSX9+5FIpviLnzgs69wMFp+2rAAs10qQXA03LDmkSEqLXv+aHQ514YFFbicoZuv
         tpgQ==
X-Forwarded-Encrypted: i=1; AL+hErFrZ1cPLcK5yKi5NPiYVWF4ABAabj2Jrm88/JT9A5WtFa+1liyvJw2/yutdx6B2psQk6KvmPqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdr8dmyIltN1EpqZ0ZJp87GsEDyQsPhCXmRohLpZxn5x9whqKy
	jjvWQr319UysTrBejXrWT8cfQYmNU+zqf448IpH6EA/5wm0QIMwXMNRI
X-Gm-Gg: AZFdTZfJ+jgI5nVMygzFB+c7+SjciQxQuDFq4NTdfgOoH1eaQNDV2hbjj76VeKFuVFA
	iktPxPHpx9xKPQdXqypK+2NhGnhf/BEXrYhR2TMs8agwlfO3gI1zAxrQsFXcUAxQpzcr4tIxTwh
	ptBlVu3MCpIRyHIV3P9UdgXypovVySR3J7Pl8c/z6jYERWqw0RwPm9zUo3hzIt6b/UZPAF9jnVN
	Igq7xvAP2c+gteLQyrxH3kwxp/0H87rTTRVoDSpYcSI8T9PzKngGETGhKR72xLM/N4NGsl+qDM1
	cpb9ONXz5+iPhH/TKP8/87mcmMFywsr7ZUUs5ADdkuo+N6I2PxlWNGN7iMb/aF6modm4YGxgLbt
	FwTbE2LDlwCMZ4ch++fw5X7RoixsWYr24rKw+iaiMDCnBgFwuYmDJdFPtTTcyjQVU8FCS2edI5g
	Dura8Alg6FJRFxyr7KkfF1LfjrTvW5vvEn627/vRGcz2YSJZeTOfVkmgbvW8e2QhS223ejCZJ9/
	Hs5af2Icl7HHJP+EWlrgN9v0xiIvw9r3M1JtmkHjrF/LoMkw1ffb/M/TR+xEs483xeVOTbqplgs
	CkGL5/+PkwQf3amZO6QLiXwwY1KJadGq+KnY+CC44ZMnSdgZD19Ovt1dRQ+KuTfj7YG7358x5qy
	ZE/W7BjDFfjt4xFVrNnu0
X-Received: by 2002:a05:690c:1d:b0:8b9:daf:43d6 with SMTP id 00721157ae682-8b91935d7e1mr54666567b3.53.1798490444651;
        Mon, 28 Dec 2026 12:40:44 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecff74sm129356567b3.25.2026.12.28.12.40.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 12:40:44 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	netdev@vger.kernel.org,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Norbert Szetei <norbert@doyensec.com>,
	Lin Jiapeng <jiapenglin@tencent.com>
Subject: [PATCH net] tcp: leave the old reuseport group on listen() without SO_REUSEPORT
Date: Mon, 28 Dec 2026 15:40:23 -0500
Message-ID: <20261228204023.2319-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When request migration is enabled, a TCP socket that stops listening
stays in its reuseport group: reuseport_stop_listen_sock() moves it to
the closed section of reuse->socks[].

If SO_REUSEPORT is cleared before the socket listens again, inet_hash()
skips the reuseport code and leaves it in the closed section. But
inet_unhash() only checks sk_reuseport_cb, so the next time the socket
stops listening it is added to the closed section again.

sk_destruct() removes only one of the entries, so reuseport_grow() later
writes to the freed socket:

  BUG: KASAN: slab-use-after-free in reuseport_grow+0x21b/0x250
  Write of size 8 at addr ff1100000df09fe0 by task ru/230

If this is repeated, the closed section also grows past the start of
socks[] and overwrites reuse->prog with a pointer to the socket, which
the kernel then uses as a BPF program. Unprivileged users can trigger
both in a user namespace, where they can enable tcp_migrate_req.

Fix this by removing the socket from its old group when it listens again
without SO_REUSEPORT, so that a socket in the closed section is never
hashed as a listener.

There are two previous patches about the bug that didn't make it. Norbert
Szetei was the first reporter and Lin Jiapeng submitted the same diff as
Szetei. Both leave a null-deref open caused by racing listen() against
another socket that stops listening.

Fixes: 333bb73f620e ("tcp: Keep TCP_CLOSE sockets in the reuseport group.")
Reported-by: Norbert Szetei <norbert@doyensec.com>
Closes: https://lore.kernel.org/netdev/6E4F8645-9453-45F1-B068-52E1B14E8B0C@doyensec.com/
Reported-by: Lin Jiapeng <jiapenglin@tencent.com>
Closes: https://lore.kernel.org/netdev/20261106135841.418-1-ljp1205831794@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
This patch does not fix every mismatch between sk_reuseport and
sk_reuseport_cb, but it fixes the one that corrupts the reuseport group.
I found no memory corruption from the others, they can be handled in
net-next.

I have an exploit that uses this corruption to get root on Ubuntu 24.04
(kernel 7.0.0-1022-gcp) from an unprivileged user, on default config. I
can share the exploit or how it works with the maintainers.

I tested the patch on mainline 4ec72f133408 with KASAN. Without it, both
cases reproduce, and a test that randomly clears and sets SO_REUSEPORT,
listens and stops listening gets a KASAN report with 4 of 4 seeds. With it,
KASAN reports nothing in any of them. Pending connections still migrate to
another listener of the group.

There is a net-next series that would close the bug on mainline but is not
intended for stable since it is a uAPI change: 
https://patchwork.kernel.org/project/netdevbpf/patch/20261218024919.1313996-3-kuniyu@google.com/
That patch would also break CRIU. To restore a TCP listener, CRIU sets
SO_REUSEPORT, calls bind() and listen(), and then clears SO_REUSEPORT if
the original socket did not use it. That last step would fail with -EBUSY,
and CRIU aborts the restore. I confirmed it with the current criu-dev
branch and a TCP server that does not use SO_REUSEPORT. That would be a
regression on stable, and I think net-next should avoid it too.

This patch applies to all supported stable branches and I tested that it
fixes the bug on each of them. They already have the unhashed_state field
it uses, which was added by 8cc3aef0cb19.

The bug was first reported by Norbert Szetei. He did not mention how it
was discovered.

 net/ipv4/inet_hashtables.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
index 95b8cb3..1d2a177 100644
--- a/net/ipv4/inet_hashtables.c
+++ b/net/ipv4/inet_hashtables.c
@@ -814,6 +814,10 @@ int inet_hash(struct sock *sk)
 		err = inet_reuseport_add_sock(sk, ilb2);
 		if (err)
 			goto unlock;
+	} else if (inet_csk(sk)->unhashed_state == TCP_LISTEN &&
+		   rcu_access_pointer(sk->sk_reuseport_cb)) {
+		/* SO_REUSEPORT was cleared, do not stay in the old group. */
+		reuseport_detach_sock(sk);
 	}
 	sock_set_flag(sk, SOCK_RCU_FREE);
 	if (IS_ENABLED(CONFIG_IPV6) && sk->sk_reuseport &&
-- 
2.53.0

