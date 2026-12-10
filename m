Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861830;
	b=sDBY3TFmTS5hMHFgyCoU+HRfi1jF3PO2WwbT4aq9t1jKUHfQNloXL6nPPGqBOPFiPpm6
	 a5e0Jc3l34voVSi0LKkWtX05Rcef/5jm90lyOK8wJRe6wepbbauiWLmrAby2YKEgFC/8C
	 p4mD2ji6mErpFVE/1TGKbdqi+t5NA4SXP+jZx517zQDS7ZE7nqVOUNsN/y9E+tuUSiLzI
	 onmIfYhlMsqVDhMGWqCmMPpagRdUZRI4dTbFyt1V8pKOiaBl942BsVtb9Xhmo/LItiWmC
	 VP35Kjj2mkNCnzKO2F58TjmThk1HmUdlSgx/q70Hx2sKj/ypAWkM0H8gFei+1a6D0Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2qjxZDZjgHqQLB+rjevY51VL8MgWtRZa90lne7HZxBk=;
	b=EhQzpP0RuyxhJX3Vuzbu2VP71+hhNJmdVnMhVhZeLmXb7Wi+JCXaQMgfMJWdKmMwzqZh
	 LKJXdKrYLK6MBixWlh2FXnoQj0vqQv3GgHYezPXo8059YF2FJ5xxO28kJK0K0sXIvgag5
	 3sAuSyq5U/yZKPi61hpLSTh6tTc1AFsZcnRka9AtacHW20n8WqhuboT3QnPf9cOF14pfF
	 a+dngdKhSctH86CmnqCehhuEUaHrg4EeQk5VKlzwqA9GMEkV7YexmEyigx6IYPjjiW2s8
	 e+bbXB1aVRzgTGm+L8smXHNx10fCEQ8uarSjr9Ei5w2gJhpRuYQIa52aTi/UFYej18w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDRdOKQL;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72680606A69A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72680606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDRdOKQL
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so285378a91.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861830; x=1797466630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qjxZDZjgHqQLB+rjevY51VL8MgWtRZa90lne7HZxBk=;
        b=xDRdOKQLY+mdBKECMytIdh71HfKXVSEKVoXVoNfSYxAwHYcZDqwFpF0nCcEZgpiRD+
         2EZ2jsCW//DIP0dj7FHd9xudcjiMAMCaKbsErXKYXuZ9sBfQm6dDx6LrK1WWbkiP2UF7
         vQhmbpppl9HkeTGo/PUe3Bbmn4IHSDMJIjZZz9RNAj4/2Iwd9Z0gbYVSEhZkXh2mserA
         9k4aSMCpWSIaE+PMKHJa9NH8KpgE2rJ/4s91x7GrYwLScw65sbWwPd+ASpVgWdbwuntj
         scK7+iRrvVpTXt0GPeM9PaIbprBOc2VP412UEUfvIfpj7b5E/2Jfb4fAiLjdHWkxXsvl
         tYoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861830; x=1797466630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qjxZDZjgHqQLB+rjevY51VL8MgWtRZa90lne7HZxBk=;
        b=qmgKa1CU5QxPvcAekH5BJOhs9GOv6cbT6ZinFXz2CvbOHST2LiUrsroAkysDJGrG+L
         V7p3tbRaa8oL9kY/VOQnSiacZLWxE54HYr3qojkQMCsHM5p/xfZTYkzi+zL2xRPXpHEq
         X6ERg123ZPJOWJ6xTtC3sT1CbFZDFH8/FRmOYQq18UyPPgDfr4KNrLzLgsB8SHL5hpH1
         zIsQrQfe07sImNvqzAYhW0gGzI/yax2g1EPvJzj0VHsBwL7ntJfRpV21mmu/J8G6ossc
         w1bgoiQyhGlB+IdaVAmiKYtgudVj+C3lWWAy/nE7swF4KXVZ4V4VXet9cDTV1thU6RBt
         8n8A==
X-Gm-Message-State: AB4q+uFJ4SDYxtUYOKM9h639vBbsf6b1tSPUZXK4pWRWTJQGoWOgNwMX
	uCzu9Qjj1Lpq4zbxiwYUaa8JC/xlgWdEsB34RPerwgTqqiqULWOwxvNj
X-Gm-Gg: AZFdTZfaCwp+E1hUj0TSlpYzV6pqH3+rca3Sjrd7aJibIVBcCioi2Rvj2awduiobBTL
	dWKHm3Yzb+GIsdSyEq03YSCBp5bXlXtBHS+JQPYwI9aj2FnfZsfkzonf8OPqmzTRvXvfjgO6g8L
	qS7GIB926Jc0qObySosfQEYrMcdxZlaWPsQqpqf0mdDf0GlTTJXmJzOvc99rYtvYQdCPSq7My/8
	dcf8jsZGIdiLmNZzYW2Db843pck9bJ3w61N5bR3nHcphfJVBljseqt5Br6qHqnU/pjYgNE8HeT3
	i0sQxjscYU7LqfWfctYZq3ElVI2V4bEolP34JiIMZn3uyH9gy7p4NBUO4raDXA4F2NsehWz6Kxb
	jGj1xKSP9TPz8tnaaz8362iV0QAbzMa+N5V90gb6FEQRUYVNBr6M8L6cbHZOzGIGlt65N3H77zu
	To+ADzjelqftknc9AtmIudic6j9CYnwMnhn7cjqMd6xwxGASB9JQb6BhpohUDIdWABK+LvbHaN+
	APJOBQwpYWEl65FIClT7ar1MkrWm5sZJg4njx6pyNv9XYKFEkZRYrCkT8iS+n5+m01Di8kTsjdw
	JCpfMmyIseY67uPNgV25R5NrDv6kaj3g9172VpFdKoDKFQE5cA/B4XxpDUd3TcHUc3FGmxr9c+6
	QQ/IQM3zY6HFCzE1TFcEYwlbXEGPhh19tZ78=
X-Received: by 2002:a17:90b:2804:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b87f09625amr5084224a91.0.1796861829755;
        Wed, 09 Dec 2026 16:17:09 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm1244284a91.4.2026.12.09.16.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:09 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Patrick McHardy <kaber@trash.net>,
	Joakim Koskela <jookos@gmail.com>
Subject: [PATCH ipsec 2/2] xfrm: beet: refuse IPv4 packets on states with an IPv6 selector
Date: Thu, 10 Dec 2026 09:16:48 +0900
Message-ID: <20261210001648.1707-3-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210001648.1707-1-z2ad0nam@gmail.com>
References: <20261210001648.1707-1-z2ad0nam@gmail.com>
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

BEET mode reserves the room it needs in front of the payload in
x->props.header_len when the state is created, based on
x->sel.family: only when the selector is not AF_INET6 do
esp6_init_state() and ah6_init_state() reserve the extra bytes needed
to replace a 20 byte IPv4 header with a 40 byte IPv6 header.
xfrm6_beet_encap_add() uses the same test to decide where the outer
header goes.

The packet that reaches the state does not have to be of the selector
family, though. xfrm_tmpl_resolve_one() looks up every state of a
bundle with the family of the original flow, so when an earlier
template is a tunnel or BEET template to IPv4, a later BEET state with
an IPv6 selector and IPv6 addresses is handed an IPv4 packet.
xfrm6_beet_encap_add() then pulls the 20 byte IPv4 header but places
the outer header as if 40 bytes had been removed, so the ESP or AH
header is put 20 bytes too far forward, over the start of the payload.
For a short payload esp6_output() and ah6_output() write past
skb->tail, and into the skb_shared_info behind it when there is little
tailroom.

The state has no room to transform such a packet correctly, so drop
it. XFRM_MODE_SKB_CB(skb)->ihl is set to the size of the base header
by xfrm4_extract_header() and xfrm6_extract_header(), so it tells
which family arrived. The error is counted as XfrmOutStateModeError.

The IPv4 outer header side needs no check: there an IPv6 packet on a
state with a non-IPv6 selector leaves an unused gap in front of the
transform header, and nothing is written outside the packet.

The problem was found, and this change and its tests were prepared,
with the help of an AI coding assistant (Claude). I triggered it on
unmodified x86_64 kernels in QEMU with a reproducer that I can share
privately, using two ESP states. With this patch such packets are
dropped and counted as XfrmOutStateModeError, for two ESP states and
for ESP followed by AH, and nothing is written past skb->tail. I did
not run the kernel selftests.

Fixes: abf5cdb89d09 ("ipsec: Interfamily IPSec BEET, ipv4-inner ipv6-outer")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/xfrm/xfrm_output.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549..eae737481 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -367,6 +367,15 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct ip_beet_phdr *ph;
 	int optlen, hdr_len;
 
+	/* With an IPv6 selector no room was reserved for replacing a
+	 * 20 byte IPv4 header with the 40 byte outer header.  An IPv4
+	 * packet still gets here when an earlier transform of the
+	 * bundle changed the family.
+	 */
+	if (x->sel.family == AF_INET6 &&
+	    XFRM_MODE_SKB_CB(skb)->ihl != sizeof(struct ipv6hdr))
+		return -EAFNOSUPPORT;
+
 	hdr_len = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
